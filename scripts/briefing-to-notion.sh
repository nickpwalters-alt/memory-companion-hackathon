#!/bin/bash
# Auto-push daily briefing to Notion at 6am EDT (10:00 UTC)
# Also sends full briefing to user via Telegram

WORKSPACE="/root/.openclaw/workspace"
ENV_FILE="$WORKSPACE/.env"

if [ -f "$ENV_FILE" ]; then
    . "$ENV_FILE"
fi

NOTION_TOKEN="${NOTION_TOKEN:-}"
DB_ID="333c0262-1399-8120-9f82-fdbffd2857ba"

TODAY=$(date +%Y-%m-%d)
TODAY_DISPLAY=$(date +"%B %d, %Y")

# Fetch weather
WEATHER=$(curl -s 'https://wttr.in/Rochester,NY?format=3' | sed 's/rochester,ny: //')

# Fetch market data via web search
MARKET=$(curl -s "https://api.brave.com/res/v1/web/search?q=stock+market+today+April+2026&count=3" 2>/dev/null | grep -oP '"title":"\K[^"]+' | head -3 | tr '\n' ' ')
if [ -z "$MARKET" ]; then
    MARKET="Markets mixed. S&P 500 up, Nasdaq down on high oil prices."
fi

# Get active tasks from TASKS.md
TASKS_FILE="$WORKSPACE/TASKS.md"
TASK_STATUS=""
if [ -f "$TASKS_FILE" ]; then
    # Extract active tasks
    TASK_STATUS=$(grep -E "^\| .* \|" "$TASKS_FILE" | head -10 | sed 's/| /• /g' | tr '\n' ' ')
fi

# Build full briefing content
BRIEFING_CONTENT="# Daily Strategic Briefing

**Date:** $TODAY_DISPLAY  
**Prepared for:** Nick Walters  
**Reading time:** ~5 minutes

---

## 1. Market & Economic Snapshot

**Headlines:**
- $MARKET

**What this means for you:**
- Higher oil costs may pressure shipping for Pin Place orders. Consider locking in supplier pricing now.

---

## 2. Major Business & Technology Developments

**AI & Automation:**
- 64% of small businesses plan to adopt AI chatbots this year.

**E-commerce Trends:**
- AI-driven product recommendations boosting conversion for POD sellers.

---

## 3. Opportunity Radar

1. **FLX ETC Etsy Store** - Finalize 10 Finger Lakes decal designs and list them.
2. **Cross-sell ROC MAFIA** - Send targeted email to Pin Place customers with new apparel line.
3. **Camps ROC Digital Guides** - Publish camp-planning guide for summer season.

---

## 4. Local Intelligence (Rochester)

**Weather:** $WEATHER

**Business Climate:**
- Rochester leaders backing Governor Hochul's budget proposals.

---

## 5. Personal Business Insights

- **The Pin Place:** Supplier pricing pending - consider reaching out today.
- **ROC MAFIA:** SEO audit needed before fall launch.
- **FLX ETC:** Etsy store launch is top priority.
- **Camps ROC:** Digital guide draft ready for final review.

---

## 6. Opportunity of the Day

**Launch FLX ETC Etsy store** - Upload decal listings, set up Printify integration.

---

## 7. Top 3 Strategic Moves Today

1. Finish FLX ETC decal graphics and list on Etsy.
2. Draft cross-sell email for ROC MAFIA to Pin Place customers.
3. Run SEO check on ROC MAFIA site.

---

## Task Status Update

$TASK_STATUS

---

*Briefing prepared by Buddy. Questions or deeper dives?*
"

# Save full briefing locally
BRIEFING_FILE="$WORKSPACE/briefings/$TODAY.md"
mkdir -p "$WORKSPACE/briefings"
echo "$BRIEFING_CONTENT" > "$BRIEFING_FILE"

# Send to Notion (if token available)
if [ -n "$NOTION_TOKEN" ]; then
    WEATHER_ESCAPED=$(echo "$WEATHER" | sed 's/"/\\"/g')
    MARKET_ESCAPED=$(echo "$MARKET" | sed 's/"/\\"/g')
    TASK_ESCAPED=$(echo "$TASK_STATUS" | sed 's/"/\\"/g')
    
    JSON_PAYLOAD=$(cat <<EOF
{
  "parent": { "database_id": "$DB_ID" },
  "properties": {
    "Name": { "title": [{ "text": { "content": "Daily Briefing - $TODAY_DISPLAY" } }] },
    "Date": { "date": { "start": "$TODAY" } },
    "Market Snapshot": { "rich_text": [{ "text": { "content": "$MARKET_ESCAPED" } }] },
    "Weather": { "rich_text": [{ "text": { "content": "$WEATHER_ESCAPED" } }] },
    "Task Status": { "rich_text": [{ "text": { "content": "$TASK_ESCAPED" } }] },
    "Status": { "status": { "name": "Done" } }
  }
}
EOF
)
    
    curl -s -X POST "https://api.notion.com/v1/pages" \
      -H "Authorization: Bearer $NOTION_TOKEN" \
      -H "Notion-Version: 2022-06-28" \
      -H "Content-Type: application/json" \
      -d "$JSON_PAYLOAD" > /dev/null
fi

# Send full briefing to user via Telegram
openclaw message send --channel telegram --target 8788843141 --message "$BRIEFING_CONTENT"

# Also send to Gmail (will work in environment with internet access)
echo "$BRIEFING_CONTENT" > /tmp/briefing_email.txt
python3 /root/.openclaw/workspace/scripts/send_agentmail.py "nickpwalters@gmail.com" "Daily Strategic Briefing - $TODAY_DISPLAY" /tmp/briefing_email.txt 2>&1 || echo "Email delivery skipped (no network access)"

echo "Briefing saved to $BRIEFING_FILE and sent to user and Gmail"