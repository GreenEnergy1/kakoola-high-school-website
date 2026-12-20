-- Kakoola High School: Unsplash stock-photo gallery seed
-- Adds 52 illustrative images. These are temporary stock photos,
-- not verified photographs of Kakoola High School or its students.
-- Run against the local SQLite database from the repository root:
--   sqlite3 kakoola.db ".read database/seeds/gallery_unsplash_seed.sql"
-- Re-running this file is safe: existing URLs are skipped.

BEGIN TRANSACTION;

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Students studying together', 'https://images.unsplash.com/photo-1427504494785-3a9ca7044f45?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1427504494785-3a9ca7044f45?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'University campus walkway', 'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom learning', 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Books and study materials', 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Students in a lecture', 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School library', 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Students working on a project', 'https://images.unsplash.com/photo-1529390079861-591de354faf5?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1529390079861-591de354faf5?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Science learning', 'https://images.unsplash.com/photo-1532094349884-543bc11b234d?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1532094349884-543bc11b234d?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School supplies', 'https://images.unsplash.com/photo-1453738773917-9c3eff1db985?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1453738773917-9c3eff1db985?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Reading and research', 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education and technology', 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Students collaborating', 'https://images.unsplash.com/photo-1521737711867-e3b97375f902?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1521737711867-e3b97375f902?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus buildings', 'https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student writing notes', 'https://images.unsplash.com/photo-1455390582262-044c530e4a4b?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1455390582262-044c530e4a4b?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School books', 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative classroom', 'https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Students in discussion', 'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus garden', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School auditorium', 'https://images.unsplash.com/photo-1517486808906-6ca8b3f04846?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1517486808906-6ca8b3f04846?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Teamwork', 'https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Teacher helping student', 'https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom desks', 'https://images.unsplash.com/photo-1580582932707-520aed937b7b?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1580582932707-520aed937b7b?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Students with laptops', 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School corridor', 'https://images.unsplash.com/photo-1564981797816-1043664bf78d?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1564981797816-1043664bf78d?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Library shelves', 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning outdoors', 'https://images.unsplash.com/photo-1472396961693-142e6e269027?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1472396961693-142e6e269027?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School campus', 'https://images.unsplash.com/photo-1498243691581-b145c3f54a5a?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1498243691581-b145c3f54a5a?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study group', 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student taking notes', 'https://images.unsplash.com/photo-1513258496099-48168024dca0?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1513258496099-48168024dca0?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Art and creativity', 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School sports', 'https://images.unsplash.com/photo-1521412644187-c49fa049e84d?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1521412644187-c49fa049e84d?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Basketball court', 'https://images.unsplash.com/photo-1546519638-68e109498ffc?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1546519638-68e109498ffc?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Football training', 'https://images.unsplash.com/photo-1574629810360-7efbbe195018?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1574629810360-7efbbe195018?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus library', 'https://images.unsplash.com/photo-1568667256549-094345857637?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1568667256549-094345857637?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning materials', 'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student using computer', 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Green campus', 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom discussion', 'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study desk', 'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Outdoor education', 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School event audience', 'https://images.unsplash.com/photo-1511632765486-a01980e01a18?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1511632765486-a01980e01a18?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Books in a library', 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus trees', 'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student portrait outdoors', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus study space', 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education celebration', 'https://images.unsplash.com/photo-1523580846011-d3a5bc25702b?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1523580846011-d3a5bc25702b?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School desk and notebook', 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'University lecture', 'https://images.unsplash.com/photo-1560785496-3c9d27877182?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1560785496-3c9d27877182?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School science class', 'https://images.unsplash.com/photo-1581093458791-9d42e3c5f6f2?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1581093458791-9d42e3c5f6f2?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education workshop', 'https://images.unsplash.com/photo-1517048676732-d65bc937f952?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1517048676732-d65bc937f952?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom teacher', 'https://images.unsplash.com/photo-1584697964358-3e14ca57658b?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1584697964358-3e14ca57658b?auto=format&fit=crop&w=1400&q=82');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Computer lab', 'https://images.unsplash.com/photo-1581092921461-eab62e97a780?auto=format&fit=crop&w=1400&q=82', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://images.unsplash.com/photo-1581092921461-eab62e97a780?auto=format&fit=crop&w=1400&q=82');

COMMIT;
