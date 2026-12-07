#!/bin/bash
echo "🚀 Starting deployment to GitHub Pages..."

# 1. Pull latest changes from remote to prevent rejection
git pull origin main --rebase

# 2. Remove any accidental backup files
rm -f index.1.html index.bak.html

# 3. Stage all changes
git add .

# 4. Commit with timestamp
git commit -m "chore: update landing page content $(date '+%Y-%m-%d %H:%M:%S')"

# 5. Push to remote
git push origin main

echo "✅ Deployment successful! Check https://hamiltonpi.prasanti.com"
