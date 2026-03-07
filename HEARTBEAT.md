# HEARTBEAT.md

## Daily Checks (Morning)

### 1. Website Uptime
Check these sites are up and responding:
- https://thepinplace.com
- https://rocmafia.com
- https://nickwalters.com
- https://campsroc.com

Alert if: Any site is down or slow (>5s response).
Skip alert if: All sites healthy.

### 2. Weather
Get weather for Rochester, NY.
Alert if: Severe weather (storms, snow, etc.).
Skip alert if: Normal conditions.

### 3. Buddy Self-Health Check
Run internal health check:
- Verify core files readable (SOUL.md, USER.md, MEMORY.md)
- Confirm workspace write access
- Check memory directory integrity
- Validate tool availability

Alert if: Any check fails or shows WARNING
Skip alert if: All checks PASS

Run via: `bash health-check.sh` or read HEALTH-CHECK.md

## How Often
Once per day, morning (pick ~8-9 AM based on last check time).

### 4. GitHub Sync Check
Check if workspace has uncommitted changes. If yes:
- Stage all changes (`git add -A`)
- Commit with timestamp (`Auto-sync: YYYY-MM-DD HH:MM`)
- Push to origin/main

Alert if: Push fails or merge conflicts detected
Skip alert if: No uncommitted changes or sync successful

## State Tracking
Use memory/heartbeat-state.json to track last check times and avoid duplicate alerts.
