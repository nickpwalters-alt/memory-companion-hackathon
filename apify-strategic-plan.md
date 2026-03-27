# Apify Strategic Plan for Nick's Businesses

## Overview
Use Apify to drive traffic, sales, and leads for The Pin Place, ROC MAFIA, and Etsy shops through competitor intelligence, lead generation, and trend monitoring.

---

## Phase 1: Etsy Competitor Intelligence (Priority)

### Goal
Understand why top shops rank and reverse-engineer their SEO.

### Actions
1. **Scrape top Etsy enamel pin shops**
   - Actor: `compyl/etsy-scraper` or similar
   - Extract: titles, tags, descriptions, pricing, sales volume
   - Output: keyword matrix by niche

2. **Keyword mapping**
   - Build list of high-volume keywords per niche (quilt, running, sports)
   - Identify gaps where Nick can compete

### First Run
- Target shops: Search "enamel pins" on Etsy, collect top 20 shops
- Extract all listings → normalize tags/titles

---

## Phase 2: Lead Generation

### Goal
Build outreach list for direct sales to clubs/guilds.

### Actions
1. **Quilt guilds**
   - Scrape guild contact pages, show directories
   - Actor: Custom web scraper for guild websites

2. **Running clubs**
   - Find clubs in target markets (Rochester, Buffalo, etc.)
   - Source: Meetup, Facebook, race websites

3. **Youth sports leagues**
   - Local leagues → coaches/commissioners

### Output
- Contact list (name, email, phone, organization)
- Script for cold outreach "free design" pitch

---

## Phase 3: Trend Monitoring

### Goal
Stay ahead of what's selling in POD/apparel.

### Actions
1. **Amazon Trending**
   - Actor: `crawl.amazon-bestsellers` or similar
   - Track: top sellers in "pins", "magnets", "Bills merchandise"

2. **Etsy trending**
   - Monitor trending searches weekly

---

## Phase 4: Review Mining

### Goal
Find customer pain points to improve offerings.

### Actions
- Scrape competitor reviews (Amazon, Etsy)
- Categorize complaints: quality, shipping, price, design

---

## Next Steps
1. Get Apify API key from Nick
2. Run Phase 1 competitor scrape
3. Analyze and present keyword opportunities