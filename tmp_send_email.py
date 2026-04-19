#!/usr/bin/env python3
import os
import base64
import mimetypes
from pathlib import Path
from agentmail import AgentMail

api_key = os.getenv('AGENTMAIL_API_KEY')
client = AgentMail(api_key=api_key)

# Attachment
file_path = "/home/openclaw/.openclaw/media/inbound/file_52---7dc44969-e9bd-44ae-8138-6b41e681ddfb.jpg"
with open(file_path, 'rb') as f:
    content = base64.b64encode(f.read()).decode('utf-8')
content_type, _ = mimetypes.guess_type(file_path)
attachments = [{
    'filename': Path(file_path).name,
    'content': content,
    'content_type': content_type or 'application/octet-stream'
}]

text = """Hi,

I'm looking to expand into custom embroidered patches and wanted to confirm whether this is something you're able to produce alongside pins.

I've attached my buffalo silhouette logo for reference. I'm specifically interested in a die-cut (contour-cut) embroidered patch that follows the exact outline of the buffalo, with no background fabric.

Here are the specifications I'm looking for:

Patch details:
• Patch type: Embroidered
• Cut: Die-cut / contour cut to the logo shape
• Edge: Satin stitch border following the silhouette
• Backing: Heat-seal backing preferred (sew-on also acceptable)
• Colors: Solid red buffalo (single color embroidery)
• Background: None (patch shape follows the buffalo perimeter)

Sizes (both to be produced):
• Small / icon size: approx. 1.25 inches wide
• Large / hat-front size: approx. 3 inches wide

Quantities:
• Initial estimate: 100–300 pieces per size (open to your MOQ guidance)

Could you please let me know:
1. If you can produce this type of die-cut embroidered patch
2. Any recommendations on minimum size, edge finish, or durability for this silhouette
3. Pricing for each size and quantity
4. Sample and production lead times

Thank you, and I look forward to hearing your thoughts.

Best regards,
Nick"""

response = client.inboxes.messages.send(
    inbox_id="heybuddy@agentmail.to",
    to="info@fulinhan.com",
    subject="Custom Die-Cut Embroidered Patch Quote Request",
    text=text,
    attachments=attachments
)

print(f"Email sent! Message ID: {response.message_id}")