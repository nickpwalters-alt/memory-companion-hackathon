# Wix CMS Import Setup Guide for CampsROC.com

This guide walks you through importing the master camp database into Wix CMS and setting up dynamic pages for camp listings.

---

## Part 1: Set Up Content Manager in Wix

### Step 1: Access Content Manager
1. Log in to your Wix dashboard
2. Go to **Content Manager** (left sidebar) or **CMS** in the top menu
3. Click **Create New Collection**

### Step 2: Create the Camps Collection
1. Name your collection: `Camps`
2. Choose **Create from Scratch**
3. Click **Create**

### Step 3: Add Collection Fields

Create the following fields (use these exact field keys for easier CSV import):

| Field Name | Field Key | Type | Notes |
|------------|-----------|------|-------|
| Camp Name | campName | Text | Primary field |
| Website | website | URL | |
| Contact Email | contactEmail | Email | |
| Contact Phone | contactPhone | Phone | |
| Address | address | Text | |
| Camp Type | campType | Text | Day, Overnight, etc. |
| Camp Category | campCategory | Text | Sports, Arts, STEM, etc. |
| Ages Served | agesServed | Text | "5-12", "Various", etc. |
| Description | description | Rich Text | Long text field |
| Logo URL | logoUrl | Image | Store logo images here |
| Photo 1 | photo1 | Image | Gallery image |
| Photo 2 | photo2 | Image | Gallery image |
| Photo 3 | photo3 | Image | Gallery image |
| Listing Tier | listingTier | Text | "free" or "featured" |
| Registration Opens | registrationOpens | Date | |
| Registration Closes | registrationCloses | Date | |
| Waitlist Available | waitlistAvailable | Boolean | Yes/No toggle |
| Notes | notes | Text | Internal notes |
| Featured Badge | featuredBadge | Boolean | Yes for featured camps |
| Registration Status | registrationStatus | Text | "Open", "Filling", "Waitlist" |

### Step 4: Configure Field Settings

**For Text Fields:**
- Set character limits appropriate to content
- Enable "Required" for: Camp Name, Camp Category

**For Image Fields:**
- Set up Wix Media Manager folders for organization
- Recommended: Create folders for `camp-logos` and `camp-photos`

**For Boolean Fields (Toggle):**
- Waitlist Available: Default to "No"
- Featured Badge: Default to "No"

---

## Part 2: Import CSV Data

### Step 1: Prepare Your CSV

The master database file is at: `/root/.openclaw/workspace/output/camps-roc-master-database.csv`

**Before importing:**
1. Open the CSV in Excel or Google Sheets
2. Check that column headers match your Wix field keys (or map them during import)
3. Remove any test data or duplicates
4. Save as CSV (UTF-8 encoding recommended)

### Step 2: Import to Wix

1. In Content Manager, click **Import** on your Camps collection
2. Select your CSV file
3. **Map the fields:**
   - Wix will try to auto-match CSV columns to collection fields
   - Manually verify each mapping
   - Common mappings:
     - `camp_name` → `campName`
     - `website` → `website`
     - `contact_email` → `contactEmail`
     - `contact_phone` → `contactPhone`
     - `camp_type` → `campType`
     - `camp_category` → `campCategory`
     - `ages_served` → `agesServed`
     - `description` → `description`
     - `logo_url` → `logoUrl`
     - `photo_url_1` → `photo1`
     - `photo_url_2` → `photo2`
     - `photo_url_3` → `photo3`
     - `listing_tier` → `listingTier`
     - `registration_opens` → `registrationOpens`
     - `registration_closes` → `registrationCloses`
     - `waitlist_available` → `waitlistAvailable`
     - `notes` → `notes`

4. Click **Import**
5. Review imported items for errors

### Step 3: Handle Image URLs

**Important:** Wix may not automatically import external image URLs.

**Option A: Manual Upload (Recommended for Featured Camps)**
1. Download logo/photo files from external URLs
2. Upload directly to Wix Media Manager
3. Update collection items with new Wix-hosted images

**Option B: Keep External URLs**
1. Create URL-type fields instead of Image fields for logos/photos
2. Use these in dynamic pages with HTML embeds
3. Note: External images may break if source sites change

---

## Part 3: Create Dynamic Pages

### Step 1: Create Dynamic Page Template

1. In Wix Editor, go to **Pages & Menu**
2. Click **Add Page** → **Dynamic Page**
3. Select your `Camps` collection as the data source
4. Choose **Item Page** (for individual camp listings)
5. Name it: `Camp Profile` or similar
6. URL structure: `/camp/{campName}` (auto-generated)

### Step 2: Design the Camp Detail Page

**Recommended Layout:**

