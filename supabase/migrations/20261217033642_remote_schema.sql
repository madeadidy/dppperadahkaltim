SET local check_function_bodies = off;

CREATE TABLE "public"."carousel_slides" (
  "id"            uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "title"         character varying(255),
  "subtitle"      text,
  "description"   text,
  "image_path"    text,
  "button_text"   character varying(100),
  "button_url"    text,
  "display_order" integer                  DEFAULT 0,
  "is_active"     boolean                  DEFAULT true,
  "created_by"    uuid,
  "created_at"    timestamp with time zone DEFAULT now(),
  "updated_at"    timestamp with time zone DEFAULT now(),
  CONSTRAINT "carousel_slides_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."carousel_slides"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."chairman_messages" (
  "id"              uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "leader_name"     character varying(150)   NOT NULL,
  "leader_position" character varying(150)   NOT NULL,
  "photo_path"      text,
  "message"         text,
  "period"          character varying(50),
  "is_active"       boolean                  DEFAULT true,
  "created_at"      timestamp with time zone DEFAULT now(),
  "updated_at"      timestamp with time zone DEFAULT now(),
  CONSTRAINT "chairman_messages_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."chairman_messages"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."contact_messages" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "name"       character varying(150)   NOT NULL,
  "email"      character varying(255)   NOT NULL,
  "phone"      character varying(50),
  "subject"    character varying(255),
  "message"    text                     NOT NULL,
  "status"     character varying(30)    DEFAULT 'unread'::character varying,
  "created_at" timestamp with time zone DEFAULT now(),
  "updated_at" timestamp with time zone DEFAULT now(),
  CONSTRAINT "contact_messages_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."contact_messages"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."gallery_albums" (
  "id"           uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "title"        character varying(255)   NOT NULL,
  "slug"         character varying(300)   NOT NULL,
  "description"  text,
  "event_date"   date,
  "cover_path"   text,
  "created_by"   uuid,
  "is_published" boolean                  DEFAULT false,
  "created_at"   timestamp with time zone DEFAULT now(),
  "updated_at"   timestamp with time zone DEFAULT now(),
  CONSTRAINT "gallery_albums_pkey" PRIMARY KEY (id),
  CONSTRAINT "gallery_albums_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."gallery_albums"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."gallery_items" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "album_id"       uuid,
  "type"           character varying(30)    NOT NULL,
  "title"          character varying(255),
  "description"    text,
  "file_path"      text,
  "thumbnail_path" text,
  "video_url"      text,
  "display_order"  integer                  DEFAULT 0,
  "created_at"     timestamp with time zone DEFAULT now(),
  "updated_at"     timestamp with time zone DEFAULT now(),
  CONSTRAINT "gallery_items_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."gallery_items"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."navigation_menus" (
  "id"            uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "parent_id"     uuid,
  "label"         character varying(100)   NOT NULL,
  "url"           character varying(255),
  "menu_type"     character varying(30),
  "display_order" integer                  DEFAULT 0,
  "is_active"     boolean                  DEFAULT true,
  "created_at"    timestamp with time zone DEFAULT now(),
  "updated_at"    timestamp with time zone DEFAULT now(),
  CONSTRAINT "navigation_menus_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."navigation_menus"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."news_categories" (
  "id"          uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "name"        character varying(100)   NOT NULL,
  "slug"        character varying(120)   NOT NULL,
  "description" text,
  "created_at"  timestamp with time zone DEFAULT now(),
  "updated_at"  timestamp with time zone DEFAULT now(),
  CONSTRAINT "news_categories_pkey" PRIMARY KEY (id),
  CONSTRAINT "news_categories_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."news_categories"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."news_tag_relations" (
  "news_id" uuid NOT NULL,
  "tag_id"  uuid NOT NULL,
  CONSTRAINT "news_tag_relations_pkey" PRIMARY KEY (news_id, tag_id)
);

