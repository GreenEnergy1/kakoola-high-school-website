-- Additional editorial sample posts for local development.
-- Review and replace these drafts with school-approved copy before production.
-- Idempotent: existing slugs are left untouched.

BEGIN;

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'building-strong-learning-habits',
'Building Strong Learning Habits That Last',
'Small, consistent routines can help learners become more confident, organised and independent.',
'Strong learning habits are built through consistency. Setting aside a regular time to revise, keeping notes organised and asking questions when a topic is unclear can make schoolwork feel more manageable.

A useful study routine does not need to be complicated. Learners can break large assignments into smaller tasks, take short breaks and review what they have learned before moving on to something new.

Families and teachers can support these habits by encouraging curiosity, patience and steady effort rather than focusing only on marks.',
'2026-12-20',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1455390582262-044c530e4a4b?auto=format&fit=crop&w=1400&q=82',
'[]',
'Academics'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='building-strong-learning-habits');

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'education-beyond-the-classroom',
'Education Beyond the Classroom',
'Learning also happens through teamwork, responsibility, creativity and everyday experiences.',
'A classroom provides an important foundation, but education reaches into every part of life. Group projects, creative activities, sport and service give learners opportunities to practise skills that are difficult to develop from textbooks alone.

Working with others teaches communication and respect. Taking responsibility for a task builds confidence. Creative activities encourage learners to explore ideas and solve problems in different ways.

A balanced school experience makes room for academic growth and the personal qualities that help young people contribute positively to their communities.',
'2026-12-17',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?auto=format&fit=crop&w=1400&q=82',
'[]',
'Student life'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='education-beyond-the-classroom');

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'why-reading-still-matters',
'Why Reading Still Matters',
'Reading strengthens language, expands imagination and gives learners tools for independent discovery.',
'Reading is more than a school exercise. It introduces learners to new ideas, helps them understand different perspectives and gives them the language to express their own thoughts clearly.

A reading habit can begin with a few pages each day. Stories, biographies, science writing and newspapers all offer different ways to practise comprehension and build curiosity.

The most important step is to keep reading enjoyable and consistent. A learner who discovers a subject they love has found a reason to keep exploring long after a lesson ends.',
'2026-12-14',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=1400&q=82',
'[]',
'Learning'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='why-reading-still-matters');

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'learning-through-science-and-discovery',
'Learning Through Science and Discovery',
'Observation, careful questions and practical investigation make science meaningful.',
'Science begins with curiosity: noticing something, asking why it happens and looking for evidence. Learners develop scientific thinking when they are encouraged to observe carefully, make predictions and explain what they discover.

Practical activities can connect abstract ideas to familiar experiences. They also remind learners that mistakes are part of investigation and that conclusions should follow evidence.

The habit of asking thoughtful questions is useful far beyond science lessons. It helps young people approach challenges with patience and an open mind.',
'2026-12-11',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1400&q=82',
'[]',
'Academics'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='learning-through-science-and-discovery');

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'the-value-of-teamwork-in-school',
'The Value of Teamwork in School',
'Learning to listen, share responsibility and work towards a common goal is part of growing.',
'Teamwork gives learners a chance to understand strengths beyond their own. A successful group listens to different views, agrees on responsibilities and makes space for every member to contribute.

These experiences can strengthen communication, leadership and problem-solving. They also teach an important lesson: progress is often better when people support one another.

Whether in class projects, clubs or sport, cooperation helps learners practise the respect and accountability that matter in everyday life.',
'2026-12-08',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1400&q=82',
'[]',
'Co-curricular'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='the-value-of-teamwork-in-school');

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'preparing-for-examinations-with-confidence',
'Preparing for Examinations With Confidence',
'A calm, structured revision plan is more useful than last-minute cramming.',
'Good examination preparation starts before the examination timetable arrives. Learners can make a simple revision plan, identify topics that need more attention and practise answering questions under timed conditions.

Sleep, meals and short breaks matter too. Working for long periods without rest can make concentration harder, while a balanced routine supports memory and clear thinking.

When a difficult topic appears, asking a teacher or classmate for clarification is a strength. Preparation is about understanding, not simply memorising pages of notes.',
'2026-12-05',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1513258496099-48168024dca0?auto=format&fit=crop&w=1400&q=82',
'[]',
'Academics'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='preparing-for-examinations-with-confidence');

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'a-school-community-rooted-in-purpose',
'A School Community Rooted in Purpose',
'Kakoola High School began in 2003 with a commitment to education for its community.',
'Kakoola High School was founded in 2003 by Owek. Hon. Dr J. C. Muyingo. What began as an effort to provide secondary education to children from Kakoola village and beyond has continued to serve a wider educational purpose.

In 2018, the school became government-aided under Catholic management. That history is part of the school community and its continuing commitment to learning, service and the development of young people.

As the school looks ahead, its story is shaped by the learners, families, educators and community members who contribute to its life.',
'2026-12-02',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1400&q=82',
'[]',
'Our story'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='a-school-community-rooted-in-purpose');

INSERT INTO blog_table
(slug, blog_title, blog_description, blog_content, posted_on, posted_by, main_image_url, slider_images_urls, blog_tag)
SELECT
'creating-a-positive-school-environment',
'Creating a Positive School Environment',
'A supportive learning environment is built through respect, care and shared responsibility.',
'Every learner should have the opportunity to feel welcome, heard and ready to participate. A positive school environment grows when people treat one another with respect and take responsibility for their actions.

Simple choices make a difference: listening without interrupting, caring for shared spaces, including others and seeking help when a problem arises. These habits support a community where learners can focus on their growth.

Families, staff and learners all have a role in creating a safe and encouraging place to learn.',
'2026-11-29',
COALESCE((SELECT posted_by FROM blog_table WHERE posted_by IS NOT NULL LIMIT 1),(SELECT CAST(staff_id AS TEXT) FROM staff_table WHERE staff_id IS NOT NULL LIMIT 1),'seed-script'),
'https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=1400&q=82',
'[]',
'Community'
WHERE NOT EXISTS (SELECT 1 FROM blog_table WHERE slug='creating-a-positive-school-environment');

COMMIT;
