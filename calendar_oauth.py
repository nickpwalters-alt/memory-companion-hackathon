from google.oauth2.credentials import Credentials
from google_auth_oauthlib.flow import InstalledAppFlow
from googleapiclient.discovery import build
from datetime import datetime, timedelta

SCOPES = ['https://www.googleapis.com/auth/calendar.events']

def get_calendar_service():
    # Run the OAuth flow to get credentials
    # This will open a browser for the user to log in
    flow = InstalledAppFlow.from_client_secrets_file(
        'credentials.json', SCOPES)
    credentials = flow.run_local_server(port=0)

    # Build the service
    service = build('calendar', 'v3', credentials=credentials)
    return service

def create_event():
    service = get_calendar_service()

    # Define event details
    now = datetime.utcnow()
    start_time = datetime(now.year, now.month, now.day, 17, 0, 0)
    end_time = start_time + timedelta(hours=1)

    event = {
        'summary': 'Dinner',
        'start': {
            'dateTime': start_time.isoformat() + 'Z',
            'timeZone': 'UTC',
        },
        'end': {
            'dateTime': end_time.isoformat() + 'Z',
            'timeZone': 'UTC',
        },
    }

    # Insert the event
    event = service.events().insert(calendarId='primary', body=event).execute()
    print(f'Event created: {event.get("htmlLink")}')

if __name__ == '__main__':
    create_event()