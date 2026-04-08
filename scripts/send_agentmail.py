#!/usr/bin/env python3
"""Send email via AgentMail API using urllib"""
import os
import json
import sys
from urllib.request import Request, urlopen
from urllib.error import URLError

def send_via_agentmail(to_email, subject, body):
    api_key = os.getenv('AGENTMAIL_API_KEY')
    if not api_key:
        print("ERROR: AGENTMAIL_API_KEY not set")
        return False
    
    from_inbox = "heybuddy@agentmail.to"
    url = "https://api.agentmail.io/v1/inboxes/messages/send"
    
    payload = json.dumps({
        "from": from_inbox,
        "to": to_email,
        "subject": subject,
        "text": body
    }).encode('utf-8')
    
    req = Request(url, data=payload, headers={
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json"
    })
    
    try:
        with urlopen(req, timeout=30) as resp:
            result = resp.read().decode()
            if resp.status in [200, 201]:
                print(f"Email sent successfully to {to_email}")
                return True
            else:
                print(f"Failed: {resp.status} - {result}")
                return False
    except URLError as e:
        print(f"Error: {e}")
        return False

if __name__ == "__main__":
    if len(sys.argv) < 4:
        print("Usage: send_agentmail.py <to_email> <subject> <body_file>")
        sys.exit(1)
    
    to_email = sys.argv[1]
    subject = sys.argv[2]
    with open(sys.argv[3], 'r') as f:
        body = f.read()
    
    send_via_agentmail(to_email, subject, body)