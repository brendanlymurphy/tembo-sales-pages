#!/bin/bash
# =============================================================
# Tembo Sales Pages — Full Project Setup Script
# Run from inside ~/tembo-sales-pages (or wherever you want it)
# =============================================================

set -e
echo "🐘 Setting up Tembo Sales Pages..."
echo ""

# --- Create all directories ---
mkdir -p public/fonts
mkdir -p public/images/mockups
mkdir -p public/images/prospects/connor-paton
mkdir -p src/content/prospects
mkdir -p src/layouts
mkdir -p src/components
mkdir -p src/styles
mkdir -p src/pages/d
mkdir -p scripts

# --- package.json ---
cat > package.json << 'ENDOFFILE'
{
  "name": "tembo-sales-pages",
  "type": "module",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "astro dev",
    "build": "astro build",
    "preview": "astro preview",
    "new-prospect": "bash scripts/new-prospect.sh"
  },
  "dependencies": {
    "astro": "^5.7.10"
  },
  "devDependencies": {
    "@astrojs/tailwind": "^6.0.2",
    "tailwindcss": "^4.1.4",
    "sharp": "^0.33.0"
  }
}
ENDOFFILE

# --- astro.config.mjs ---
cat > astro.config.mjs << 'ENDOFFILE'
import { defineConfig } from 'astro/config';
import tailwind from '@astrojs/tailwind';

export default defineConfig({
  integrations: [tailwind()],
  output: 'static',
  site: 'https://sales.tembo.io',
  build: {
    format: 'directory',
  },
  vite: {
    json: {
      stringify: false,
    },
  },
});
ENDOFFILE

# --- tsconfig.json ---
cat > tsconfig.json << 'ENDOFFILE'
{
  "extends": "astro/tsconfigs/strict"
}
ENDOFFILE

# --- .gitignore ---
cat > .gitignore << 'ENDOFFILE'
node_modules/
dist/
.astro/
.DS_Store
.env
ENDOFFILE

# --- .env.example ---
cat > .env.example << 'ENDOFFILE'
# No env vars needed yet — add analytics keys here later
# POSTHOG_KEY=
ENDOFFILE

# --- README.md ---
cat > README.md << 'ENDOFFILE'
# Tembo Sales Pages

Personalized outbound sales pages for Tembo prospects.

## Quick start

```bash
npm install
npm run dev
# Visit http://localhost:4321/d/connor-paton
```

## Add a new prospect

```bash
npm run new-prospect
```

## Deploy

```bash
npm run build
# Output is in dist/ — deploy to Vercel, Netlify, or any static host
```
ENDOFFILE

# --- Placeholder favicon ---
cat > public/favicon.svg << 'ENDOFFILE'
<svg width="32" height="32" viewBox="0 0 153 152" fill="none" xmlns="http://www.w3.org/2000/svg">
<path fill-rule="evenodd" clip-rule="evenodd" d="M68.165 68.0282C71.9794 21.5562 33.7938 -3.36698 0.162743 0.366863V32.4975C22.0604 27.5172 41.2765 46.3265 35.9699 68.0282H68.165Z" fill="#111111"/>
<path fill-rule="evenodd" clip-rule="evenodd" d="M84.8352 68.028C81.0207 21.5561 119.206 -3.36706 152.837 0.366784V32.4973C130.94 27.517 111.724 46.3263 117.03 68.028H84.8352Z" fill="#111111"/>
<path fill-rule="evenodd" clip-rule="evenodd" d="M60.9285 83.972C57.1141 130.444 95.2997 155.367 128.931 151.633V119.503C107.033 124.483 87.817 105.674 93.1236 83.972H60.9285Z" fill="#111111"/>
</svg>
ENDOFFILE

# --- Placeholder logo ---
cat > public/images/tembo-logo.svg << 'ENDOFFILE'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 120 32" fill="white">
  <text y="24" font-size="24" font-family="system-ui" font-weight="700">tembo</text>
</svg>
ENDOFFILE

# --- Global CSS ---
cat > src/styles/global.css << 'ENDOFFILE'
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  html {
    scroll-behavior: smooth;
  }
  ::-webkit-scrollbar {
    width: 6px;
  }
  ::-webkit-scrollbar-track {
    background: rgb(24 24 27);
  }
  ::-webkit-scrollbar-thumb {
    background: rgb(63 63 70);
    border-radius: 3px;
  }
}

