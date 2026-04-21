#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# Rempah POS — One-Click Push to GitHub
# ═══════════════════════════════════════════════════════════════
# Usage:
#   1. Extract pos-rempah.zip
#   2. cd pos-rempah
#   3. chmod +x push.sh && ./push.sh
#
# Prasyarat:
# - Repo https://github.com/mshadianto/pos-rempah sudah dibuat (kosong) di GitHub
# - Git sudah terinstall & authenticated (via gh CLI atau SSH key atau PAT)
# ═══════════════════════════════════════════════════════════════

set -e

REPO="https://github.com/mshadianto/pos-rempah.git"
BRANCH="main"

echo "🌿 Rempah POS — Push to GitHub"
echo "═══════════════════════════════════"

# Init git jika belum
if [ ! -d .git ]; then
  echo "→ Initializing git repo..."
  git init -b "$BRANCH"
fi

# Add & commit
echo "→ Staging files..."
git add .

if git diff --cached --quiet; then
  echo "⚠️  No changes to commit."
else
  COMMIT_MSG="${1:-feat: initial Rempah POS v1.1 with QRIS Dynamic}"
  echo "→ Committing: $COMMIT_MSG"
  git commit -m "$COMMIT_MSG"
fi

# Add remote jika belum ada
if ! git remote | grep -q origin; then
  echo "→ Adding remote origin..."
  git remote add origin "$REPO"
fi

# Push
echo "→ Pushing to $REPO ..."
git push -u origin "$BRANCH"

echo ""
echo "✅ Push selesai!"
echo ""
echo "Langkah berikutnya:"
echo "1. Buka https://github.com/mshadianto/pos-rempah/settings/pages"
echo "2. Source: pilih 'GitHub Actions'"
echo "3. Tunggu ~1 menit workflow selesai"
echo "4. App akan live di: https://mshadianto.github.io/pos-rempah/"
echo ""
