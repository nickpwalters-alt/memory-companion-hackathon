#!/bin/bash
# SEO Research using web_search for Nick's business niches

BOT="/root/.openclaw/workspace"
TODAY=$(date +%Y-%m-%d)
SEO_FILE="$BOT/memory/seo-research-$TODAY.md"

# Business niches to research
NICHES=(
    "custom enamel pins"
    "quilt club merchandise"
    "running club apparel"
    "Rochester NY clothing brand"
    "Buffalo Bills fan merchandise"
    "Finger Lakes decals stickers"
    "summer camps Rochester NY"
    "print on demand trends 2026"
)

echo "# SEO Research - $TODAY" > $SEO_FILE
echo "" >> $SEO_FILE
echo "Trending searches for Nick's business niches" >> $SEO_FILE
echo "" >> $SEO_FILE

for query in "${NICHES[@]}"; do
    echo "## $(echo $query | tr '[:lower:]' '[:upper:]')" >> $SEO_FILE
    echo "" >> $SEO_FILE
    
    # Use web_search to get results (works without API key)
    RESULT_JSON=$(web_search --query "$query" --count 5 2>&1)
    
    # Extract titles using simple grep
    echo "$RESULT_JSON" | grep -oP '(?<="title": ")[^"]+' | while read -r title; do
        echo "- $title" >> $SEO_FILE
    done
    
    echo "" >> $SEO_FILE
done

echo "SEO research saved to: $SEO_FILE"