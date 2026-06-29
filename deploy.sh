#!/usr/bin/env bash
# One-command deploy for the GitHub -> Vercel setup.
# Refreshes www/ from the variant sources, commits, and pushes.
# Vercel auto-builds whatever lands on the main branch.
set -e
cd "$(dirname "$0")"
bash sync-variants.sh
git add -A
git commit -m "update $(date +%Y-%m-%d-%H%M)" || echo "nothing to commit"
git push
echo "Pushed to GitHub. Vercel will build and deploy in ~30s."
