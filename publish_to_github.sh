#!/usr/bin/env bash
set -euo pipefail

GITHUB_USER="${1:-zonedeth5}"
REPO_NAME="${2:-scientific-claims-ledgers-maximizer}"
BRANCH="${3:-research-claims}"

echo "1. Verifying SHA256SUMS.txt..."
sha256sum -c SHA256SUMS.txt

echo "2. Initializing local git repo on branch ${BRANCH}..."
[ -d .git ] || git init
git checkout -B "${BRANCH}"
git add .
git commit -m "Non-destructive publication: 7 research runs, precheckpoints, PHFRL v1-v6.1, and frozen backups"

echo "3. Pushing to https://github.com/${GITHUB_USER}/${REPO_NAME}.git (${BRANCH})..."
if command -v gh >/dev/null 2>&1; then
  gh repo create "${GITHUB_USER}/${REPO_NAME}" --public --source=. --remote=origin --push || {
    git remote set-url origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git" || git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
    git push -u origin "${BRANCH}"
  }
else
  git remote set-url origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git" 2>/dev/null || git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
  git push -u origin "${BRANCH}"
fi
