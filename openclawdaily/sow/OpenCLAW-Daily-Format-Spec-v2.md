# OpenCLAW Daily — Format Spec v2

**Revision:** v2, supersedes v1. **What changed:** the Social Mapping section is rebuilt for interest-graph distribution — **6 posts/day, one every 2 hours across a ~12-hour waking window**, full card inventory posted, every card self-contained with its own subscribe hook. Rationale: algorithmic feeds distribute by interest, not followership, so each post reaches largely *different* people; repetition risk to any one viewer is slim, and under-posting is the real cost (missed discovery surface). Everything else carries forward from v1 unchanged.

**Status:** decided — this is the format issue #1 is produced against. It revises from contact with reality (see markers at the end). **Done means "enough to produce issue #1."**

**The decision, in one paragraph.** Deep research across the winning reference class (Morning Brew, The Peel, Milk Road, The Hustle, Franchise Wire Daily, 1440 et al.) converges on: a **curation-first daily** with a **named-segment skeleton**, a **single personality voice**, a hard **5-minute read**, and a ~**60/40 curation-to-commentary ratio** — where the commentary's job is one thing only: *translate each item into "what this means for your business."* Our single source is X/Twitter (curated lists), our visual unit is the dual-render tweet-card (animated HUD for social, static image for the newsletter), and our audience is non-technical founders/operators who want agents running their business — so every section is outcome-first, jargon-translated, and cheap to produce daily.

---

## THE ISSUE SKELETON (in order)

### 0. Subject line
Formula: **🦞 + [curiosity gap OR concrete outcome], ≤ ~45 chars.**
- Outcome type: `🦞 The agent that answered 400 support emails`
- Curiosity type: `🦞 Why plumbers are hiring AI agents now`
- Number type: `🦞 3 hours/day back — here's the setup`
The 🦞 is the permanent brand marker (inbox recognition). Never clickbait the issue can't cash — trust is the daily-open engine.

### 1. The Opener — ~40–60 words
Signature greeting (same line every day — habit anchor), one sentence framing today's theme, and the promise: *"Today's read: 4 minutes."* No throat-clearing.

### 2. 🦞 THE BIG CLAW — the lead — 1 tweet-card + 100–150 words
The day's most important community signal. Commentary structure, fixed:
1. **What happened** (1–2 sentences, plain language).
2. **Why it matters for your business** (2–4 sentences, outcome-first: time, money, what it replaces, what to watch).
Flagship social cutdown.

### 3. 🍤 CLAW BITES — 3–4 quick hits — 1 tweet-card + 1–2 sentences each
The "3 things you need to know today" promise. Each bite = tweet-card + ONE "so what" sentence. No bite exceeds two sentences — the ratio discipline lives here. Skimmable.

### 4. 🔢 ONE NUMBER — recurring device — 1 stat + 1 sentence
A single striking number from the day's feed with one sentence of context. Cheapest to produce, most shareable card.

### 5. 🛠️ CLAWS AT WORK — 2–3×/week (not daily) — 1 tweet-card + 80–120 words
A real operator showing real results. Fixed structure: **the business → the problem → the agent → the outcome (numbers if given) → one takeaway.** Runs only when the feed genuinely supplies one; never forced.

### 6. The Wrap — ~30 words
Sign-off in voice + **a reply prompt** ("Hit reply: would you let an agent do this in your business?"). Replies feed engagement AND deliverability. Optional P.S.

**Issue totals:** ~600–800 words of ours + 5–7 tweet-cards. Read time: under 5 minutes. Ratio: ~60% curated cards / 40% commentary.

---

## VOICE & TRANSLATION RULES

- **One voice, personality-forward.** The smartest friend in the community explaining it over coffee. Humor allowed; snark at people, never.
- **The jargon protocol:** every technical term gets an instant plain-language appositive on first use — "MCP (the plug that lets an agent use your existing tools)." Our reader runs a business, not a GPU.
- **Outcome-first, always.** Lead with what it does for a business, then how. If an item can't be framed as a business outcome, it probably doesn't belong.
- **The water-cooler test:** every item arms the reader to sound smart repeating it in one sentence.
- **Curation honesty:** credit and link every sourced tweet (the card carries the handle). Our value is selection + translation, never appropriation.

---

## SOCIAL MAPPING v2 — interest-graph distribution (6 posts / 12 hours)

**The premise:** feeds distribute by *interest, not followership*. Each post lands in largely different people's discovery feeds; the chance the same person sees two of our posts in a day is slim. Therefore posting frequency = discovery surface area, and under-posting is the real cost — not repetition.

**The cadence:** post the day's **full card inventory — target 6 — one every ~2 hours across a ~12-hour waking window** in the core audience timezone (e.g. 8am, 10am, 12pm, 2pm, 4pm, 6pm, adjustable). Constant coverage where the audience is awake; nothing burned in dead hours.

**The inventory (from one production run — no extra content work):**
1. **The Big Claw** card → flagship animated HUD post (prime morning slot).
2–4. **Three Claw Bites** cards → three HUD posts through the day.
5. **One Number** card → the most quote-tweetable slot (midday/afternoon).
6. **Claws at Work** card (days it runs) → the sixth post. On no-CaW days, either a 4th Bite covers slot 6 or the day honestly runs 5 posts.

**Thin-day rule:** the target is 6 but the floor is honest — **post 4–6, never force a weak card to hit a number.** A filler card in a discovery feed is a first impression wasted; the algorithm doesn't punish 5, but a new viewer notices weak.

**Every card is a front door (the interest-graph consequence):** since most viewers of any card are *first-time* viewers with zero context, every post must be **self-contained** (understandable with no reference to the issue or other posts) and **carry its own hook back** — the subscribe/issue link on every post, not just the flagship. Each card is somebody's first contact with OpenCLAW Daily; design and caption it as such.

**Mechanics:** queue the day's cards in a scheduler (Typefully / Buffer / native) as the last runbook step; the day then runs itself.

---

## THE DAILY PRODUCTION RUNBOOK (target: ≤ 90 min by hand at first)

1. **Skim the curated X lists** (15–20 min) → shortlist ~10 tweets.
2. **Pick:** 1 Big Claw, 3–4 Bites, 1 Number, (maybe) 1 Claws at Work. Heuristic: business-outcome relevance > cleverness > virality.
3. **Render the cards** via the E1 pipeline (mechanical once E1 lands) — both renders per card (animated HUD + static image).
4. **Write commentary** (~300–450 words total, per the fixed structures) (25–35 min).
5. **Assemble in the template, subject line last.**
6. **Ship the newsletter + queue the 6 social posts on the 2-hour schedule.**

---

## DELIBERATELY EXCLUDED AT LAUNCH (banked, not forgotten)
- No sponsor/ad slots until the audience exists.
- No polls/quizzes/referral program — the reply prompt is the only interactive device at launch.
- No original reporting / no non-Twitter sources — X lists are the single source of truth for now; QuackResearch adds an original-curation path later without displacing this.
- No weekend format variation yet — same skeleton daily; differentiate later if data demands it.

## REVISE-FROM-REALITY MARKERS (check after ~10 issues)
Open-rate trend, reply volume, **per-slot social traction** (which of the 6 daily slots and which card types earn follows/clicks — this now matters more under interest-graph posting), actual production minutes vs the 90-min target, and whether Claws at Work supply supports 2–3×/week. The format bends to these numbers, not to taste.
