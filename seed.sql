-- LDCW6113 Assignment 1 - seed data
-- Content taken from the group's details file (Microsoft Whiteboard content).
-- Member details (names, student IDs, photos, tasks, contributions) are not in
-- that file yet, so they stay as [TO FILL] until the group supplies them.

DELETE FROM sources;
DELETE FROM members;
DELETE FROM sections;

-- ============================================================
-- A. Project findings - the 8 Whiteboard components
-- ============================================================
INSERT INTO sections (order_no, title, body) VALUES
(1, 'Issue Selection',
'Possible issues the group considered:
1. Student mental health and burnout support.
2. Digital literacy gap among older adults and non-tech-savvy communities.
3. Accessible study tools for visually impaired students.

Decision: The group selected idea #2, the digital literacy gap. Essential services in Malaysia (banking, healthcare, government aid) have moved online, leaving less tech-savvy groups vulnerable and excluded. The rapid wave of new technologies in Malaysia makes digital literacy essential for everyone.'),

(2, 'Problem Identification',
'The core problem: The rapid digitalisation of everyday services such as e-wallets, online banking, MySejahtera and government portals (e.g. MyDigital ID, STR) assumes that everyone knows how to navigate a smartphone and spot cyber threats.

Why it matters: Without basic digital literacy, people lose independence, struggle to access healthcare or financial aid, and become prime targets for online scams (love scams, phishing links, fake APK files, Macau scams).

Who is affected: Senior citizens (55+), rural and suburban residents, and low-income households with limited exposure to digital tools.'),

(3, 'Digital Inclusion and Exclusion',
'Digitally included: Urban youth, university students and working professionals with high-speed internet, modern smartphones and a natural familiarity with apps.

Digitally excluded: Elderly parents and grandparents, B40 families sharing older devices, and non-English speakers.

Key barriers:
- Usability barrier: Cluttered interfaces, tiny fonts and confusing English-heavy tech jargon.
- Fear and trust barrier: Anxiety about "pressing the wrong button" and losing money to scams.
- Access barrier: Limited mobile data quotas and older phones that cannot run heavy apps.'),

(4, 'Information and Findings',
'High internet penetration masks a deep usage and skills divide: While 98.3% of Malaysians aged 15+ used the internet and 97.1% of households had home internet access in 2025, usage among older adults (60+) lagged at 92.3% and rural households dropped to 90.7%. Having a smartphone or internet connection does not guarantee the skills or confidence to use it safely. A Malaysian study of older adults in the Klang Valley found their mean eHealth literacy score (27.29) still falls below the adequacy threshold (≥32), with adults aged 70+ facing significantly higher odds of low digital competence.

Financial scam losses disproportionately hit senior citizens: According to the Royal Malaysia Police (PDRM) Commercial Crime Investigation Department (CCID), out of RM2.7 billion lost to online scams between 2021 and 2023, senior citizens accounted for just 6.4% of victims but suffered RM500 million (20%) of the total losses. By May 2024 alone, seniors made up 8.3% of victims yet lost RM130.4 million — 27.7% of total national scam losses.

Psychological and instructional barriers limit existing tutorials: A 2025 Malaysian case study published in PLoS One found that despite government initiatives like MyDigital, older adults continue to struggle with low self-efficacy, technophobia, cognitive and physical limitations, and inflexible learning structures — highlighting that generic, fast-paced tutorials fail to accommodate how older adults actually learn.'),

(5, 'Target Audience',
'Primary audience: Older adults (ages 50-75) and digital beginners who own a basic smartphone and want to perform daily tasks safely and independently.

Secondary audience: University students and family members (ages 18-30) looking for simple, shareable guides to teach their parents or grandparents.

User needs: High-contrast visuals, large readable fonts, plain language (English/BM), zero downloads and clear "Red Flag" scam warnings.'),

(6, 'Technology and Solution',
'Brainstormed solutions:
- Option A — Native mobile app (rejected: requires app store downloads, storage space and account sign-ups that are too hard for beginners).
- Option B — PDF e-book (rejected: hard to zoom and read on small phone screens, and cannot be updated easily).
- Option C — Lightweight, mobile-first web hub, "DigiBridge MY" (selected: opens instantly from a single WhatsApp link in any browser, zero installation, works on slow data).

Key features:
1. Step-by-step visual guides: Big-button walkthroughs for essentials such as spotting fake bank links, using QR payments safely and booking clinic appointments.
2. Scam alert checklist: A simple 3-step "Stop, Check, Verify" interactive guide.
3. Accessibility first: Extra-large typography, a high-contrast colour palette and simple icons.
4. One-tap WhatsApp share: Built so youth can easily send specific guides directly to family chats.'),

(7, 'Digital Presence Planning',
'Platform choice: A published web platform (Wix / Google Sites / Carrd) accessible from mobile and desktop browsers.

Communication strategy:
- A clean, single-column layout so users never get lost in complicated menus.
- A calm, trustworthy colour scheme that avoids aggressive flashing banners.
- A clear visual hierarchy: Large headings, short sentences and numbered action steps.'),

(8, 'Final Direction',
'Project Title: DigiBridge MY — Safe & Simple Digital Literacy for Everyone

Theme: Theme 4 — Empowering People (Learning, Health and Digital Inclusion)

Problem: Older adults and digital beginners face usability barriers and high scam risk as daily Malaysian services move online.

Target audience: Older adults (50+) and family caregivers / youth supporting them.

Proposed solution: A lightweight, accessible, no-download web portal that offers large-text visual guides and a scam prevention checklist.');

-- ============================================================
-- B. Team members (minimum 5, maximum 6) - one row per member
--    Member details are not in the details file yet.
-- ============================================================
INSERT INTO members (full_name, student_id, photo_url, assigned_tasks, contribution) VALUES
('[TO FILL: Full name]', '[TO FILL: Student ID]', '/images/placeholder.svg', '[TO FILL: Assigned tasks]', '[TO FILL: Individual contribution write-up]'),
('[TO FILL: Full name]', '[TO FILL: Student ID]', '/images/placeholder.svg', '[TO FILL: Assigned tasks]', '[TO FILL: Individual contribution write-up]'),
('[TO FILL: Full name]', '[TO FILL: Student ID]', '/images/placeholder.svg', '[TO FILL: Assigned tasks]', '[TO FILL: Individual contribution write-up]'),
('[TO FILL: Full name]', '[TO FILL: Student ID]', '/images/placeholder.svg', '[TO FILL: Assigned tasks]', '[TO FILL: Individual contribution write-up]'),
('[TO FILL: Full name]', '[TO FILL: Student ID]', '/images/placeholder.svg', '[TO FILL: Assigned tasks]', '[TO FILL: Individual contribution write-up]'),
('[TO FILL: Full name]', '[TO FILL: Student ID]', '/images/placeholder.svg', '[TO FILL: Assigned tasks]', '[TO FILL: Individual contribution write-up]');

-- ============================================================
-- C. Sources - section_id refers to sections(id) = order_no
--    All sources support the Information and Findings section (4).
-- ============================================================
INSERT INTO sources (section_id, title, author, url, accessed_date) VALUES
(4, 'ICT Use and Access by Individuals and Households Survey Report, 2025', 'Department of Statistics Malaysia (DOSM)', 'https://www.dosm.gov.my/portal-main/release-content/ict-use-and-access-by-individuals-and-households-survey-report-2025', '17 December 2026'),
(4, 'Digital 2026: Malaysia', 'DataReportal', 'https://datareportal.com/reports/digital-2026-malaysia', '17 December 2026'),
(4, 'Seniors A Prime Target For Scams', 'Polis Diraja Malaysia (PDRM / RMP)', 'https://www.rmp.gov.my/content/besmartstayalert-letsfightscammertogether-keratan-akhbar-pilihan-seniors-a-prime-target-for-scams', '17 December 2026'),
(4, 'Intergenerational instructional strategies and elderly preferences for digital applications: A Malaysian case study', 'PLoS One (via PubMed)', 'https://pubmed.ncbi.nlm.nih.gov/40811349/', '17 December 2026'),
(4, 'Factors Associated with e-Health Literacy Among Older Adults in Klang Valley, Malaysia', 'MDPI Healthcare', 'https://www.mdpi.com/2227-9032/14/18/3129', '17 December 2026');
