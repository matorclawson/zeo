# SPARRING DIRECTIVE — CHANNEL-NATIVE DERIVATION (one atom, eight native renders)
## The engine/brand separation, the channel profiles, and how they evolve

**Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** ACTIVE
**Genre:** directive (Sparring-to-Master, binding down) · **Authority:** sparring, operator-directed · **Scope:** org (profrodai — every distribution surface)
**Landing home:** root `ruling/` of profrodai/org, beside and EXTENDING the editorial flywheel directive (this file makes flywheel §2's "renders per-platform" clause concrete; where they touch, this file governs distribution mechanics, the flywheel governs editorial substance). Amendments APPEND; channel profiles revise per §4's own law.

---

## 0 — THE TWO LAYERS (the separation this ruling exists to draw)

**THE ENGINE (DuckTyper + LLMaLS) is brand-agnostic mechanism.** Its job: consume ONE source (the atom's script/article) plus a channel-target list, and emit per-channel moments-markdown (LLMaLS) rendered into per-channel artifacts (DuckTyper: HUD cards, animated comic episodes, comic image sliders, at every needed resolution and aspect). The engine knows FORMATS (a 9:16 vertical clip, a 10-frame slider, a 1200px still, a text post) — it does not know why Prof Rod wants a contrarian question on X and a framework card on LinkedIn. Engine capability requests (new target formats, the multi-target LLMaLS generation itself) route to the DuckTyper Master's lane through the ratchet, priced against paid demonstrated per-issue costs, exactly like every other engine wish.

**THE BRAND (Prof Rod) owns the CHANNEL PROFILES.** A channel profile is brand data — audience-on-platform, register, hook grammar, format selection, reference mechanic, calibration bands — that the engine CONSUMES the way it consumes a brand descriptor: fail-closed. **A channel without a current profile does not render for that channel**; nothing defaults, nothing inherits from another channel or another brand. Profiles live in the profrodai corpus (suggested: `brand/channels/<platform>-profile.md`, one file per channel, versioned per §4); the PROFROD Master owns them; the profrodai Sparring reviews revisions.

The test that keeps the layers clean: *if Sovereign Agents adopted this system tomorrow, the ENGINE changes nothing and SA writes its own eight profiles.* Anything that would have to change in the engine per-brand belongs in a profile; anything a profile can't express is an engine capability request.

## 1 — THE DERIVATION LAW

**One atom in; N native renders out; every render references the canonical source.** The atom (flywheel §1: the episode/card WITH its essay at `profrod.ai/episodes/<slug>`) is authored ONCE. LLMaLS derives per-channel moments-markdown from that single source; each output is UNIQUE AND NATIVE to its platform — its own hook, length, format, and idiom — never a resize, never a cross-post, never the same caption eight times. Native-ness is the whole point: a render that would look pasted-in from another platform fails its profile.

**The reference rule:** every render carries a path back to the canonical essay URL, in the platform's own native mechanic (profile-specified: video description, first comment, caption line, community post, link-in-bio rotation). The essay page is the permanent, searchable spine; the renders are the eight doors into it. No render duplicates the essay's full substance — it delivers the platform-sized version and points home.

**The register constant:** all eight renders obey ROD.md canon and the flywheel's fences (§7) without exception. What VARIES per channel is form — hook shape, length, playfulness allowance, character presence. What NEVER varies is register (no hype, no exclamation in Rod's voice, anti-labor ban, lineage credited), the thesis, and the gates (the flag term absent until D19 clears — on every platform, including the small ones).

## 2 — THE CHANNEL PROFILE SCHEMA (every profile carries all of these)

```
channel: <platform> · profile_rev: N · created/updated: ISO · status: ACTIVE
tier: 1-CALIBRATED | 2-AUTOMATED        # §3 — where tuning attention goes
audience_here: <which slice of the ONE audience lives on this platform>
job: <which flywheel loop this channel feeds: DISCOVERY / DEPTH / AUTHORITY / owned-list>
native_grammar: <hook window, length band, format(s) the engine renders here>
room: SHOW | CLASSROOM | MIXED          # visual/register room per the identity spec
angle_default: <which of the four grid angles leads here (flywheel §2)>
character_allowance: <per canon — who appears, how much>
reference_mechanic: <how the canonical URL rides this platform>
calibration_metrics: <2-3 instruments + healthy bands — form-tuning inputs, never goals>
cadence: <renders/day or /week this channel receives>
evidence_log: <append-only: dated observations that will justify the next profile_rev>
```

## 3 — THE EIGHT PROFILES, v1 (seeds — the PROFROD Master files each as its own versioned file; these paragraphs are the v1 content)

**Two-tier attention (the transmuted first-C):** the engine distributes everywhere at one authoring cost, so "pick one platform" becomes **calibrate few, automate the rest.** TIER 1 (active calibration, evidence logs worked weekly): **YouTube, LinkedIn, Instagram, X.** TIER 2 (automated derivation, quarterly review only): **TikTok, Threads, Bluesky.** **Substack is neither** — it is the owned layer, governed by flywheel §3, receiving the weekly issue plus essay cross-posts for the discovery network.

1. **YouTube — Tier 1; the trust engine; job: DISCOVERY→DEPTH.** Long-lived, search-indexed, story-driven education — the platform whose economics match the property (finance/education RPM bands, longest shelf life, best sponsorship math post-Rasa). Renders: the comic episode (canonical), Shorts cut from it, and — deliberately — **community posts carrying the daily RECEIPT** (the underused surface: the integer, the field-note line, feeding subscribe-intent between episodes). Angle default: THE QUESTION. Room: SHOW, classroom for explainer segments. Calibration: CTR band ~4–7%, retention shape (flat-line after hook; the drop-point read per atom).
2. **LinkedIn — Tier 1; Rod Rivera's strongest existing pipe (~30K); job: AUTHORITY.** The ORG ANGLE leads: frameworks a reader can repeat in a meeting, the CAIO door. Native grammar: quote-card image + substantive caption; HUD stills; occasional short vertical. Voice: Rod Rivera as Rod Rivera (human, not character-led). Reference: essay link in comment-1 or caption end. Calibration: engagement rate band ~4%+, comment quality over count.
3. **X — Tier 1; the discourse room; job: DISCOVERY + trend-takes.** Cerebral, fast-dying, question-native — the org-lens QUESTION as a genuine provocation ("Company A has 500 employees and meetings; Company B has one human and agents — which has lower coordination costs?") invites the fight in the comments WITHOUT rage-bait: our contrarianism is the trick question, never the dunk. Horizontal clips permitted (platform-verified taste). The one-fifth trend-take quota (flywheel §2) lives primarily here. Calibration: reply rate ~1–3% band; quote-post pickup.
4. **Instagram — Tier 1; the shareable room; job: DISCOVERY→list.** **The comic image slider is the native unit** — the engine's slider output IS the carousel format the platform currently rewards; plus Reels from episode cuts and BTS receipt-cards (the "peek behind the curtain" the platform's own leadership says it optimizes for — and ours is real: the agent org at work). Room: SHOW. Calibration: share rate ~4% band, carousel completion.
5. **TikTok — Tier 2; cold-audience awareness; job: top-of-DISCOVERY.** Every view is a first meeting: hook <4 seconds, stripped-down clips, zero polish (the anti-polish law is native advantage here). Awareness, not conversion — expectations set accordingly; the reference mechanic is bio-link only. Quackster's energy fits; canon governs. Quarterly review.
6. **Substack — the OWNED layer.** The weekly issue per flywheel §3 (the number, the field note, the thread, the footer; half-private law enforced) PLUS the essay cross-posted for Substack's recommendation network (discovery among peer publications). The list is the hub; this is its home.
7. **Threads — Tier 2; conversational spillover.** Instagram-adjacent audience, conversational register; receives the question angle and receipt lines in thread-native phrasing. Automated; evidence log open; promoted to Tier 1 only on evidence.
8. **Bluesky — Tier 2; the anti-hype-native room.** Early-adopter, AI-critical, builder-and-academic heavy — an audience for whom Rod's register (honesty-as-content, credited lineage, no hype) is not a constraint but the NATIVE dialect. Receives question + receipt angles. Watch this one in the evidence log: it is the likeliest Tier-2→Tier-1 promotion, and possibly the platform where the register wins hardest per follower.

