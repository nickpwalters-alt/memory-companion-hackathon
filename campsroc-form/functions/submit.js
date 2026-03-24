const fetch = require('node-fetch');
const FormData = require('form-data');

exports.handler = async (event) => {
  try {
    if (event.httpMethod !== 'POST') return { statusCode: 405, body: 'Method Not Allowed' };
    const boundary = (event.headers['content-type'] || event.headers['Content-Type']).split('boundary=')[1];
    // For simplicity, use a lightweight parser for x-www-form-urlencoded or multipart handled by Netlify
    // Here we'll parse as text fallback and extract fields via regex since full multipart parsing is heavy.
    const body = event.body;
    // NOTE: In a production deploy, use a proper multipart parser (busboy/multiparty) in the function.

    // Quick extraction for typical form fields (not robust)
    const getField = (name) => {
      const m = body.match(new RegExp(name + "\\\r\\\n\\\r\\\n([\\s\\S]*?)\\\r\\\n--"));
      return m ? m[1].trim() : '';
    }

    const data = {
      program_name: getField('name="program_name"') || '',
      short_desc: getField('name="short_desc"') || '',
      full_desc: getField('name="full_desc"') || '',
      dates: getField('name="dates"') || '',
      location: getField('name="location"') || '',
      age_range: getField('name="age_range"') || '',
      price: getField('name="price"') || '',
      registration_link: getField('name="registration_link"') || '',
      contact_email: getField('name="contact_email"') || '',
      insurance_link: getField('name="insurance_link"') || '',
      photo_url: getField('name="photo_url"') || '',
      notes: getField('name="notes"') || ''
    };

    // Create Notion page
    const notionToken = process.env.NOTION_TOKEN;
    const notionDb = process.env.NOTION_DATABASE_ID;
    if (!notionToken || !notionDb) return { statusCode: 500, body: 'Notion not configured' };

    const notionRes = await fetch('https://api.notion.com/v1/pages', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${notionToken}`,
        'Notion-Version': '2022-06-28',
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        parent: { database_id: notionDb },
        properties: {
          Name: { title: [{ text: { content: data.program_name || 'Unnamed Program' } }] },
          Short: { rich_text: [{ text: { content: data.short_desc || '' } }] },
          Status: { select: { name: 'Draft' } },
          Contact: { rich_text: [{ text: { content: data.contact_email || '' } }] }
        },
        children: [
          { object: 'block', type: 'paragraph', paragraph: { rich_text: [{ type: 'text', text: { content: data.full_desc || '' } }] } }
        ]
      })
    });

    if (!notionRes.ok) {
      const txt = await notionRes.text();
      return { statusCode: 500, body: 'Notion API error: ' + txt };
    }
    const notionJson = await notionRes.json();

    // Send notification email via SendGrid
    const sendgridKey = process.env.SENDGRID_API_KEY;
    const adminEmail = process.env.ADMIN_EMAIL || 'nick@summercampsroc.com';
    if (sendgridKey) {
      const emailRes = await fetch('https://api.sendgrid.com/v3/mail/send', {
        method: 'POST',
        headers: { 'Authorization': `Bearer ${sendgridKey}`, 'Content-Type': 'application/json' },
        body: JSON.stringify({
          personalizations: [{ to: [{ email: adminEmail }] }],
          from: { email: 'no-reply@summercampsroc.com', name: 'Camps ROC' },
          subject: `New Camps ROC submission: ${data.program_name}`,
          content: [{ type: 'text/plain', value: `A new submission was received. Review in Notion: ${notionJson.url}` }]
        })
      });
      if (!emailRes.ok) {
        const txt = await emailRes.text();
        // don't fail the whole flow on email errors
        console.warn('SendGrid error', txt);
      }
    }

    return { statusCode: 200, body: 'ok' };
  } catch (err) {
    console.error(err);
    return { statusCode: 500, body: String(err) };
  }
};
