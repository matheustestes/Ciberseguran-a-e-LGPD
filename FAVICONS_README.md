Gerar favicons a partir de `favicom/mexti-400x119.png`

Opções:

1) Usando ImageMagick (recomendado, local):

- Instale ImageMagick: https://imagemagick.org
- Execute no PowerShell a partir da raiz do projeto:

```powershell
.\generate-favicons.ps1
```

2) Usando um gerador online (se preferir não instalar nada):

- Acesse https://realfavicongenerator.net/
- Envie `favicom/mexti-400x119.png`
- Baixe o pacote gerado e copie os arquivos para a pasta `favicom/`

3) O que adicionar no `<head>` do seu HTML (já adicionado):

- `apple-touch-icon` (180x180)
- `favicon-32x32.png` (32x32)
- `favicon-16x16.png` (16x16)
- `site.webmanifest` (opcional para PWA)
- `favicon.ico` (multi-resolution)

Observações:
- O arquivo `favicom/mexti-400x119.png` será a fonte para os redimensionamentos.
- Se quiser, eu posso executar a geração aqui (se você autorizar criar imagens no repositório) ou gerar e adicionar os arquivos manualmente.