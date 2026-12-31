#!/usr/bin/env bash
# Build the website AND the PDF CV from the same sources.
#   ./scripts/build.sh            -> public/ (site) + public/cv.pdf
# Any extra arguments are passed to hugo (e.g. --baseURL https://example.com).
set -euo pipefail
cd "$(dirname "$0")/.."

for tool in hugo pandoc typst; do
  command -v "$tool" >/dev/null || { echo "Missing '$tool'. On macOS: brew install $tool" >&2; exit 1; }
done

# 1. Build the site. Hugo also writes public/cv/cv-print.md, a plain-markdown
#    version of the CV page assembled from content/cv.md + data/cv/*.yaml.
hugo --minify "$@"

# 2. Typeset that markdown into a PDF.
pandoc --defaults scripts/cv-pandoc.yaml public/cv/cv-print.md -o public/cv.pdf

# 3. The intermediate markdown isn't meant to be published.
rm -f public/cv/cv-print.md

echo "Built the site and public/cv.pdf ($(date '+%B %-d, %Y'))."
