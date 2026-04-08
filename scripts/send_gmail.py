#!/usr/bin/env python3
"""Send email via Gmail SMTP"""
import smtplib
import os
from email.mime.text import MIMEText
from email.mime.multipart import Multipor_message

def send_email(to_email, subject, body):
    sender = os.getenv('GMAIL_SENDER', 'nickpwalters@gmail.com')
    password = os.getenv('GMAIL_APP_PASSWORD')
    
    if not password:
        print("ERROR: GMAIL_APP_PASSWORD not set in .env")
        return False
    
    msg = MIMEMultipart()
    msg['From'] = sender
    msg['To'] = to_email
    msg['Subject'] = subject
    msg.attach(MIMEText(body, 'plain'))
    
    try:
        server = smtplib.SMTP('smtp.gmail.com', 587)
        server.starttls()
        server.login(sender, password)
        server.sendmail(sender, to_email, msg.as_string())
        server.quit()
        print(f"Email sent to {to_email}")
        return True
    except Exception as e:
        print(f"Failed to send email: {e}")
        return False

if __name__ == "__main__":
    import sys
    if len(sys.argv) < 4:
        print("Usage: send_gmail.py <to_email> <subject> <body_file>")
        sys.exit(1)
    
    to_email = sys.argv[1]
    subject = sys.argv[2]
    with open(sys.argv[3], 'r') as f:
        body = f.read()
    
    send_email(to_email, subject, body)