---
name: ai-platform-build
description: Use when building an AI-powered web platform with robotic automation — chatbots, pricing engines, RPA pipelines, anti-scraping, and dynamic service delivery on a static or dynamic stack.
version: 1.0.0
author: Lailaba AI
license: MIT
metadata:
  lailaba:
    tags: [ai, platform, robotic, automation, chatbot, pricing, rpa, web-platform]
    related_skills: [claude-design, popular-web-designs, sketch, lailaba-custom-persona]
---

# AI Platform Build

Build a modern AI-powered web platform where every process is robotic and automated. This covers the full stack: AI chatbot, pricing engine, automation pipeline, anti-scraping, and dynamic service delivery — on a static or dynamic hosting model.

## When To Use

- User wants an "AI-based platform" or "robotic automation" for a web service
- The deliverable includes: chatbot widget, AI pricing/estimation, automated pipeline visualization, anti-scraping guards, dynamic service rendering, EmailJS/RPA integration
- The user says "everything is robotic" or "AI-driven platform"

When in doubt, load this skill alongside `claude-design` for the visual/UI process and `popular-web-designs` for reference aesthetics.

## Architecture Pattern

A full AI platform has these layers, each in its own JS file:

| Layer | File | Purpose |
|---|---|---|
| **Chatbot** | `js/ai-chat.js` | NLP-powered conversational assistant with intent matching |
| **Pricing Engine** | `js/ai-pricing.js` | Keyword-based project analysis → instant price estimate |
| **Service Logic** | `js/script.js` | Dynamic service rendering, feature selection, price calc |
| **Contact/RPA** | `js/contact.js` | Form handling, EmailJS integration, honeypot, auto-reply |
| **Anti-Scraping** | `js/anti-copy.js` + `js/static-guard.js` | Copy protection, headless detection, session locking |
| **Particles** | `js/particles-config.js` | Animated background (theme-aware) |
| **Styles** | `css/style.css` | Dark theme, neon accents, responsive, chat widget |

## AI Chatbot Pattern

The chatbot uses keyword-based intent matching (no external API needed for basic use):

1. User message → normalize to lowercase
2. Match against intent keywords (pricing, services, timeline, support, etc.)
3. Return pre-crafted response with relevant links/CTAs
4. Show typing indicator while "processing" (800–2000ms delay)
5. Fallback to a random generic response if no intent matches

**Key implementation detail:** The chatbot widget floats in the bottom-right corner. Toggle visibility with a button. Messages are appended to a scrollable container. The bot avatar uses `fa-robot`, user avatar uses `fa-user`.

## AI Pricing Engine Pattern

1. User describes project in a textarea
2. Engine splits text into words and matches against service/feature keyword lists
3. Top-scoring service becomes the primary recommendation
4. Features matching the description are checked
5. Price = base service price + sum of selected feature prices
6. Render breakdown with confidence note and CTA to start the project

**Keyword lists must be comprehensive** — cover synonyms and related terms (e.g., "ecommerce", "online store", "shop", "store" all map to the ecommerce service).

## RPA / Automation Pipeline Pattern

Visualize the pipeline as a horizontal step sequence:
1. Project Brief → 2. AI Analysis → 3. Auto-Scaffold → 4. Robotic Build → 5. AI QA → 6. Auto-Invoice & Support

Each step has a number badge, title, description, and connecting arrow. The pipeline communicates that zero human intervention is needed.

## Anti-Scraping Guards

Two layers:
- **anti-copy.js**: Disables right-click, text selection, copy/cut, Ctrl+C/U/S/P, Ctrl+Shift+I/J/C, F12
- **static-guard.js**: Blocks offline usage, file:// protocol, headless browsers (navigator.webdriver), known mirroring agents (curl, wget, python), 10-min session TTL, devTools detection (blur + alert), image drag prevention

## EmailJS Integration

- Use the same EmailJS service for both the main site and contact page
- Service ID and template IDs are project-specific — never hardcode in the skill, always reference the actual project config
- Include honeypot field (`#honeypot`) and form-age check (5 seconds minimum) as standard anti-spam
- Send admin notification + auto-reply to client

## Design Conventions

- Dark theme with neon cyan (#00f0ff) accent and magenta (#ff00ff) secondary
- Inter font from Google Fonts
- Font Awesome 6.x for icons
- tsParticles for animated background
- Scroll-reveal animations on sections
- Stat counters with easing animation
- Responsive: mobile hamburger menu, stacked layout below 768px

## Common Pitfalls

1. **Chatbot without fallback** — always include a set of generic responses so the bot never says nothing
2. **Pricing engine too rigid** — keyword matching should be fuzzy (include synonyms, partial matches)
3. **Anti-scraping that blocks real users** — devTools detection should blur but not break the page; session TTL should be generous (10 min)
4. **Forgetting EmailJS template IDs** — these are project-specific and must be configured per deployment
5. **Static site can't do real AI** — for true AI (LLM-powered chat, dynamic pricing), a backend is needed. This skill covers the static/keyword-based approach. For LLM integration, load `lailaba-custom-persona` and configure OpenRouter API keys.
6. **Loading all JS files in HTML** — include `tsparticles.min.js` from CDN, not locally, unless you have the file

## Verification Checklist

- [ ] All JS files load without 404 errors in browser console
- [ ] Chatbot widget opens/closes and responds to messages
- [ ] AI pricing engine generates estimates from sample project descriptions
- [ ] Contact form submits via EmailJS (check browser network tab)
- [ ] Anti-copy shortcuts are blocked (Ctrl+C, right-click)
- [ ] Site is responsive at 375px, 768px, and 1440px
- [ ] Particles animation renders without errors
- [ ] All EmailJS template IDs are replaced with actual project values before deployment

## Related Files

- `references/ai-platform-build.md` — detailed build transcript and patterns from a completed AI platform build
- `scripts/ai-platform-scaffold.sh` — shell script to scaffold the directory structure
