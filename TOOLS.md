# TOOLS.md

Last updated: 2026-03-21

## Fast/Reliable (use me)
- Read/write local files (workspace, memory, briefings)
- Web search (single query, not chained)
- Code/scripts/utilities I can write to files
- Analysis and research on data you provide
- Documents that need your voice (using voice-profile.md)
- Thinking partner for decisions and strategy

## Slow/Fragile (avoid for now)
- Multi-step web browsing or scraping
- Long-running research chains (3+ steps)
- Complex tool chaining (can timeout or loop)
- Real-time visual workflows (image generation, mockup iteration)

## Quick Commands

| Phrase | Action |
|--------|--------|
| "sync to github" or "push changes" | Runs auto-commit.sh to backup workspace to GitHub |
| "refresh context" | Re-read MEMORY.md, USER.md, voice-profile.md |
| "add to working.md" | Append content to ~/workspace/working.md |

## How to Work With Me

**1. Scratch file pattern**
- Keep active work in ~/workspace/working.md or today.md
- We iterate there instead of relying on chat context
- Say "add to working.md" and I do it

**2. Refresh context**
- If I seem confused, say "refresh context"
- I re-read MEMORY.md, USER.md, voice-profile.md

**3. Batch async work**
- 3-4 research items at once = I work while you're away
- Don't wait realtime

**4. Document patterns**
- What works? Update this file.
- What broke? Note it here too.

## Agent Library & Skills

**Installed Skills** (in ~/workspace/skills/):
- seo-optimizer/ – SEO audits, meta tags, schema markup
- market-research/ – Competitor analysis, market sizing

**Update skills anytime:**
```bash
cd ~/agent-library && git pull
cp -r ~/agent-library/skills/<skill-name> ~/workspace/skills/
```

**Useful links:**
- Tutorials: https://heyron-ai.github.io/agent-library/tutorials/
- GitHub repo: https://github.com/heyron-ai/agent-library

## Voice Calibration Quick Ref
- No em dashes (signals AI)
- Include exclamation points in warm communications
- Lead with context, ask at the end
- Use "ie." and "etc." naturally
- Cut for succinctness
- Never "Best/Best wishes" — use "Thanks" or "Thank you"
## Available APIs (I have access to these)

**AgentMail**
- Inbox: heybuddy@agentmail.to
- API key: Bearer token available (am_us_...)
- Use curl or direct HTTP to send/receive emails
- Examples:
  - Send: POST to https://api.agentmail.to/v0/inboxes/heybuddy@agentmail.to/messages/send
  - Receive: GET https://api.agentmail.to/v0/inboxes/heybuddy@agentmail.to/messages

**Google Calendar**
- Credentials: ~/workspace/google-calendar-credentials.json
- User email: dmbwalters2010@gmail.com
- Use this email as calendarId for all operations

**Quick create event:**
```python
from google.oauth2 import service_account
from googleapiclient.discovery import build

creds = service_account.Credentials.from_service_account_file(
    '/root/.openclaw/workspace/google-calendar-credentials.json',
    scopes=['https://www.googleapis.com/auth/calendar'])
service = build('calendar', 'v3', credentials=creds)

event = {
    'summary': 'Event Title',
    'start': {'dateTime': '2026-04-03T19:00:00', 'timeZone': 'America/New_York'},
    'end': {'dateTime': '2026-04-03T20:00:00', 'timeZone': 'America/New_York'},
}
service.events().insert(calendarId='dmbwalters2010@gmail.com', body=event).execute()
```

