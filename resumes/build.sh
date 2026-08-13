#!/usr/bin/env bash
# Render each resume HTML to a print-ready PDF using headless Chrome.
# Text stays selectable, so the PDFs remain ATS-parseable.
#
#   ./build.sh              public build  -> resumes/*.pdf        (no phone number)
#   ./build.sh --private    private build -> resumes/private/*.pdf (phone injected)
#
# The committed HTML carries a <!--PHONE--> marker instead of the number, so the
# repo can be public without publishing a scrapable phone number. The private
# build re-injects it from contact.local, which is gitignored. Send the files in
# private/ to employers; everything else is safe to publish.
set -euo pipefail

CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="${1:-public}"

render() {  # render <source.html> <output.pdf>
  "$CHROME" --headless --disable-gpu --no-pdf-header-footer \
    --print-to-pdf="$2" "file://$1" 2>/dev/null
}

if [[ "$MODE" == "--private" ]]; then
  CONTACT="$DIR/contact.local"
  if [[ ! -f "$CONTACT" ]]; then
    echo "error: $CONTACT not found." >&2
    echo "Create it with your phone number on one line, e.g.:" >&2
    echo "  echo '+91 XXXXX XXXXX' > $CONTACT" >&2
    exit 1
  fi
  PHONE="$(head -1 "$CONTACT")"
  mkdir -p "$DIR/private"
  TMP="$(mktemp -d)"
  trap 'rm -rf "$TMP"' EXIT
  cp "$DIR/resume.css" "$TMP/"
  for html in "$DIR"/AadarshGupta_*.html; do
    base="$(basename "$html")"
    # Substitute the marker for the real contact fragment.
    sed "s|<!--PHONE-->|<span class=\"sep\">\|</span>${PHONE}|" "$html" > "$TMP/$base"
    render "$TMP/$base" "$DIR/private/${base%.html}.pdf"
    echo "built private/${base%.html}.pdf"
  done
else
  for html in "$DIR"/AadarshGupta_*.html; do
    base="$(basename "$html")"
    render "$html" "$DIR/${base%.html}.pdf"
    echo "built ${base%.html}.pdf"
  done
fi
