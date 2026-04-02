# Tembo Sales Pages

## What This Is

Personalized outbound sales pages for [Tembo](https://tembo.io). Each prospect gets a unique URL (`/d/{slug}`) with a tailored, long-scroll walkthrough showing exactly how Tembo would work alongside their engineering team. Think of it as a hyper-personalized pitch deck that lives as a web page.

This is modeled after [this Orbit Marketing NAM page](https://samples.orbitmarketing.io/d/connor-paton/nam_website_v12) — study that page's scroll behavior, pacing, mockup style, and narrative structure. Our version adapts the same approach for Tembo's product.

## Tech Stack

- **Astro 5** — static site generator, one HTML page per prospect at build time
- **Tailwind CSS 3** — utility-first styling
- **No JS frameworks** — vanilla IntersectionObserver for scroll animations
- **Inter font** from Google Fonts

## Project Structure

```
src/
├── pages/d/[slug].astro          # Dynamic route — generates one page per prospect JSON
├── content/prospects/
│   ├── _schema.ts                # ProspectConfig TypeScript interface + validation
│   └── {slug}.json               # One config file per prospect (all personalization lives here)
├── layouts/SalesPageLayout.astro  # HTML shell: fonts, meta tags, dark theme, scroll tracking
├── components/
│   ├── Hero.astro                # Full-viewport opening: logo, personalized headline, scroll arrow
│   ├── ScrollIndicator.astro     # Animated bouncing "Scroll" arrow
│   ├── FadeInSection.astro       # Wrapper: fades children in when scrolled into view
│   ├── MockupFrame.astro         # Reusable dark browser/app chrome (3-dot title bar)
│   ├── CalendarTease.astro       # Stats grid: PRs opened, issues closed, hours reclaimed
│   ├── SectionHow.astro          # "Tag @tembo → get a PR" with Slack mockup
│   ├── SectionCodebase.astro     # "Deep context" — Tembo dashboard mockup
│   ├── SectionMultiRepo.astro    # "One task, multiple repos" — GitHub multi-PR mockup
│   ├── SectionAutomations.astro  # "Bugs fix themselves" — Sentry auto-fix, scheduled tasks
│   ├── SectionFeedback.astro     # "Iterate like a teammate" — PR review iteration
│   ├── SectionProof.astro        # "Teams shipping with Tembo" — stats dashboard + customer logos
│   └── CTA.astro                 # Final call-to-action: "Book a walkthrough"
├── styles/global.css             # Tailwind directives + custom component classes
public/
└── images/tembo-logo.svg         # Full Tembo wordmark
scripts/
└── new-prospect.sh               # CLI helper to scaffold a new prospect config
```

## Design System

### Colors (b&w design direction)

- Light sections: `#fafafa` background, `#111` text, opacity-based hierarchy (`text-black/[0.92]`, `text-black/60`, `text-black/40`)
- Dark mockups: `#141414` background, `#212121` (`bg-tembo-surface`) for cards/chrome, white/opacity text
- Text hierarchy uses opacity on both light (`text-black/XX`) and dark (`text-white/XX`) surfaces
- Borders: `border-white/[0.06]` (subtle), `border-white/10` (stronger) in dark; `border-black/[0.08]` in light
- CTA button: `#111111` background, white text
- Mockup-internal colors (Slack, GitHub themes) use realistic inline styles for those UIs
- Tailwind custom class: `bg-tembo-surface`. Other custom classes in `global.css`: `.sales-section`, `.section-headline`, `.mockup-frame`, `.gradient-text`, `.cta-button`

### Typography

- Font: Inter (400, 500, 600, 700, 800)
- Hero H1: large, `font-semibold`, tight tracking
- Section headlines: `text-3xl md:text-4xl font-bold tracking-tight`
- Body: `text-lg md:text-xl text-white/60 leading-relaxed`
- Labels/step numbers: `text-sm font-medium uppercase tracking-widest` in accent color

### Scroll & Animation Behavior

The page should use a **narrative scroll** pattern matching the Orbit reference:
- Viewport-locked sticky scenes (150vh per scene) with cross-fade transitions
- Scenes fade in (0-15% scroll progress), hold (15-85%), fade out (85-100%)
- FadeInSection component handles per-element reveal animations
- Smooth, premium feel — no janky jumps

### Mockup Style

- Dark browser/app chrome frames (MockupFrame component)
- 3-dot title bar, subtle borders, `shadow-2xl`
- Content inside mockups should look realistic — proper UI elements, avatars, timestamps, realistic text
- Use the prospect's company name, repo names, and tech stack from the JSON config in all mockups
- Reference actual Slack, GitHub, Linear, and Tembo dashboard UI patterns

## Prospect Personalization System

All personalization comes from JSON files in `src/content/prospects/`. Key fields:

- `slug` → URL: `/d/{slug}`
- `firstName`, `lastName`, `company`, `role` → used throughout copy
- `heroHeadline`, `heroSubtext` → hero section content
- `painPoints` → woven into section narratives
- `repos` → shown in mockups (e.g. `[repo=api]` in Slack messages)
- `techStack` → mentioned in codebase section
- `calendarStats` → numbers for the stats grid
- `sections` → boolean map toggling which sections render
- `ctaType`, `ctaUrl`, `ctaLabel` → CTA configuration
- `senderName`, `senderRole` → sign-off at bottom

When building sections, always pull data from the prospect config via props — never hardcode company names, repo names, or tech stack references.

## What Tembo Is (for writing copy)

Tembo is an **AI coding agent orchestration platform**. Key messaging:

- **Tag @tembo anywhere** — Slack, Linear, GitHub, PR comments — describe a task in plain English, get a PR back
- **Agent-agnostic** — works with Claude Code, Codex, Cursor, Amp, OpenCode. No vendor lock-in.
- **Multi-repo operations** — one task can open PRs across multiple repositories
- **Automations** — event-driven (Sentry errors → auto-fix PR) and scheduled (weekly security scans, changelog generation)
- **Feedback loop** — mention @tembo in PR comments to iterate; agent processes feedback and pushes updated commits
- **Enterprise controls** — audit trail, signed commits, SSO, budget controls, model allowlists
- **MCP server support** — agents connect to external tools (Notion, databases, APIs) during task execution

Product docs: https://docs.tembo.io
Marketing site: https://tembo.io

## Potential Improvements

- Mobile responsiveness verification at 375px
- Hover states and micro-interactions throughout
- CalendarTease could use a more visual treatment (week view mockup, not just 3 numbers)
- PostHog analytics integration (placeholder in `.env.example`)

## Commands

```bash
npm run dev          # Dev server at localhost:4321
npm run build        # Static build to dist/
npm run preview      # Preview production build
npm run new-prospect # Scaffold a new prospect config + asset directory
```

## Important Rules

- All pages are **noindex, nofollow** — these are private sales URLs
- Never hardcode prospect-specific data in components — always use props from the JSON config
- Keep JavaScript minimal — Astro ships zero JS by default, only add what's needed for scroll behavior
- Images in `public/` are served as-is; use Astro's image optimization for anything in `src/`
- Test changes at `http://localhost:4321/d/connor-paton` (the example prospect)