#!/bin/bash
# Daemon that runs daily briefing at 7am EST (12:00 UTC)

BOT="/root/.openclaw/workspace"
LOG="$BOT/memory/cron.log"

while true; do
    CURRENT_UTC=$(date -u +%H%M)
    TODAY=$(date +%Y-%m-%d)
    
    # Run at 12:00 UTC (7am EST)
    if [ "$CURRENT_UTC" = "1200" ]; then
        echo "$(date) - Running daily briefing & SEO cron" >> $LOG
        
        # Generate briefing if not exists
        if [ ! -f "$BOT/briefings/$TODAY.md" ]; then
            echo "$(date) - Generating new briefing" >> $LOG
            # Would trigger briefing generation here
            # For now just log
        fi
        
        # SEO research - search trends
        echo "$(date) - Running SEO research" >> $LOG
        
        sleep 70  # Prevent double-run
    fi
    
    sleep 30  # Check every 30 seconds
done