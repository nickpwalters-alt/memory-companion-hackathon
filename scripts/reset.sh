#!/bin/bash
# Reset message counter for new session

SESSION_FILE="$(dirname "$0")/../memory/sessions/current.count"
echo "0" > "$SESSION_FILE"
echo "Counter reset for new session"