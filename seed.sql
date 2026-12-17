-- LDCW6113 Assignment 1 - seed data
-- Content comes ONLY from the group's Microsoft Whiteboard.
-- Anything not yet supplied by the group is marked [TO FILL] on purpose.
-- Do not invent findings, statistics, sources, member details or contributions.

DELETE FROM sources;
DELETE FROM members;
DELETE FROM sections;

-- ============================================================
-- A. Project findings - the 8 Whiteboard components
-- ============================================================
INSERT INTO sections (order_no, title, body) VALUES
(1, 'Issue Selection',
'[TO FILL: List the possible issues the group considered, from the Whiteboard.]

[TO FILL: Summarise the discussion - how the group compared the options and what feedback was given.]

[TO FILL: State the ONE issue the group agreed on, and why the group chose it.]

[TO FILL: Confirm the issue sits under Theme 4: Empowering People (Learning, Health and Digital Inclusion).]'),

(2, 'Problem Identification',
'[TO FILL: Explain the problem the group identified.]

[TO FILL: Explain why the problem matters.]

[TO FILL: Identify who is affected - individuals, communities or groups.]'),

(3, 'Digital Inclusion and Exclusion',
'[TO FILL: Identify who may be left out of digital access in relation to this issue.]

[TO FILL: List the barriers they face - for example cost, devices, connectivity, skills, language or accessibility.]

[TO FILL: Explain how the proposed solution will include them rather than exclude them.]'),

(4, 'Information and Findings',
'[TO FILL: Record the key information the group found from its research.]

[TO FILL: Add the supporting facts and the sources for them. Every source must also be listed on the Sources page.]'),

(5, 'Target Audience',
'[TO FILL: Describe the intended users of the solution.]

[TO FILL: Explain their needs, challenges and current habits.]'),

(6, 'Technology and Solution',
'[TO FILL: List the technology-based solutions the group considered.]

[TO FILL: Describe the solution the group selected and why it was chosen over the alternatives.]

[TO FILL: Describe the key features of the solution.]

[TO FILL: Explain the benefits for the target audience.]'),

(7, 'Digital Presence Planning',
'[TO FILL: Explain the purpose of the website and how it will communicate the solution to the target audience.]

[TO FILL: Describe the platform, content plan, tone, visual style and accessibility decisions.]'),

(8, 'Final Direction',
'[TO FILL: Plan title.]

[TO FILL: The problem, in one or two sentences.]

[TO FILL: The target audience.]

[TO FILL: The proposed solution.]');

-- ============================================================
-- B. Team members (minimum 5, maximum 6) - one row per member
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
-- ============================================================
INSERT INTO sources (section_id, title, author, url, accessed_date) VALUES
(4, '[TO FILL: Source title]', '[TO FILL: Author or organisation]', '[TO FILL: https://...]', '[TO FILL: Day Month Year]');
