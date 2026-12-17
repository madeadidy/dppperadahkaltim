-- Security Hardening v1
-- Purpose: preserve public read access required by the current website,
-- remove broad browser-side write privileges, and harden profile bootstrap functions.
-- Apply and test against the LOCAL Supabase stack first. Do not push to production yet.

-- -----------------------------------------------------------------------------
-- 1. Remove the current broad policies on public tables.
--    We recreate only explicitly intended public-read and contact-insert policies.
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Admin bisa mengelola slide" ON public.carousel_slides;
DROP POLICY IF EXISTS "Publik bisa melihat slide aktif" ON public.carousel_slides;

DROP POLICY IF EXISTS "Admin bisa mengelola pesan ketua" ON public.chairman_messages;
DROP POLICY IF EXISTS "Publik bisa melihat pesan ketua aktif" ON public.chairman_messages;

DROP POLICY IF EXISTS "Admin CRUD contact_messages" ON public.contact_messages;
DROP POLICY IF EXISTS "Publik bisa mengirim pesan kontak" ON public.contact_messages;

DROP POLICY IF EXISTS "Admin CRUD gallery_albums" ON public.gallery_albums;
DROP POLICY IF EXISTS "Publik bisa melihat album terpublikasi" ON public.gallery_albums;

DROP POLICY IF EXISTS "Admin CRUD gallery_items" ON public.gallery_items;
DROP POLICY IF EXISTS "Publik bisa melihat item galeri" ON public.gallery_items;

DROP POLICY IF EXISTS "Admin bisa mengelola menu" ON public.navigation_menus;
DROP POLICY IF EXISTS "Publik bisa melihat menu aktif" ON public.navigation_menus;

DROP POLICY IF EXISTS "Admin bisa kelola berita" ON public.news;
DROP POLICY IF EXISTS "Publik bisa melihat berita published" ON public.news;

DROP POLICY IF EXISTS "Admin bisa kelola kategori" ON public.news_categories;
DROP POLICY IF EXISTS "Publik bisa melihat kategori" ON public.news_categories;

DROP POLICY IF EXISTS "Admin bisa kelola relasi tag" ON public.news_tag_relations;
DROP POLICY IF EXISTS "Publik bisa melihat relasi tag berita" ON public.news_tag_relations;

DROP POLICY IF EXISTS "Admin bisa kelola tag" ON public.news_tags;
DROP POLICY IF EXISTS "Publik bisa melihat tag" ON public.news_tags;

DROP POLICY IF EXISTS "Admin bisa kelola departemen" ON public.organization_departments;
DROP POLICY IF EXISTS "Publik bisa melihat departemen aktif" ON public.organization_departments;

DROP POLICY IF EXISTS "Admin bisa kelola anggota" ON public.organization_members;
DROP POLICY IF EXISTS "Publik bisa melihat struktur anggota aktif" ON public.organization_members;

DROP POLICY IF EXISTS "Admin bisa kelola periode" ON public.organization_periods;
DROP POLICY IF EXISTS "Publik bisa melihat periode aktif" ON public.organization_periods;

DROP POLICY IF EXISTS "Admin CRUD page_sections" ON public.page_sections;
DROP POLICY IF EXISTS "Publik bisa melihat seksi halaman aktif" ON public.page_sections;

DROP POLICY IF EXISTS "Admin CRUD pages" ON public.pages;
DROP POLICY IF EXISTS "Publik bisa melihat halaman terpublikasi" ON public.pages;

DROP POLICY IF EXISTS "Public profiles are viewable by everyone." ON public.profiles;
DROP POLICY IF EXISTS "Users can update own profile." ON public.profiles;

DROP POLICY IF EXISTS "Admin bisa mengelola pengaturan situs" ON public.site_settings;
DROP POLICY IF EXISTS "Publik bisa melihat pengaturan situs" ON public.site_settings;

