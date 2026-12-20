-- Smart Dine: assign temporary AI sample photos by menu category.
-- First upload all 10 JPG files to Supabase Storage bucket: menu-photos
-- Keep the filenames unchanged. Then run this SQL.
-- These are category sample images, not individual original dish photos.

WITH photo_map(category_name, file_name) AS (
  VALUES
    ('Eggs', 'eggs.jpg'),
    ('Milk Shake', 'milk-shake.jpg'),
    ('Pasta', 'pasta.jpg'),
    ('Pizza', 'pizza.jpg'),
    ('Raita', 'raita.jpg'),
    ('Sandwich', 'sandwich.jpg'),
    ('Soup', 'soup.jpg'),
    ('South Indian', 'south-indian.jpg'),
    ('Tandoori Non-Veg', 'tandoori-non-veg.jpg'),
    ('Tandoori Veg', 'tandoori-veg.jpg')
)
UPDATE public.menu_items AS mi
SET image_url = 'https://zcsttqsbafvvjxezeylv.supabase.co/storage/v1/object/public/menu-photos/' || pm.file_name
FROM public.menu_categories AS mc
JOIN photo_map AS pm ON pm.category_name = mc.name
WHERE mi.category_id = mc.id
  AND mi.restaurant_id = 'aa0a79cd-7a6e-4862-914f-bfaf56fd56ec'::uuid;
