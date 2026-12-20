-- Populate gallery URL arrays for the sample blog posts.
-- These are illustrative editorial photos, not verified photographs of Kakoola.
-- Idempotent: re-running this file sets the same slider image arrays.

BEGIN;

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1427504494785-3a9ca7044f45?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1503676260728-1c00da094a0b?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'building-strong-learning-habits';

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1529390079861-591de354faf5?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1529156069898-49953e39b3ac?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1528605248644-14dd04022da1?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'education-beyond-the-classroom';

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1512820234-0f4e0a7f5a6f?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'why-reading-still-matters';

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1532094349884-543bc11b234d?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1531482615713-2afd69097998?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'learning-through-science-and-discovery';

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1528605248644-14dd04022da1?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1529156069898-49953e39b3ac?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'the-value-of-teamwork-in-school';

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1434030216411-0b793f4b4173?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1455390582262-044c530e4a4b?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1513258496099-48168024dca0?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'preparing-for-examinations-with-confidence';

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'a-school-community-rooted-in-purpose';

UPDATE blog_table
SET slider_images_urls = '["https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1400&q=82","https://images.unsplash.com/photo-1529390079861-591de354faf5?auto=format&fit=crop&w=1400&q=82"]'
WHERE slug = 'creating-a-positive-school-environment';

COMMIT;