DROP POLICY IF EXISTS "Admin CRUD social_posts" ON public.social_posts;
DROP POLICY IF EXISTS "Publik bisa melihat postingan sosial aktif" ON public.social_posts;

DROP POLICY IF EXISTS "Admin bisa mengelola statistik" ON public.statistics;
DROP POLICY IF EXISTS "Publik bisa melihat statistik aktif" ON public.statistics;

DROP POLICY IF EXISTS "Admin CRUD timeline_events" ON public.timeline_events;
DROP POLICY IF EXISTS "Publik bisa melihat timeline aktif" ON public.timeline_events;

-- -----------------------------------------------------------------------------
-- 2. Remove excessive table and sequence grants from browser roles.
--    service_role and database-owner privileges are not changed here.
-- -----------------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM anon, authenticated;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM anon, authenticated;

-- Public website: read-only access to published/active content tables.
GRANT SELECT ON TABLE
  public.carousel_slides,
  public.chairman_messages,
  public.statistics,
  public.organization_periods,
  public.organization_departments,
  public.organization_members,
  public.news_categories,
  public.news,
  public.news_tags,
  public.news_tag_relations,
  public.gallery_albums,
  public.gallery_items,
  public.pages,
  public.page_sections,
  public.timeline_events,
  public.social_posts,
  public.navigation_menus,
  public.site_settings
TO anon, authenticated;

-- A signed-in user may read only their own profile. No browser-side profile
-- INSERT/UPDATE/DELETE is enabled in this first hardening phase.
GRANT SELECT ON TABLE public.profiles TO authenticated;

-- Public contact form: allow INSERT of user-supplied fields only.
-- id, status, created_at and updated_at remain database-controlled defaults.
GRANT INSERT (name, email, phone, subject, message)
ON TABLE public.contact_messages TO anon, authenticated;

-- -----------------------------------------------------------------------------
-- 3. Explicit public-read policies.
-- -----------------------------------------------------------------------------

CREATE POLICY "public_read_active_carousel_slides"
ON public.carousel_slides
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_active_chairman_messages"
ON public.chairman_messages
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_active_statistics"
ON public.statistics
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_active_organization_periods"
ON public.organization_periods
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_active_organization_departments"
ON public.organization_departments
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_active_organization_members"
ON public.organization_members
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_news_categories"
ON public.news_categories
FOR SELECT TO anon, authenticated
USING (true);

CREATE POLICY "public_read_published_news"
ON public.news
FOR SELECT TO anon, authenticated
USING (status = 'published');

CREATE POLICY "public_read_news_tags"
ON public.news_tags
FOR SELECT TO anon, authenticated
USING (true);

CREATE POLICY "public_read_tags_for_published_news"
ON public.news_tag_relations
FOR SELECT TO anon, authenticated
USING (
  EXISTS (
    SELECT 1
    FROM public.news AS n
    WHERE n.id = news_tag_relations.news_id
      AND n.status = 'published'
  )
);

CREATE POLICY "public_read_published_gallery_albums"
ON public.gallery_albums
FOR SELECT TO anon, authenticated
USING (is_published = true);

-- This protects both the gallery listing and direct item-detail URLs.
CREATE POLICY "public_read_items_from_published_albums"
ON public.gallery_items
FOR SELECT TO anon, authenticated
USING (
  EXISTS (
    SELECT 1
    FROM public.gallery_albums AS a
    WHERE a.id = gallery_items.album_id
      AND a.is_published = true
  )
);

CREATE POLICY "public_read_published_pages"
ON public.pages
FOR SELECT TO anon, authenticated
USING (status = 'published');

CREATE POLICY "public_read_sections_of_published_pages"
ON public.page_sections
FOR SELECT TO anon, authenticated
USING (
  is_active = true
  AND EXISTS (
    SELECT 1
    FROM public.pages AS p
    WHERE p.id = page_sections.page_id
      AND p.status = 'published'
  )
);

