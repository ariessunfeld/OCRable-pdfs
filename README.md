# pdf2images

Convert scanned PDFs into pure-image PDFs, making them compatible with OCR-based tools like [Google NotebookLM](https://notebooklm.google.com/).

Some older or scanned PDFs contain embedded images in formats that OCR tools struggle with. This script re-renders each page as a high-resolution PNG and stitches them back into a clean image-based PDF.

This project is a collaboration with Claude Code (Model: Opus 4.5).

## Motivation

Many academic papers hosted on services like the [NASA Astrophysics Data System (ADS)](https://ui.adsabs.harvard.edu/) are scanned documents from the 1960s–1990s. For example, [this 1985 conference paper on carbothermal lunar oxygen production](https://adsabs.harvard.edu/pdf/1985lbsa.conf..559C) is a scanned PDF that tools like NotebookLM may fail to OCR correctly in its original form. Running it through `pdf2images` produces a clean image-based PDF that these tools can process reliably:

```bash
./pdf2images.sh 1985lbsa.conf..559C.pdf
```

## Installation

### Prerequisites

- **Python 3** with [Pillow](https://python-pillow.org/)
- **poppler** (provides `pdftoppm`)

### macOS (Homebrew)

```bash
brew install poppler
pip3 install Pillow
```

### Ubuntu / Debian

```bash
sudo apt-get install poppler-utils
pip3 install Pillow
```

### Install pdf2images

```bash
git clone https://github.com/ariessunfeld/pdf2images.git
cd pdf2images
chmod +x pdf2images.sh
```

Optionally, add it to your PATH:

```bash
cp pdf2images.sh /usr/local/bin/pdf2images
```

## Usage

```bash
# Default: creates input_images.pdf at 300 DPI
./pdf2images.sh input.pdf

# Custom output path
./pdf2images.sh input.pdf output.pdf

# Custom DPI
./pdf2images.sh input.pdf output.pdf 400
```

## How it works

1. `pdftoppm` renders each PDF page as a PNG at the specified DPI
2. Python/Pillow stitches the PNGs into a new image-only PDF
3. Temporary files are cleaned up automatically

The output PDF contains no text layer — just images — so OCR tools will process it from scratch rather than relying on any potentially garbled embedded text.

## License

MIT
