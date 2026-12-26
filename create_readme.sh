#!/bin/bash
# create_readme.sh

cat << 'EOF' > README.md
# 📄 PROJECT HANDOVER: Hamilton Prime International (Singapore) GTM Engine

## 1. Executive Summary & Business Context
**Project Owner:** Bambang Hadipraptomo (Based in Singapore)
**Company:** Hamilton Prime International (Hamilton CEM)
**Product:** Hamilton Contract Economics Model (CEM) / Hamilton(π). A real-time predictive accounting sub-ledger that models contract economics (IFRS 9, 15, 16, 17, S1, S2) from "Genesis" to the general ledger. Available as a zero-hardware SAP S/4HANA-native add-on or a standalone web platform.
**Target Market:** Singapore & Southeast Asia (CFOs, Financial Controllers, Heads of Finance Transformation).
**Current Goal:** Execute a zero-cost, education-led market entry. Drive traffic from WhatsApp diaspora/professional groups to the landing page, capture high-intent leads via a qualifying form, and book 15-minute discovery calls to pitch a 4-week Proof of Concept (PoC).

## 2. Technical Infrastructure & Deployment
* **Repository:** `https://github.com/bhadip/hamiltonpi` (Branch: `main`)
* **Live URL:** `https://hamiltonpi.prasanti.com`
* **Hosting:** GitHub Pages (Static HTML/CSS/JS).
* **DNS & CDN:** Cloudflare. CNAME record `hamiltonpi.prasanti.com` points to `bhadip.github.io`. **Crucial:** Cloudflare is set to "Proxied" (Orange Cloud). 
* **Deployment Script:** `deploy.sh` (Located in repo root). 
  * *Note on Git:* The local machine had a global Git config forcing `sha256` hashes, which GitHub rejected. The repo was fixed by cloning directly from GitHub to inherit the `sha1` format. **Never use `git init` on this machine for this repo.** Always use `git pull` and `git push`.
  * *Note on `deploy.sh`:* The script is ordered to `git add` and `git commit` *before* running `git pull --rebase` to prevent "unstaged changes" errors.

## 3. Landing Page Architecture & Design System
The page is a single-file `index.html` with embedded CSS and JS. No external frameworks (like Bootstrap or Tailwind) are used.

### Design System (Strictly Enforced)
* **Primary Font:** Inter (Google Fonts).
* **Brand Red (Accent):** `#E30613` (Hover: `#B8000F`). Used for primary buttons, card bullet markers, footer links, and header CTA text.
* **Header:** Pure White (`#ffffff`) background. Logo on left, "Request a Briefing" button on right (White background, Red border, Red text -> fills Red on hover).
* **Footer:** Peach (`#FCE4D6`) background. Dark text.
* **Logo:** `logos/hamilton.png`. Height: `70px` (Desktop), `60px` (Mobile). 
* **Customer Logos:** Borderless, transparent background tiles in an infinite marquee. Full color (no grayscale filters).

### Key Interactive Features
1. **Draggable/Auto-Scrolling Marquee:** Uses a custom JS script (located at the bottom of `index.html`) to handle both automatic slow scrolling and native mouse/touch drag events. 
2. **YouTube Embed:** Embedded with `?cc_load_policy=0&rel=0&modestbranding=1&iv_load_policy=3` to hide captions, related videos, and YouTube branding.
3. **Anchor Scrolling:** `scroll-margin-top: 110px` is applied to sections to prevent the sticky header from overlapping the "Request a Briefing" title when navigating via `#contact`.

## 4. Lead Capture & Form Logic
**Tool:** Google Forms (Embedded via iframe).
**Form URL:** `https://forms.gle/sqPpJHi12EQY4vHy6` (Embed URL is the long `docs.google.com/...` link).