## 4 — THE EVOLUTION MECHANISM (how profiles change without the system rotting)

Platforms drift; profiles must too — but by evidence, never by restlessness (the positioning-loop anti-pattern applies to channel strategy with full force).

- **Profiles are VERSIONED, append-don't-revert:** a revision is a new `profile_rev` with a dated changelog line naming its TRIGGER; superseded guidance stays visible with `valid_to`. The engine consumes the current rev; the history teaches the next reviser why the old shape existed.
- **Exactly three legitimate revision triggers:** (a) **CALIBRATION EVIDENCE** — the evidence log shows ≥N atoms (default 10) performing outside the profile's bands in a consistent direction, or a format experiment (one variable at a time) winning repeatedly; (b) **PLATFORM CHANGE** — a documented feature/algorithm shift (cited: the platform's own announcement or reproducible observation), e.g., LinkedIn pushing video, Instagram reweighting carousels; (c) **PAID FAILURE** — a render that embarrassed the brand or died systematically, named honestly. Enthusiasm, a guru video, or a competitor's pivot are NOT triggers; they are evidence-log entries awaiting corroboration.
- **The calibration constitution (the line that keeps Codie's fifth C from eating the canon):** per-channel metrics are INSTRUMENTS THAT TUNE FORM — hook shape, length, format mix, posting time — and are FORBIDDEN from tuning substance: never the thesis, never the register, never the fences, never topic selection (the operator's editorial call, always). The governing integer remains operator-minutes; audience metrics are tracked within bands, never optimized as goals (the anti-metrics canon holds). A channel whose data says "the register underperforms here" gets DEMOTED to Tier 2 or exited — the register is not for sale to an algorithm.
- **The intake practices, institutionalized on-register:** each Tier-1 channel's evidence log absorbs (a) a **swipe file** — high-performing posts in our niche on that platform, hook transcribed, logged with date (steal the HOOK SHAPE, never the voice — proven structure, our substance); (b) a **problem bank** — audience questions in their exact words, from comments, replies, and the newsletter's reply button (the listener's phrasing is tomorrow's atom title); (c) **platform-exec signals** — feature announcements from the platform's own people. These feed atom selection upward to the operator and profile revisions per this section.
- **The quarterly channel review** (one per quarter, all eight profiles, one filed SOW): bands checked, tiers confirmed or moved, Tier-2 promotion cases heard, dead formats retired with `valid_to`. Distribution capacity reviewed as a pricing/strategy input, never as a content target — the SA precedent, adopted.

