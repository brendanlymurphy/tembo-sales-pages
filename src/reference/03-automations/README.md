# Mockup 3: Automations

## What this is
Two overlapping UI cards (an Automations list and an Execution Rules panel) 
floating over a background photograph. Shows how Tembo automations run on 
schedules and triggers without user intervention.

## Target component
Build or replace `src/components/SectionAutomations.astro`

## File inventory
- `README.md` — this file (the brief)
- `mockup.svg` — Figma SVG export (layout + structure)...IGNORE THIS SVG, it will take up too much context.
- `mockup.html` — Figma HTML export (div structure + inline styles)
- `mockup.png` — 2x screenshot (visual target — ultimate source of truth)
- `styles.css` — exact text styles from Figma

## Fonts used
Check `styles.css` for exact fonts, sizes, and weights. Font files are 
already loaded in `public/fonts/`. @font-face rules should already exist 
in `global.css` from previous mockups. If this mockup introduces new fonts 
or weights, add @font-face rules. Do NOT substitute fonts.

## Colors
Check `styles.css` for exact color values. The UI cards have white/light 
backgrounds with subtle shadows. There is NO full-frame white/grey background 
like the other mockups — the cards float directly over the background image.

## Background image
- File: `public/images/autumn.jpg`
- Behavior: `background-size: cover` / `background-position: center`
- The image fills the entire mockup frame behind the UI cards
- On different screen sizes, the IMAGE scales and crops — the UI cards do NOT scale
- The frame height should match the other mockup sections (mockups 1 and 2)

## Layout
This mockup is NOT a single box. It has two layers:
1. Background: autumn.jpg covering the full frame
2. Foreground: two UI cards with white backgrounds and shadows, positioned 
   with overlap — Automations card lower-left, Execution Rules card upper-right

Match the card positioning and overlap exactly from mockup.png.

## Content to personalize
- "Benjamin Akar" → use `prospect.firstName` from config
- Automation template names (e.g. "Daily Standup Summary from GitHub Commits") 
  should stay as-is — these are real product features, not prospect-specific
- Dates and times can stay as-is or be made dynamic

## Animation
- Background image fades in or is already visible
- Automations card slides in from the left
- Execution Rules card slides in from the right (slight delay)
- Content within each card (list items, schedule rows) staggers in after card lands
- Keep animations subtle

## CRITICAL: Match the Figma reference exactly
- Compare output against `mockup.png` for all spacing, padding, and layout
- Do not clip or crop the UI cards — every element in mockup.png must be visible
- Do not add or remove UI elements
- Preserve the overlap and relative positioning between the two cards
- The outer MockupFrame provides dark card chrome — autumn.jpg lives inside that frame
