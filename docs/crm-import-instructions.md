# How to Import Your CRM to Airtable

## Step 1: Get the CSV file
I created a template file at: `pinplace-crm-template.csv`

## Step 2: Prepare your data
1. Open your Excel file
2. Make sure your column headers match the template (or you'll remap them later)
3. Save as CSV format

## Step 3: Create Airtable base
1. Go to airtable.com and sign up
2. Click "Create a base" → "Upload a CSV"
3. Drag your CSV file (or click to browse)
4. Airtable will show you a preview

## Step 4: Configure field types
After import, click the field name dropdown for each column to set the type:

| Your Column | Set Type To |
|-------------|-------------|
| Org Name | Single line text |
| Membership | Number |
| URL | URL |
| Contact Email / Form | Email |
| Vertical | Single select (then define options) |
| Size Category | Single select |
| Date Contacted | Date |
| Date Responded | Date |
| Follow Up Date | Date |
| Status | Single select |
| Quote Sent Y/N | Checkbox |
| Order Placed Y/N | Checkbox |
| Reorder Potential | Single select |
| Notes | Long text |

## Step 5: Create your first view
Click the view dropdown (currently says "Grid") → Add view → Kanban
- Select "Status" as the field to group by
- This becomes your pipeline board

## Step 6: Create filtered views
Add more views for your workflow:

**Follow Ups Due:**
- Add view → Grid
- Click Filter → Follow Up Date → is on or before → Today + 7 days
- Show only: Status is not "Closed-Won" and not "Closed-Lost"

**High Priority:**
- Filter: Reorder Potential = "High"

**Needs Contact:**
- Filter: Date Contacted is empty

That's it. You'll have a working CRM.
