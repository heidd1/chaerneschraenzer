#!/bin/sh
# Erzeugt Fasnachtsprogramm-2027.pdf aus index.html (Links bleiben aktiv).
# Aufruf aus dem Projektordner: sh tools/pdf-erstellen.sh
cd "$(dirname "$0")/.." || exit 1
EDGE="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
"$EDGE" --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$(pwd -W 2>/dev/null || pwd)/Fasnachtsprogramm-2027.pdf" \
  "file:///$(pwd -W 2>/dev/null || pwd)/index.html"
