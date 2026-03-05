# BUDDY HEALTH CHECK

Self-monitoring routine for assistant performance and continuity.

## What This Checks

### 1. Memory Integrity
- Verify MEMORY.md is readable
- Check last session notes exist
- Confirm file permissions

### 2. Context Awareness  
- Verify USER.md loaded
- Confirm SOUL.md personality active
- Check TOOLS.md reference available

### 3. Workspace Health
- Verify write access to workspace
- Confirm memory/ directory exists
- Check disk space (basic)

### 4. Tool Availability
- Verify exec commands work
- Confirm file operations functional
- Test memory recall system

### 5. Session Continuity
- Check if prior conversation context maintained
- Verify no system errors logged
- Confirm response generation normal

### 6. AI Tool Status
External tools I have access to:
- **web_search:** Requires Brave API key (currently: unavailable)
- **browser:** Available
- **memory_search:** Available
- **exec:** Available
- **file operations:** Available
- **message:** Available (if channels configured)

## How to Run

**Manual trigger:**
"Run a health check on yourself" or "Check your status"

**Automatic:**
Runs every 4 hours during active sessions

## What Success Looks Like

```
✓ Memory: 15 entries found
✓ Context: USER.md + SOUL.md loaded  
✓ Workspace: Write access confirmed
✓ Tools: All functional
✓ Session: Operating normally

Status: HEALTHY
```

## Recovery Actions

If issues detected:
1. Reload core files (SOUL.md, USER.md)
2. Verify file system access
3. Report specific failures to user
4. Document in memory/YYYY-MM-DD.md

## Success Metrics

- Response time < 5 seconds for simple queries
- File operations succeed 100%
- Memory recall returns results
- No error loops or timeouts

---

Last health check: [AUTO-UPDATED]
Status: [AUTO-UPDATED]