CREATE POLICY "public_read_active_timeline_events"
ON public.timeline_events
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_active_social_posts"
ON public.social_posts
FOR SELECT TO anon, authenticated
USING (is_active = true);

CREATE POLICY "public_read_active_navigation_menus"
ON public.navigation_menus
FOR SELECT TO anon, authenticated
USING (is_active = true);

-- This table currently contains public organization contact/site metadata.
-- Revisit this policy before adding secrets or internal-only settings columns.
CREATE POLICY "public_read_site_settings"
ON public.site_settings
FOR SELECT TO anon, authenticated
USING (true);

-- A profile is visible only to its authenticated owner.
CREATE POLICY "users_read_own_profile"
ON public.profiles
FOR SELECT TO authenticated
USING (id = (SELECT auth.uid()));

-- Public contact submission is INSERT-only. The caller cannot set status or
-- timestamps because the column-level GRANT above excludes those columns.
CREATE POLICY "public_submit_contact_messages"
ON public.contact_messages
FOR INSERT TO anon, authenticated
WITH CHECK (
  status = 'unread'
  AND char_length(btrim(name)) > 0
  AND char_length(btrim(email)) > 2
  AND char_length(btrim(message)) > 0
);

-- -----------------------------------------------------------------------------
-- 4. Harden profile bootstrap: never trust user-editable metadata for a role.
--    There are currently no auth.users or profiles rows in the remote project.
--    New accounts receive a non-privileged 'member' label; authorization will
--    be implemented separately through trusted RBAC tables and policies.
-- -----------------------------------------------------------------------------

ALTER TABLE public.profiles
  ALTER COLUMN role SET DEFAULT 'member';

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
BEGIN
  INSERT INTO public.profiles (id, email, full_name, role)
  VALUES (
    NEW.id,
    NEW.email,
    NEW.raw_user_meta_data ->> 'full_name',
    'member'
  );
  RETURN NEW;
END;
$function$;

CREATE OR REPLACE FUNCTION public.set_current_timestamp_updated_at()
RETURNS trigger
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = ''
AS $function$
BEGIN
  NEW.updated_at = pg_catalog.now();
  RETURN NEW;
END;
$function$;

-- These functions are invoked by existing database triggers, not exposed as
-- browser-callable RPCs. Existing triggers remain attached.
REVOKE EXECUTE ON FUNCTION public.handle_new_user() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.set_current_timestamp_updated_at() FROM PUBLIC, anon, authenticated;

-- Prevent new objects created by the normal migration owner (postgres) from
-- automatically granting browser roles broad access. New migrations must add
-- explicit GRANT statements for any client-accessible object.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  REVOKE ALL ON TABLES FROM anon, authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  REVOKE ALL ON SEQUENCES FROM anon, authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  REVOKE ALL ON FUNCTIONS FROM anon, authenticated;

-- The remote project also has defaults owned by Supabase-managed role
-- supabase_admin. The connected postgres role is not a member of that role,
-- so this migration intentionally does not attempt to modify platform-owned
-- defaults. Review those separately with Supabase/platform-level guidance.

-- -----------------------------------------------------------------------------
-- 5. Stop broad authenticated writes to the public media bucket.
--    Public bucket delivery remains unchanged; no bucket is made private here.
-- -----------------------------------------------------------------------------

DROP POLICY IF EXISTS "Admin bisa hapus media" ON storage.objects;
DROP POLICY IF EXISTS "Admin bisa update media" ON storage.objects;
DROP POLICY IF EXISTS "Admin bisa upload media" ON storage.objects;
REVOKE INSERT, UPDATE, DELETE
ON TABLE storage.objects
FROM anon, authenticated;

-- Intentionally retain "Publik bisa melihat media" and all existing bucket
-- visibility settings. Private organizational document storage is a later phase.

-- End of Security Hardening v1.
-- Do not deploy to production until local tests pass and the migration is reviewed.