@layer components {
  .sales-section {
    @apply mx-auto max-w-3xl px-6 py-24 md:py-32;
  }
  .section-headline {
    @apply text-3xl md:text-4xl font-bold tracking-tight text-white mb-6;
  }
  .section-body {
    @apply text-lg md:text-xl text-zinc-400 leading-relaxed;
  }
  .mockup-frame {
    @apply rounded-xl border border-zinc-800 bg-zinc-900 overflow-hidden shadow-2xl shadow-black/50;
  }
  .mockup-frame-bar {
    @apply flex items-center gap-2 px-4 py-3 bg-zinc-800/50 border-b border-zinc-800;
  }
  .mockup-frame-dot {
    @apply w-3 h-3 rounded-full;
  }
  .fade-in-section {
    opacity: 0;
    transform: translateY(30px);
    transition: opacity 0.7s ease-out, transform 0.7s ease-out;
  }
  .fade-in-section.is-visible {
    opacity: 1;
    transform: translateY(0);
  }
  .gradient-text {
    @apply bg-clip-text text-transparent bg-gradient-to-r from-emerald-400 to-cyan-400;
  }
  .cta-button {
    @apply inline-flex items-center gap-2 px-8 py-4 text-lg font-semibold
           bg-emerald-500 hover:bg-emerald-400 text-zinc-950
           rounded-xl transition-all duration-200
           shadow-lg shadow-emerald-500/25 hover:shadow-emerald-400/40;
  }
}
ENDOFFILE

# --- Prospect schema ---
cat > src/content/prospects/_schema.ts << 'ENDOFFILE'
export interface ProspectConfig {
  slug: string;
  firstName: string;
  lastName: string;
  fullName: string;
  role: string;
  company: string;
  companyLogo?: string;
  targetAudience: string[];
  painPoints: string[];
  repos?: string[];
  techStack?: string[];
  heroHeadline: string;
  heroSubtext?: string;
  calendarStats: {
    prsOpened: number;
    issuesClosed: number;
    hoursReclaimed: number;
  };
  sections: {
    how: boolean;
    codebase: boolean;
    multiRepo: boolean;
    automations: boolean;
    feedback: boolean;
    proof: boolean;
  };
  ctaType: 'calendly' | 'link' | 'email';
  ctaUrl: string;
  ctaLabel: string;
  mockups?: {
    calendar?: string;
    dashboard?: string;
    slack?: string;
  };
  senderName: string;
  senderRole: string;
  createdAt: string;
  expiresAt?: string;
}

export function validateProspect(data: unknown): ProspectConfig {
  const p = data as ProspectConfig;
  if (!p.slug) throw new Error('Prospect config missing: slug');
  if (!p.firstName) throw new Error('Prospect config missing: firstName');
  if (!p.company) throw new Error('Prospect config missing: company');
  if (!p.heroHeadline) throw new Error('Prospect config missing: heroHeadline');
  if (!p.ctaUrl) throw new Error('Prospect config missing: ctaUrl');
  if (!p.sections) throw new Error('Prospect config missing: sections');
  return p;
}
ENDOFFILE

# --- Example prospect config ---
cat > src/content/prospects/connor-paton.json << 'ENDOFFILE'
{
  "slug": "connor-paton",
  "firstName": "Connor",
  "lastName": "Paton",
  "fullName": "Connor Paton",
  "role": "CGO",
  "company": "Acme Corp",
  "companyLogo": null,
  "targetAudience": [
    "Engineering teams shipping 50+ PRs/week",
    "Platform teams managing multi-service architectures",
    "Engineering leaders looking to 3x sprint velocity"
  ],
  "painPoints": [
    "Engineers context-switching between Slack, Linear, and GitHub",
    "Production bugs sitting untriaged for hours",
    "Cross-repo changes requiring manual coordination"
  ],
  "repos": ["api", "web-app", "shared-lib", "docs"],
  "techStack": ["Next.js", "TypeScript", "PostgreSQL", "Terraform"],
  "heroHeadline": "Connor, scroll to see exactly how Tembo would work alongside your engineering team...",
  "heroSubtext": "We built this walkthrough specifically for your stack and workflow.",
  "calendarStats": {
    "prsOpened": 14,
    "issuesClosed": 9,
    "hoursReclaimed": 23
  },
  "sections": {
    "how": true,
    "codebase": true,
    "multiRepo": true,
    "automations": true,
    "feedback": true,
    "proof": true
  },
  "ctaType": "calendly",
  "ctaUrl": "https://calendly.com/tembo/demo",
  "ctaLabel": "Book a 15-min walkthrough",
  "mockups": {
    "calendar": null,
    "dashboard": null,
    "slack": null
  },
  "senderName": "Brendan",
  "senderRole": "Growth @ Tembo",
  "createdAt": "2026-03-31",
  "expiresAt": null
}
ENDOFFILE

