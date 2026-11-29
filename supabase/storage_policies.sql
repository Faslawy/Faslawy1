-- ============================================================================
-- FASLAWY v2.0 — Private Supabase Storage Bucket & Policies for Card Templates
-- Files are stored strictly under: card-templates/{teacher_id}/{filename}
-- ============================================================================

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('card-templates', 'card-templates', false, 1500000, ARRAY['image/png','image/jpeg','image/webp']::text[])
ON CONFLICT (id) DO UPDATE SET
  public = false,
  file_size_limit = 1500000,
  allowed_mime_types = ARRAY['image/png','image/jpeg','image/webp']::text[];

DROP POLICY IF EXISTS card_templates_storage_read ON storage.objects;
DROP POLICY IF EXISTS card_templates_storage_insert ON storage.objects;
DROP POLICY IF EXISTS card_templates_storage_update ON storage.objects;
DROP POLICY IF EXISTS card_templates_storage_delete ON storage.objects;

CREATE POLICY card_templates_storage_read ON storage.objects FOR SELECT
  TO authenticated
  USING (
    bucket_id = 'card-templates'
    AND (storage.foldername(name))[1] ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    AND (storage.foldername(name))[1]::uuid IN (SELECT app.user_teacher_ids())
  );

CREATE POLICY card_templates_storage_insert ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (
    bucket_id = 'card-templates'
    AND (storage.foldername(name))[1] ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    AND app.is_teacher_admin((storage.foldername(name))[1]::uuid)
  );

CREATE POLICY card_templates_storage_update ON storage.objects FOR UPDATE
  TO authenticated
  USING (
    bucket_id = 'card-templates'
    AND (storage.foldername(name))[1] ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    AND app.is_teacher_admin((storage.foldername(name))[1]::uuid)
  )
  WITH CHECK (
    bucket_id = 'card-templates'
    AND (storage.foldername(name))[1] ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    AND app.is_teacher_admin((storage.foldername(name))[1]::uuid)
  );

CREATE POLICY card_templates_storage_delete ON storage.objects FOR DELETE
  TO authenticated
  USING (
    bucket_id = 'card-templates'
    AND (storage.foldername(name))[1] ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
    AND app.is_teacher_admin((storage.foldername(name))[1]::uuid)
  );
