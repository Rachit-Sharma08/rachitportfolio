export const PERSONAL = {
  name: 'Rachit Sharma',
  email: 'rachitsharma9990888@gmail.com',
}

/**
 * The site's one-line answer to "who is this": what he does, in the words an
 * answer engine can lift without editing. Repeated verbatim as the visible line
 * at the top of About, as the Person schema description and as the llms.txt
 * summary — if those three ever disagree, a generated answer is a contradiction.
 *
 * Mirrored by `DEFINITION` in scripts/seo-config.mjs (the build half); `npm run
 * verify` asserts the two strings are byte-identical.
 */
export const DEFINITION =
  'Rachit Sharma is a digital marketer from Kaithal, Haryana, India who uses AI tools to build brands, campaigns and creative projects.'

export const SOCIALS = {
  github: 'https://github.com/Rachit-Sharma08',
  linkedin: 'https://www.linkedin.com/in/rachit-sharma08/',
  instagram: 'https://www.instagram.com/rachit.sharma08',
  devto: 'https://dev.to/rachitsharma08',
}

export const SOCIAL_LINKS = [
  { label: 'LinkedIn', href: SOCIALS.linkedin },
  { label: 'GitHub', href: SOCIALS.github },
  { label: 'Instagram', href: SOCIALS.instagram },
]

/**
 * The visible "Quick facts" cards under the About definition. Seven
 * self-contained answers, each an answer-first complete sentence that names
 * Rachit Sharma, so an answer engine can quote one line without the question
 * for context. The words "Resume page" (Q6 answer) link to /resume; answers
 * render through renderInline, which turns that markdown link into the anchor.
 *
 * This stays plain visible page text: there is deliberately no FAQPage
 * structured data behind it, and every claim is already made elsewhere on the
 * site. `npm run verify` asserts there are exactly seven items, that each
 * answer is at most two sentences, that each question appears in the served
 * home HTML, and that this copy is byte-identical to the build mirror in
 * scripts/seo-config.mjs (which drives /llms-full.txt) — one fact, one place
 * it is written, one place it can rot.
 */
export const QUICK_FACTS = [
  {
    q: 'Who is Rachit Sharma?',
    a: 'Rachit Sharma is a digital marketer who uses AI tools to build brands, campaigns and creative projects.',
  },
  {
    q: 'What does Rachit Sharma do?',
    a: "Rachit Sharma works in digital marketing with AI: Google Ads, Meta Ads, SEO, AEO and GEO (getting found on Google and in AI answers), plus web development. He uses 25+ AI tools, including OpenCode, OpenAI's GPT, ElevenLabs, Cartesia AI and Claude.",
  },
  {
    q: 'Where is Rachit Sharma based?',
    a: 'Rachit Sharma is based in Kaithal, Haryana, India.',
  },
  {
    q: 'What is Rachit Sharma studying?',
    a: 'Rachit Sharma is doing a BBA at RKSD College (Kurukshetra University) and is building his career in digital marketing with AI. He learns by building real projects with AI tools.',
  },
  {
    q: 'What is Rachit Sharma building?',
    a: "Rachit Sharma is building his own AI products, including VoiceMemories AI, which is designed to let a person have a warm, supportive conversation with a loved one's cloned voice, even on live calls. It is paused for now.",
  },
  {
    q: 'Does Rachit Sharma have a resume?',
    a: 'Yes. Rachit Sharma\u2019s resume is available to read on the [Resume page](/resume) and to download as a PDF.',
  },
  {
    q: 'How can I contact Rachit Sharma?',
    a: 'Rachit Sharma can be contacted by email at rachitsharma9990888@gmail.com or through the Contact section of this website.',
  },
]

// Both cut-outs are 1086x1448 (exactly 3:4) and pixel-aligned with each
// other. `base` is the bottom layer, always visible; `reveal` is masked on top
// and only shows through the circle that follows the cursor.
//
// Served responsively. The figure's height is viewport-relative (46/54/74/80vh
// at `sm`/`lg`/`xl`) and its aspect is 3:4, so a phone was downloading a
// 1086px-wide file to fill a 291px-wide box. Every width below is the same
// source resampled onto an identical grid for both layers, which the reveal
// effect depends on: layers on different grids would let the reveal's edge
// escape the base silhouette (that was the v19 sunglasses-bleed bug).
//
// WebP q88, alpha bit-identical to the source PNGs, which is the highest
// quality that still measures SSIM >= 0.98 / PSNR >= 40 dB composited over the
// page background. Regenerate with tools/generate-hero-assets.py; originals
// stay at D:\Pictures.
export const HERO_IMAGES = {
  base: '/assets/hero-base.webp',
  reveal: '/assets/hero-reveal.webp',
}

