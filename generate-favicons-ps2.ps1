# generate-favicons-ps2.ps1
# Gera PNGs e um favicon.ico simples usando System.Drawing (sem ImageMagick)

$src = "favicom\mexti-400x119.png"
if (-not (Test-Path $src)) {
    Write-Error "Arquivo fonte não encontrado: $src"
    exit 1
}

Add-Type -AssemblyName System.Drawing
$img = [System.Drawing.Image]::FromFile((Resolve-Path $src))

function Save-Resized($size, $out) {
    $bmp = New-Object System.Drawing.Bitmap $size, $size
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g.DrawImage($img, 0, 0, $size, $size)
    $bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose()
    $bmp.Dispose()
    Write-Host "Gerado $out"
}

$outDir = "favicom"
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }

Save-Resized 16 "$outDir\favicon-16x16.png"
Save-Resized 32 "$outDir\favicon-32x32.png"
Save-Resized 48 "$outDir\favicon-48x48.png"
Save-Resized 64 "$outDir\favicon-64x64.png"
Save-Resized 180 "$outDir\apple-touch-icon.png"
Save-Resized 192 "$outDir\favicon-192x192.png"
Save-Resized 512 "$outDir\favicon-512x512.png"

# Criar um favicon.ico simples a partir do ícone 32x32
$tmp = New-Object System.Drawing.Bitmap 32,32
$g2 = [System.Drawing.Graphics]::FromImage($tmp)
$g2.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g2.DrawImage($img,0,0,32,32)
$g2.Dispose()
$hIcon = $tmp.GetHicon()
$icon = [System.Drawing.Icon]::FromHandle($hIcon)
$fs = [System.IO.File]::OpenWrite("$outDir\favicon.ico")
$icon.Save($fs)
$fs.Close()
$icon.Dispose()
$tmp.Dispose()

Write-Host "favicon.ico gerado em $outDir\favicon.ico"