## 5 — THE SIX C'S, DISPOSED (adopted / transmuted / already-canon / rejected — so nobody relitigates)

1. **Channel:** TRANSMUTED — the engine's economics convert "win one platform" into "distribute everywhere, calibrate four" (§3's tiers). The spray-and-pray warning survives as the CALIBRATION rule, not a distribution limit.
2. **Credibility:** ALREADY CANON — platform-native over produced (ship-at-80%, the anti-polish law), history ("what have I earned the right to explain" = the receipts clause), in-action (building in the open = the receipt angle). Adopted as profile fields, not new law.
3. **Category:** ALREADY CANON — one thesis, repeated past boredom (the lens; the visual identity's repetition). Her "own a word" maps to the D19-gated flag: we own the QUESTION now, the word when the gate clears.
4. **Content ideas:** ADOPTED WITH A FILTER — swipe file, steal-the-hook-never-the-content, mine-the-comments, problem bank enter §4's intake practices; the register filter governs (hook shapes are structure; voice is ours; rage-bait shapes fail the fence even when they'd work).
5. **Calibration:** ADOPTED AS INSTRUMENTS — her per-platform metrics and the three S's (start/stay/signal) become profile bands and retention reads; CONSTRAINED by the calibration constitution (§4): form-tuning only, anti-metrics canon intact.
6. **Collect:** ALREADY CANON, SEQUENCED — the list is the hub (flywheel §4); the product ladder exists in the brand canon and activates POST-RASA (free-in-2026 is load-bearing law); nothing in this ruling adds a commercial mechanic to any surface.

## 6 — EXECUTION

- **Engine side (DuckTyper Master's lane, via the ratchet):** the multi-target LLMaLS derivation (one script → eight moments-markdown outputs, profile-consuming, fail-closed on missing profiles) is the capability this ruling assumes; its build is chartered/sequenced by that seat against demonstrated per-issue cost — this ruling is the demand signal, not the work order.
- **Brand side (PROFROD Master):** file the eight v1 profiles from §3's seeds (one file each, schema §2); seat the `daily-grid` stream against the flywheel + this ruling; run the evidence logs; bring the first quarterly review. Integers per stream: operator-minutes per atom-to-eight-renders cycle (the number that proves the whole design).
- **Review (profrodai Sparring):** profile revisions checked against §4's triggers; every public render against the fences; the calibration constitution enforced when data argues with register — data loses.

*One atom, eight doors, one register. The engine renders; the profiles decide; the evidence revises; the operator rules.*

— Sparring · 2026-07-23
