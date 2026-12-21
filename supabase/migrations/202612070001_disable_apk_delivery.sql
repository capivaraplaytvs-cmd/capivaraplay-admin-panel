-- Remove somente os dados de atualização de APK da configuração pública.
-- Os banners, os servidores e os arquivos do Storage são preservados.
update public.remote_app_config
set config = config - 'appUpdate' - 'appUpdates',
    updated_at = now()
where app_id = 'capivaraplay-block'
  and (config ? 'appUpdate' or config ? 'appUpdates');
