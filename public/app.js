// LDCW6113 Assignment 1 - frontend
// Loads all content from the read-only API (backed by Cloudflare D1)
// and renders it with hash-based navigation.

const state = {
  sections: [],
  members: [],
  sources: [],
};

const app = document.getElementById('app');
const statusEl = document.getElementById('status');

function escapeHtml(value) {
  return String(value ?? '')
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');
}

// Turn "[TO FILL: ...]" markers into visible, highlighted placeholders.
function markMissing(text) {
  return escapeHtml(text)
    .replace(/\[TO FILL[^\]]*\]/g, (match) => `<span class="missing">${match}</span>`);
}

function paragraphs(text) {
  return String(text ?? '')
    .split(/\n\s*\n/)
    .map((block) => block.trim())
    .filter(Boolean)
    .map((block) => `<p>${markMissing(block).replaceAll('\n', '<br>')}</p>`)
    .join('');
}

function linkify(url) {
  const safe = escapeHtml(url);
  if (/^https?:\/\//i.test(url)) {
    return `<a href="${safe}" target="_blank" rel="noopener noreferrer">${safe}</a>`;
  }
  return safe;
}

function sectionTitle(orderNo) {
  const found = state.sections.find((s) => s.order_no === Number(orderNo));
  return found ? found.title : `Section ${orderNo}`;
}

