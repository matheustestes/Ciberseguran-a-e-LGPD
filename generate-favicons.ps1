# generate-favicons.ps1
# Gere múltiplos favicons a partir de favicom/mexti-400x119.png usando ImageMagick
# Requer: ImageMagick (comando `magick`) instalado no sistema

$src = "favicom/mexti-400x119.png"
if (-not (Test-Path $src)) {
    Write-Error "Arquivo fonte não encontrado: $src"
    exit 1
}

Write-Host "Gerando favicons a partir de $src ..."

# Cria pastas se necessário
if (-not (Test-Path "favicom")) { New-Item -ItemType Directory -Path "favicom" | Out-Null }

magick "$src" -resize 16x16 "favicom/favicon-16x16.png"
magick "$src" -resize 32x32 "favicom/favicon-32x32.png"
magick "$src" -resize 48x48 "favicom/favicon-48x48.png"
magick "$src" -resize 180x180 "favicom/apple-touch-icon.png"
magick "$src" -resize 64x64 "favicom/favicon-64x64.png"

# Gerar .ico contendo várias resoluções
magick "favicom/favicon-16x16.png" "favicom/favicon-32x32.png" "favicom/favicon-48x48.png" "favicom/favicon.ico"

Write-Host "Favicons gerados em /favicom. Atualize ou verifique os links no head do seu HTML."