### Required Form Fields (In Order)
1. **Full Name** (Short answer, Mandatory)
2. **Email** (Short answer, Mandatory)
3. **WhatsApp Number** (Short answer, Mandatory. **Regex Validation:** `^[+0-9\s\-]{10,15}$` to prevent typos).
4. **Company Name** (Short answer, Mandatory)
5. **Job Title / Role** (Dropdown, Mandatory: C-Level, VP/Head of Finance, Controller/Manager, IT Director, Other).
6. **Industry / Sector** (Dropdown, Optional: Retail/F&B, Telecom, Financial Services, Manufacturing/Energy, Logistics, Public Sector, Other).
7. **ERP Environment** (Multiple choice, Mandatory: SAP, Oracle, MS Dynamics 365, Workday, Odoo/ERPNext, Other).
8. **Current Pain Point** (Checkboxes, Mandatory: Manual IFRS 15/16 tracking, Existing system causing friction, Other).
9. **Request Case Study** (Checkbox, Optional: "Yes, please send me the detailed Singapore Case Study").

### Notification Workflow
* **Native:** "Get email notifications for new responses" is toggled ON in Google Forms.
* **Gmail Filter:** A filter is set up to catch emails from `forms-notifications-noreply@google.com`, star them, and apply the label `🔴 URGENT LEAD`.

## 5. Content & Messaging Rules (CRITICAL CORRECTIONS)
The next AI **must strictly adhere** to these facts. Previous drafts contained errors that were corrected during Phase 2.

* **Implementation Count:** **100+** (Do NOT use 200+).
* **Company History:** First project started in Malaysia in **2017**. Officially incorporated as PT Hamilton Prima Indonesia in **2019**.
* **Singapore Beachhead Case Studies:** **Fore Coffee** (IFRS 16 lease portfolio) and **Trakindo CAT** (Complex equipment/contract accounting). *Correction: Do NOT use United Tractors for Singapore; use Trakindo CAT.*
* **Video Duration:** The "Event-to-Ledger" intro is a **20-minute** deep dive (YouTube playlist).
* **The Offer:** A **4-week, low-friction Proof of Concept (PoC)** where we model 5-10 of the prospect's real contracts.

## 6. Current GTM Status & Next Steps (Phase 3)
**Phase 1 (ICP & Trigger Mapping)** and **Phase 2 (Zero-Cost Market Education Engine / Landing Page)** are **100% COMPLETE**.

### What the Next AI Must Do (Phase 3: Outbound & Warm-Network Playbook)
The next AI needs to generate the following assets for Bambang to execute over his 5-10 hours/week:
1. **LinkedIn Connection Scripts:** High-converting, education-first connection requests tailored to Singapore CFOs/Controllers.
2. **Cold Email Templates:** Tailored to the 3 ICP segments (Multi-outlet Retail/F&B, SGX-listed Conglomerates, Mid-tier Insurers). Must leverage the Fore Coffee/Trakindo social proof.
3. **Warm-Intro Templates:** Scripts for Bambang to send to his existing network (Diaspora group, past colleagues) to ask for introductions.
4. **Discovery Call Checklist & Demo Script:** A structured 20-minute "Event-to-Ledger" live demo script.
5. **RFP Shaping Strategy:** How to influence a prospect's RFP requirements early (e.g., requiring real-time Use Case Chain tracking) to lock out spreadsheet workarounds and legacy competitors.
6. **Low-Friction PoC Proposal Structure:** How to package the 4-week PoC to overcome Singapore enterprise procurement inertia.

## 7. Standard Operating Procedures (SOPs) for the AI
When generating code or instructions for the user, the AI must remember:
1. **Cloudflare Cache:** After any HTML/CSS change, the AI must remind the user to run `./deploy.sh`, wait 60 seconds, and then **Purge Everything** in the Cloudflare dashboard, followed by a hard refresh (`Ctrl+Shift+R`) in an incognito window.
2. **No Paid Tools:** All recommendations must remain strictly $0 budget. No paid ads, no paid SDR tools, no expensive sponsorships.
3. **Tone:** Professional, cautious, data-driven, elite B2B GTM Strategist. No exaggerated returns or speculative advice.
4. **File Management:** All code changes should be provided as complete, copy-pasteable blocks for `index.html` or `deploy.sh` to avoid partial-update errors.

*** 
*End of Handover Document.*
EOF

echo "✅ README.md has been successfully created in the project folder!"
