begin;

-- Preserve the old update metadata for recovery outside the exposed API schema.
create schema if not exists capivara_private;
revoke all on schema capivara_private from public, anon, authenticated;
create table if not exists capivara_private.apk_metadata_backup (
  saved_at timestamptz not null default now(),
  app_id text not null,
  metadata jsonb not null
);
alter table capivara_private.apk_metadata_backup enable row level security;
revoke all on capivara_private.apk_metadata_backup from public, anon, authenticated;

insert into capivara_private.apk_metadata_backup (app_id, metadata)
select app_id, jsonb_strip_nulls(jsonb_build_object(
  'appUpdate', config->'appUpdate', 'appUpdates', config->'appUpdates'))
from public.remote_app_config
where app_id = 'capivaraplay-block'
  and (config ? 'appUpdate' or config ? 'appUpdates');

update public.remote_app_config
set config = config - 'appUpdate' - 'appUpdates', updated_at = now()
where app_id = 'capivaraplay-block'
  and (config ? 'appUpdate' or config ? 'appUpdates');

-- Keep APK objects for recovery while blocking public downloads and uploads.
update storage.buckets set public = false where id = 'capivara-updates';
drop policy if exists "Capivara update parts are readable" on storage.objects;
drop policy if exists "Capivara admins upload update parts" on storage.objects;
drop policy if exists "Capivara admins delete update parts" on storage.objects;

-- Public banner URLs continue to work. Listing is restricted to panel admins.
drop policy if exists "Public reads CapivaraPlay banners" on storage.objects;
drop policy if exists "Admins list CapivaraPlay banners" on storage.objects;
create policy "Admins list CapivaraPlay banners" on storage.objects
for select to authenticated
using (bucket_id = 'capivara-banners' and public.is_capivara_panel_admin());

-- Keep the SELECT/UPDATE privileges used by the app and rely on RLS for rows.
revoke truncate, references, trigger on public.remote_app_config from anon, authenticated;

commit;
