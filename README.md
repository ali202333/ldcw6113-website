# LDCW6113 Assignment 1 — Project Website (beta template)

A basic, working template for the group's online project report.

## Quick start (simplest — nothing to install)

**Double-click `preview.html`.** It opens in any browser and the whole site
works offline: Home, all 8 findings pages, Team & Declaration, Sources.
No Python, no Node, no internet connection needed.

`preview.html` is generated from the site's own files + data, so it shows the
same content as the full local server. Regenerate it after editing `seed.sql`
(see *Rebuild the stand-alone preview* below).

| To do this | Do that |
|---|---|
| Just look at the site | double-click `preview.html` |
| Preview with the live local database | double-click `start-local.cmd` (needs Python) |
| Change content | edit `seed.sql`, then `reset-db.cmd`, then rebuild `preview.html` |

- **Frontend:** `public/` (HTML, CSS, JS — plain files, no framework)
- **API:** `src/index.js` (Cloudflare Worker, read-only JSON from D1)
- **Database:** Cloudflare D1 (`schema.sql` + `seed.sql`)

## Content rule

Everything in `seed.sql` marked `[TO FILL: ...]` must be replaced with the
group's real Microsoft Whiteboard content. Do not invent findings, sources,
member details or contributions. The site highlights `[TO FILL]` placeholders
in yellow so nothing is missed before submission.

## Pages

| Route | Content |
|-------|---------|
| `#/` | Home: plan title, purpose, links to all 8 findings, final direction |
| `#/findings` | List of the 8 Whiteboard components |
| `#/findings/1` … `#/findings/8` | One page per component, with previous/next |
| `#/team` | Team members and individual declaration (5–6 members) |
| `#/sources` | Every source with author, link and accessed date |

## Files

```
preview.html     Stand-alone single-file site — double-click, works offline, no installs
tools/build_preview.py  Regenerates preview.html from the site + database
local/server.py  Local preview server (Python stdlib + SQLite) - no Cloudflare needed
local/site.db    Local SQLite database, built from schema.sql + seed.sql
start-local.cmd  Double-click to run the site locally on http://127.0.0.1:8787
reset-db.cmd     Rebuild local/site.db from seed.sql (after editing content)
wrangler.jsonc   Worker config (assets + D1 binding "DB") - for the Cloudflare deploy
schema.sql       CREATE TABLE sections, members, sources
seed.sql         INSERT rows 1–8 sections, 6 members, 1 source (all [TO FILL])
src/index.js     GET /api/sections, /api/sections/:n, /api/members, /api/sources
public/index.html
public/styles.css
public/app.js
public/images/placeholder.svg
```

## Run locally (no Cloudflare, no wrangler)

Double-click `start-local.cmd`, or:

```cmd
cd C:\Users\alial\ldcw6113-website
python local\server.py
```
Open http://127.0.0.1:8787

The local server serves `public/` and the same read-only `/api/*` endpoints,
reading from `local/site.db` (SQLite). Edit content in `seed.sql`, then run
`reset-db.cmd` to rebuild the database. `reset-db.cmd` replaces `local/site.db`.

## Rebuild the stand-alone preview

After editing `seed.sql`:

```cmd
reset-db.cmd
python tools\build_preview.py
```
`preview.html` is overwritten with the fresh content.

## Local development with wrangler (optional, needs Cloudflare CLI)

```cmd
cd C:\Users\alial\ldcw6113-website
wrangler d1 execute ldcw6113_db --local --file=schema.sql
wrangler d1 execute ldcw6113_db --local --file=seed.sql
wrangler dev --port 8787
```
Open http://127.0.0.1:8787

## Collaborating

1. Clone the repo (or ask the owner to add you as a collaborator):
   `git clone https://github.com/ali202333/ldcw6113-website.git`
2. Create a branch for your change: `git checkout -b content/your-name`
3. Edit content in `seed.sql` (each section is one `INSERT` row), then run
   `reset-db.cmd` and check the site at http://127.0.0.1:8787
4. Commit, push your branch and open a Pull Request on GitHub — or use an
   Issue to claim a section before you write it.

`local/site.db` is not in the repo (it is rebuilt from `seed.sql`).

## Deploy to Cloudflare

```cmd
wrangler d1 create ldcw6113_db
:: copy the database_id into wrangler.jsonc, then:
wrangler d1 execute ldcw6113_db --remote --file=schema.sql
wrangler d1 execute ldcw6113_db --remote --file=seed.sql
wrangler deploy
```
