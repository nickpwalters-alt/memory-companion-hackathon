#!/bin/bash
# Increment message counter and check threshold
# Auto-resets after 30 minutes of inactivity

SCRIPT_DIR="$(dirname "$0")"
SESSION_DIR="$SCRIPT_DIR/../memory/sessions"
CONFIG_FILE="$SCRIPT_DIR/../memory/companion.conf"

mkdir -p "$SESSION_DIR"
SESSION_FILE="$SESSION_DIR/current.count"
TIMESTAMP_FILE="$SESSION_DIR/last_activity.txt"

# Default threshold
THRESHOLD=40
INACTIVE_MINUTES=30

# Load custom threshold if exists
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
fi

# Create session file if not exists
if [ ! -f "$SESSION_FILE" ]; then
    echo "0" > "$SESSION_FILE"
fi

# Check inactivity - reset if >30 min since last message
if [ -f "$TIMESTAMP_FILE" ]; then
    LAST=$(cat "$TIMESTAMP_FILE")
    NOW=$(date +%s)
    ELAPSED=$(( (NOW - LAST) / 60 ))
    if [ "$ELAPSED" -gt "$INACTIVE_MINUTES" ]; then
        echo "0" > "$SESSION_FILE"
        echo "Session reset after $ELAPSED minutes inactive"
    fi
fi

# Update timestamp
date +%s > "$TIMESTAMP_FILE"

# Read current count
COUNT=$(cat "$SESSION_FILE")
COUNT=$((COUNT + 1))

# Write new count
echo "$COUNT" > "$SESSION_FILE"

# Check if threshold reached
if [ "$COUNT" -eq "$THRESHOLD" ]; then
    echo "REMIND"
    exit 0
fi

echo "OK:$COUNT"