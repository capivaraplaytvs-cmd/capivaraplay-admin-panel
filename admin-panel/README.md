# Painel remoto CapivaraPlay

O deploy está documentado no README do repositório. Configure `SUPABASE_URL` e `SUPABASE_PUBLISHABLE_KEY` como variáveis do GitHub Actions e publique usando o workflow **Deploy CapivaraPlay admin panel**.

## Vários APKs e links diretos

Em **Outros APKs e links diretos**, informe um nome, um ID permanente (letras minúsculas, números e hífens), a versão e selecione o APK. O ID forma o endereço `https://<projeto>.supabase.co/functions/v1/capivaraplay-apk?app=<id>` e o arquivo será baixado com nome `<id>.apk`. Para atualizar um APK mantendo o mesmo endereço, envie a nova versão com o mesmo ID e clique em **Salvar alterações**. O painel permite até 20 APKs extras. O ID `capivaraplay` fica reservado ao link antigo, sem parâmetro.

O campo **Atualização do aplicativo** continua sendo o APK usado pelo atualizador Android já existente. APKs adicionais são links de download direto; eles não passam a ser oferecidos automaticamente pelo atualizador do app.

Depois de publicar as alterações do painel, publique também a função `capivaraplay-apk` atualizada no Supabase para habilitar a leitura do parâmetro `app`. O endereço antigo, sem parâmetro, continua baixando `capivaraplay.apk`.

