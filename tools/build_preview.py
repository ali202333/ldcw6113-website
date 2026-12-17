"""Build preview.html - a single self-contained file that runs from a double-click.

It embeds public/styles.css, public/app.js and the current database rows
(sections, members, sources) so the whole site works with no server, no Python
and no internet connection. Regenerate it after changing seed.sql:

    python tools/build_preview.py

Data source, in order: local/site.db if it exists, otherwise schema.sql +
seed.sql loaded into a temporary in-memory SQLite database.
"""

from __future__ import annotations

import base64
import json
import re
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PUBLIC = ROOT / "public"
DB_PATH = ROOT / "local" / "site.db"
OUT = ROOT / "preview.html"


def load_rows() -> dict:
    if DB_PATH.exists():
        conn = sqlite3.connect(DB_PATH)
    else:
        conn = sqlite3.connect(":memory:")
        conn.executescript((ROOT / "schema.sql").read_text(encoding="utf-8"))
        conn.executescript((ROOT / "seed.sql").read_text(encoding="utf-8"))
    conn.row_factory = sqlite3.Row
    try:
        sections = [
            dict(r)
            for r in conn.execute(
                "SELECT id, order_no, title, body FROM sections ORDER BY order_no"
            ).fetchall()
        ]
        members = [
            dict(r)
            for r in conn.execute(
                "SELECT id, full_name, student_id, photo_url, assigned_tasks, contribution"
                " FROM members ORDER BY id"
            ).fetchall()
        ]
        sources = [
            dict(r)
            for r in conn.execute(
                "SELECT id, section_id, title, author, url, accessed_date"
                " FROM sources ORDER BY section_id, id"
            ).fetchall()
        ]
    finally:
        conn.close()
    return {"sections": sections, "members": members, "sources": sources}


def main() -> None:
    data = load_rows()
    html = (PUBLIC / "index.html").read_text(encoding="utf-8")
    css = (PUBLIC / "styles.css").read_text(encoding="utf-8")
    js = (PUBLIC / "app.js").read_text(encoding="utf-8")
    placeholder = (PUBLIC / "images" / "placeholder.svg").read_bytes()
    placeholder_uri = "data:image/svg+xml;base64," + base64.b64encode(placeholder).decode("ascii")

    # Inline the stylesheet and the favicon-free SVG placeholder.
    html = html.replace(
        '<link rel="stylesheet" href="/styles.css">',
        f"<style>\n{css}\n</style>",
    )
    # Swap the broken relative SVG path for the embedded data URI.
    for m in data["members"]:
        if m.get("photo_url") == "/images/placeholder.svg":
            m["photo_url"] = placeholder_uri

    data_js = (
        "<script>\n"
        "window.__DATA__ = " + json.dumps(data).replace("</", "<\\/").replace("<!--", "<\\!--") + ";\n"
        "</script>\n"
    )
    # Inline app.js in place of the external script.
    app_tag = '<script src="/app.js" defer></script>'
    if app_tag not in html:
        raise SystemExit("Could not find the app.js script tag in public/index.html")
    inline_js = "<script>\n" + js.replace("</", "<\\/") + "\n</script>"
    html = html.replace(app_tag, data_js + inline_js)

    OUT.write_text(html, encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size / 1024:.1f} KB)")
    print(f"  {len(data['sections'])} sections, {len(data['members'])} members, {len(data['sources'])} sources")


if __name__ == "__main__":
    main()