```
[LOGO - Large, top of page]

[CAMP NAME - H1 heading]
[Registration Status Badge - colored pill]
[Featured Badge - if applicable]

[PHOTO GALLERY - 3 images in row or carousel]

[QUICK INFO BOX]
- Ages: {agesServed}
- Type: {campType}
- Category: {campCategory}
- Location: {address}

[DESCRIPTION - Rich text]

[CONTACT BOX]
- Website: Button linking to {website}
- Email: {contactEmail}
- Phone: {contactPhone}

[REGISTRATION INFO]
- Opens: {registrationOpens}
- Closes: {registrationCloses}
- Waitlist Available: Yes/No
```

### Step 3: Connect Data Elements

1. Click each element on your page
2. Click **Connect to Data** (lightning bolt icon)
3. Select the corresponding field from your Camps collection
4. Repeat for all dynamic content

**Special Elements:**

**For Images:**
- Use Wix Pro Gallery or individual image elements
- Connect to `logoUrl`, `photo1`, `photo2`, `photo3`

**For Buttons:**
- Create "Visit Website" button
- Connect link to `website` field
- Set to open in new tab

**For Email Links:**
- Create "Email Us" button
- Set link to `mailto:{contactEmail}`

---

## Part 4: Set Up Filters (Age, Category, Location)

### Step 1: Create a Camps Directory Page

1. Add a new **Regular Page** (not dynamic)
2. Name it: "All Camps" or "Camp Directory"

### Step 2: Add a Repeater or Gallery

1. Add a **Repeater** element to display multiple camps
2. Design the repeater item layout:
   - Camp name (linked to dynamic page)
   - Logo thumbnail
   - Category tag
   - Brief description (truncated)
   - "View Details" button

3. Connect the repeater to your Camps collection

### Step 3: Add Filter Elements

**Filter by Category:**
1. Add a **Dropdown** element
2. Label it: "Category"
3. Add options: All, Sports, Arts, STEM, Nature, Academic, etc.
4. Add code (see below) or use Wix's built-in filter functionality

**Filter by Age:**
1. Add a **Dropdown** or **Slider**
2. Options: All Ages, Ages 3-5, Ages 6-8, Ages 9-12, Teen
3. Note: Since ages are stored as text, filtering requires custom code

**Filter by Location:**
1. Add a **Dropdown**
2. Options: All Locations, Rochester, Brighton, Pittsford, etc.

### Step 4: Filter Code (Velo/Wix Code)

Add this to your page's code (enable Dev Mode first):

```javascript
import wixData from 'wix-data';

$w.onReady(function () {
    // Initial load of all camps
    loadCamps();
    
    // Category filter change
    $w("#categoryDropdown").onChange((event) => {
        loadCamps();
    });
    
    // Location filter change
    $w("#locationDropdown").onChange((event) => {
        loadCamps();
    });
});

function loadCamps() {
    let filter = wixData.filter();
    
    // Category filter
    const category = $w("#categoryDropdown").value;
    if (category && category !== "All") {
        filter = filter.eq("campCategory", category);
    }
    
    // Location filter
    const location = $w("#locationDropdown").value;
    if (location && location !== "All") {
        filter = filter.contains("address", location);
    }
    
    // Apply filter to repeater
    $w("#campsRepeater").data = [];
    wixData.query("Camps")
        .hasSome("listingTier", ["free", "featured"]) // Show all tiers
        .setFilter(filter)
        .find()
        .then((results) => {
            $w("#campsRepeater").data = results.items;
        });
}
```

---

## Part 5: Add Featured Camp Badges

### Step 1: Create Badge Design

1. Design a "Featured" badge (gold star, ribbon, or banner)
2. Options:
   - Use Wix Shape element with text overlay
   - Upload a custom badge image
   - Use an icon from Wix Icon Library

### Step 2: Add to Dynamic Page

1. On the Camp Profile dynamic page, add the badge element
2. Position it prominently (top corner, near camp name)
3. Click **Set Hidden on Load** in the properties panel

### Step 3: Add Show/Hide Logic

In the dynamic page code:

```javascript
$w.onReady(function () {
    // Check if camp is featured
    if ($w("#dynamicDataset").getCurrentItem().featuredBadge === true) {
        $w("#featuredBadge").show();
    } else {
        $w("#featuredBadge").hide();
    }
});
```

### Step 4: Prioritize Featured Camps in Directory

In your directory page code, sort featured camps first:

```javascript
wixData.query("Camps")
    .descending("featuredBadge") // Featured first
    .ascending("campName")       // Then alphabetical
    .find()
    .then((results) => {
        $w("#campsRepeater").data = results.items;
    });
```

---

## Part 6: Display Registration Status

### Step 1: Create Status Badge System

Create visual badges for:
- **Open** - Green background
- **Filling Up** - Yellow/Orange background
- **Waitlist** - Red background
- **Closed** - Gray background

### Step 2: Add to Collection

Ensure your `registrationStatus` field has these exact values:
- "Open"
- "Filling"
- "Waitlist"
- "Closed"

### Step 3: Dynamic Color Coding (Code Required)

Add to your dynamic page:

