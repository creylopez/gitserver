#!/usr/bin/env python3
import smtplib
import sys
from email.mime.multipart import MIMEMultipart
from email.mime.base import MIMEBase
from email.mime.text import MIMEText
from email import encoders

SMTP_HOST = "smtp.mail.yahoo.com"
SMTP_PORT = 587
SMTP_USER = "creylopez@yahoo.es"
SMTP_PASS = "oewalyulcerftukd"

rcpt = sys.argv[1]
subject = sys.argv[2]
body = sys.argv[3] if len(sys.argv) > 3 else ""

msg = MIMEMultipart()
msg["From"] = SMTP_USER
msg["To"] = rcpt
msg["Subject"] = subject
msg.attach(MIMEText(body))

if len(sys.argv) > 4:
    with open(sys.argv[4], "rb") as f:
        part = MIMEBase("application", "zip")
        part.set_payload(f.read())
        encoders.encode_base64(part)
        import os
        part.add_header("Content-Disposition", "attachment", filename=os.path.basename(sys.argv[4]))
        msg.attach(part)

with smtplib.SMTP(SMTP_HOST, SMTP_PORT) as s:
    s.starttls()
    s.login(SMTP_USER, SMTP_PASS)
    s.send_message(msg)