ALTER TABLE "public"."news_tag_relations"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."news_tags" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "name"       character varying(100)   NOT NULL,
  "slug"       character varying(120)   NOT NULL,
  "created_at" timestamp with time zone DEFAULT now(),
  CONSTRAINT "news_tags_pkey" PRIMARY KEY (id),
  CONSTRAINT "news_tags_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."news_tags"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."news" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "category_id"    uuid,
  "author_id"      uuid,
  "title"          character varying(255)   NOT NULL,
  "slug"           character varying(300)   NOT NULL,
  "excerpt"        text,
  "content"        text,
  "thumbnail_path" text,
  "status"         character varying(30)    DEFAULT 'draft'::character varying,
  "published_at"   timestamp with time zone,
  "created_at"     timestamp with time zone DEFAULT now(),
  "updated_at"     timestamp with time zone DEFAULT now(),
  CONSTRAINT "news_pkey" PRIMARY KEY (id),
  CONSTRAINT "news_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."news"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."organization_departments" (
  "id"            uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "period_id"     uuid,
  "name"          character varying(150)   NOT NULL,
  "description"   text,
  "icon"          character varying(100),
  "display_order" integer                  DEFAULT 0,
  "is_active"     boolean                  DEFAULT true,
  "created_at"    timestamp with time zone DEFAULT now(),
  "updated_at"    timestamp with time zone DEFAULT now(),
  CONSTRAINT "organization_departments_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."organization_departments"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."organization_members" (
  "id"            uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "period_id"     uuid,
  "parent_id"     uuid,
  "name"          character varying(150)   NOT NULL,
  "position"      character varying(150)   NOT NULL,
  "description"   text,
  "photo_path"    text,
  "display_order" integer                  DEFAULT 0,
  "is_active"     boolean                  DEFAULT true,
  "created_at"    timestamp with time zone DEFAULT now(),
  "updated_at"    timestamp with time zone DEFAULT now(),
  CONSTRAINT "organization_members_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."organization_members"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."organization_periods" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "name"       character varying(100)   NOT NULL,
  "start_year" smallint,
  "end_year"   smallint,
  "is_active"  boolean                  DEFAULT true,
  "created_at" timestamp with time zone DEFAULT now(),
  "updated_at" timestamp with time zone DEFAULT now(),
  CONSTRAINT "organization_periods_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."organization_periods"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."page_sections" (
  "id"            uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "page_id"       uuid,
  "section_type"  character varying(50)    NOT NULL,
  "title"         character varying(255),
  "content"       text,
  "image_path"    text,
  "video_url"     text,
  "display_order" integer                  DEFAULT 0,
  "is_active"     boolean                  DEFAULT true,
  "created_at"    timestamp with time zone DEFAULT now(),
  "updated_at"    timestamp with time zone DEFAULT now(),
  CONSTRAINT "page_sections_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."page_sections"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."pages" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "title"          character varying(255)   NOT NULL,
  "slug"           character varying(300)   NOT NULL,
  "excerpt"        text,
  "content"        text,
  "thumbnail_path" text,
  "status"         character varying(30)    DEFAULT 'draft'::character varying,
  "created_by"     uuid,
  "created_at"     timestamp with time zone DEFAULT now(),
  "updated_at"     timestamp with time zone DEFAULT now(),
  CONSTRAINT "pages_pkey" PRIMARY KEY (id),
  CONSTRAINT "pages_slug_key" UNIQUE (slug)
);

