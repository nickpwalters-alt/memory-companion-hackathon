#!/bin/bash
# Sync GitHub files to Notion
# Reads TASKS.md and updates Notion databases

WORKSPACE="/root/.openclaw/workspace"
ENV_FILE="$WORKSPACE/.env"

if [ -f "$ENV_FILE" ]; then
    . "$ENV_FILE"
fi

NOTION_TOKEN="${NOTION_TOKEN:-}"
PIN_PLACE_PAGE_ID="${NOTION_PIN_PLACE_PAGE_ID:-}"

if [ -z "$NOTION_TOKEN" ] || [ -z "$PIN_PLACE_PAGE_ID" ]; then
    echo "ERROR: Notion credentials not found in .env"
    exit 1
fi

# Database IDs (from initial scan)
ACTIVITY_LOG_DB="d5648f96-6b4d-4501-889d-78d3707faef3"

# Function to create a task in Notion Activity Log
create_activity() {
    local title="$1"
    local status="$2"
    local notes="$3"
    local due_date="$4"
    
    # Build the JSON payload
    local json_payload
    json_payload=$(cat <<EOF
{
    "parent": { "database_id": "$ACTIVITY_LOG_DB" },
    "properties": {
        "Name": {
            "title": [{ "text": { "content": "$title" } }]
        },
        "Status": {
            "select": { "name": "$status" }
        }
    }
}
EOF
)
    
    # Add date if provided
    if [ -n "$due_date" ] && [ "$due_date" != "TBD" ] && [ "$due_date" != "Ongoing" ]; then
        # Try to parse date, skip if invalid
        if [[ "$due_date" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2} ]]; then
            json_payload=$(echo "$json_payload" | sed "s/}$/, \"Date\": { \"date\": { \"start\": \"$due_date\" } } }/")
        fi
    fi
    
    # Call Notion API
    curl -s -X POST "https://api.notion.com/v1/pages" \
        -H "Authorization: Bearer $NOTION_TOKEN" \
        -H "Notion-Version: 2022-06-28" \
        -H "Content-Type: application/json" \
        -d "$json_payload"
}

# Parse TASKS.md and sync events/opportunities
echo "Syncing events and opportunities to Notion..."

# Extract event opportunities section
if grep -q "Event & Engagement Opportunities" "$WORKSPACE/TASKS.md"; then
    echo "Found events section in TASKS.md"
    # TODO: Parse markdown table and sync each row
    # For now, just log that we found it
fi

# TODO: Parse active tasks and sync to appropriate database

echo "Sync complete"