# --- Layout ---
cat > src/layouts/SalesPageLayout.astro << 'ENDOFFILE'
---
import type { ProspectConfig } from '../content/prospects/_schema';
import '../styles/global.css';

interface Props {
  title: string;
  description: string;
  prospect: ProspectConfig;
}

const { title, description, prospect } = Astro.props;
---

<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="description" content={description} />
    <meta name="robots" content="noindex, nofollow" />
    <title>{title}</title>
    <link rel="icon" type="image/svg+xml" href="/favicon.svg" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
      rel="stylesheet"
    />
    <meta property="og:title" content={`Tembo for ${prospect.company}`} />
    <meta property="og:description" content={description} />
    <meta property="og:type" content="website" />
  </head>
  <body class="min-h-screen bg-zinc-950 text-white font-['Inter',sans-serif] antialiased">
    <slot />
    <script>
      const cta = document.querySelector('[data-cta]');
      if (cta) {
        const observer = new IntersectionObserver(
          (entries) => {
            entries.forEach((entry) => {
              if (entry.isIntersecting) {
                console.log('[tembo-sales] CTA reached:', window.location.pathname);
                observer.disconnect();
              }
            });
          },
          { threshold: 0.5 }
        );
        observer.observe(cta);
      }
    </script>
  </body>
</html>
ENDOFFILE

# --- Components ---

cat > src/components/ScrollIndicator.astro << 'ENDOFFILE'
---
---
<div class="flex flex-col items-center gap-2 animate-bounce">
  <span class="text-sm font-medium text-zinc-500 uppercase tracking-widest">Scroll</span>
  <svg class="w-6 h-6 text-zinc-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 14l-7 7m0 0l-7-7m7 7V3" />
  </svg>
</div>
ENDOFFILE

cat > src/components/FadeInSection.astro << 'ENDOFFILE'
---
---
<div class="fade-in-section">
  <slot />
</div>

<script>
  const sections = document.querySelectorAll('.fade-in-section');
  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.15, rootMargin: '0px 0px -50px 0px' }
  );
  sections.forEach((section) => observer.observe(section));
</script>
ENDOFFILE

cat > src/components/MockupFrame.astro << 'ENDOFFILE'
---
interface Props {
  title?: string;
  variant?: 'browser' | 'app';
}
const { title = '', variant = 'app' } = Astro.props;
---
<div class="mockup-frame">
  <div class="mockup-frame-bar">
    <div class="flex gap-1.5">
      <div class="mockup-frame-dot bg-zinc-600"></div>
      <div class="mockup-frame-dot bg-zinc-600"></div>
      <div class="mockup-frame-dot bg-zinc-600"></div>
    </div>
    {title && <span class="text-xs text-zinc-500 ml-3 truncate">{title}</span>}
    {variant === 'browser' && (
      <div class="flex-1 mx-4">
        <div class="bg-zinc-800 rounded-md px-3 py-1 text-xs text-zinc-500 max-w-sm mx-auto truncate">{title}</div>
      </div>
    )}
  </div>
  <div class="bg-zinc-900">
    <slot />
  </div>
</div>
ENDOFFILE

cat > src/components/Hero.astro << 'ENDOFFILE'
---
import type { ProspectConfig } from '../content/prospects/_schema';
import ScrollIndicator from './ScrollIndicator.astro';

interface Props {
  prospect: ProspectConfig;
}

const { prospect } = Astro.props;
---

