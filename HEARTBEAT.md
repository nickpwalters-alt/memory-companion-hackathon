# HEARTBEAT.md

## Daily Strategic Briefing (6:45 AM EST)

**CRITICAL:** At 11:45 UTC (6:45 AM EST), generate and send the Daily Strategic Briefing.

### Briefing Requirements:
- Generate fresh briefing following `/root/.openclaw/workspace/briefings/TEMPLATE.md` structure
- Save to `/root/.openclaw/workspace/briefings/YYYY-MM-DD.md`
- **Read TASKS.md and include task status update section**
- Send complete briefing to user via message
- Include: Market snapshot, business/tech developments, opportunity radar, local intelligence, personal business insights, opportunity of the day, top 3 strategic moves, task status

### Research Sources:
- Market data: web search for stocks, oil, economic indicators
- Business trends: ecommerce, AI, entrepreneurship news
- Local: Rochester NY weather, regional business news
- Personal: Reference MEMORY.md and TASKS.md for active projects and context

---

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

### 4. Web Search Status
Test web search functionality with a simple query (e.g., "test").

Alert if: Web search returns API error (Brave API key invalid, service down, etc.)
Skip alert if: Search returns valid results

Purpose: Let user know when web-dependent tasks won't work before they start them.

## How Often
Once per day, morning (pick ~8-9 AM based on last check time).

### 5. AgentMail Inbox Check
Check heybuddy@agentmail.to for new emails:
- Use AgentMail API: GET https://api.agentmail.to/v0/inboxes/heybuddy@agentmail.to/messages?limit=10
- Filter for received messages (labels include "received")
- Flag any business-relevant emails (e.g., supplier quotes, orders, newsletters) for review.

Alert if: New messages from suppliers or potential leads (not just newsletters).
Skip alert if: Only newsletters or low-priority mail.

### 6. Backup & Sync Health Check
Run `/root/.openclaw/workspace/scripts/sync-health-check.sh` to verify:
- GitHub sync status (uncommitted changes, last push time)
- Notion API connectivity

Alert if: 
- Uncommitted changes exist (>24h stale)
- Last push was >24 hours ago
- Notion API unreachable

Skip alert if: All systems synced and healthy

Auto-sync: If uncommitted changes detected, run `auto-commit.sh` to push to GitHub.

## Alerting Rules
**ALWAYS alert the user if ANY check shows issues.** Do not skip alerting — the user explicitly requested to be notified when "something is out of whack."

Alert via: Reply to the heartbeat with the specific issues found.

## State Tracking
Use memory/heartbeat-state.json to track last check times and avoid duplicate alerts.
6am EST daily briefing to Notion
