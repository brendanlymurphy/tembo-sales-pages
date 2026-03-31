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
