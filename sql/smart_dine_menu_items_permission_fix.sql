-- Smart Dine: fix menu_items table privileges
-- Run once in Supabase Dashboard > SQL Editor.
-- RLS policies remain enabled and continue to control which rows users can access.

GRANT USAGE ON SCHEMA public TO anon, authenticated;

-- Customers (including logged-out menu visitors) can read only rows allowed
-- by the existing RLS policy: is_available = true.
GRANT SELECT ON TABLE public.menu_items TO anon, authenticated;

-- Logged-in admins can perform menu management actions; existing RLS policies
-- must still authorize the admin for the restaurant row.
GRANT INSERT, UPDATE, DELETE ON TABLE public.menu_items TO authenticated;
