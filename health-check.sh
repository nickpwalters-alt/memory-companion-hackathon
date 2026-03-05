#!/bin/bash
# Buddy Health Check Script
# Run this to verify assistant functionality

echo "=== BUDDY HEALTH CHECK ==="
echo "Timestamp: $(date)"
echo ""

# Check 1: Core files readable
echo -n "✓ Core files: "
if [ -r ~/.openclaw/workspace/SOUL.md ] && [ -r ~/.openclaw/workspace/USER.md ] && [ -r ~/.openclaw/workspace/MEMORY.md ]; then
    echo "PASS"
else
    echo "FAIL - Missing core files"
fi

# Check 2: Workspace writeable
echo -n "✓ Write access: "
if touch ~/.openclaw/workspace/.health-test 2>/dev/null; then
    rm ~/.openclaw/workspace/.health-test
    echo "PASS"
else
    echo "FAIL"
fi

# Check 3: Memory directory
echo -n "✓ Memory directory: "
if [ -d ~/.openclaw/workspace/memory ]; then
    COUNT=$(ls ~/.openclaw/workspace/memory/*.md 2>/dev/null | wc -l)
    echo "PASS ($COUNT files)"
else
    echo "FAIL - Directory missing"
fi

# Check 4: Tool execution
echo -n "✓ Tool execution: "
if command -v curl >/dev/null 2>&1; then
    echo "PASS"
else
    echo "WARNING - curl missing"
fi

# Check 5: Recent activity
echo -n "✓ Recent session: "
if [ -f ~/.openclaw/workspace/memory/$(date +%Y-%m-%d).md ]; then
    echo "PASS (today)"
else
    LAST=$(ls -t ~/.openclaw/workspace/memory/*.md 2>/dev/null | head -1 | xargs basename 2>/dev/null)
    if [ -n "$LAST" ]; then
        echo "WARNING - Last: $LAST"
    else
        echo "WARNING - No session files"
    fi
fi

# Check 6: AI Tool Status (documented, not tested via bash)
echo ""
echo "=== AI TOOL STATUS ==="
echo "Note: These are external API dependencies"
echo "  web_search:   NEEDS BRAVE_API_KEY"
echo "  browser:      Available"
echo "  memory:       Available"
echo "  exec/files:   Available"

echo ""
echo "=== END HEALTH CHECK ==="