<section class="relative min-h-screen flex flex-col items-center justify-center px-6">
  <div class="absolute inset-0 bg-gradient-to-b from-emerald-950/20 via-zinc-950 to-zinc-950 pointer-events-none"></div>
  <div class="relative z-10 mb-12">
    <img src="/images/tembo-logo.svg" alt="Tembo" class="h-8 opacity-60" />
  </div>
  <div class="relative z-10 max-w-2xl text-center">
    <h1 class="text-3xl md:text-5xl font-bold tracking-tight leading-tight mb-6">
      {prospect.heroHeadline}
    </h1>
    {prospect.heroSubtext && (
      <p class="text-lg md:text-xl text-zinc-400 leading-relaxed mb-4">
        {prospect.heroSubtext}
      </p>
    )}
    <p class="text-base text-zinc-500">
      And rather than give you the pitch in the abstract, we created
      <span class="text-zinc-300">customized mockups</span> of exactly how
      Tembo would work with <span class="text-white font-medium">{prospect.company}</span>'s
      codebase and workflow.
    </p>
  </div>
  <div class="relative z-10 mt-16">
    <ScrollIndicator />
  </div>
</section>
ENDOFFILE

cat > src/components/CalendarTease.astro << 'ENDOFFILE'
---
import type { ProspectConfig } from '../content/prospects/_schema';
import FadeInSection from './FadeInSection.astro';

interface Props {
  prospect: ProspectConfig;
}

const { prospect } = Astro.props;
const stats = prospect.calendarStats;
---

<section class="sales-section">
  <FadeInSection>
    <p class="section-body text-center mb-12">
      If you want your team's output to look like this by the end of next week...
    </p>

    <div class="grid grid-cols-3 gap-6 max-w-md mx-auto mb-12">
      <div class="text-center">
        <p class="text-4xl font-bold text-emerald-400">{stats.prsOpened}</p>
        <p class="text-sm text-zinc-500 mt-1">PRs opened</p>
      </div>
      <div class="text-center">
        <p class="text-4xl font-bold text-cyan-400">{stats.issuesClosed}</p>
        <p class="text-sm text-zinc-500 mt-1">Issues closed</p>
      </div>
      <div class="text-center">
        <p class="text-4xl font-bold text-white">{stats.hoursReclaimed}h</p>
        <p class="text-sm text-zinc-500 mt-1">Reclaimed</p>
      </div>
    </div>

    <p class="section-body text-center">
      ...then scroll through to see exactly how we'd do it.
    </p>
  </FadeInSection>
</section>
ENDOFFILE

cat > src/components/SectionHow.astro << 'ENDOFFILE'
---
import type { ProspectConfig } from '../content/prospects/_schema';
import FadeInSection from './FadeInSection.astro';
import MockupFrame from './MockupFrame.astro';

interface Props {
  prospect: ProspectConfig;
}

const { prospect } = Astro.props;
---

<section class="sales-section">
  <FadeInSection>
    <p class="text-sm font-medium text-emerald-400 uppercase tracking-widest mb-4">Step 1</p>
    <h2 class="section-headline">
      Tag <span class="gradient-text">@tembo</span> anywhere.<br />Get a pull request back.
    </h2>
    <p class="section-body mb-12">
      Your team already works in Slack, Linear, and GitHub.
      Tembo meets you there. Describe a task in plain English — Tembo
      analyzes {prospect.company}'s codebase, writes the code, runs your
      tests, and opens a PR.
    </p>
  </FadeInSection>

  <FadeInSection>
    <MockupFrame title="Slack — #engineering">
      <div class="p-6 space-y-4">
        <div class="flex items-start gap-3">
          <div class="w-9 h-9 rounded-md bg-zinc-700 flex-shrink-0"></div>
          <div>
            <p class="text-sm">
              <span class="font-semibold text-white">You</span>
              <span class="text-zinc-500 text-xs ml-2">2:34 PM</span>
            </p>
            <p class="text-sm text-zinc-300 mt-1">
              <span class="bg-emerald-500/20 text-emerald-400 px-1 rounded">@tembo</span>
              {" "}Fix the null pointer exception in the payment processing flow
              <span class="text-zinc-500"> [repo={prospect.repos?.[0] || 'api'}]</span>
            </p>
          </div>
        </div>
        <div class="flex items-start gap-3">
          <div class="w-9 h-9 rounded-md bg-emerald-600 flex-shrink-0 flex items-center justify-center"><svg class="w-5 h-5" viewBox="0 0 153 152" fill="#fff"><path fill-rule="evenodd" clip-rule="evenodd" d="M68.165 68.028C71.979 21.556 33.794-3.367.163.367V32.497c21.898-4.98 41.114 13.83 35.807 35.531h32.195Z"/><path fill-rule="evenodd" clip-rule="evenodd" d="M84.835 68.028c-3.814-46.472 34.371-71.395 68.002-67.661V32.497c-21.897-4.98-41.113 13.83-35.807 35.531H84.835Z"/><path fill-rule="evenodd" clip-rule="evenodd" d="M60.929 83.972c-3.815 46.472 34.371 71.395 68.002 67.661V119.503c-21.898 4.98-41.114-13.829-35.807-35.531H60.929Z"/></svg></div>
          <div>
            <p class="text-sm">
              <span class="font-semibold text-white">Tembo</span>
              <span class="text-zinc-500 text-xs ml-2">2:34 PM</span>
            </p>
            <p class="text-sm text-zinc-300 mt-1">⏳ Working on it — analyzing the {prospect.repos?.[0] || 'api'} repo now...</p>
            <div class="mt-3 border border-zinc-700 rounded-lg p-3 bg-zinc-800/50">
              <p class="text-xs text-zinc-400">
                <span class="text-emerald-400">✓</span> Cloned repo ·
                <span class="text-emerald-400">✓</span> Found root cause ·
                <span class="text-yellow-400">⏳</span> Generating fix...
              </p>
            </div>
          </div>
        </div>
      </div>
    </MockupFrame>
  </FadeInSection>
