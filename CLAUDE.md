# Tembo Sales Pages

Personalized outbound sales pages for [Tembo](https://tembo.io), an AI coding agent orchestration platform. Each prospect gets a unique URL (`/d/{slug}`) with a tailored walkthrough showing how Tembo fits their engineering workflow.

Built with **Astro 5 + Tailwind CSS 3**. Static site — all pages pre-rendered at build time.

## Commands

```bash
npm run dev          # Dev server at localhost:4321
npm run build        # Static build to dist/
npm run preview      # Preview production build
npm run new-prospect # Interactive script to scaffold a new prospect
```

## Project Structure

```
src/
├── pages/d/[slug].astro          # Dynamic route — one page per prospect JSON
├── content/prospects/
│   ├── _schema.ts                # ProspectConfig type + validation
│   └── {slug}.json               # One config per prospect
├── layouts/SalesPageLayout.astro  # Master layout (fonts, meta, dark theme)
├── components/
│   ├── Hero.astro                # Opening: logo, personalized headline, scroll cue
│   ├── ScrollIndicator.astro     # Animated bounce arrow
│   ├── FadeInSection.astro       # IntersectionObserver fade-in wrapper
│   ├── MockupFrame.astro         # Browser/app window chrome (3-dot title bar)
│   ├── CalendarTease.astro       # 3-stat grid (PRs, issues, hours reclaimed)
│   ├── SectionHow.astro          # "Tag @tembo → get a PR" Slack mockup
│   ├── SectionCodebase.astro     # (placeholder)
│   ├── SectionMultiRepo.astro    # (placeholder)
│   ├── SectionAutomations.astro  # (placeholder)
│   ├── SectionFeedback.astro     # (placeholder)
│   ├── SectionProof.astro        # (placeholder)
│   └── CTA.astro                 # Final call-to-action with Calendly link
├── styles/global.css             # Tailwind layers: base, components, utilities
public/
├── images/tembo-logo.svg
└── images/prospects/{slug}/      # Per-prospect assets (mockups, logos)
scripts/
└── new-prospect.sh               # CLI to scaffold prospect JSON + asset dir
```

## How It Works

1. Add a JSON file to `src/content/prospects/` (use `npm run new-prospect` or copy an existing one).
2. `[slug].astro` reads all prospect JSONs in `getStaticPaths()` and generates a page for each.
3. The `sections` object in the JSON controls which content blocks render.
4. Build → deploy. Each prospect's page lives at `/d/{slug}/`.

## Design Reference

The design is modeled after [this Orbit Marketing sample](https://samples.orbitmarketing.io/d/connor-paton/nam_website_v12) — a long-scroll personalized sales page. Key traits to match:

- **Dark theme**: Tembo brand dark background (`#141414`), white text with opacity hierarchy, blue accent (`#0083f5`)
- **Narrative scroll**: The page tells a story as the prospect scrolls — each section reveals the next piece of "how Tembo works for you"
- **Viewport-locked scenes with scroll-triggered animations**: Sticky scroll track (150vh per scene) with cross-fading scene transitions driven by scroll progress. Scenes fade in (0-15%), hold (15-85%), and fade out (85-100%)
- **Personalization throughout**: Prospect's name, company, repos, tech stack, and pain points woven into copy and mockups
- **Mockup frames**: Dark browser/app window chrome (3-dot title bar) wrapping interactive-looking UI screenshots — Slack threads, dashboards, calendar views
- **Stats as social proof**: Calendar-style stat grid showing concrete numbers (PRs opened, issues closed, hours saved)
- **Single CTA at the bottom**: After the full value narrative, one clear action (book a call). No premature CTAs
- **Typography**: Inter font, generous size hierarchy (hero text large + gradient, body in muted gray), relaxed line heights
- **Mobile-first responsive**: Scales cleanly from phone to desktop

## Styling Conventions

- Use Tailwind utility classes; custom CSS lives in `src/styles/global.css` under Tailwind `@layer` directives
- Reusable classes: `.sales-section`, `.section-headline`, `.section-body`, `.mockup-frame`, `.fade-in-section`, `.gradient-text`, `.cta-button`
- Colors match Tembo's actual brand (from tembo.io):
  - Background: `bg-tembo-bg` (`#141414`) — Tembo's `--surface-background`
  - Surface/cards: `bg-tembo-surface` (`#212121`) — Tembo's `--surface-raised`
  - Accent: `bg-accent` / `text-accent` (`#0083f5`) and `accent-light` (`#299bff`) — Tembo's blue
  - Teal accent: `text-teal-brand` (`#00d9e0`) — secondary accent
  - Text hierarchy: `text-white`, `text-white/80`, `text-white/60`, `text-white/40` (opacity-based, matching Tembo's overlay system)
  - Borders: `border-white/[0.06]` (subtle), `border-white/10` (stronger)
  - Font: Inter, `font-medium` headings (matching tembo.io), `font-semibold` for hero H1
- All pages have `<meta name="robots" content="noindex, nofollow">` — these are private sales URLs

## Prospect Config

Defined in `src/content/prospects/_schema.ts`. Key fields:

| Field | Purpose |
|-------|---------|
| `slug` | URL path segment |
| `firstName`, `company`, `role` | Personalization tokens |
| `heroHeadline` | Main H1 on the page |
| `painPoints`, `targetAudience` | Used in section copy |
| `repos`, `techStack` | Shown in mockups |
| `calendarStats` | Numbers for the stats grid |
| `sections` | Boolean map toggling which sections render |
| `ctaType`, `ctaUrl`, `ctaLabel` | CTA configuration |
| `senderName`, `senderRole` | "From" attribution at page bottom |

## Adding a New Prospect

```bash
npm run new-prospect
# Follow prompts → creates JSON + asset directory
# Edit the JSON to customize headline, pain points, stats, etc.
# Run `npm run dev` to preview at localhost:4321/d/{slug}
```

Or manually: copy an existing JSON in `src/content/prospects/`, change the values, and add any custom images to `public/images/prospects/{slug}/`.

## Current State

- Hero, CalendarTease, SectionHow (Slack mockup), and CTA are implemented
- SectionCodebase, SectionMultiRepo, SectionAutomations, SectionFeedback, and SectionProof are placeholders
- No analytics yet (PostHog placeholder in `.env.example`)
- CTA scroll tracking via IntersectionObserver in the layout
