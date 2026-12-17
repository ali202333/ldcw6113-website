"""Local preview server for the LDCW6113 project website.

Runs the same site and the same read-only API as the Cloudflare Worker,
but reads from a local SQLite file (local/site.db) instead of Cloudflare D1.
Only the Python standard library is used.

Usage:
    python local/server.py            # http://127.0.0.1:8787
    python local/server.py --port 9000
    python local/server.py --reset     # rebuild site.db from schema.sql + seed.sql
"""

from __future__ import annotations

import argparse
import json
import mimetypes
import sqlite3
import sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlparse

LOCAL_DIR = Path(__file__).resolve().parent
ROOT = LOCAL_DIR.parent
PUBLIC_DIR = ROOT / "public"
DB_PATH = LOCAL_DIR / "site.db"
SCHEMA_SQL = ROOT / "schema.sql"
SEED_SQL = ROOT / "seed.sql"


def build_db() -> None:
    """(Re)create local/site.db from schema.sql and seed.sql."""
    if DB_PATH.exists():
        DB_PATH.unlink()
    conn = sqlite3.connect(DB_PATH)
    try:
        conn.executescript(SCHEMA_SQL.read_text(encoding="utf-8"))
        conn.executescript(SEED_SQL.read_text(encoding="utf-8"))
        conn.commit()
    finally:
        conn.close()
    print(f"Database built: {DB_PATH}")


def ensure_db() -> None:
    if not DB_PATH.exists():
        build_db()


def get_conn() -> sqlite3.Connection:
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn


class Handler(BaseHTTPRequestHandler):
    server_version = "LDCW6113Local/1.0"

    # ---------- helpers ----------
    def send_json(self, data, status: int = 200, extra_headers: dict | None = None) -> None:
        body = json.dumps(data, indent=2).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        for key, value in (extra_headers or {}).items():
            self.send_header(key, value)
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    def send_file(self, path: Path) -> None:
        ctype, _ = mimetypes.guess_type(str(path))
        if path.suffix == ".js":
            ctype = "text/javascript"
        if path.suffix == ".svg":
            ctype = "image/svg+xml"
        ctype = ctype or "application/octet-stream"
        if ctype.startswith("text/") or ctype == "image/svg+xml":
            ctype = f"{ctype}; charset=utf-8"
        data = path.read_bytes()
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(data)

    def send_text(self, text: str, status: int = 200) -> None:
        body = text.encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    # ---------- routes ----------
    def do_GET(self) -> None:
        parsed = urlparse(self.path)
        path = parsed.path.rstrip("/") or "/"

        if path.startswith("/api/"):
            self.handle_api(path, parse_qs(parsed.query))
            return

        # Static files from public/
        rel = "index.html" if path == "/" else path.lstrip("/")
        target = (PUBLIC_DIR / rel).resolve()
        try:
            target.relative_to(PUBLIC_DIR.resolve())
        except ValueError:
            self.send_text("Forbidden", 403)
            return
        if target.is_dir():
            target = target / "index.html"
        if target.is_file():
            self.send_file(target)
        else:
            self.send_text("Not found", 404)

    def do_HEAD(self) -> None:
        self.do_GET()

    def not_allowed(self) -> None:
        # The public site is read-only.
        self.send_json({"error": "This API is read-only."}, 405, {"Allow": "GET, HEAD"})

    do_POST = not_allowed
    do_PUT = not_allowed
    do_PATCH = not_allowed
    do_DELETE = not_allowed

    def handle_api(self, path: str, query: dict) -> None:
        try:
            conn = get_conn()
            try:
                if path == "/api/sections":
                    rows = conn.execute(
                        "SELECT id, order_no, title, body FROM sections ORDER BY order_no"
                    ).fetchall()
                    self.send_json({"sections": [dict(r) for r in rows]})
                    return

                if path.startswith("/api/sections/"):
                    tail = path[len("/api/sections/"):]
                    if tail.isdigit():
                        row = conn.execute(
                            "SELECT id, order_no, title, body FROM sections WHERE order_no = ?",
                            (int(tail),),
                        ).fetchone()
                        if row is None:
                            self.send_json({"error": "Section not found"}, 404)
                        else:
                            self.send_json({"section": dict(row)})
                        return

                if path == "/api/members":
                    rows = conn.execute(
                        "SELECT id, full_name, student_id, photo_url, assigned_tasks, contribution"
                        " FROM members ORDER BY id"
                    ).fetchall()
                    self.send_json({"members": [dict(r) for r in rows]})
                    return

                if path == "/api/sources":
                    section_id = query.get("section_id", [None])[0]
                    if section_id:
                        rows = conn.execute(
                            "SELECT id, section_id, title, author, url, accessed_date"
                            " FROM sources WHERE section_id = ? ORDER BY id",
                            (int(section_id),),
                        ).fetchall()
                    else:
                        rows = conn.execute(
                            "SELECT id, section_id, title, author, url, accessed_date"
                            " FROM sources ORDER BY section_id, id"
                        ).fetchall()
                    self.send_json({"sources": [dict(r) for r in rows]})
                    return

                self.send_json({"error": "Not found"}, 404)
            finally:
                conn.close()
        except Exception as exc:  # noqa: BLE001
            self.send_json({"error": "Database error", "detail": str(exc)}, 500)

    def log_message(self, fmt: str, *args) -> None:  # quieter console
        sys.stderr.write("[%s] %s\n" % (self.log_date_time_string(), fmt % args))


def main() -> None:
    parser = argparse.ArgumentParser(description="Local preview server for the LDCW6113 website")
    parser.add_argument("--port", type=int, default=8787)
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--reset", action="store_true", help="rebuild site.db from schema.sql + seed.sql")
    args = parser.parse_args()

    if args.reset:
        build_db()
    else:
        ensure_db()

    server = ThreadingHTTPServer((args.host, args.port), Handler)
    print(f"Local site running at http://{args.host}:{args.port}  (Ctrl+C to stop)")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nStopped.")


if __name__ == "__main__":
    main()
