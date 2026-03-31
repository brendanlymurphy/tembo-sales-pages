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
