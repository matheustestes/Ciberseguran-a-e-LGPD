from PIL import Image
import os
import sys

SRC = os.path.join('favicom', 'mexti-400x119.png')
OUT_DIR = 'favicom'

if not os.path.exists(SRC):
    print('Erro: arquivo fonte não encontrado:', SRC)
    sys.exit(1)

os.makedirs(OUT_DIR, exist_ok=True)

img = Image.open(SRC).convert('RGBA')

variants = [
    (16, 'favicon-16x16.png'),
    (32, 'favicon-32x32.png'),
    (48, 'favicon-48x48.png'),
    (64, 'favicon-64x64.png'),
    (180, 'apple-touch-icon.png'),
]

for size, name in variants:
    out_path = os.path.join(OUT_DIR, name)
    resized = img.resize((size, size), Image.LANCZOS)
    # Convert to RGB for smaller file size if no transparency needed for favicons
    if resized.mode in ('RGBA', 'LA'):
        background = Image.new('RGBA', resized.size, (255,255,255,0))
        background.paste(resized, (0,0), resized)
        background.save(out_path, format='PNG')
    else:
        resized.save(out_path, format='PNG')
    print('Gerado', out_path)

# Gerar favicon.ico com múltiplos tamanhos (16,32,48)
ico_sizes = [(16,16),(32,32),(48,48)]
ico_path = os.path.join(OUT_DIR, 'favicon.ico')
try:
    img.save(ico_path, format='ICO', sizes=ico_sizes)
    print('Gerado', ico_path)
except Exception as e:
    print('Falha ao gerar favicon.ico:', e)

print('Todos os favicons foram processados.')
