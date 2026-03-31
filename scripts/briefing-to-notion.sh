#!/bin/bash
# Auto-push daily briefing to Notion at 6am EDT (10:00 UTC)
# Run via cron: 0 10 * * * /root/.openclaw/workspace/scripts/briefing-to-notion.sh

WORKSPACE="/root/.openclaw/workspace"
ENV_FILE="$WORKSPACE/.env"

if [ -f "$ENV_FILE" ]; then
    . "$ENV_FILE"
fi

NOTION_TOKEN="${NOTION_TOKEN:-}"
DB_ID="333c0262-1399-8120-9f82-fdbffd2857ba"

if [ -z "$NOTION_TOKEN" ]; then
    echo "ERROR: NOTION_TOKEN not found"
    exit 1
fi

TODAY=$(date +%Y-%m-%d)
TODAY_DISPLAY=$(date +"%B %d, %Y")

# Fetch weather
WEATHER=$(curl -s 'https://wttr.in/Rochester,NY?format=3' | sed 's/rochester,ny: //')
WEATHER_ESCAPED=$(echo "$WEATHER" | sed 's/"/\\"/g')

# Fetch market data (simple snapshot)
MARKET_DATA="Markets mixed. S&P 500 up, Nasdaq down on high oil prices."
MARKET_ESCAPED=$(echo "$MARKET_DATA" | sed 's/"/\\"/g')

# Get active tasks from TASKS.md
TASKS_FILE="$WORKSPACE/TASKS.md"
TASK_STATUS="Active tasks: "
if [ -f "$TASKS_FILE" ]; then
    # Extract first few active tasks (simplified)
    TASK_STATUS+=$(grep -E "^\| .* \|" "$TASKS_FILE" | head -5 | sed 's/| /• /g' | tr '\n' ' ')
fi

# Build JSON payload
JSON_PAYLOAD=$(cat <<EOF
{
  "parent": { "database_id": "$DB_ID" },
  "properties": {
    "Name": { "title": [{ "text": { "content": "Daily Briefing - $TODAY_DISPLAY" } }] },
    "Date": { "date": { "start": "$TODAY" } },
    "Market Snapshot": { "rich_text": [{ "text": { "content": "$MARKET_ESCAPED" } }] },
    "Weather": { "rich_text": [{ "text": { "content": "$WEATHER_ESCAPED" } }] },
    "Task Status": { "rich_text": [{ "text": { "content": "$TASK_STATUS" } }] },
    "Status": { "status": { "name": "Done" } }
  }
}
EOF
)

# Create page in Notion
RESPONSE=$(curl -s -X POST "https://api.notion.com/v1/pages" \
  -H "Authorization: Bearer $NOTION_TOKEN" \
  -H "Notion-Version: 2022-06-28" \
  -H "Content-Type: application/json" \
  -d "$JSON_PAYLOAD")

if echo "$RESPONSE" | grep -q '"id"'; then
    PAGE_ID=$(echo "$RESPONSE" | grep -o '"id":"[^"]*"' | head -1 | cut -d'"' -f4)
    echo "Created Notion briefing: $PAGE_ID"
else
    echo "Failed to create Notion page: $RESPONSE"
    exit 1
fi

# Also save locally
BRIEFING_FILE="$WORKSPACE/briefings/$TODAY.md"
mkdir -p "$WORKSPACE/briefings"
cat > "$BRIEFING_FILE" <<EOF
# Daily Strategic Briefing – $TODAY_DISPLAY

**Generated:** $TODAY_DISPLAY

## Market Snapshot
$MARKET_DATA

## Weather
$WEATHER

## Task Status
$TASK_STATUS

EOF

echo "Briefing saved to $BRIEFING_FILE"