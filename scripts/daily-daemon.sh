#!/bin/bash
# Daemon that runs daily briefing, SEO research, and health checks at 7am EST (12:00 UTC)

BOT="/root/.openclaw/workspace"
LOG="$BOT/memory/cron.log"

while true; do
    CURRENT_UTC=$(date -u +%H%M)
    TODAY=$(date +%Y-%m-%d)
    
    # Run at 12:00 UTC (7am EST)
    if [ "$CURRENT_UTC" = "1200" ]; then
        echo "$(date) - Running daily briefing, SEO, and health check" >> $LOG
        
        # Generate and send briefing
        echo "$(date) - Generating and sending briefing" >> $LOG
        bash "$BOT/scripts/briefing-to-notion.sh" >> $LOG 2>&1
        
        # Run health check
        echo "$(date) - Running health checks" >> $LOG
        bash "$BOT/scripts/sync-health-check.sh" >> $LOG 2>&1
        bash "$BOT/health-check.sh" >> $LOG 2>&1
        
        # SEO research - search trends
        echo "$(date) - Running SEO research" >> $LOG
        
        sleep 70  # Prevent double-run
    fi
    
    sleep 30  # Check every 30 seconds
done