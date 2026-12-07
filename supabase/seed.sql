-- ============================================================================
--  Rachit Sharma — Portfolio  |  Seed content
--  Run supabase/schema.sql FIRST, then this file.
--  Supabase Dashboard -> SQL Editor -> New query -> paste -> Run
--  Re-running is safe: posts upsert on slug, everything else is wiped first.
-- ============================================================================

-- Clear the tables that get re-seeded so ids/orders stay predictable.
delete from public.blog_posts;
delete from public.projects;
delete from public.site_story;
delete from public.site_settings;


-- ---------------------------------------------------------------------------
--  1.  SITE SETTINGS
--  Points at the images that already ship in /public/assets. Change these from
--  Admin -> Images once Supabase Storage is live; "Restore default" puts these
--  exact values back.
-- ---------------------------------------------------------------------------
insert into public.site_settings (key, value) values
  ('hero_base_url',    '/assets/hero-base.webp'),
  ('hero_reveal_url',  '/assets/hero-reveal.webp'),
  ('og_image_url',     '/og-image.webp'),
  ('resume',           '{"summary":"Digital marketer from Kaithal, Haryana, who uses AI tools to build brands, campaigns and creative projects. Works hands-on with 25+ AI tools for content, voice, search optimisation and product building, and develops his own AI products alongside his studies. Seeking an entry-level digital marketing role where AI-driven work can support real campaigns.","skills":[{"heading":"Digital Marketing","items":["AI-powered digital marketing","Google Ads","Meta Ads","brand building","campaign building","creative content creation with AI"]},{"heading":"Search Optimisation","items":["SEO","AEO","GEO","Structured data","llms.txt"]},{"heading":"AI Tools","items":["OpenAI GPT","Claude","Gemini","ElevenLabs","Cartesia AI","OpenCode","25+ tools"]},{"heading":"Voice AI","items":["ElevenLabs","Cartesia AI","Groq Whisper","Voice cloning for AI products"]},{"heading":"Web Development","items":["React","TypeScript","Vite","Supabase","Vercel"]}],"education":[{"title":"Bachelor of Business Administration (BBA)","institution":"RKSD College, Kaithal (Kurukshetra University)","period":"2026 – Present"},{"title":"Digital Marketing with AI","institution":"Zedking Group of Institution","period":"2026"},{"title":"Class XII (CBSE)","institution":"","period":"2026"},{"title":"Class X (CBSE)","institution":"","period":"2024"}],"projects":[{"title":"Personal Portfolio Website","url":"https://rachitportfolio-rouge.vercel.app","desc":"A personal portfolio for a digital marketer — built with React and TypeScript, deployed on Vercel, with SEO, AEO and answer-engine optimisation baked in."},{"title":"Jarvis — Personal AI Voice Assistant","desc":"A voice-first personal AI assistant prototype — voice commands, reminders and smart replies driven by an LLM."},{"title":"VoiceMemories AI","desc":"A way to have a warm, supportive conversation with a loved one’s cloned voice, even on live calls. Paused while I focus on my digital marketing studies and live projects."}],"lastUpdated":"October 2026"}');


