#!/bin/bash
# Daily health check script for Buddy
# Runs checks and alerts Nick if anything wrong

LOGFILE="/var/log/buddy-daily-check.log"
mkdir -p "$(dirname "$LOGFILE")"

exec >> "$LOGFILE" 2>&1

echo "=== Running daily health check at $(date) ==="

# Initialize alert flag
ALERT=0

# 1. Website uptime checks
for site in thepinplace.com rocmafia.com nickwalters.com campsroc.com; do
    result=$(curl -o /dev/null -s -w "%{http_code} %{time_total}" "https://$site" 2>/dev/null)
    code=$(echo $result | cut -d' ' -f1)
    time=$(echo $result | cut -d' ' -f2)
    # Consider 200, 301, 302, etc as okay
    if [[ "$code" != "200" && "$code" != "301" && "$code" != "302" ]]; then
        echo "WARNING: $site returned $code"
        ALERT=1
    fi
    # Check if response time > 5 seconds (allow bc or awk)
    if [ -n "$time" ]; then
        is_slow=$(echo "$time > 5" | awk -v src='$' -l '{print (src > 5 ? "1" : "0")}' 2>/dev/null)
        # Actually use awk to compare
        is_slow=$(awk -v t="$time" 'BEGIN {print (t > 5 ? "1" : "0")}')
        if [ "$is_slow" = "1" ]; then
            echo "WARNING: $site responded in ${time}s (slow)"
            ALERT=1
        fi
    fi
done

# 2. Weather check (no severe weather)
weather=$(curl -s "https://wttr.in/Rochester?format=1" 2>/dev/null)
if echo "$weather" | grep -qiE "snow|storm|thunder|blizzard"; then
    echo "WARNING: Severe weather detected: $weather"
    ALERT=1
fi

# 3. Self health check (Buddy self-check)
if ! /home/openclaw/.openclaw/workspace/health-check.sh > /dev/null 2>&1; then
    echo "WARNING: Self health check failed"
    ALERT=1
fi

# 4. Sync health check
if ! /home/openclaw/.openclaw/workspace/scripts/sync-health-check.sh > /dev/null 2>&1; then
    echo "WARNING: Sync health check failed"
    ALERT=1
fi

# 5. Web search test - skip for now (may require API key)

# Final result
if [ $ALERT -eq 0 ]; then
    echo "All daily checks passed."
else
    echo "ALERT: Some checks failed!"
    # Send alert to Nick via Telegram
    /usr/local/bin/openclaw message send --channel telegram --target 8788843141 --message "⚠️ Daily Health Check Alert: Issues detected! Check logs."
fi

echo "=== Completed at $(date) ==="