</section>
ENDOFFILE

# --- Stub components for remaining sections ---
for SECTION in SectionCodebase SectionMultiRepo SectionAutomations SectionFeedback SectionProof; do
cat > "src/components/${SECTION}.astro" << ENDOFFILE
---
import type { ProspectConfig } from '../content/prospects/_schema';
import FadeInSection from './FadeInSection.astro';

interface Props {
  prospect: ProspectConfig;
}

const { prospect } = Astro.props;
---

<section class="sales-section">
  <FadeInSection>
    <p class="text-sm font-medium text-emerald-400 uppercase tracking-widest mb-4">
      <!-- TODO: Step number -->
    </p>
    <h2 class="section-headline">
      <!-- TODO: ${SECTION} headline -->
      ${SECTION} — Coming Soon
    </h2>
    <p class="section-body mb-12">
      <!-- TODO: ${SECTION} body copy personalized with {prospect.company} -->
      This section is a placeholder. We'll build it out next.
    </p>
  </FadeInSection>
</section>
ENDOFFILE
done

cat > src/components/CTA.astro << 'ENDOFFILE'
---
import type { ProspectConfig } from '../content/prospects/_schema';

interface Props {
  prospect: ProspectConfig;
}

const { prospect } = Astro.props;
---

<section class="sales-section text-center" data-cta>
  <div class="max-w-xl mx-auto">
    <div class="w-16 h-px bg-zinc-700 mx-auto mb-16"></div>
    <h2 class="text-3xl md:text-4xl font-bold tracking-tight mb-6">
      Ready to see this in action?
    </h2>
    <p class="section-body mb-10">
      {prospect.firstName}, I'd love to walk you through how Tembo would work
      with {prospect.company}'s stack. Pick a time and I'll show you live.
    </p>
    <a href={prospect.ctaUrl} target="_blank" rel="noopener noreferrer" class="cta-button">
      {prospect.ctaLabel}
      <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 8l4 4m0 0l-4 4m4-4H3" />
      </svg>
    </a>
    <div class="mt-16 text-sm text-zinc-500">
      <p>— {prospect.senderName}, {prospect.senderRole}</p>
    </div>
  </div>
</section>
ENDOFFILE

# --- Dynamic route page ---
cat > src/pages/d/\\[slug\\].astro << 'ENDOFFILE'
---
import SalesPageLayout from '../../layouts/SalesPageLayout.astro';
import Hero from '../../components/Hero.astro';
import CalendarTease from '../../components/CalendarTease.astro';
import SectionHow from '../../components/SectionHow.astro';
import SectionCodebase from '../../components/SectionCodebase.astro';
import SectionMultiRepo from '../../components/SectionMultiRepo.astro';
import SectionAutomations from '../../components/SectionAutomations.astro';
import SectionFeedback from '../../components/SectionFeedback.astro';
import SectionProof from '../../components/SectionProof.astro';
import CTA from '../../components/CTA.astro';
import { validateProspect } from '../../content/prospects/_schema';
import type { ProspectConfig } from '../../content/prospects/_schema';

