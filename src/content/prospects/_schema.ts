export interface ProspectConfig {
  slug: string;
  firstName: string;
  lastName: string;
  fullName: string;
  role: string;
  company: string;
  companyLogo?: string;
  profileImage?: string | null;
  companyImage?: string | null;
  /** Resolved at build time from profileImage filename */
  profileImageUrl?: string;
  /** Resolved at build time from companyImage filename */
  companyImageUrl?: string;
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
    agentChoice: boolean;
    feedback: boolean;
    proof: boolean;
    security: boolean;
  };
  ctaType: 'calendly' | 'link' | 'email';
  ctaUrl: string;
  ctaLabel: string;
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
