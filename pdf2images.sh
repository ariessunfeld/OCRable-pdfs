#!/usr/bin/env bash
# Converts a scanned PDF into a pure-image PDF (300 DPI PNGs).
# Useful for making PDFs OCR-able by tools like NotebookLM.
#
# Usage: pdf2images input.pdf [output.pdf] [dpi]
#
# Requires: poppler (pdftoppm), python3 with Pillow

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 input.pdf [output.pdf] [dpi]"
  exit 1
fi

INPUT="$1"
DPI="${3:-300}"

if [ $# -ge 2 ]; then
  OUTPUT="$2"
else
  OUTPUT="${INPUT%.pdf}_images.pdf"
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

echo "Converting '$INPUT' to images at ${DPI} DPI..."
pdftoppm -png -r "$DPI" "$INPUT" "$TMPDIR/page"

echo "Stitching into '$OUTPUT'..."
python3 -c "
from PIL import Image
import os, sys

pages_dir = '$TMPDIR'
pngs = sorted([os.path.join(pages_dir, f) for f in os.listdir(pages_dir) if f.endswith('.png')])
if not pngs:
    print('Error: no pages generated', file=sys.stderr)
    sys.exit(1)
images = [Image.open(p).convert('RGB') for p in pngs]
images[0].save('$OUTPUT', save_all=True, append_images=images[1:], resolution=$DPI)
print(f'Done: {len(images)} pages -> $OUTPUT')
"
