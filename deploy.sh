#!/bin/bash
echo "🚀 Starting deployment to GitHub Pages..."

# 1. Stage FIRST so the working tree is clean before any rebase
git add .

# 2. Commit only if there are actually staged changes
if ! git diff --cached --quiet; then
    git commit -m "chore: update landing page content $(date '+%Y-%m-%d %H:%M:%S')"
else
    echo "ℹ️  No local changes to commit."
fi

# 3. Now safe to pull --rebase (tree is clean)
git pull --rebase origin main

# 4. Push
git push origin main

echo "✅ Deployment complete! Check https://hamiltonpi.prasanti.com"