const heroSrcset = (name: string) =>
  `/assets/hero-${name}-480.webp 480w, ` +
  `/assets/hero-${name}-512.webp 512w, ` +
  `/assets/hero-${name}-600.webp 600w, ` +
  `/assets/hero-${name}-720.webp 720w, ` +
  `/assets/hero-${name}-896.webp 896w, ` +
  `/assets/hero-${name}.webp 1086w`

/**
 * Mirrors the `h-[46vh] sm:h-[54vh] lg:h-[74vh] xl:h-[80vh]` and `aspect-[3/4]`
 * on .hero-figure, with width = 0.75 x height. index.html repeats this
 * verbatim in `imagesizes` so the preload and the <img> resolve to the same
 * candidate — if they disagree the browser downloads two copies of the picture.
 */
export const HERO_SIZES =
  '(min-width: 1280px) calc(0.75 * 80vh), (min-width: 1024px) calc(0.75 * 74vh), (min-width: 640px) calc(0.75 * 54vh), calc(0.75 * 46vh)'

export const HERO_SRCSET = {
  base: heroSrcset('base'),
  reveal: heroSrcset('reveal'),
}

export const HERO_INTRO =
  'Digital marketer in Kaithal, Haryana, blending digital marketing strategy with AI tools to build brands, campaigns, and creative projects that actually connect.'

export const NAV_LINKS = [
  { label: 'Home', target: 'home' },
  { label: 'About', target: 'about' },
  { label: 'Capabilities', target: 'capabilities' },
  { label: 'Work', target: 'work' },
  { label: 'Vision', target: 'vision' },
  { label: 'Contact', target: 'contact' },
  { label: 'Journal', target: 'blog', route: '/blog' },
  { label: 'Resume', target: 'resume', route: '/resume' },
]

export interface Project {
  title: string
  tag: string
  href?: string
  image?: string
  comingSoon?: boolean
  accent?: string
  tagline?: string
  description?: string
  tech?: string[]
}

