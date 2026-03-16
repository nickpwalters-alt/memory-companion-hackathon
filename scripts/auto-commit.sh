#!/bin/bash
# Auto-commit script for workspace files
# Run after any significant file changes

WORKSPACE="/root/.openclaw/workspace"
cd "$WORKSPACE" || exit 1

# Check if there are changes
if git diff --quiet && git diff --cached --quiet; then
    echo "No changes to commit"
    exit 0
fi

# Stage all changes
git add -A

# Commit with timestamp
COMMIT_MSG="Auto-sync: $(date '+%Y-%m-%d %H:%M UTC')"
git commit -m "$COMMIT_MSG"

# Push to origin
if git push origin main; then
    echo "Synced to GitHub: $COMMIT_MSG"
else
    echo "ERROR: Push failed"
    exit 1
fi
