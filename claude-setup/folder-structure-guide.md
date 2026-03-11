# Claude Cowork Folder Structure

Create this folder structure on your computer for optimal Claude Cowork usage:

```
claude-context/
│
├── about-me/
│   └── nick-walters.md          # Your voice/taste profile (from 100-question interview)
│
├── businesses/
│   ├── thepinplace.md           # The Pin Place context
│   ├── rocmafia.md              # ROC MAFIA context
│   ├── campsroc.md              # CampsROC context
│   └── flxetc.md                # FLX ETC context
│
├── projects/
│   ├── job-search-2026.md       # Target companies, resume versions, application tracking
│   ├── flx-etc-launch.md        # Launch checklist, designs, timeline
│   └── campsroc-monetization.md # Pricing tiers, camp outreach list
│
├── templates/
│   ├── email-templates.md       # Reusable email formats
│   ├── product-descriptions.md  # Proven description formulas
│   └── social-posts.md          # Social media templates
│
└── resources/
    ├── brand-assets.md          # Logos, colors, fonts
    ├── competitor-research.md   # Notes on competitors
    └── industry-data.md         # Market research, trends
```

---

## HOW TO USE

### 1. Initial Setup

```bash
# Create the folder structure
mkdir -p ~/claude-context/{about-me,businesses,projects,templates,resources}

# Create empty files
touch ~/claude-context/about-me/nick-walters.md
touch ~/claude-context/businesses/{thepinplace,rocmafia,campsroc,flxetc}.md
touch ~/claude-context/projects/job-search-2026.md
```

### 2. In Claude Cowork

1. Open Claude Cowork app
2. Click "Select Folder"
3. Choose `~/claude-context`
4. All files are now accessible to Claude

### 3. Typical Workflows

**Writing a customer email:**
```
Read nick-walters.md and thepinplace.md first.
Then write an email to a quilt guild about our Pin of the Year program.
Target: 50-member guild, first contact, mention free design service.
```

**Creating a product description:**
```
Read rocmafia.md first.
Then write a product description for a new "ROC Tech Hub" t-shirt design.
Target: Rochester tech workers, city pride angle.
```

**Job application:**
```
Read nick-walters.md and job-search-2026.md first.
Then customize my cover letter for [Company Name].
Role: VP of Operations. Highlight my entrepreneurial experience.
```

**Building a spreadsheet:**
```
Read flxetc.md first.
Then create an Excel spreadsheet for tracking Etsy product performance.
Include: Product name, launch date, views, sales, revenue, margin.
```

---

## FILE MAINTENANCE

### Update Regularly

**nick-walters.md**
- Update when your preferences change
- Add new examples of your writing
- Refine based on what works

**business-*.md**
- Update when business priorities shift
- Add new success stories
- Refresh competitor notes

**projects/*.md**
- Update with progress
- Add new tasks
- Archive completed work

### Version Control

Consider using git for version control:

```bash
cd ~/claude-context
git init
git add .
git commit -m "Initial Claude context files"
```

This lets you track changes and revert if needed.

---

## ADVANCED TIPS

### 1. Use Specific File Combinations

Don't just dump everything. Be intentional:

- **Customer communication:** nick-walters.md + [business].md
- **Strategic planning:** nick-walters.md + projects/[project].md
- **Content creation:** nick-walters.md + businesses/[business].md + templates/[template].md

### 2. Create Temporary Files

For one-off projects, create temporary files:

```
projects/temp-campaign-spring-2026.md
```

Delete or archive when done.

### 3. Use the "Ask Questions" Technique

Start prompts with:
```
Read [files] first.
Then ask me clarifying questions before starting.
```

This forces Claude to understand the context before acting.

### 4. Save Successful Outputs

When Claude creates something great:

1. Save it to `templates/`
2. Add a note about what worked
3. Reference it in future prompts

---

## EXAMPLE PROMPTS BY USE CASE

### The Pin Place

**Outreach to running clubs:**
```
Read nick-walters.md and thepinplace.md first.
Write an email to the Rochester Running Club about our Pin of the Year program.
Context: 200+ members, annual 5K series, never worked with us before.
Tone: Direct, helpful, not salesy.
Include: Free design offer, 2-3 week turnaround, past race examples.
```

**Product description:**
```
Read thepinplace.md first.
Write a product description for a custom 5K finisher pin.
Target: Race directors, 500+ participant events.
Highlight: Free design, fast turnaround, quality enamel.
```

### ROC MAFIA

**SEO blog post:**
```
Read nick-walters.md and rocmafia.md first.
Write a blog post: "5 Ways to Show Rochester Pride This Summer"
Target keywords: Rochester apparel, ROC pride, Buffalo Bills gear
Tone: Local pride, community-focused, not corporate
Include: CTA to shop ROC MAFIA
```

**Email campaign:**
```
Read rocmafia.md first.
Write a welcome email series for new subscribers.
3 emails: Welcome/brand story, Product highlight, Special offer
Tone: Friendly, local, authentic
```

### CampsROC

**Camp outreach:**
```
Read nick-walters.md and campsroc.md first.
Write an email to YMCA Camp Arrowhead about sponsored listings.
Context: Established camp, 500+ campers/year, no current listing with us.
Offer: Free 30-day Featured listing trial.
Tone: Helpful, professional, parent-focused
```

**Pricing page:**
```
Read campsroc.md first.
Write copy for the Sponsored Listings pricing page.
3 tiers: Basic ($99/year), Featured ($299/year), Premium ($599/year)
Highlight: Parent audience size, conversion rates, ROI
Tone: Transparent, value-focused
```

### FLX ETC

**Etsy listing:**
```
Read nick-walters.md and flxetc.md first.
Write an Etsy listing for a "Finger Lakes Lake Life" decal.
Size: 4x4 inches, navy blue vinyl
Target: Lake house owners, boaters
Include: Keywords for SEO, care instructions, shipping info
```

**Instagram caption:**
```
Read flxetc.md first.
Write 5 Instagram captions for Finger Lakes decal posts.
Mix of: Product shots, lifestyle, user-generated content
Tone: Local pride, outdoor lifestyle, authentic
Include relevant hashtags
```

### Job Search

**Cover letter customization:**
```
Read nick-walters.md and job-search-2026.md first.
Customize my cover letter for Paychex.
Role: VP of Operations (remote).
Highlight: Healthcare ops + entrepreneurial experience.
Research: Mention Paychex recent growth, tech initiatives.
```

**Interview prep:**
```
Read nick-walters.md first.
Help me prepare for a VP of Operations interview.
Company: [Company Name]
Likely questions: Leadership style, P&L experience, scaling operations
Prepare: 3 stories that demonstrate my approach
```

---

## GETTING STARTED CHECKLIST

- [ ] Create folder structure
- [ ] Install Claude Cowork app
- [ ] Complete 100-question interview → save as nick-walters.md
- [ ] Fill out business context templates
- [ ] Create projects/job-search-2026.md
- [ ] Test with 3-5 prompts
- [ ] Refine files based on results
- [ ] Set weekly reminder to update files

---

## NEXT STEPS

1. **This weekend:** Install Claude Cowork, complete interview
2. **Next week:** Fill out business context files
3. **Ongoing:** Use for all business writing and planning
4. **Monthly:** Review and refine context files

The better your context files, the better Claude's output. Invest time upfront.