function projectTitle() {
  const finalDirection = state.sections.find((s) => s.order_no === 8);
  const firstBlock = finalDirection ? String(finalDirection.body || '').split(/\n\s*\n/)[0] || '' : '';
  const title = firstBlock.replace(/^Project Title:\s*/i, '').trim();
  return title && !/^\[TO FILL/i.test(title) ? title : '';
}

function renderHome() {
  const finalDirection = state.sections.find((s) => s.order_no === 8);

  const firstBlock = finalDirection ? String(finalDirection.body || '').split(/\n\s*\n/)[0] || '' : '';
  const heroTitle = finalDirection
    ? markMissing(firstBlock.replace(/^Project Title:\s*/i, ''))
    : 'Final direction not yet added';

  const cards = state.sections
    .map(
      (s) => `
      <li class="card link-card">
        <a href="#/findings/${s.order_no}">
          <span class="num" aria-hidden="true">${s.order_no}</span>
          <span class="card-title">${escapeHtml(s.title)}</span>
        </a>
      </li>`
    )
    .join('');

  return `
    <section class="hero" aria-labelledby="hero-heading">
      <p class="eyebrow">Theme 4 &middot; Empowering People: Learning, Health and Digital Inclusion</p>
      <h1 id="hero-heading" class="hero-title">${heroTitle}</h1>
      <p class="lede">This website is the group&rsquo;s online project report for LDCW6113 Assignment 1. It presents the issue, the findings, the proposed technology-based solution and the plan for reaching the target audience.</p>
    </section>

    <section aria-labelledby="glance-heading" class="block">
      <h2 id="glance-heading">Project at a glance</h2>
      <p>The eight brainstorming components from the group&rsquo;s Microsoft Whiteboard are presented on the <a href="#/findings">Findings</a> page.</p>
      <ol class="card-grid">${cards}</ol>
    </section>

    <section aria-labelledby="final-heading" class="block final-direction">
      <h2 id="final-heading">Final direction</h2>
      ${finalDirection ? paragraphs(finalDirection.body) : '<p>[TO FILL: Final direction]</p>'}
    </section>
  `;
}

function renderFindings() {
  const cards = state.sections
    .map(
      (s) => `
      <li class="card link-card">
        <a href="#/findings/${s.order_no}">
          <span class="num" aria-hidden="true">${s.order_no}</span>
          <span class="card-title">${escapeHtml(s.title)}</span>
        </a>
      </li>`
    )
    .join('');

  return `
    <header class="page-head">
      <h1>Project findings</h1>
      <p>All eight components from the group&rsquo;s Microsoft Whiteboard brainstorming. Choose a section to open it.</p>
    </header>
    <ol class="card-grid">${cards}</ol>
  `;
}

function renderSection(orderNo) {
  const section = state.sections.find((s) => s.order_no === Number(orderNo));
  if (!section) {
    return `
      <header class="page-head">
        <h1>Section not found</h1>
        <p>That section does not exist. <a href="#/findings">See all project findings</a>.</p>
      </header>`;
  }

  const index = state.sections.findIndex((s) => s.order_no === section.order_no);
  const prev = state.sections[index - 1];
  const next = state.sections[index + 1];

  const pager = (item, dir) =>
    item
      ? `<a class="pager-link" href="#/findings/${item.order_no}" rel="${dir}">
           <span class="pager-dir">${dir === 'prev' ? '&larr; Previous' : 'Next &rarr;'}</span>
           <span class="pager-title">${escapeHtml(item.title)}</span>
         </a>`
      : '<span></span>';

  return `
    <nav class="crumbs" aria-label="Breadcrumb">
      <a href="#/findings">&larr; All project findings</a>
    </nav>
    <article class="section-card" aria-labelledby="section-heading">
      <div class="section-head">
        <span class="num" aria-hidden="true">${section.order_no}</span>
        <h1 id="section-heading">${escapeHtml(section.title)}</h1>
      </div>
      <div class="section-body">${paragraphs(section.body)}</div>
    </article>
    <nav class="pager" aria-label="Section navigation">
      ${pager(prev, 'prev')}
      ${pager(next, 'next')}
    </nav>
  `;
}

function renderTeam() {
  const cards = state.members
    .map((m) => {
      const name = escapeHtml(m.full_name);
      return `
      <article class="member-card" aria-labelledby="member-${m.id}">
        <img class="member-photo" src="${escapeHtml(m.photo_url)}" alt="Photograph of ${name}" width="320" height="320" loading="lazy">
        <div class="member-body">
          <h2 id="member-${m.id}">${name}</h2>
          <p class="meta"><span class="label">Student ID:</span> <span class="mono">${escapeHtml(m.student_id)}</span></p>
          <h3>Assigned tasks</h3>
          <p>${markMissing(m.assigned_tasks)}</p>
          <h3>Individual contribution</h3>
          <p>${markMissing(m.contribution)}</p>
        </div>
      </article>`;
    })
    .join('');

  return `
    <header class="page-head">
      <h1>Team members and individual declaration</h1>
      <p>Each member&rsquo;s full name, photograph, student ID number, assigned tasks and individual contribution.</p>
    </header>
    <div class="member-grid">${cards || '<p>[TO FILL: Team members]</p>'}</div>
  `;
}

function renderSources() {
  const rows = state.sources
    .map(
      (s) => `
      <tr>
        <td data-label="Section">${escapeHtml(sectionTitle(s.section_id))}</td>
        <td data-label="Title">${markMissing(s.title)}</td>
        <td data-label="Author">${markMissing(s.author)}</td>
        <td data-label="Link">${linkify(s.url)}</td>
        <td data-label="Accessed">${markMissing(s.accessed_date)}</td>
      </tr>`
    )
    .join('');

  return `
    <header class="page-head">
      <h1>Sources</h1>
      <p>Every source used in the project findings, with the author, link and the date it was accessed.</p>
    </header>
    ${
      state.sources.length
        ? `<div class="table-wrap">
            <table class="sources-table">
              <thead>
                <tr>
                  <th scope="col">Section</th>
                  <th scope="col">Title</th>
                  <th scope="col">Author</th>
                  <th scope="col">Link</th>
                  <th scope="col">Accessed</th>
                </tr>
              </thead>
              <tbody>${rows}</tbody>
            </table>
          </div>`
        : '<p>[TO FILL: Sources]</p>'
    }
  `;
}

const routes = {
  '/': { render: renderHome, title: 'Home', nav: '/' },
  '/findings': { render: renderFindings, title: 'Project findings', nav: '/findings' },
  '/team': { render: renderTeam, title: 'Team and declaration', nav: '/team' },
  '/sources': { render: renderSources, title: 'Sources', nav: '/sources' },
};

// Returns { base, param } e.g. "#/findings/3" -> { base: '/findings/3', nav: '/findings', section: 3 }
function parseHash() {
  const hash = (window.location.hash.replace(/^#/, '') || '/').split('?')[0];
  const sectionMatch = hash.match(/^\/findings\/(\d+)$/);
  if (sectionMatch) {
    return { base: hash, nav: '/findings', section: Number(sectionMatch[1]) };
  }
  if (routes[hash]) return { base: hash, nav: hash, section: null };
  return { base: '/', nav: '/', section: null };
}

function render(preserveFocus = false) {
  const route = parseHash();
  const view = routes[route.nav];
  const section = state.sections.find((s) => s.order_no === route.section);

  app.innerHTML = route.section
    ? renderSection(route.section)
    : view.render();

  const label = route.section && section ? `${section.order_no}. ${section.title}` : view.title;
  document.title = `${label} · ${projectTitle() || 'LDCW6113 Assignment 1'}`;

  const brandTitle = document.querySelector('.brand-title');
  if (brandTitle) brandTitle.textContent = projectTitle() || 'LDCW6113 Assignment 1';

  document.querySelectorAll('#nav-list a').forEach((a) => {
    if (a.dataset.route === route.nav) a.setAttribute('aria-current', 'page');
    else a.removeAttribute('aria-current');
  });

  if (preserveFocus) {
    const heading = app.querySelector('h1');
    if (heading) {
      heading.setAttribute('tabindex', '-1');
      heading.focus({ preventScroll: true });
    }
  }
}

window.addEventListener('hashchange', () => {
  render(true);
  window.scrollTo(0, 0);
});

async function getJson(url) {
  const res = await fetch(url, { headers: { accept: 'application/json' } });
  if (!res.ok) throw new Error(`${url} returned ${res.status}`);
  return res.json();
}

async function init() {
  try {
    if (window.__DATA__) {
      // Standalone preview.html: data is embedded in the page, no server needed.
      state.sections = window.__DATA__.sections || [];
      state.members = window.__DATA__.members || [];
      state.sources = window.__DATA__.sources || [];
      statusEl.hidden = true;
      render(false);
      return;
    }

    const [sectionsRes, membersRes, sourcesRes] = await Promise.all([
      getJson('/api/sections'),
      getJson('/api/members'),
      getJson('/api/sources'),
    ]);
    state.sections = sectionsRes.sections || [];
    state.members = membersRes.members || [];
    state.sources = sourcesRes.sources || [];
    statusEl.hidden = true;
    render(false);
  } catch (err) {
    statusEl.textContent =
      'Sorry, the project content could not be loaded from the database right now. Please try again later.';
    statusEl.classList.add('error');
    console.error(err);
  }
}

init();
