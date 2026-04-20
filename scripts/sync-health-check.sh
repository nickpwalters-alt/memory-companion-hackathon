#!/bin/bash
# Health check for backup/sync systems
# Returns JSON status for heartbeat

WORKSPACE="/home/openclaw/.openclaw/workspace"
ENV_FILE="$WORKSPACE/.env"
RESULT="{"

cd "$WORKSPACE" || exit 1

# Check GitHub sync status
if git diff --quiet && git diff --cached --quiet; then
    RESULT="$RESULT\"github_sync\": \"synced\","
else
    UNCOMMITTED=$(git status --short | wc -l)
    RESULT="$RESULT\"github_sync\": \"unsynced ($UNCOMMITTED files)\","
fi

# Check last push time
LAST_PUSH=$(git log -1 --format=%ct 2>/dev/null || echo "0")
NOW=$(date +%s)
PUSH_AGE=$((NOW - LAST_PUSH))
if [ $PUSH_AGE -gt 86400 ]; then
    RESULT="$RESULT\"github_fresh\": \"stale (${PUSH_AGE}s ago)\","
else
    RESULT="$RESULT\"github_fresh\": \"ok\","
fi

# Check Notion connectivity
if [ -f "$ENV_FILE" ]; then
    . "$ENV_FILE"
    if [ -n "$NOTION_TOKEN" ]; then
        NOTION_TEST=$(curl -s -o /dev/null -w "%{http_code}" \
            -H "Authorization: Bearer $NOTION_TOKEN" \
            -H "Notion-Version: 2022-06-28" \
            https://api.notion.com/v1/users/me)
        if [ "$NOTION_TEST" = "200" ]; then
            RESULT="$RESULT\"notion_connectivity\": \"ok\""
        else
            RESULT="$RESULT\"notion_connectivity\": \"error (HTTP $NOTION_TEST)\""
        fi
    else
        RESULT="$RESULT\"notion_connectivity\": \"no token\""
    fi
else
    RESULT="$RESULT\"notion_connectivity\": \"no .env file\""
fi

RESULT="$RESULT}"
echo "$RESULT"
