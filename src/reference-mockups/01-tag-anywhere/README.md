# Mockup 1: Tag @tembo Anywhere

## What this is
A Slack thread panel showing a user tagging @tembo with a task 
and Tembo replying with a successful task completion.

## Target component
Replace the mockup content inside `src/components/SectionHow.astro`

## Fonts used
- **Circular Std** (700 weight) — for "Thread" header
- **Lato** (400, 600, 700) — for all message text, timestamps, labels
- **SF Mono** (500) — for inline code snippets
These fonts should be loaded in the component or layout. 
Do NOT replace with Inter or any other font.

## Colors (from Figma CSS variables)
- Text strong: rgba(0, 0, 0, 0.80)
- Text weak: rgba(0, 0, 0, 0.40)
- Text default: rgba(0, 0, 0, 0.60)
- Blue/mention: #0268C0
- Blue background: rgba(0, 131, 245, 0.08)
- Code red: #CB1010
- Code bg: rgba(0, 0, 0, 0.06)
- Border: rgba(0, 0, 0, 0.08)
- Surface bg: white
- Frame bg: #F0F0F0

NOTE: This mockup has a LIGHT background (white/grey), not dark. 
The MockupFrame wrapper should handle the outer dark card, 
but the mockup interior is light-themed to match real Slack.

## Content to personalize
- "Benjamin" → use `{prospect.firstName}` from config
- "@benja" → use first 5 chars of prospect's first name
- "main repo" → could use first repo from `{prospect.repos[0]}`
- Company-specific details in the task description

## Animation
- Thread header fades in first
- User message fades in second
- Divider + "1 reply" fades in
- Tembo reply slides up last
- Code snippets inside the reply animate in with a slight stagger

## Reference files
- `mockup.html` — Figma export with exact structure and styles
- `mockup.png` — Visual target (how it should look when done)
- `mockup.svg` — Components (what you need to include)
- `styles.css` — Text and color styles