-- ---------------------------------------------------------------------------
--  2.  MY STORY
--  Markdown. Blank line = new paragraph. The live About page renders this with
--  the exact same card + font treatment as before, links and bold included.
-- ---------------------------------------------------------------------------
insert into public.site_story (section_key, content) values
(
  'my_story_card',
  E'I''m Rachit Sharma, a digital marketer from Kaithal, Haryana. I''m studying digital marketing at Zedking Group of Institution and I learn by building with AI tools hands-on. I started exploring AI seriously in 2025, and today I work with 25+ AI tools and build my own AI products on the side.'
),
(
  'my_story',
  E'I started exploring AI seriously in 2025. I knew early on that I wanted to study Digital Marketing with AI, and after finishing my 12th (CBSE) I made it my path, even though it wasn''t the most conventional choice. Since then I''ve been learning it at Zedking Group of Institution and applying it by building real projects.

Today I''m working on real projects, and you can see them on my [GitHub](https://github.com/Rachit-Sharma08) and [LinkedIn](https://www.linkedin.com/in/rachit-sharma08/). I use 25+ AI tools. The ones I use most are OpenCode (a coding agent), OpenAI''s GPT, ElevenLabs, Cartesia AI and Claude.

I''m also building my own AI products. One of them is VoiceMemories AI. With a real voice sample, a person could have a warm, supportive conversation with a loved one''s cloned voice, even on live calls and not just in text. It is meant for people who have lost someone and want to feel close to them again. The project is paused for now because of funding, but I care about it and plan to return to it.'
);


-- ---------------------------------------------------------------------------
--  3.  PROJECTS
--  Mirrored from src/data.ts, which is itself the fallback for the CMS.
--  display_order 1-6 = the order they stack in. No project_url = Coming soon.
-- ---------------------------------------------------------------------------
insert into public.projects
  (title, category, tagline, description, tech, image_url, project_url, accent, display_order)
values
(
  'Fitness Website',
  'Web · Fitness',
  'A fitness-focused site built to practice clean UI and real brand messaging.',
  'A fitness-focused website built to practice clean UI, responsive layout, and brand messaging. Designed to feel energetic, trustworthy, and conversion-friendly across every screen size.',
  array['UI Design', 'Responsive', 'Branding'],
  'https://tbcfezkedxliqnajvgjy.supabase.co/storage/v1/object/public/site-media/projects/Infinity%20Fitness%20Neon%20Showcase.webp',
  'https://github.com/Rachit-Sharma08/Fitness-website',
  '#d62e4a',
  1
),
(
  'Neon Car Racing',
  'Web · Game',
  'A neon-soaked browser racer — built for fun, kept for the speed.',
  'A browser racing game built for fun and practice with JavaScript game loops. Fast, flashy, and built to feel arcade-smooth under the hood.',
  array['JavaScript', 'Game Loops', 'Canvas'],
  'https://tbcfezkedxliqnajvgjy.supabase.co/storage/v1/object/public/site-media/projects/Neon%20Rush%20Cyberpunk%20Racing%20Laptop.webp',
  'https://github.com/Rachit-Sharma08/neon-car-racing-game-',
  '#a11f3c',
  2
),
(
  'AI Assistant Chatbot',
  'AI · Chatbot',
  'A chatbot that answers questions and helps users get things done',
  'An AI assistant chatbot designed to be added to any business website. It greets visitors, answers common questions about the business, and helps them find what they need without waiting for a human reply. I built it with OpenCode and Replit, handling the idea, prompts and testing myself.',
  array['OpenCode', 'replit'],
  'https://tbcfezkedxliqnajvgjy.supabase.co/storage/v1/object/public/site-media/projects/Cinematic%20Laptop%20AI%20Assistant%20Showcase.webp',
  'https://github.com/Rachit-Sharma08/ai-assistant',
  '#d62e4a',
  3
),
(
  'Libas Ladies Tailors',
  'Web · Local Business',
  'A booking-first site for a ladies-only tailoring boutique in Siwan, Kaithal.',
  'A website for a local ladies-only tailoring boutique: services, measuring process, gallery and contact in one place. Built with Next.js, with an English/Hindi toggle and WhatsApp booking so every visitor can reach the shop directly.',
  array['Next.js', 'WhatsApp Booking', 'i18n'],
  '/assets/projects/libas-ladies-tailors.webp',
  'https://libas-ladies-tailors.netlify.app/',
  '#d62e4a',
  4
),
(
  'YT Comment Bot',
  'AI · Automation',
  'A bot for my own YouTube channel — it reads, filters and drafts comment replies before anything gets posted.',
  'A Python bot that runs on my PC: it pulls new comments from my channel with the YouTube Data API, filters out spam and abuse, sorts each comment by intent, and drafts a reply through an LLM (Groq, with Gemini as fallback) in English, Hinglish or Devanagari. Replies are saved to a local database first and only go live when I switch modes, with a kill switch and daily API quota caps.',
  array['Python', 'YouTube Data API', 'Groq / Gemini', 'SQLite'],
  '/projects/yt-comment-bot.png',
  'https://github.com/Rachit-Sharma08/yt-comment-bot',
  '#d62e4a',
  5
),
(
  'Jarvis 2.0',
  'AI · Personal Assistant',
  'A local Hinglish voice assistant that runs my PC — and a Telegram bot drives it from my phone.',
  'A personal AI assistant that runs in the browser on Windows with everything free: it talks in Hinglish over the mic, handles file, folder, app and command tasks, and every call passes a gatekeeper first — safe work runs, dangerous work is blocked, and everything lands in an action log. The brain runs on free providers (Groq, Gemini, OpenRouter), and a Telegram bot lets me control it from my phone.',
  array['Groq', 'Gemini', 'Telegram Bot'],
  '/projects/jarvis-2.webp',
  'https://github.com/Rachit-Sharma08/jarvis2.0',
  '#d62e4a',
  6
);


-- ---------------------------------------------------------------------------
--  5.  BLOG POSTS — 5 published, 0 drafts
-- ---------------------------------------------------------------------------
insert into public.blog_posts
  (title, slug, category, excerpt, content, published, published_at, cover_image_url)
values
(
  'One Brief, One Campaign Sprint: What Changed When I Started Prompting Instead of Planning',
  'one-brief-one-campaign-sprint',
  'AI · Prompting',
  'A single sharp brief and the right prompts can move a campaign from idea to draft in an afternoon — here''s what that process actually looks like.',
  E'For a long time, campaign planning meant hours of staring at a blank doc: audience notes, tone guidelines, channel breakdowns, all written from scratch before a single ad or caption existed. What changed for me wasn''t a new tool — it was a new starting point.

## What is the new starting point for a campaign?

One sharp brief. A brief here isn''t a paragraph; it''s four or five lines, and once it''s tight the rest of the sprint has something to hold on to.

## What goes into the brief?

Four or five lines: who this is for, what they already believe, what we want them to feel after, and the one constraint that matters — budget, platform or deadline.

## What do you ask the AI to draft?

Once the brief is tight, I hand it to an AI assistant — usually GPT or Claude — as a starting prompt, and ask it to draft the full sprint: hook variations, a content calendar skeleton, ad copy in three tones, and a short list of what to track.

## Does the AI replace the strategy?

No. The AI doesn''t replace the strategy; it removes the blank-page tax. What used to take a full day of drafting now takes an hour of drafting and the rest of the day refining — cutting weak lines, tightening the hook, matching the brand''s actual voice instead of a generic one. That''s the part no tool does for you, and it''s the part that decides whether a campaign lands or blends in.

## What order should the work happen in?

Brief first, AI draft second, human judgment last — and always last. The order matters. Skip the brief and the AI gives you something generic; skip the human pass and it reads like everyone else''s AI-generated content, because in a way, it is.

This is one of the small shifts I''m documenting as I go through digital marketing with AI tools — not big frameworks, just the actual workflow that ends up on a client''s calendar.',
  true,
  now(),
  null
),
(
  'SEO Isn''t Dead. It''s Learning to Speak AI',
  'seo-isnt-dead-its-learning-to-speak-ai',
  'SEO',
  'Search didn''t disappear when AI assistants showed up — it just added a second audience, the AI reading the page before the person does.',
  E'Every few months someone declares SEO dead, and every few months it just changes shape instead. The latest shift isn''t only about ranking higher on a results page — it''s about being the source an AI assistant reaches for when someone asks it a question instead of typing a search.

## Is SEO dead?

SEO is not dead; the work of being found has simply added a second reader. Ranking on a results page still matters, but so does being the page an AI assistant quotes when someone asks a question instead of typing one.

## What still matters for normal search?

The basics still matter: a clear heading structure, one real topic per page, fast loading, and a mobile-friendly layout. Nothing about that has gone away — the only change is who else is reading the page.

## What does an AI assistant look for on a page?

An AI assistant favours pages that are unambiguous. Tools that summarize or answer questions tend to reach for a clear answer near the top, natural language instead of forced phrases, and structured data that spells out who wrote the page and what it is about.

## How has this changed the way you write?

It has cut the repetition. Anything meant to be found now gets fewer repeated phrases and more direct answers to the actual question a visitor — or an AI reading on their behalf — is asking. A meta description reads like a sentence, not a keyword dump, and image text describes the picture instead of stuffing a phrase into it.

## Is this some new trick to learn?

No — it is closer to writing clearly and being specific than to any trick. The pages that struggle now are the ones optimized for an approach that no longer works the way it used to, and the ones doing fine are, unsurprisingly, the ones that were just clear to begin with.

SEO didn''t die. It just got another reader.',
  true,
  now(),
  null
),
(
  'Two Rebuilds Before It Felt Like a Brand',
  'two-rebuilds-before-it-felt-like-a-brand',
  'Branding',
  'The first landing page was fine. The second was better. The third finally felt like it belonged to someone.',
  E'The first version of a landing page I built was, by most checklists, correct: clear headline, a button above the fold, some proof lower down. It also felt like it could belong to almost anyone.

## Why can a landing page be correct and still feel generic?

A landing page feels generic when it carries no decisions of its own. Nothing about that first version was wrong, and nothing about it was mine — the structure carried it, not the choices inside it.

## What changed on the second rebuild?

The second pass fixed the obvious gaps: better contrast, tighter copy, an actual value line instead of a slogan. It still read like a template that had been filled in carefully, which was exactly what it was.

## What made the third version feel like a brand?

Small decisions, repeated on purpose. The same handful of words showed up across the headline, the button and the follow-up message, so the page stopped feeling like three different people wrote three different parts of it. One accent color was used consistently instead of wherever it looked good, and the tone matched how the person behind the brand actually talks.

## What does branding mean at this scale?

At the scale I am working at, branding is not a logo or a palette decided in one sitting. It is what survives being rebuilt twice — the handful of choices that keep showing up because they were the right ones, not because nobody got around to changing them.

## What should you do if your first version feels forgettable?

Treat it as normal. The version that feels like a brand is usually the one you were willing to throw away and rebuild until it stopped feeling borrowed.',
  true,
  now(),
  null
),
(
  'The One-Hook Rule: Why Most Content Doesn''t Convert',
  'the-one-hook-rule',
  'Copywriting',
  'Most content doesn''t fail because it''s badly written. It fails because it asks for attention before it''s earned any.',
  E'Most content that doesn''t convert isn''t badly written — it''s badly ordered. The offer, the credibility, the details all show up before the reader has decided whether they care in the first place.

## Why does well-written content still fail to convert?

Well-written content fails when it asks for attention before it has earned any. By the time the actual point arrives, the wall of text has already done its job of losing the reader.

## What is the one-hook rule?

The one-hook rule is to earn the next sentence before you earn anything else. Not a clever line for its own sake — a specific, honest claim or question that only makes sense to someone who actually has the problem you''re solving. Everything else, the proof, the offer and the call to action, only works after that line has done its job.

## Where does it apply?

The same rule shows up across formats. A caption, an ad, an email subject line, even the first sentence of a landing page — each one only gets one shot at the hook, and padding it with a warm-up sentence just delays the moment someone decides to keep reading or scroll past.

## Is a good hook a writing skill?

Not first. Writing tighter hooks is closer to a listening skill — knowing exactly what the person on the other end is already frustrated by, bored of, or hoping for, and starting there instead of starting with your brand.

## So is the long page the problem?

No. The wall of text isn''t the problem; it''s usually just a hook that never showed up.',
  true,
  now(),
  null
),
(
  'How I Run Marketing Campaigns With AI',
  'how-i-run-marketing-campaigns-with-ai',
  'AI · Campaign',
  'How I run end-to-end marketing campaigns with AI tools — from brief and asset QA to Google and Meta launch checks and weekly reporting.',
  E'Most guides treat AI in marketing as a writing trick: open a chat window, ask for ten ad headlines, and ship whatever reads smoothly. Running an actual campaign from brief to live traffic shows quickly where AI speeds up execution and where the workflow breaks if nobody owns the handoffs.

## Why does an AI campaign stall after the first draft?

An AI campaign stalls after the first draft because raw outputs across ads, emails and landing pages do not share the same offer, constraints or landing experience. Generating volume is fast, but uncoordinated copy creates friction the moment a real visitor clicks an ad.

If you start with [a tight brief-to-draft campaign sprint](/blog/one-brief-one-campaign-sprint), you get raw angles in an afternoon. Turning those raw drafts into something you can put ad budget behind still requires checking how every piece connects from click to conversion.

## How do I turn one sprint into channel-ready assets?

I map each drafted angle to the specific slot it has to fill — search headline, Meta primary text, visual creative and landing page hero — before editing a single word. Separating channel constraints early prevents writing long narrative copy for slots that only show thirty characters.

For creatives, I lock down a visual system using [style references instead of generic image prompts](/blog/why-ai-image-prompts-need-style-reference) so social cards and page visuals feel like one campaign rather than disconnected experiments. For written copy, I keep the core offer and positioning lines human-authored and use AI only to test variations around them.

## What checks happen before the landing page and ads go live?

Before spending a rupee on clicks, I audit the destination page for form friction, mobile readability, clear tracking tags and visual contrast. Even strong ad copy wastes budget if the landing form asks too many questions or breaks on a slow phone connection.

My pre-launch checklist covers three areas:

- **Form scope:** trimming unnecessary questions using a [field-by-field form audit](/blog/cut-the-form-fields-nobody-uses) so qualified leads do not bounce.
- **Accessibility and contrast:** running keyboard and contrast passes from my [pre-campaign accessibility checklist](/blog/accessibility-checks-before-a-campaign-ships) so buttons and text stay readable over dark backgrounds.
- **Message match:** verifying that the headline on the landing page directly answers the promise made in the ad.

## How do I keep campaign copy from sounding automated?

I keep campaign copy grounded by writing the central claim, audience objection and real proof myself, then restricting AI to structural variations and length trimming. Whenever copy needs a clear stance or accurate pricing and terms, [human judgment has to own the final draft](/blog/when-not-to-use-ai-for-marketing-copy).

Reading every final line aloud before scheduling catches the polite filler phrases models tend to repeat. Cutting half the adjectives usually doubles clarity.

## How do I review performance once the campaign is running?

Once a campaign is live across Google Ads, Meta Ads or organic search, I track decisions through a fixed weekly summary rather than an overwhelming dashboard. Keeping metrics tied to one clear next action — whether that is pausing a weak creative or tightening keyword intent — stops reporting from turning into passive data collection.

I condense the weekly review into [a one-page marketing report](/blog/one-page-marketing-report) with spend, leads, cost per lead, landing page conversion rate and one channel-specific note. If you are looking at how this workflow applies to local businesses, you can also see my [digital marketing services in Kaithal](/digital-marketer-kaithal).',
  true,
  now(),
  null
);
