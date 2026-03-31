#!/bin/bash
# Daemon to trigger daily briefing at 6am EDT (10:00 UTC)

SCRIPT="/root/.openclaw/workspace/scripts/briefing-to-notion.sh"
LOG="/root/.openclaw/workspace/memory/cron.log"

while true; do
    CURRENT_UTC=$(date -u +%H%M)
    if [ "$CURRENT_UTC" = "1000" ]; then
        echo "$(date) - Running automated briefing" >> "$LOG"
        bash "$SCRIPT" >> "$LOG" 2>&1
        echo "$(date) - Briefing complete" >> "$LOG"
    fi
    sleep 60
done