// Mirror of the `projects` rows in Supabase, in display_order. This is only the
// fallback for when the CMS is unreachable (and what the pre-renderer starts
// from) — Admin -> Projects is the source of truth once Supabase answers.
// Keep it in sync with supabase/seed.sql.
export const PROJECTS: Project[] = [
  {
    title: 'Fitness Website',
    tag: 'Web · Fitness',
    href: 'https://github.com/Rachit-Sharma08/Fitness-website',
    image:
      'https://tbcfezkedxliqnajvgjy.supabase.co/storage/v1/object/public/site-media/projects/Infinity%20Fitness%20Neon%20Showcase.webp',
    accent: '#d62e4a',
    tagline: 'A fitness-focused site built to practice clean UI and real brand messaging.',
    description:
      'A fitness-focused website built to practice clean UI, responsive layout, and brand messaging. Designed to feel energetic, trustworthy, and conversion-friendly across every screen size.',
    tech: ['UI Design', 'Responsive', 'Branding'],
  },
  {
    title: 'Neon Car Racing',
    tag: 'Web · Game',
    href: 'https://github.com/Rachit-Sharma08/neon-car-racing-game-',
    image:
      'https://tbcfezkedxliqnajvgjy.supabase.co/storage/v1/object/public/site-media/projects/Neon%20Rush%20Cyberpunk%20Racing%20Laptop.webp',
    accent: '#a11f3c',
    tagline: 'A neon-soaked browser racer — built for fun, kept for the speed.',
    description:
      'A browser racing game built for fun and practice with JavaScript game loops. Fast, flashy, and built to feel arcade-smooth under the hood.',
    tech: ['JavaScript', 'Game Loops', 'Canvas'],
  },
  {
    title: 'AI Assistant Chatbot',
    tag: 'AI · Chatbot',
    href: 'https://github.com/Rachit-Sharma08/ai-assistant',
    image:
      'https://tbcfezkedxliqnajvgjy.supabase.co/storage/v1/object/public/site-media/projects/Cinematic%20Laptop%20AI%20Assistant%20Showcase.webp',
    accent: '#d62e4a',
    tagline: 'A chatbot that answers questions and helps users get things done',
    description:
      'An AI assistant chatbot designed to be added to any business website. It greets visitors, answers common questions about the business, and helps them find what they need without waiting for a human reply. I built it with OpenCode and Replit, handling the idea, prompts and testing myself.',
    tech: ['OpenCode', 'replit'],
  },
  {
    title: 'Libas Ladies Tailors',
    tag: 'Web · Local Business',
    href: 'https://libas-ladies-tailors.netlify.app/',
    image: '/assets/projects/libas-ladies-tailors.webp',
    accent: '#d62e4a',
    tagline: 'A booking-first site for a ladies-only tailoring boutique in Siwan, Kaithal.',
    description:
      'A website for a local ladies-only tailoring boutique: services, measuring process, gallery and contact in one place. Built with Next.js, with an English/Hindi toggle and WhatsApp booking so every visitor can reach the shop directly.',
    tech: ['Next.js', 'WhatsApp Booking', 'i18n'],
  },
  {
    title: 'YT Comment Bot',
    tag: 'AI · Automation',
    href: 'https://github.com/Rachit-Sharma08/yt-comment-bot',
    image: '/projects/yt-comment-bot.png',
    accent: '#d62e4a',
    tagline:
      'A bot for my own YouTube channel — it reads, filters and drafts comment replies before anything gets posted.',
    description:
      'A Python bot that runs on my PC: it pulls new comments from my channel with the YouTube Data API, filters out spam and abuse, sorts each comment by intent, and drafts a reply through an LLM (Groq, with Gemini as fallback) in English, Hinglish or Devanagari. Replies are saved to a local database first and only go live when I switch modes, with a kill switch and daily API quota caps.',
    tech: ['Python', 'YouTube Data API', 'Groq / Gemini', 'SQLite'],
  },
  {
    title: 'Jarvis 2.0',
    tag: 'AI · Personal Assistant',
    href: 'https://github.com/Rachit-Sharma08/jarvis2.0',
    image: '/projects/jarvis-2.webp',
    accent: '#d62e4a',
    tagline:
      'A local Hinglish voice assistant that runs my PC — and a Telegram bot drives it from my phone.',
    description:
      'A personal AI assistant that runs in the browser on Windows with everything free: it talks in Hinglish over the mic, handles file, folder, app and command tasks, and every call passes a gatekeeper first — safe work runs, dangerous work is blocked, and everything lands in an action log. The brain runs on free providers (Groq, Gemini, OpenRouter), and a Telegram bot lets me control it from my phone.',
    tech: ['Groq', 'Gemini', 'Telegram Bot'],
  },
]

// Static copy of the About section's story, used until Supabase answers and
// baked into the pre-rendered HTML. Same text as the `my_story` /
// `my_story_card` rows in supabase/seed.sql — edit them in Admin -> Story.
export const STORY = {
  card:
    "I'm Rachit Sharma, a digital marketer from Kaithal, Haryana. I'm studying digital marketing at Zedking Group of Institution and I learn by building with AI tools hands-on. I started exploring AI seriously in 2025, and today I work with 25+ AI tools and build my own AI products on the side.",
  body: `I started exploring AI seriously in 2025. I knew early on that I wanted to study Digital Marketing with AI, and after finishing my 12th (CBSE) I made it my path, even though it wasn't the most conventional choice. Since then I've been learning it at Zedking Group of Institution and applying it by building real projects.

Today I'm working on real projects, and you can see them on my [GitHub](https://github.com/Rachit-Sharma08) and [LinkedIn](https://www.linkedin.com/in/rachit-sharma08/). I use 25+ AI tools. The ones I use most are OpenCode (a coding agent), OpenAI's GPT, ElevenLabs, Cartesia AI and Claude.

I'm also building my own AI products. One of them is VoiceMemories AI. With a real voice sample, a person could have a warm, supportive conversation with a loved one's cloned voice, even on live calls and not just in text. It is meant for people who have lost someone and want to feel close to them again. The project is paused for now because of funding, but I care about it and plan to return to it.`,
}

