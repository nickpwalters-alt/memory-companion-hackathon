import os
from google.oauth2 import service_account
from googleapiclient.discovery import build
from datetime import datetime, timedelta

# Load credentials
SERVICE_ACCOUNT_FILE = "/root/.openclaw/workspace/google-calendar-credentials.json"
USER_EMAIL = "dmbwalters2010@gmail.com" # From .env or memory
CALENDAR_ID = USER_EMAIL # For user's main calendar

def create_calendar_event(summary, start_time_str, end_time_str):
    """Creates a Google Calendar event."""
    try:
        creds = service_account.Credentials.from_service_account_file(
            SERVICE_ACCOUNT_FILE,
            scopes=["https://www.googleapis.com/auth/calendar.events"],
            # subject=USER_EMAIL,  # Removed to test direct access
        )

        service = build("calendar", "v3", credentials=creds)

        event = {
            "summary": summary,
            "start": {"dateTime": start_time_str, "timeZone": "UTC"},
            "end": {"dateTime": end_time_str, "timeZone": "UTC"},
        }

        created_event = service.events().insert(calendarId=CALENDAR_ID, body=event).execute()
        return f"Event created: {created_event.get('htmlLink')}"
    except Exception as e:
        return f"Error creating event: {e}"

if __name__ == "__main__":
    # Example usage: Create an event for today at 5 PM UTC, lasting 1 hour
    event_summary = "Dinner"
    # Use today's date, and set time to 5 PM UTC
    now = datetime.utcnow()
    start_time = datetime(now.year, now.month, now.day, 17, 0, 0) # 5 PM UTC
    end_time = start_time + timedelta(hours=1) # Event lasts 1 hour

    start_time_str = start_time.isoformat() + "Z"  # ISO format with Z for UTC
    end_time_str = end_time.isoformat() + "Z"

    print(create_calendar_event(event_summary, start_time_str, end_time_str))
