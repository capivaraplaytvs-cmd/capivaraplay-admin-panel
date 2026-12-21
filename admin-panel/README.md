# Painel remoto CapivaraPlay

O painel administra os banners e os três endereços de servidor do CapivaraPlay Block. O login de administrador continua usando Supabase Auth.

## Publicação

Configure SUPABASE_URL e SUPABASE_PUBLISHABLE_KEY em Settings → Secrets and variables → Actions → Variables no GitHub. Em Settings → Pages, selecione GitHub Actions. Execute o workflow Deploy CapivaraPlay admin panel.

## Banners e servidores

Envie imagens JPG, PNG ou WebP de até 12 MB. Escolha a exibição rotativa ou fixa, ordene os banners e salve as alterações. Informe os endereços base dos três servidores sem credenciais.

O painel não envia nem distribui APKs. Os aplicativos devem ser distribuídos por outro serviço.

## Desativação do download de APK

A migração 202612070001_disable_apk_delivery.sql remove apenas os metadados de atualização da configuração pública. A função capivaraplay-apk deve ser implantada com o código deste repositório para responder HTTP 410 aos links antigos. Os arquivos existentes no Storage são preservados. A primeira entrada de um administrador no painel atualizado também remove os metadados antigos, caso ainda existam.

A chave publishable é destinada a clientes públicos. Nunca use uma chave service_role ou sb_secret no painel ou no GitHub Pages.
