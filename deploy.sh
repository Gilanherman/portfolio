#!/usr/bin/env bash
# Publish the portfolio to the existing GitHub repo (Gilanherman/portfolio).
# Repo root IS the site root, so what you see locally is what goes live.
# Push goes over SSH — the key on this machine is already authorized on GitHub.
set -euo pipefail

cd "$(dirname "$0")"

SLUG="Gilanherman/portfolio"
REMOTE="git@github.com:${SLUG}.git"
SITE="https://gilanherman.github.io/portfolio/"
BRANCH="main"

echo "==> building"
python3 ../tools/portfolio.py build

if grep -qE 'TODO-|example\.com' index.html; then
  echo
  echo "Refusing to publish: index.html still has placeholder values (listed above)."
  exit 1
fi

[ -d .git ] || git init -q -b "$BRANCH"
git remote get-url origin >/dev/null 2>&1 || git remote add origin "$REMOTE"
git remote set-url origin "$REMOTE"

# Adopt the repo's existing history instead of fighting it (it has an Initial commit).
if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
  git fetch -q origin
  git reset -q --mixed "origin/$BRANCH"
fi

git add -A
if git diff --cached --quiet; then
  echo "==> nothing new to commit"
else
  git -c user.name="Gilan Herman" -c user.email="gilanhrmn@gmail.com" \
      commit -q -m "portfolio: $(date +%Y-%m-%d)"
fi

echo "==> pushing to $SLUG"
git push -u origin "$BRANCH"

echo
echo "site:  $SITE"
code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 "$SITE" || true)"
if [ "$code" = "200" ]; then
  echo "status: live (HTTP 200) — a push refreshes it in about a minute"
else
  cat <<EOS
status: GitHub Pages is not serving this repo yet (HTTP ${code:-no response}).

One-time switch, 20 seconds:
  1. open https://github.com/$SLUG/settings/pages
  2. Source: "Deploy from a branch"
  3. Branch: main   ·   Folder: / (root)
  4. Save — the URL above goes live in 1-2 minutes.

After that, this script is the whole publishing loop: edit data/portfolio.json, run it.
EOS
fi
