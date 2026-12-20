-- SMART DINE: Admin Menu Management + Food Photo Storage
-- Run ONCE in Supabase SQL Editor before the final Netlify deployment.
-- Does not delete menu items, orders, payments, customers, or passwords.

ALTER TABLE public.menu_items
  ADD COLUMN IF NOT EXISTS image_url text;

-- Allow restaurant admins to manage menu records. Public/customer reads remain limited
-- to available items by the existing SELECT policy.
DROP POLICY IF EXISTS "admin manage restaurant menu items" ON public.menu_items;
CREATE POLICY "admin manage restaurant menu items" ON public.menu_items
FOR ALL TO authenticated
USING (public.is_restaurant_admin(restaurant_id))
WITH CHECK (public.is_restaurant_admin(restaurant_id));

-- Public bucket stores only food/menu photos; admin-only writes are enforced below.
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('menu-photos', 'menu-photos', true, 5242880, ARRAY['image/jpeg','image/png','image/webp','image/avif'])
ON CONFLICT (id) DO UPDATE SET public = true, file_size_limit = 5242880,
  allowed_mime_types = ARRAY['image/jpeg','image/png','image/webp','image/avif'];

DROP POLICY IF EXISTS "public read menu photos" ON storage.objects;
CREATE POLICY "public read menu photos" ON storage.objects
FOR SELECT TO anon, authenticated USING (bucket_id = 'menu-photos');

DROP POLICY IF EXISTS "restaurant admin upload menu photos" ON storage.objects;
CREATE POLICY "restaurant admin upload menu photos" ON storage.objects
FOR INSERT TO authenticated WITH CHECK (
  bucket_id = 'menu-photos' AND EXISTS (
    SELECT 1 FROM public.staff_profiles sp
    WHERE sp.user_id = auth.uid() AND sp.role = 'admin' AND sp.is_active = true
  )
);

DROP POLICY IF EXISTS "restaurant admin update menu photos" ON storage.objects;
CREATE POLICY "restaurant admin update menu photos" ON storage.objects
FOR UPDATE TO authenticated USING (
  bucket_id = 'menu-photos' AND EXISTS (
    SELECT 1 FROM public.staff_profiles sp
    WHERE sp.user_id = auth.uid() AND sp.role = 'admin' AND sp.is_active = true
  )
) WITH CHECK (
  bucket_id = 'menu-photos' AND EXISTS (
    SELECT 1 FROM public.staff_profiles sp
    WHERE sp.user_id = auth.uid() AND sp.role = 'admin' AND sp.is_active = true
  )
);

DROP POLICY IF EXISTS "restaurant admin delete menu photos" ON storage.objects;
CREATE POLICY "restaurant admin delete menu photos" ON storage.objects
FOR DELETE TO authenticated USING (
  bucket_id = 'menu-photos' AND EXISTS (
    SELECT 1 FROM public.staff_profiles sp
    WHERE sp.user_id = auth.uid() AND sp.role = 'admin' AND sp.is_active = true
  )
);
