# Mockup 2: Multi-Repo Operations

## What this is
A visual showing coordinated PRs across multiple repositories from a single task. 
Based on the multi-repo graphic from tembo.io's homepage.

## Target component
Replace the mockup content inside `src/components/SectionMultiRepo.astro`

## File inventory
- `README.md` — this file (the brief)
- `mockup.svg` — Figma SVG export (layout + structure)
- `mockup.html` — Figma HTML export (div structure + inline styles)
- `mockup.png` — 2x screenshot (visual target)
- `styles.css` — exact text styles from Figma

## Fonts used
- Inter (500, 520, 600) — variable font file at /public/fonts/Inter-VariableFont_opsz,wght.woff2
- SF Mono (500) — at /public/fonts/SF-Mono-Medium.otf
@font-face rules may need to be added to global.css if not already present.

**you may need to add to global.css:**

@font-face {
  font-family: 'Inter';
  src: url('/fonts/Inter-VariableFont_opsz,wght.woff2') format('woff2-variations');
  font-weight: 100 900;
  font-display: swap;
}

## Colors
Check `styles.css` for exact color values. This mockup has a LIGHT background 
(white/grey), not dark. The MockupFrame wrapper handles the outer dark card 
chrome — the mockup interior is light-themed.

## Content to personalize
- Any repo names → use repos from `prospect.repos` array in config
- Any company name → use `prospect.company` from config
- Any person name → use `prospect.firstName` from config
- Don't hardcode any prospect-specific text

## Animation
- Wrap text elements in FadeInSection for scroll-triggered animation
- PR cards or repo entries should stagger in sequentially
- Status indicators (check marks, merge badges) animate in after their card lands

## CRITICAL: Match the Figma reference exactly
- Compare your output against `mockup.png` for spacing, padding, font sizes, and layout
- Do not add extra padding or whitespace beyond what the Figma design shows
- Do not add UI elements that aren't in the Figma design
- The mockup.png is the source of truth for how this should look
