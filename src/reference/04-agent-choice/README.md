# Mockup 4: Agent Choice

## What this is
An agent and model selector dropdown UI floating over a landscape painting 
background. Shows that Tembo supports multiple coding agents and models 
with no lock-in. Exported from Figma via Anima.

## Target component
Build or replace the Step 4 section component. This section comes after 
the automations section (Step 3).

## File inventory
- README.md — this file
- index.html — Anima HTML export (THE MARKUP TO USE)
- style.css — Anima CSS export (THE STYLES TO USE)
- globals.css — global reset + font declarations (UPDATED for self-hosted fonts)
- styleguide.css — CSS variables / design tokens
- mockup.png — Figma screenshot for visual verification
- images/ — all SVG icons and background painting

## Image files in images/
- background-painting.jpg — landscape background
- Anthropic-top-icon.svg — Anthropic "A" icon for the top selector pill
- claude-top-icon.svg — Claude icon for the top selector pill
- up-down.svg — up/down arrows for the selector pill
- checkmark-1-small.svg — checkmark for selected agent (Claude Code)
- right-arrow.svg — chevron right arrow on each agent/model row
- codex-icon.svg — Codex agent icon
- opencode-icon.svg — OpenCode agent icon
- cursor-logo.svg — Cursor agent icon
- opus-icon.svg — Anthropic model icon (used for Opus, Sonnet, Haiku rows)
- gemini-icon.svg — Gemini icon
- chatgpt.svg — ChatGPT/OpenAI icon (used for GPT model rows)
- auto.svg — sparkle icon for "Auto" model selection
- filter-models.svg — cursor/caret for the filter models input

## IMPORTANT: Not all icons need to be perfect
Both dropdown lists (agents and models) fade out at the bottom with a 
white gradient overlay. The items near the bottom of each list (AmpCode, 
Gemini, Cline, Amazon Q, Hugging Face, Replit, Aider in the agents list 
and GPT-5, GPT-5 Fast, GPT 4.1, GPT-4o, Grok Code, Grok 4, Deepseek R1, 
Deepseek V3.1 in the models list) are either partially or fully hidden 
behind this fade. If any of these rows have placeholder or incorrect icons, 
it does not matter — they are not visible in the final render. Only the 
top ~5 items in each list are actually seen by the user.

## Implementation steps
1. Move all files from images/ to public/images/agent-choice-mockup/
2. Paste the HTML from index.html into the Step 4 component
3. Merge style.css, globals.css, and styleguide.css into the component's 
   scoped <style> block
4. Update all image src paths from images/ to /images/agent-choice-mockup/
5. Fix any CSS that references url(./img/) to point to /images/agent-choice-mockup/
6. Do NOT add MockupFrame — no window chrome on this mockup
7. Do NOT import the Meyer reset CSS — skip the @import line from globals.css, 
   it will break the rest of the page
8. The "mockup" label in the top-left corner of the Figma design should NOT 
   be rendered — that's a Figma layer name

## DO NOT
- Rewrite or restructure the HTML
- Change any CSS values
- Remove CSS variables from styleguide.css
- Add MockupFrame wrapper
