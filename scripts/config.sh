#!/bin/bash
# Config file for Memory Companion

THRESHOLD=40
SESSION_FILE="$(dirname "$0")/../memory/sessions/current.count"
CONFIG_FILE="$(dirname "$0")/../memory/companion.conf"

# Read threshold from config if exists, otherwise default to 40
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
fi

case "$1" in
    get)
        echo "Threshold: $THRESHOLD"
        ;;
    set)
        if [ -z "$2" ]; then
            echo "Usage: memory-companion config set <number>"
            exit 1
        fi
        THRESHOLD="$2"
        echo "THRESHOLD=$THRESHOLD" > "$CONFIG_FILE"
        echo "Threshold set to $THRESHOLD"
        ;;
    *)
        echo "Usage: memory-companion config get|set <number>"
        ;;
esac