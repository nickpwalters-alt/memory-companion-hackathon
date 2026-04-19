const fs = require('fs');
const https = require('https');

const b64 = fs.readFileSync('/home/openclaw/.openclaw/media/inbound/file_52---7dc44969-e9bd-44ae-8138-6b41e681ddfb.jpg').toString('base64');

const payload = {
  to: 'info@fulinhan.com',
  subject: 'Custom Die-Cut Embroidered Patch Quote Request',
  text: `Hi,

I'm looking to expand into custom embroidered patches and wanted to confirm whether this is something you can produce alongside pins.

I've attached my buffalo silhouette logo for reference. I'm specifically interested in a die-cut (contour-cut) embroidered patch that follows the exact outline of the buffalo, with no background fabric.

Here are the specifications I'm looking for:

Patch details:
- Patch type: Embroidered
- Cut: Die-cut / contour cut to the logo shape
- Edge: Satin stitch border following the silhouette
- Backing: Heat-seal backing preferred (sew-on also acceptable)
- Colors: Solid red buffalo (single color embroidery)
- Background: None (patch shape follows the buffalo perimeter)

Sizes (both to be produced):
- Small / icon size: approx. 1.25 inches wide
- Large / hat-front size: approx. 3 inches wide

Quantities:
- Initial estimate: 100-300 pieces per size (open to your MOQ guidance)

Could you please let me know:
1. If you can produce this type of die-cut embroidered patch
2. Any recommendations on minimum size, edge finish, or durability for this silhouette
3. Pricing for each size and quantity
4. Sample and production lead times

Thank you, and I look forward to hearing your thoughts.

Best regards,
Nick`,
  attachments: [{filename: 'buffalo-logo.jpg', content: b64, content_type: 'image/jpeg'}]
};

const data = JSON.stringify(payload);

const req = https.request({
  hostname: 'api.agentmail.to',
  path: '/v0/inboxes/heybuddy@agentmail.to/messages/send',
  method: 'POST',
  headers: {
    'Authorization': 'Bearer am_us_28ccd3baf6554af61c7e92ab4470a2eb21a5eb59fada21589fd2c38f64875583',
    'Content-Type': 'application/json',
    'Content-Length': data.length
  }
}, res => {
  let body = '';
  res.on('data', chunk => body += chunk);
  res.on('end', () => console.log(body));
});

req.write(data);
req.end();