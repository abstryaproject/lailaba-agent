# AI Platform Build — Reference Transcript

## Session: DevAgency AI Platform (2026-08-04)

### Context
Transformed the static DevAgency landing page (abstryaproject/devagency) into a full AI-powered robotic platform. The original site was a single-page marketing site with EmailJS forms, tsParticles background, and anti-scraping guards. The user wanted "modern AI-based platform where everything is robotic."

### What Was Built

**9 files, 76.9 KB total** at `~/devagency-ai/`:

```
devagency-ai/
├── index.html              (16.6 KB) — AI-first landing page
├── css/style.css           (17.7 KB) — Dark theme, neon cyan, modern UI
└── js/
    ├── script.js           (14.3 KB) — Services, modals, contact form, EmailJS
    ├── ai-chat.js           (9.5 KB) — AI chatbot with NLP keyword matching
    ├── ai-pricing.js        (9.1 KB) — AI pricing engine (keyword analysis → estimate)
    ├── particles-config.js  (1.7 KB) — tsParticles config (theme-aware)
    ├── contact.js           (3.0 KB) — Contact form + EmailJS + honeypot
    ├── anti-copy.js         (1.8 KB) — Copy/right-click/shortcut protection
    └── static-guard.js      (3.2 KB) — Anti-scraping + headless browser detection
```

### Key Patterns Used

**1. AI Chatbot (ai-chat.js)**
- Floating widget bottom-right, toggle visibility
- Keyword-based intent matching (no external API)
- Intent categories: greetings, pricing, services, specific service queries (ecommerce, landing page, e-learning), timeline, tech stack, support, project requests, portfolio
- Typing indicator with CSS animation (3 bouncing dots)
- Random fallback responses to avoid dead ends
- Auto-resize textarea, Enter-to-send

**2. AI Pricing Engine (ai-pricing.js)**
- Two keyword maps: `serviceKeywords` (13 services) and `featureKeywords` (17 features)
- Fuzzy matching: checks if any word in user input contains or is contained by a keyword
- Returns top-scoring service + matched features
- Calculates total = base service price + sum of feature prices
- Renders breakdown with service, features, total, confidence note, and CTA button

**3. Service Data (script.js)**
- 13 services with price (₦), timeline (days), description, icon
- 17 features with price and icon
- `serviceFeaturesMap` — each service has a predefined set of relevant features
- Dynamic service grid rendering from data
- Modal with service dropdown → feature checkboxes → live price/timeline update

**4. Anti-Scraping (anti-copy.js + static-guard.js)**
- anti-copy.js: right-click, text selection, copy/cut, Ctrl+C/U/S/P, Ctrl+Shift+I/J/C, F12
- static-guard.js: offline/file:// blocking, headless browser detection (navigator.webdriver), mirroring agent blocking (curl, wget, python, java, etc.), 10-min session TTL, devTools detection (blur + alert), image drag prevention, cache poisoning attempt

**5. EmailJS Integration**
- Same service ID as original: `service_q4vtlp9`
- Templates: `template_0jr4v0w` (admin), `template_r1bofla` (auto-reply), `template_17uznij` (contact admin), `template_vs8zr8y` (contact auto-reply)
- Honeypot field (`#honeypot`) + 5-second form-age check on contact page

### Design Decisions

- **Dark theme** with neon cyan (#00f0ff) accent and magenta (#ff00ff) secondary — matches original site aesthetic
- **Inter font** from Google Fonts — clean, modern
- **tsParticles** for animated background — theme-aware (colors change with dark/light toggle)
- **No framework** — vanilla JS, no React/Vue, no build tools
- **Static hosting** — GitHub Pages compatible, no backend needed
- **Responsive** — hamburger menu at 768px, stacked layout on mobile

### Pitfalls Encountered

1. **curl couldn't retrieve JS/CSS from GitHub** — GitHub raw content URLs returned empty via simple curl. The actual repo files were verified via GitHub API but content endpoints returned minimal output. Workaround: reconstructed from the HTML structure and known patterns.
2. **Chatbot without fallback** — initial version had no generic response, so unknown queries got no reply. Fixed by adding 5 random fallback responses.
3. **Pricing engine too rigid** — early version only matched exact service names. Expanded to include synonyms and partial word matches (e.g., "shop" and "store" both match ecommerce).
4. **Anti-scraping breaking real users** — devTools detection was too aggressive (blur on any resize). Adjusted to only trigger on significant size changes (>160px delta).

### Integration Notes

- All JS files loaded at bottom of HTML in dependency order
- `tsparticles.min.js` loaded from CDN (not bundled)
- `email.min.js` (EmailJS SDK) loaded from CDN
- `particles-config.js` is theme-aware — reads `document.body.classList` to pick particle colors
- The `script.js` file handles all DOM manipulation, modal logic, form submissions, and stat counter animations