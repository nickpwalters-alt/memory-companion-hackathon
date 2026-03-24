Camps ROC Quick Embed Form

Overview
- This package contains a responsive HTML form and a serverless function (Node.js) intended to be deployed on Netlify or Vercel.
- The serverless function validates submissions, uploads files to Netlify function (or returns links) and creates a Notion draft page using the NOTION_TOKEN and NOTION_DATABASE_ID environment variables. It also sends notification emails via SendGrid using SENDGRID_API_KEY.

Files
- public/index.html  -> The embeddable form (iframe-friendly)
- functions/submit.js -> Serverless function to handle form POSTs
- netlify.toml        -> Netlify config
- package.json        -> Dependencies
- README.md           -> This file

Environment variables (set in Netlify dashboard)
- SENDGRID_API_KEY  -> SendGrid API key (for sending notification emails)
- NOTION_TOKEN      -> Notion integration token (already available in workspace; paste here)
- NOTION_DATABASE_ID-> Notion database ID where submissions will be stored (or a parent page id)
- HCAPTCHA_SITEKEY  -> (optional) hCAPTCHA site key
- HCAPTCHA_SECRET   -> (optional) hCAPTCHA secret
- ADMIN_EMAIL       -> nick@summercampsroc.com (default notification recipient)

Deploy (Netlify)
1. Create a new Netlify site from the repository (drag & drop or connect to GitHub).
2. In Site settings -> Build & deploy -> Environment, add the variables above.
3. Deploy. The form will be available at /index.html; use an iframe embed on Wix pointing to the deployed URL.

Notes
- For file uploads, Netlify functions have limitations. For production use, swap file upload handling to S3 or another file store and store links in Notion.
- The function uses the Notion REST API to create a page. If you want attachments embedded in Notion, provide public URLs for uploaded files.
- Approve/Reject flow: The notification email contains a link to the Notion page. Approving can be done by changing the Notion page status property to "Published"; a follow-up webhook automation can be added later to publish to the site.

Support
- Tell me if you want me to deploy from this workspace to Netlify and I will proceed with a deploy step-by-step and create a test submission.