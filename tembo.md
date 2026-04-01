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
│   ├── SectionHow.astro          # "Tag @tembo → get a PR" with Slack mockup (DONE)
│   ├── SectionCodebase.astro     # "Inside your codebase" — dashboard mockup (PLACEHOLDER)
│   ├── SectionMultiRepo.astro    # "One task, multiple repos" — multi-PR mockup (PLACEHOLDER)
│   ├── SectionAutomations.astro  # "Automations" — Sentry auto-fix, scheduled tasks (PLACEHOLDER)
│   ├── SectionFeedback.astro     # "Feedback loop" — PR review iteration (PLACEHOLDER)
│   ├── SectionProof.astro        # Social proof — stats, customer logos (PLACEHOLDER)
│   └── CTA.astro                 # Final call-to-action: "Book a walkthrough"
├── styles/global.css             # Tailwind directives + custom component classes
public/
├── images/tembo-logo.svg         # Full Tembo wordmark
├── images/tembo-icon.svg         # Small Tembo icon (for favicon, chat avatars)
├── images/mockups/               # Shared mockup assets
└── images/prospects/{slug}/      # Per-prospect custom screenshots
scripts/
└── new-prospect.sh               # CLI helper to scaffold a new prospect config
```

## Design System

### Brand Colors (from tembo.io)

- Background: `#141414` (Tembo's `--surface-background`)
- Surface/cards: `#212121` (Tembo's `--surface-raised`)
- Primary accent: `#0083f5` / hover: `#299bff` (Tembo's blue)
- Secondary accent: `#00d9e0` (teal)
- Text hierarchy uses opacity on white: `text-white`, `text-white/80`, `text-white/60`, `text-white/40`
- Borders: `border-white/[0.06]` (subtle), `border-white/10` (stronger)
- Tailwind custom classes are defined in `global.css`: `bg-tembo-bg`, `bg-tembo-surface`, `text-accent`, `gradient-text`, etc.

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

## What Still Needs to Be Built

### Placeholder Sections (Priority)

These 5 section components are stubs that say "Coming Soon." Each needs:
1. A step number and compelling headline
2. 2-3 sentences of body copy explaining the feature (personalized with prospect data)
3. A realistic mockup built in HTML/CSS (not an image) inside a MockupFrame

| Component | Feature | Mockup Idea |
|-----------|---------|-------------|
| `SectionCodebase.astro` | Tembo works inside your codebase | Tembo dashboard showing a task in progress — repo selected, agent working, progress indicators |
| `SectionMultiRepo.astro` | One task, multiple repos | Split view or linked cards showing 3 PRs opened across different repos from a single task |
| `SectionAutomations.astro` | Automations run while you sleep | Sentry error → Tembo auto-fix flow, or a schedule view showing recurring tasks |
| `SectionFeedback.astro` | The feedback loop | GitHub PR view with @tembo comment, feedback, and updated commits |
| `SectionProof.astro` | Social proof / results | Stats bar ("Running thousands of tasks daily"), or testimonial-style proof points |

### Design Polish

- Scroll behavior should match the Orbit reference (sticky parallax scenes, not just simple fade-ins)
- Mobile responsiveness needs verification at 375px
- Hover states and micro-interactions throughout
- The CalendarTease section needs a more visual treatment (week view mockup, not just 3 numbers)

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