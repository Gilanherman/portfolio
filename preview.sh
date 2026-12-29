#!/usr/bin/env bash
# Build and preview the portfolio locally on http://127.0.0.1:8123
set -euo pipefail
cd "$(dirname "$0")"

python3 ../tools/portfolio.py build
open "http://127.0.0.1:8123/" 2>/dev/null || true
echo "serving http://127.0.0.1:8123/  (ctrl-c to stop)"
python3 -m http.server 8123 --bind 127.0.0.1