ALTER TABLE "public"."pages"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."profiles" (
  "id"          uuid                     NOT NULL,
  "full_name"   character varying(150),
  "email"       character varying(255),
  "avatar_path" text,
  "role"        character varying(30)    DEFAULT 'editor'::character varying,
  "is_active"   boolean                  DEFAULT true,
  "created_at"  timestamp with time zone DEFAULT now(),
  "updated_at"  timestamp with time zone DEFAULT now(),
  CONSTRAINT "profiles_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."profiles"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."site_settings" (
  "id"                uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "site_name"         character varying(150),
  "organization_name" text,
  "logo_path"         text,
  "favicon_path"      text,
  "description"       text,
  "email"             character varying(255),
  "phone"             character varying(50),
  "address"           text,
  "instagram_url"     text,
  "facebook_url"      text,
  "youtube_url"       text,
  "tiktok_url"        text,
  "created_at"        timestamp with time zone DEFAULT now(),
  "updated_at"        timestamp with time zone DEFAULT now(),
  CONSTRAINT "site_settings_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."site_settings"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."social_posts" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "platform"       character varying(30)    NOT NULL,
  "title"          character varying(255),
  "caption"        text,
  "thumbnail_path" text,
  "post_url"       text,
  "published_at"   timestamp with time zone,
  "display_order"  integer                  DEFAULT 0,
  "is_active"      boolean                  DEFAULT true,
  "created_at"     timestamp with time zone DEFAULT now(),
  "updated_at"     timestamp with time zone DEFAULT now(),
  CONSTRAINT "social_posts_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."social_posts"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."statistics" (
  "id"            uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "label"         character varying(100)   NOT NULL,
  "value"         integer                  NOT NULL DEFAULT 0,
  "suffix"        character varying(20),
  "icon"          character varying(100),
  "description"   text,
  "display_order" integer                  DEFAULT 0,
  "is_active"     boolean                  DEFAULT true,
  "created_at"    timestamp with time zone DEFAULT now(),
  "updated_at"    timestamp with time zone DEFAULT now(),
  CONSTRAINT "statistics_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."statistics"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."timeline_events" (
  "id"            uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "year"          smallint                 NOT NULL,
  "title"         character varying(255)   NOT NULL,
  "description"   text,
  "image_path"    text,
  "display_order" integer                  DEFAULT 0,
  "is_active"     boolean                  DEFAULT true,
  "created_at"    timestamp with time zone DEFAULT now(),
  "updated_at"    timestamp with time zone DEFAULT now(),
  CONSTRAINT "timeline_events_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."timeline_events"
  ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.handle_new_user()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SECURITY DEFINER
  AS $function$
BEGIN
  INSERT INTO public.profiles (id, email, full_name, role)
  VALUES (
    new.id, 
    new.email, 
    new.raw_user_meta_data->>'full_name',
    COALESCE(new.raw_user_meta_data->>'role', 'editor')
  );
  RETURN new;
END;
$function$;

CREATE OR REPLACE FUNCTION public.set_current_timestamp_updated_at()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  AS $function$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$function$;

ALTER TABLE "public"."gallery_items"
  ADD CONSTRAINT "gallery_items_album_id_fkey" FOREIGN KEY (album_id) REFERENCES public.gallery_albums(id) ON DELETE CASCADE;

ALTER TABLE "public"."navigation_menus"
  ADD CONSTRAINT "navigation_menus_parent_id_fkey" FOREIGN KEY (parent_id) REFERENCES public.navigation_menus(id) ON DELETE CASCADE;

ALTER TABLE "public"."news"
  ADD CONSTRAINT "news_category_id_fkey" FOREIGN KEY (category_id) REFERENCES public.news_categories(id) ON DELETE SET NULL;

ALTER TABLE "public"."news_tag_relations"
  ADD CONSTRAINT "news_tag_relations_news_id_fkey" FOREIGN KEY (news_id) REFERENCES public.news(id) ON DELETE CASCADE;

ALTER TABLE "public"."news_tag_relations"
  ADD CONSTRAINT "news_tag_relations_tag_id_fkey" FOREIGN KEY (tag_id) REFERENCES public.news_tags(id) ON DELETE CASCADE;

ALTER TABLE "public"."organization_members"
  ADD CONSTRAINT "organization_members_parent_id_fkey" FOREIGN KEY (parent_id) REFERENCES public.organization_members(id) ON DELETE SET NULL;

ALTER TABLE "public"."organization_departments"
  ADD CONSTRAINT "organization_departments_period_id_fkey" FOREIGN KEY (period_id) REFERENCES public.organization_periods(id) ON DELETE CASCADE;

ALTER TABLE "public"."organization_members"
  ADD CONSTRAINT "organization_members_period_id_fkey" FOREIGN KEY (period_id) REFERENCES public.organization_periods(id) ON DELETE CASCADE;

ALTER TABLE "public"."page_sections"
  ADD CONSTRAINT "page_sections_page_id_fkey" FOREIGN KEY (page_id) REFERENCES public.pages(id) ON DELETE CASCADE;

ALTER TABLE "public"."profiles"
  ADD CONSTRAINT "profiles_id_fkey" FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."carousel_slides"
  ADD CONSTRAINT "carousel_slides_created_by_fkey" FOREIGN KEY (created_by) REFERENCES public.profiles(id) ON DELETE SET NULL;

ALTER TABLE "public"."gallery_albums"
  ADD CONSTRAINT "gallery_albums_created_by_fkey" FOREIGN KEY (created_by) REFERENCES public.profiles(id) ON DELETE SET NULL;

ALTER TABLE "public"."news"
  ADD CONSTRAINT "news_author_id_fkey" FOREIGN KEY (author_id) REFERENCES public.profiles(id) ON DELETE CASCADE;

ALTER TABLE "public"."pages"
  ADD CONSTRAINT "pages_created_by_fkey" FOREIGN KEY (created_by) REFERENCES public.profiles(id) ON DELETE SET NULL;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

CREATE TRIGGER set_carousel_slides_updated_at
  BEFORE UPDATE ON public.carousel_slides
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_chairman_messages_updated_at
  BEFORE UPDATE ON public.chairman_messages
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_contact_messages_updated_at
  BEFORE UPDATE ON public.contact_messages
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_gallery_albums_updated_at
  BEFORE UPDATE ON public.gallery_albums
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_gallery_items_updated_at
  BEFORE UPDATE ON public.gallery_items
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_navigation_menus_updated_at
  BEFORE UPDATE ON public.navigation_menus
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_news_updated_at
  BEFORE UPDATE ON public.news
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_news_categories_updated_at
  BEFORE UPDATE ON public.news_categories
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_organization_departments_updated_at
  BEFORE UPDATE ON public.organization_departments
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_organization_members_updated_at
  BEFORE UPDATE ON public.organization_members
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_organization_periods_updated_at
  BEFORE UPDATE ON public.organization_periods
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_page_sections_updated_at
  BEFORE UPDATE ON public.page_sections
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_pages_updated_at
  BEFORE UPDATE ON public.pages
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_site_settings_updated_at
  BEFORE UPDATE ON public.site_settings
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_social_posts_updated_at
  BEFORE UPDATE ON public.social_posts
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_statistics_updated_at
  BEFORE UPDATE ON public.statistics
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE TRIGGER set_timeline_events_updated_at
  BEFORE UPDATE ON public.timeline_events
  FOR EACH ROW
  EXECUTE FUNCTION public.set_current_timestamp_updated_at();

CREATE POLICY "Admin bisa mengelola slide" ON "public"."carousel_slides"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat slide aktif" ON "public"."carousel_slides"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin bisa mengelola pesan ketua" ON "public"."chairman_messages"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat pesan ketua aktif" ON "public"."chairman_messages"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin CRUD contact_messages" ON "public"."contact_messages"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa mengirim pesan kontak" ON "public"."contact_messages"
  FOR INSERT
  TO PUBLIC
  WITH CHECK (true);

CREATE POLICY "Admin CRUD gallery_albums" ON "public"."gallery_albums"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat album terpublikasi" ON "public"."gallery_albums"
  FOR SELECT
  TO PUBLIC
  USING ((is_published = true));

CREATE POLICY "Admin CRUD gallery_items" ON "public"."gallery_items"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat item galeri" ON "public"."gallery_items"
  FOR SELECT
  TO PUBLIC
  USING (true);

CREATE POLICY "Admin bisa mengelola menu" ON "public"."navigation_menus"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat menu aktif" ON "public"."navigation_menus"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin bisa kelola berita" ON "public"."news"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat berita published" ON "public"."news"
  FOR SELECT
  TO PUBLIC
  USING (((status)::text = 'published'::text));

CREATE POLICY "Admin bisa kelola kategori" ON "public"."news_categories"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat kategori" ON "public"."news_categories"
  FOR SELECT
  TO PUBLIC
  USING (true);

CREATE POLICY "Admin bisa kelola relasi tag" ON "public"."news_tag_relations"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat relasi tag berita" ON "public"."news_tag_relations"
  FOR SELECT
  TO PUBLIC
  USING (true);

CREATE POLICY "Admin bisa kelola tag" ON "public"."news_tags"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat tag" ON "public"."news_tags"
  FOR SELECT
  TO PUBLIC
  USING (true);

CREATE POLICY "Admin bisa kelola departemen" ON "public"."organization_departments"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat departemen aktif" ON "public"."organization_departments"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin bisa kelola anggota" ON "public"."organization_members"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat struktur anggota aktif" ON "public"."organization_members"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin bisa kelola periode" ON "public"."organization_periods"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat periode aktif" ON "public"."organization_periods"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin CRUD page_sections" ON "public"."page_sections"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat seksi halaman aktif" ON "public"."page_sections"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin CRUD pages" ON "public"."pages"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat halaman terpublikasi" ON "public"."pages"
  FOR SELECT
  TO PUBLIC
  USING (((status)::text = 'published'::text));

CREATE POLICY "Public profiles are viewable by everyone." ON "public"."profiles"
  FOR SELECT
  TO PUBLIC
  USING (true);

CREATE POLICY "Users can update own profile." ON "public"."profiles"
  FOR UPDATE
  TO PUBLIC
  USING ((auth.uid() = id));

CREATE POLICY "Admin bisa mengelola pengaturan situs" ON "public"."site_settings"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat pengaturan situs" ON "public"."site_settings"
  FOR SELECT
  TO PUBLIC
  USING (true);

CREATE POLICY "Admin CRUD social_posts" ON "public"."social_posts"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat postingan sosial aktif" ON "public"."social_posts"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin bisa mengelola statistik" ON "public"."statistics"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat statistik aktif" ON "public"."statistics"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin CRUD timeline_events" ON "public"."timeline_events"
  FOR ALL
  TO PUBLIC
  USING ((auth.role() = 'authenticated'::text));

CREATE POLICY "Publik bisa melihat timeline aktif" ON "public"."timeline_events"
  FOR SELECT
  TO PUBLIC
  USING ((is_active = true));

CREATE POLICY "Admin bisa hapus media" ON "storage"."objects"
  FOR DELETE
  TO PUBLIC
  USING (((auth.role() = 'authenticated'::text) AND (bucket_id = 'media'::text)));

CREATE POLICY "Admin bisa update media" ON "storage"."objects"
  FOR UPDATE
  TO PUBLIC
  USING (((auth.role() = 'authenticated'::text) AND (bucket_id = 'media'::text)));

CREATE POLICY "Admin bisa upload media" ON "storage"."objects"
  FOR INSERT
  TO PUBLIC
  WITH CHECK (((auth.role() = 'authenticated'::text) AND (bucket_id = 'media'::text)));

CREATE POLICY "Publik bisa melihat media" ON "storage"."objects"
  FOR SELECT
  TO PUBLIC
  USING ((bucket_id = 'media'::text));

GRANT EXECUTE ON FUNCTION "public"."handle_new_user"() TO PUBLIC, "anon", "authenticated";

REVOKE ALL ON FUNCTION "public"."handle_new_user"() FROM "postgres";

GRANT EXECUTE ON FUNCTION "public"."handle_new_user"() TO "postgres";

GRANT EXECUTE ON FUNCTION "public"."handle_new_user"() TO "service_role";

GRANT EXECUTE ON FUNCTION "public"."set_current_timestamp_updated_at"() TO PUBLIC, "anon", "authenticated";

REVOKE ALL ON FUNCTION "public"."set_current_timestamp_updated_at"() FROM "postgres";

GRANT EXECUTE ON FUNCTION "public"."set_current_timestamp_updated_at"() TO "postgres";

GRANT EXECUTE ON FUNCTION "public"."set_current_timestamp_updated_at"() TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."carousel_slides" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."carousel_slides" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."carousel_slides" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."carousel_slides" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."chairman_messages" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."chairman_messages" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."chairman_messages" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."chairman_messages" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."contact_messages" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."contact_messages" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."contact_messages" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."contact_messages" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."gallery_albums" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."gallery_albums" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."gallery_albums" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."gallery_albums" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."gallery_items" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."gallery_items" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."gallery_items" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."gallery_items" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."navigation_menus" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."navigation_menus" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."navigation_menus" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."navigation_menus" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."news" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_categories" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."news_categories" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_categories" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_categories" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_tag_relations" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."news_tag_relations" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_tag_relations" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_tag_relations" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_tags" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."news_tags" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_tags" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."news_tags" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_departments" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."organization_departments" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_departments" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_departments" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_members" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."organization_members" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_members" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_members" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_periods" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."organization_periods" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_periods" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."organization_periods" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."page_sections" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."page_sections" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."page_sections" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."page_sections" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."pages" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."pages" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."pages" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."pages" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profiles" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."profiles" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profiles" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profiles" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."site_settings" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."site_settings" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."site_settings" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."site_settings" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."social_posts" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."social_posts" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."social_posts" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."social_posts" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."statistics" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."statistics" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."statistics" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."statistics" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."timeline_events" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."timeline_events" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."timeline_events" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."timeline_events" TO "service_role";

