// LDCW6113 Assignment 1 - Cloudflare Worker
// Serves the read-only JSON API from the D1 database.
// Every other request is handed to the static site in ./public.

const JSON_HEADERS = {
  'content-type': 'application/json; charset=utf-8',
  'cache-control': 'public, max-age=60',
};

function json(data, status = 200) {
  return new Response(JSON.stringify(data, null, 2), { status, headers: JSON_HEADERS });
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    if (!url.pathname.startsWith('/api/')) {
      return env.ASSETS.fetch(request);
    }

    // The public site is read-only.
    if (request.method !== 'GET' && request.method !== 'HEAD') {
      return new Response(
        JSON.stringify({ error: 'This API is read-only.' }),
        { status: 405, headers: { ...JSON_HEADERS, allow: 'GET, HEAD' } }
      );
    }

    try {
      const path = url.pathname.replace(/\/+$/, '');

      if (path === '/api/sections') {
        const { results } = await env.DB
          .prepare('SELECT id, order_no, title, body FROM sections ORDER BY order_no')
          .all();
        return json({ sections: results });
      }

      const sectionMatch = path.match(/^\/api\/sections\/(\d+)$/);
      if (sectionMatch) {
        const row = await env.DB
          .prepare('SELECT id, order_no, title, body FROM sections WHERE order_no = ?')
          .bind(Number(sectionMatch[1]))
          .first();
        if (!row) return json({ error: 'Section not found' }, 404);
        return json({ section: row });
      }

      if (path === '/api/members') {
        const { results } = await env.DB
          .prepare('SELECT id, full_name, student_id, photo_url, assigned_tasks, contribution FROM members ORDER BY id')
          .all();
        return json({ members: results });
      }

      if (path === '/api/sources') {
        const sectionId = url.searchParams.get('section_id');
        const statement = sectionId
          ? env.DB.prepare(
              'SELECT id, section_id, title, author, url, accessed_date FROM sources WHERE section_id = ? ORDER BY id'
            ).bind(Number(sectionId))
          : env.DB.prepare(
              'SELECT id, section_id, title, author, url, accessed_date FROM sources ORDER BY section_id, id'
            );
        const { results } = await statement.all();
        return json({ sources: results });
      }

      return json({ error: 'Not found' }, 404);
    } catch (err) {
      return json({ error: 'Database error', detail: String(err && err.message ? err.message : err) }, 500);
    }
  },
};
