# Mockup 3: Automations

## What this is
Anima export from Figma — pixel-perfect HTML/CSS of the automations mockup.
Two overlapping UI cards floating over an autumn landscape background.

## How to use this
The index.html and style.css are a complete, working mockup exported 
directly from Figma via Anima. Drop this code into SectionAutomations.astro 
AS-IS. Do not rewrite or reinterpret.

## File inventory
- README.md — this file
- index.html — Anima HTML export (THE CODE TO USE)
- style.css — Anima CSS export (THE STYLES TO USE)
- /assets — any images/icons Anima exported
- mockup.png — Figma screenshot for visual verification

## Only changes allowed
1. Replace "Benjamin Akar" with prospect.firstName + prospect.lastName
2. Wrap the two card elements in FadeInSection for scroll animation
3. Replace image paths if they need to point to /public/images/
4. Ensure icon SVGs exist in /public/images/icons/ — if Anima exported 
   them into /assets, move them to the public directory
5. Make sure autumn.jpg path points to /images/autumn.jpg

## DO NOT
- Rewrite the CSS
- Change any positioning, shadow, or transform values
- Restructure the HTML nesting
- Add MockupFrame wrapper — there is no window chrome on this mockup