export async function getStaticPaths() {
  const prospectFiles = import.meta.glob('../../content/prospects/*.json', {
    eager: true,
  });

  const paths = Object.entries(prospectFiles)
    .filter(([path]) => !path.includes('_schema'))
    .map(([path, mod]: [string, any]) => {
      const data = mod.default || mod;
      const prospect = validateProspect(data);
      return {
        params: { slug: prospect.slug },
        props: { prospect },
      };
    });

  return paths;
}

interface Props {
  prospect: ProspectConfig;
}

const { prospect } = Astro.props;
const p = prospect;
---

<SalesPageLayout
  title={`Tembo for ${p.company} — ${p.fullName}`}
  description={`See how Tembo would work alongside ${p.company}'s engineering team.`}
  prospect={p}
>
  <main class="relative">
    <Hero prospect={p} />
    <CalendarTease prospect={p} />
    {p.sections.how && <SectionHow prospect={p} />}
    {p.sections.codebase && <SectionCodebase prospect={p} />}
    {p.sections.multiRepo && <SectionMultiRepo prospect={p} />}
    {p.sections.automations && <SectionAutomations prospect={p} />}
    {p.sections.feedback && <SectionFeedback prospect={p} />}
    {p.sections.proof && <SectionProof prospect={p} />}
    <CTA prospect={p} />
  </main>
</SalesPageLayout>
ENDOFFILE

# --- New prospect helper script ---
cat > scripts/new-prospect.sh << 'ENDOFFILE'
#!/bin/bash
set -e

echo "🐘 Tembo Sales Page — New Prospect Setup"
echo "==========================================="
echo ""

read -p "First name: " FIRST_NAME
read -p "Last name: " LAST_NAME
read -p "Company: " COMPANY
read -p "Role (e.g. VP Engineering): " ROLE
read -p "Calendly or CTA URL: " CTA_URL

SLUG=$(echo "${FIRST_NAME}-${LAST_NAME}" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')
CONFIG_FILE="src/content/prospects/${SLUG}.json"
ASSETS_DIR="public/images/prospects/${SLUG}"

if [ -f "$CONFIG_FILE" ]; then
  echo "❌ Config already exists: $CONFIG_FILE"
  exit 1
fi

mkdir -p "$ASSETS_DIR"

cat > "$CONFIG_FILE" << EOF
{
  "slug": "${SLUG}",
  "firstName": "${FIRST_NAME}",
  "lastName": "${LAST_NAME}",
  "fullName": "${FIRST_NAME} ${LAST_NAME}",
  "role": "${ROLE}",
  "company": "${COMPANY}",
  "companyLogo": null,
  "targetAudience": ["TODO"],
  "painPoints": ["TODO"],
  "repos": ["api", "frontend"],
  "techStack": ["TODO"],
  "heroHeadline": "${FIRST_NAME}, scroll to see exactly how Tembo would work alongside your engineering team...",
  "heroSubtext": "We built this walkthrough specifically for ${COMPANY}.",
  "calendarStats": { "prsOpened": 14, "issuesClosed": 9, "hoursReclaimed": 23 },
  "sections": { "how": true, "codebase": true, "multiRepo": true, "automations": true, "feedback": true, "proof": true },
  "ctaType": "calendly",
  "ctaUrl": "${CTA_URL}",
  "ctaLabel": "Book a 15-min walkthrough",
  "mockups": { "calendar": null, "dashboard": null, "slack": null },
  "senderName": "Brendan",
  "senderRole": "Growth @ Tembo",
  "createdAt": "$(date +%Y-%m-%d)",
  "expiresAt": null
}
EOF

echo "✅ Created: $CONFIG_FILE"
echo "📁 Created: $ASSETS_DIR"
echo ""
echo "Next: edit ${CONFIG_FILE}, then run 'npm run dev' → http://localhost:4321/d/${SLUG}"
ENDOFFILE

chmod +x scripts/new-prospect.sh

echo ""
echo "✅ All files created!"
echo ""
echo "Next steps:"
echo "  1. Run: npm install"
echo "  2. Run: npm run dev"
echo "  3. Visit: http://localhost:4321/d/connor-paton"
echo ""
