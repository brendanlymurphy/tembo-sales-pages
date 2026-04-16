# Mockup 3: Automations

## What this is
Two overlapping cards over an autumn landscape background, exported from 
Figma via Anima as two separate components that need to be combined.

## File inventory

### Main mockup (left card + background)
- index.html — Anima HTML for the Stack (background + Automations card)
- style.css — Stack styles
- globals.css — Stack globals + font declarations
- styleguide.css — Stack CSS variables / design tokens
- img/ — all images and icons

### Execution Rules card (right card)
- tasks/index.html — Anima HTML for the Execution Rules card
- tasks/style.css — Tasks styles  
- tasks/globals.css — Tasks globals + font declarations
- tasks/styleguide.css — Tasks CSS variables / design tokens

### Visual reference
- mockup.png — Figma screenshot showing how the final result should look

## How to combine them

The main index.html currently has this line:
<div class="tasks-wrapper"><img class="tasks" src="img/tasks.png" /></div>

Replace that <img> tag with the actual HTML content from tasks/index.html 
(the contents of the <body> tag, i.e. the div with class="tasks" and 
everything inside it).

The .tasks-wrapper class in the main style.css already has the correct 
positioning, rotation, shadow, and border-radius for the right card. 
The tasks/style.css provides the internal styling for the card content.

## Implementation steps

1. Move all files from img/ to public/images/automations-mockup/
2. Paste the main index.html into SectionAutomations.astro
3. Replace the tasks.png <img> tag with the real HTML from tasks/index.html
4. Merge ALL CSS files (both style.css files, both globals.css, both 
   styleguide.css) into the component's scoped <style> block
5. Scope/prefix class names if there are conflicts between the two exports 
   (both use generic names like .div, .div-2, etc. — the Stack classes are 
   scoped under .stack and the Tasks classes are scoped under .tasks, so 
   they should not conflict)
6. Update all image src paths from img/ to /images/automations-mockup/
7. Fix font loading: replace the @font-face declarations that use 
   local("Inter-Medium") and local("Inter-SemiBold") with ones pointing 
   to /fonts/Inter-VariableFont_opsz,wght.woff2
8. For avatar images: use the prospect's profile image from the prospect 
   config. The image lives at the path specified in the prospect JSON config 
   under the profile image field. Replace the CSS background-image urls 
   for .avatar, .avatar-2, and .avatar-3 with the prospect's profile image.
9. Replace "Benjamin Akar" and "Darren Baldwin" with prospect.firstName 
   and prospect.lastName from config props
10. Wrap the two cards in FadeInSection for scroll animation

## DO NOT
- Rewrite or restructure the HTML from either export
- Change any CSS values (positioning, shadows, transforms, colors)
- Remove CSS variables from styleguide.css
- Add MockupFrame wrapper — there is no window chrome on this mockup
- Change the rotation values (rotate -4.64deg) on any element
