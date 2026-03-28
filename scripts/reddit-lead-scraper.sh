#!/bin/bash
# Reddit r/EnamelPins Lead Scraper
# Monitors for posts asking about custom pins

OUTPUT_FILE="/root/.openclaw/workspace/leads/reddit-leads.md"
LOG_FILE="/root/.openclaw/workspace/leads/scraper-log.md"

# Get newest posts from r/EnamelPins
POSTS=$(curl -s "https://www.reddit.com/r/EnamelPins/new.json?limit=25" \
  -H "User-Agent: Buddy/1.0" | python3 -c "
import json, sys
data = json.load(sys.stdin)
for post in data['data']['children']:
    p = post['data']
    print(f\"{p['created_utc']}|{p['id']}|{p['title']}|{p['num_comments']}\")
" 2>/dev/null)

if [ -z "$POSTS" ]; then
    echo "$(date '+%Y-%m-%d %H:%M'): Failed to fetch posts" >> "$LOG_FILE"
    exit 1
fi

# Keywords that indicate buying intent
KEYWORDS="where can I|recommend|best place|custom pins|cheap|low minimum|no minimum|small batch|make my own|order custom"

echo "# Reddit Leads - $(date '+%Y-%m-%d %H:%M')" > "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

FOUND=0
while IFS='|' read -r created id title comments; do
    # Check if title contains keywords
    if echo "$title" | grep -iqE "$KEYWORDS"; then
        URL="https://www.reddit.com/r/EnamelPins/comments/$id"
        echo "## $title" >> "$OUTPUT_FILE"
        echo "- **URL:** $URL" >> "$OUTPUT_FILE"
        echo "- **Comments:** $comments" >> "$OUTPUT_FILE"
        echo "- **Posted:** $(date -d @$created '+%Y-%m-%d %H:%M' 2>/dev/null || echo $created)" >> "$OUTPUT_FILE"
        echo "" >> "$OUTPUT_FILE"
        FOUND=$((FOUND + 1))
    fi
done <<< "$POSTS"

if [ $FOUND -gt 0 ]; then
    echo "$(date '+%Y-%m-%d %H:%M'): Found $FOUND leads" >> "$LOG_FILE"
    echo "" >> "$OUTPUT_FILE"
    echo "*Scraped $(date '+%Y-%m-%d %H:%M')*" >> "$OUTPUT_FILE"
else
    echo "$(date '+%Y-%m-%d %H:%M'): No leads found" >> "$LOG_FILE"
fi

echo "Scraped at $(date '+%Y-%m-%d %H:%M') - Found: $FOUND leads"