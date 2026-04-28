#!/bin/bash
# Bootstrap hook - loads memory on session start
# Run this at the beginning of every new session

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MEMORY_DIR="$(dirname "$SCRIPT_DIR")/memory"
SESSION_FILE="$MEMORY_DIR/sessions/2026-04-27.md"
CAPTURES_FILE="$MEMORY_DIR/sessions/session-capture.md"

echo "=== Memory Companion: Previous Session ==="

if [ -f "$SESSION_FILE" ]; then
    echo "--- Recent captures from today ---"
    tail -50 "$SESSION_FILE"
fi

if [ -f "$CAPTURES_FILE" ]; then
    echo ""
    echo "--- Unprocessed captures ---"
    cat "$CAPTURES_FILE"
fi

echo ""
echo "=== End of Memory ==="