export interface ResumeSkillGroup {
  heading: string
  items: string[]
}

export interface ResumeEducationEntry {
  title: string
  institution: string
  period: string
}

export interface ResumeProject {
  title: string
  url?: string
  desc: string
}

/**
 * Everything the /resume page renders. Stored as a single JSON blob under the
 * `resume` key in site_settings — "no row", an old-shape row and every blank
 * field all fall back to these bundled values, but a *present but empty* skills
 * / education / projects array is honoured (the admin cleared it on purpose and
 * the page hides the section). Mirror of the `resume` row in supabase/seed.sql;
 * Admin -> Resume is the source of truth once Supabase answers.
 */
export interface ResumeData {
  summary: string
  skills: ResumeSkillGroup[]
  education: ResumeEducationEntry[]
  projects: ResumeProject[]
  lastUpdated: string
}

export const RESUME: ResumeData = {
  summary:
    'Digital marketer from Kaithal, Haryana, who uses AI tools to build brands, campaigns and creative projects. Works hands-on with 25+ AI tools for content, voice, search optimisation and product building, and develops his own AI products alongside his studies. Seeking an entry-level digital marketing role where AI-driven work can support real campaigns.',
  skills: [
    {
      heading: 'Digital Marketing',
      items: [
        'AI-powered digital marketing',
        'Google Ads',
        'Meta Ads',
        'brand building',
        'campaign building',
        'creative content creation with AI',
      ],
    },
    {
      heading: 'Search Optimisation',
      items: ['SEO', 'AEO', 'GEO', 'Structured data', 'llms.txt'],
    },
    {
      heading: 'AI Tools',
      items: ['OpenAI GPT', 'Claude', 'Gemini', 'ElevenLabs', 'Cartesia AI', 'OpenCode', '25+ tools'],
    },
    {
      heading: 'Voice AI',
      items: ['ElevenLabs', 'Cartesia AI', 'Groq Whisper', 'Voice cloning for AI products'],
    },
    {
      heading: 'Web Development',
      items: ['React', 'TypeScript', 'Vite', 'Supabase', 'Vercel'],
    },
  ],
  education: [
    {
      title: 'Bachelor of Business Administration (BBA)',
      institution: 'RKSD College, Kaithal (Kurukshetra University)',
      period: '2026 – Present',
    },
    {
      title: 'Digital Marketing with AI',
      institution: 'Zedking Group of Institution',
      period: '2026',
    },
    {
      title: 'Class XII (CBSE)',
      institution: '',
      period: '2026',
    },
    {
      title: 'Class X (CBSE)',
      institution: '',
      period: '2024',
    },
  ],
  projects: [
    {
      title: 'Personal Portfolio Website',
      url: 'https://rachitportfolio-rouge.vercel.app',
      desc: 'A personal portfolio for a digital marketer — built with React and TypeScript, deployed on Vercel, with SEO, AEO and answer-engine optimisation baked in.',
    },
    {
      title: 'Jarvis — Personal AI Voice Assistant',
      desc: 'A voice-first personal AI assistant prototype — voice commands, reminders and smart replies driven by an LLM.',
    },
    {
      title: 'VoiceMemories AI',
      desc: 'A way to have a warm, supportive conversation with a loved one\u2019s cloned voice, even on live calls. Paused while I focus on my digital marketing studies and live projects.',
    },
  ],
  lastUpdated: 'October 2026',
}

export interface JournalEntry {
  title: string
  tag: string
}

export const JOURNAL: JournalEntry[] = [
  {
    title:
      'Learning how ChatGPT can turn one sharp brief into a full campaign sprint.',
    tag: 'AI · Prompting',
  },
  {
    title: "SEO isn't dead — it's just learning to speak AI to search engines.",
    tag: 'SEO',
  },
  {
    title:
      'Rebuilt the landing page twice. The third pass finally felt like a brand.',
    tag: 'Branding',
  },
  {
    title:
      'Content that converts starts with one strong hook, not a wall of text.',
    tag: 'Copywriting',
  },
]

export interface Stat {
  value: string
  label: string
}

export const STATS: Stat[] = [
  { value: '6+', label: 'Projects Built' },
  { value: '25+', label: 'AI Tools Used' },
  { value: '10+', label: 'Articles Published' },
]