```javascript
$w.onReady(function () {
    const status = $w("#dynamicDataset").getCurrentItem().registrationStatus;
    const statusBadge = $w("#statusBadge");
    
    switch(status) {
        case "Open":
            statusBadge.style.backgroundColor = "#4CAF50"; // Green
            statusBadge.text = "Registration Open";
            break;
        case "Filling":
            statusBadge.style.backgroundColor = "#FF9800"; // Orange
            statusBadge.text = "Filling Up Fast";
            break;
        case "Waitlist":
            statusBadge.style.backgroundColor = "#F44336"; // Red
            statusBadge.text = "Waitlist Only";
            break;
        case "Closed":
            statusBadge.style.backgroundColor = "#9E9E9E"; // Gray
            statusBadge.text = "Registration Closed";
            break;
    }
});
```

---

## Part 7: Tips for Great-Looking Listings

### Photo Tips

**Logo:**
- Square format works best (1:1 ratio)
- Transparent background PNG ideal
- Minimum 400x400px for crisp display
- Upload directly to Wix rather than hotlinking

**Gallery Photos:**
- Landscape orientation (16:9 or 4:3)
- Minimum 1200px wide
- Show kids in action (not just buildings)
- Bright, natural lighting
- Upload 3 photos per featured camp

**Photo Organization:**
- Create folders in Wix Media Manager:
  - `camps/logos/` - All camp logos
  - `camps/photos/` - All camp photos
  - `camps/featured/` - Featured camp hero images

### Description Formatting

**Best Practices:**
- Lead with the hook (what makes this camp special)
- Use short paragraphs (2-3 sentences max)
- Include bullet points for activities/offerings
- Mention age groups clearly
- Add a closing line about what kids will gain

**Example Structure:**
```
[Hook - 1 sentence about unique offering]

[What kids do - 2-3 sentences about activities]

• Activity one
• Activity two
• Activity three

[Who it's for - age range and ideal camper]

[Outcome - what kids gain from the experience]
```

### Featured Camp Enhancements

For paid featured listings, offer:
1. **Larger photos** - Hero image at top of their page
2. **Video embed** - YouTube/Vimeo camp tour video
3. **Testimonials section** - Parent quotes (add new field)
4. **Social links** - Instagram, Facebook (add new fields)
5. **Highlighted in directory** - Gold border or background
6. **Priority placement** - Always at top of search results

### Mobile Optimization

**Check on mobile view:**
- Photos stack vertically (not side-by-side)
- Text is readable (16px minimum)
- Buttons are tappable (44px minimum height)
- Phone numbers are tap-to-call
- Address links to Google Maps

### SEO Tips

**For each dynamic page:**
- Camp name in page title: "{Camp Name} | Summer Camp in Rochester"
- Meta description includes camp type and age range
- Alt text on all images
- Structured data for local business (if possible in Wix)

**Collection SEO settings:**
1. In Content Manager, click collection settings
2. Set dynamic page SEO pattern:
   - Title: `{campName} | CampsROC`
   - Description: `{description}` (truncated to 160 chars)
   - OG Image: `{logoUrl}`

---

## Part 8: Maintenance Workflow

### Weekly Tasks
1. Check for new camp submissions (if you add a form)
2. Update registration status for camps approaching deadlines
3. Verify featured camp badges are current

### Monthly Tasks
1. Review analytics (most viewed camps)
2. Update photos for featured camps if needed
3. Check for broken website links

### Seasonal Tasks (January/February)
1. Bulk update all registration statuses to "Open"
2. Verify all camp dates for new year
3. Reach out to camps for updated photos/descriptions
4. Push featured camp renewals

---

## Quick Reference: Field Mapping

| CSV Column | Wix Field | Type |
|------------|-----------|------|
| camp_name | campName | Text |
| website | website | URL |
| contact_email | contactEmail | Email |
| contact_phone | contactPhone | Phone |
| address | address | Text |
| camp_type | campType | Text |
| camp_category | campCategory | Text |
| ages_served | agesServed | Text |
| description | description | Rich Text |
| logo_url | logoUrl | Image |
| photo_url_1 | photo1 | Image |
| photo_url_2 | photo2 | Image |
| photo_url_3 | photo3 | Image |
| listing_tier | listingTier | Text |
| registration_opens | registrationOpens | Date |
| registration_closes | registrationCloses | Date |
| waitlist_available | waitlistAvailable | Boolean |
| notes | notes | Text |

---

## Troubleshooting

**Images not showing:**
- Check if URLs are still valid
- Re-upload to Wix Media Manager
- Verify field type is "Image" not "URL"

**Filters not working:**
- Enable Dev Mode to add code
- Check field names match exactly
- Test with simple query first

**Import errors:**
- Check CSV encoding (use UTF-8)
- Verify date formats match (YYYY-MM-DD)
- Remove special characters from text fields

**Dynamic pages not generating:**
- Ensure collection has items
- Check URL field is properly set
- Verify page is published (not just saved)
