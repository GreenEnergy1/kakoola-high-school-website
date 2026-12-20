-- Adds 100 additional illustrative gallery images (not verified Kakoola photographs).
-- Uses deterministic Picsum seed URLs for stable image URLs.
-- Run from the repository root with:
--   sqlite3 kakoola.db ".read database/seeds/gallery_additional_seed.sql"
-- Safe to re-run: existing image URLs are skipped.

BEGIN TRANSACTION;

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 101', 'https://picsum.photos/seed/kakoola-gallery-101/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-101/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 102', 'https://picsum.photos/seed/kakoola-gallery-102/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-102/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 103', 'https://picsum.photos/seed/kakoola-gallery-103/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-103/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 104', 'https://picsum.photos/seed/kakoola-gallery-104/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-104/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 105', 'https://picsum.photos/seed/kakoola-gallery-105/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-105/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 106', 'https://picsum.photos/seed/kakoola-gallery-106/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-106/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 107', 'https://picsum.photos/seed/kakoola-gallery-107/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-107/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 108', 'https://picsum.photos/seed/kakoola-gallery-108/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-108/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 109', 'https://picsum.photos/seed/kakoola-gallery-109/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-109/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 110', 'https://picsum.photos/seed/kakoola-gallery-110/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-110/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 111', 'https://picsum.photos/seed/kakoola-gallery-111/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-111/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 112', 'https://picsum.photos/seed/kakoola-gallery-112/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-112/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 113', 'https://picsum.photos/seed/kakoola-gallery-113/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-113/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 114', 'https://picsum.photos/seed/kakoola-gallery-114/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-114/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 115', 'https://picsum.photos/seed/kakoola-gallery-115/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-115/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 116', 'https://picsum.photos/seed/kakoola-gallery-116/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-116/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 117', 'https://picsum.photos/seed/kakoola-gallery-117/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-117/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 118', 'https://picsum.photos/seed/kakoola-gallery-118/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-118/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 119', 'https://picsum.photos/seed/kakoola-gallery-119/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-119/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 120', 'https://picsum.photos/seed/kakoola-gallery-120/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-120/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 121', 'https://picsum.photos/seed/kakoola-gallery-121/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-121/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 122', 'https://picsum.photos/seed/kakoola-gallery-122/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-122/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 123', 'https://picsum.photos/seed/kakoola-gallery-123/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-123/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 124', 'https://picsum.photos/seed/kakoola-gallery-124/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-124/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 125', 'https://picsum.photos/seed/kakoola-gallery-125/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-125/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 126', 'https://picsum.photos/seed/kakoola-gallery-126/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-126/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 127', 'https://picsum.photos/seed/kakoola-gallery-127/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-127/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 128', 'https://picsum.photos/seed/kakoola-gallery-128/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-128/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 129', 'https://picsum.photos/seed/kakoola-gallery-129/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-129/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 130', 'https://picsum.photos/seed/kakoola-gallery-130/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-130/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 131', 'https://picsum.photos/seed/kakoola-gallery-131/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-131/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 132', 'https://picsum.photos/seed/kakoola-gallery-132/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-132/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 133', 'https://picsum.photos/seed/kakoola-gallery-133/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-133/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 134', 'https://picsum.photos/seed/kakoola-gallery-134/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-134/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 135', 'https://picsum.photos/seed/kakoola-gallery-135/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-135/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 136', 'https://picsum.photos/seed/kakoola-gallery-136/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-136/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 137', 'https://picsum.photos/seed/kakoola-gallery-137/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-137/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 138', 'https://picsum.photos/seed/kakoola-gallery-138/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-138/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 139', 'https://picsum.photos/seed/kakoola-gallery-139/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-139/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 140', 'https://picsum.photos/seed/kakoola-gallery-140/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-140/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 141', 'https://picsum.photos/seed/kakoola-gallery-141/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-141/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 142', 'https://picsum.photos/seed/kakoola-gallery-142/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-142/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 143', 'https://picsum.photos/seed/kakoola-gallery-143/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-143/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 144', 'https://picsum.photos/seed/kakoola-gallery-144/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-144/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 145', 'https://picsum.photos/seed/kakoola-gallery-145/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-145/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 146', 'https://picsum.photos/seed/kakoola-gallery-146/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-146/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 147', 'https://picsum.photos/seed/kakoola-gallery-147/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-147/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 148', 'https://picsum.photos/seed/kakoola-gallery-148/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-148/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 149', 'https://picsum.photos/seed/kakoola-gallery-149/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-149/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 150', 'https://picsum.photos/seed/kakoola-gallery-150/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-150/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 151', 'https://picsum.photos/seed/kakoola-gallery-151/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-151/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 152', 'https://picsum.photos/seed/kakoola-gallery-152/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-152/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 153', 'https://picsum.photos/seed/kakoola-gallery-153/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-153/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 154', 'https://picsum.photos/seed/kakoola-gallery-154/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-154/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 155', 'https://picsum.photos/seed/kakoola-gallery-155/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-155/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 156', 'https://picsum.photos/seed/kakoola-gallery-156/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-156/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 157', 'https://picsum.photos/seed/kakoola-gallery-157/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-157/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 158', 'https://picsum.photos/seed/kakoola-gallery-158/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-158/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 159', 'https://picsum.photos/seed/kakoola-gallery-159/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-159/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 160', 'https://picsum.photos/seed/kakoola-gallery-160/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-160/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 161', 'https://picsum.photos/seed/kakoola-gallery-161/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-161/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 162', 'https://picsum.photos/seed/kakoola-gallery-162/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-162/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 163', 'https://picsum.photos/seed/kakoola-gallery-163/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-163/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 164', 'https://picsum.photos/seed/kakoola-gallery-164/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-164/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 165', 'https://picsum.photos/seed/kakoola-gallery-165/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-165/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 166', 'https://picsum.photos/seed/kakoola-gallery-166/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-166/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 167', 'https://picsum.photos/seed/kakoola-gallery-167/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-167/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 168', 'https://picsum.photos/seed/kakoola-gallery-168/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-168/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 169', 'https://picsum.photos/seed/kakoola-gallery-169/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-169/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 170', 'https://picsum.photos/seed/kakoola-gallery-170/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-170/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 171', 'https://picsum.photos/seed/kakoola-gallery-171/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-171/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 172', 'https://picsum.photos/seed/kakoola-gallery-172/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-172/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 173', 'https://picsum.photos/seed/kakoola-gallery-173/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-173/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 174', 'https://picsum.photos/seed/kakoola-gallery-174/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-174/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 175', 'https://picsum.photos/seed/kakoola-gallery-175/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-175/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 176', 'https://picsum.photos/seed/kakoola-gallery-176/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-176/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 177', 'https://picsum.photos/seed/kakoola-gallery-177/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-177/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 178', 'https://picsum.photos/seed/kakoola-gallery-178/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-178/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 179', 'https://picsum.photos/seed/kakoola-gallery-179/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-179/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 180', 'https://picsum.photos/seed/kakoola-gallery-180/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-180/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 181', 'https://picsum.photos/seed/kakoola-gallery-181/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-181/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 182', 'https://picsum.photos/seed/kakoola-gallery-182/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-182/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 183', 'https://picsum.photos/seed/kakoola-gallery-183/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-183/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 184', 'https://picsum.photos/seed/kakoola-gallery-184/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-184/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 185', 'https://picsum.photos/seed/kakoola-gallery-185/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-185/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 186', 'https://picsum.photos/seed/kakoola-gallery-186/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-186/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 187', 'https://picsum.photos/seed/kakoola-gallery-187/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-187/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 188', 'https://picsum.photos/seed/kakoola-gallery-188/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-188/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 189', 'https://picsum.photos/seed/kakoola-gallery-189/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-189/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 190', 'https://picsum.photos/seed/kakoola-gallery-190/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-190/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School life — gallery photo 191', 'https://picsum.photos/seed/kakoola-gallery-191/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-191/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Learning and discovery — gallery photo 192', 'https://picsum.photos/seed/kakoola-gallery-192/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-192/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Campus moments — gallery photo 193', 'https://picsum.photos/seed/kakoola-gallery-193/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-193/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Classroom activities — gallery photo 194', 'https://picsum.photos/seed/kakoola-gallery-194/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-194/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Student community — gallery photo 195', 'https://picsum.photos/seed/kakoola-gallery-195/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-195/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Creative learning — gallery photo 196', 'https://picsum.photos/seed/kakoola-gallery-196/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-196/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'School environment — gallery photo 197', 'https://picsum.photos/seed/kakoola-gallery-197/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-197/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Study and collaboration — gallery photo 198', 'https://picsum.photos/seed/kakoola-gallery-198/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-198/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Sports and recreation — gallery photo 199', 'https://picsum.photos/seed/kakoola-gallery-199/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-199/1400/900');

INSERT INTO gallery_table (img_caption, img_url, in_slider, uploaded_by, updated_at)
SELECT 'Education in action — gallery photo 200', 'https://picsum.photos/seed/kakoola-gallery-200/1400/900', 0, COALESCE((SELECT uploaded_by FROM gallery_table WHERE uploaded_by IS NOT NULL LIMIT 1), 'seed-script'), CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM gallery_table WHERE img_url = 'https://picsum.photos/seed/kakoola-gallery-200/1400/900');

COMMIT;
