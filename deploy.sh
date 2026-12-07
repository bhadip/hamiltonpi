#!/bin/bash
# deploy.sh
# Script to build and deploy the Hamilton PI landing page to GitHub Pages

echo "🚀 Starting deployment to GitHub Pages..."

# Ensure we are in the correct directory
if [ ! -d ".git" ]; then
    echo "❌ Error: Not a git repository. Please run this script inside the 'hamiltonpi' folder."
    exit 1
fi

# Check if files exist
if [ ! -f "index.html" ]; then
    echo "❌ Error: index.html not found. Please create it first."
    exit 1
fi

# Stage all changes
git add .

# Commit with a timestamp
git commit -m "chore: update landing page content $(date '+%Y-%m-%d %H:%M:%S')"

# Push to the remote repository (uses SSH if origin is set to git@github.com:bhadip/hamiltonpi.git)
git push origin main

echo "✅ Deployment initiated! GitHub Pages will update shortly at https://hamiltonpi.prasanti.com"
