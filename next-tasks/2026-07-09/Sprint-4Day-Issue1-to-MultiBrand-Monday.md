# 4-Day Sprint — Issue #1 → Multi-Brand Monday (the honest plan)

**The goal, restated honestly.** By Monday: OpenCLAW Daily shipping at full cadence (4–6 posts/day) **near-autopilot** (evening production run → watched folder → Postiz runs the day); voice narration live in the HUD; profrod + AIPE ramping at 1–2/day with their descriptors proven; QuackVerse fs migration advanced in background; Ghost work cleanly startable next week. **Cut from this sprint (named, not forgotten):** QuackResearch fully live — it automates the *newsletter-digest lane*, not the tweet lane that Monday runs on; its build follows next week behind its own ratchet slot, on a completed fs migration.

**The governing mechanism: SHIP-DAILY-UNLOCK-DAILY.** Each day's shipped issue is the content artifact that unlocks that day's engineering spawn (§7.1 ratchet, operating at sprint frequency). No issue → no new stream that day. This is not a constraint on the sprint; it IS the sprint.

**The daily unit (pinned):** the OpenCLAW Daily issue = newsletter + its 4–6 tweet-card cutdowns (HUD video + static PNG per card). "Comics" = the deeper episode format; NOT the Monday cadence unit (golden episode stays queued). Don't let the word inflate the target.

---

## DAY 1 (tomorrow) — ISSUE #1. Nothing else outranks it.

**Operator (morning):**
- **S1: curate the X lists.** Still the canary. 30–60 min, done before anything else.
- `.env` triple eyeball (task card line 3) + commit the sows repo. 10 min combined; both are listed debts sitting upstream of everything.

**Engineering (the three already-routed critical-path streams land):**
- **Skill file** — `moments-markdown-SKILL.md` extracted from schema + fixtures. Done = operator can author against it cold.
- **lint-moments** — schema-derived, located errors + valid-options suggestions, sub-second. Done = malformed→compiling in seconds. (If it slips to Day 2 morning, issue #1 ships on the slow loop — the compiler still renders; do NOT hold the issue for the linter.)
- **Postiz Stage 0** — instance up, all SA channel accounts connected, ONE manual post pushed per channel. (Credentials archaeology has the longest tail — start it first.)

**Operator (evening): P1 — produce issue #1.** Pick from the lists → author the day's post-md (skill file in hand) → render (video + PNGs) → assemble newsletter per Format Spec v2 → ship → queue the cards through Postiz manually (Stage 0 is enough for day one).
**Second output:** capture your steps — a Claude transcribes them into the production runbook overnight.

**Day 1 verdict line: issues shipped = 1.** Unlocks Day 2's spawn.

---## DAY 2 — Issue #2 + the two automation pieces that buy "autopilot"

**Operator:** produce issue #2 against the runbook (target: ≤90 min — time it; the delta vs Day 1 is the runbook's grade). Note where you stall; those stalls are Day 3's fixes.

**Engineering (unlocked by issue #1 — two streams, this is the day's full capacity):**
- **VOICE (HUD-9):** wire narration into the daily-post→HUD pipeline reusing the existing voice port (Rime synth + Speechmatics align from the episode materializer). Scope: the post's card text → spoken track → mixed into the HUD render, timing-aware. **Verdict = render-and-LISTEN** on a real issue-#2 card. Never fabricate voiceIds (the audition debt stands). Out of scope: new voice system, per-brand voices (that's a descriptor slice — note it, don't build it).
- **POSTIZ STAGE 1 (the actual autopilot):** the watched-directory contract — day folder in (videos + per-channel text + manifest) → schedule on the 2h cadence → move to `published/`. n8n or a small worker. Done = you drop a folder and walk away. **This is the piece Monday depends on.**

**Day 2 verdict line: issues = 2; voice heard on a real card; a folder-drop scheduled a real day.**

---

## DAY 3 — Issue #3 + the multi-brand ramp (editorial first, YAML second)

**Operator (the load-bearing decisions only you can make):**
- **Per-brand editorial identity, one paragraph each:** what does profrod post daily? what does AIPE post daily? (Same tweet-path mechanics, different lists/lenses — e.g. profrod = practical Claude-for-business signal; AIPE = AI-product-engineering signal. Your call, not Claude's.)
- **S1-per-brand:** curate the profrod + AIPE X lists (smaller than SA's — 20–30 min each).

**Engineering (unlocked by issue #2):**
- **profrod brand descriptor** — one YAML + verification renders (the seam makes this a config act; AIPE's descriptor already exists from Gate 2). Done = one card rendered per brand, eyes on all three frames, no leak (the second-brand exposure class — a third brand on screen is another free audit).
- **Multi-brand folder convention in the Stage-1 watcher:** brand subdirectories, brand param in the manifest, fail-closed on unknown ids. Small; built on Day 2's watcher.

**Operator (evening):** issue #3 + hand-author 1–2 first posts for profrod and AIPE through the same pipeline (their cadence is RAMP, not full — thin content at full cadence spends the credibility the daily exists to build).

**Day 3 verdict line: issues = 3; three brands rendered from one engine on real content; two new lists exist.**

---

## DAY 4 — Issue #4 + the first full multi-brand day + Monday hand-off

- **The dry run of Monday:** produce SA's issue #4 + profrod/AIPE posts in ONE evening session; drop three brand folders; watch the schedule run the day. Fix the runbook where it snags — Monday is this, unattended.
- **Engineering (unlocked by issue #3):** the day's slot goes to **whatever the dry run exposes** (the honest allocation — likely watcher hardening, a lint-moments gap, or a voice-mix fix). If nothing snags: the fixture-prefix listing constraint lands with the first newsletter-index surface, or the notation-narrator gap — Master's pick from the queue.
- **Background all four days:** the fs migration Claude continues (already chartered pre-ratchet). If it completes: QuackResearch build spawns NEXT WEEK behind issue #5+ — its content lane (original-news) then feeds all three brands as the SECOND source. Not a Monday dependency; do not pull it forward.
- **Operator:** write Monday's own task card (evening production window, per-brand time budget) + the weekend note to Master (what ran, what's queued).

**Day 4 verdict line: issues = 4; one unattended multi-brand day proven; Monday is a repeat, not a launch.**

---

## MONDAY (at work) — what's actually true
- SA/OpenCLAW: 4–6 posts/day + newsletter, produced in one evening session, distributed on autopilot via the watcher. **Voice in the cards.**
- profrod + AIPE: 1–2/day each, ramping as their lists/identities mature — full cadence when the content earns it, not by announcement.
- QuackVerse: fs done-or-near; QuackResearch build = next week's ratchet slot; when live it adds the original-news lane to all brands.
- Ghost (newspaper + profrod): starts next week as planned, with the share-image pipeline already proven by three brands of cards.

## The cut list (so nothing is silently dropped)
- **QuackResearch live-by-Monday** → next week (wrong bottleneck; automates the other lane).
- **Full 4–5/day on profrod + AIPE** → ramp cadence (editorial identity must be earned; thin content at volume is anti-credibility).
- **Comics/episodes daily** → not the cadence unit; golden episode stays queued behind the ratchet.
- **Per-brand voices** → descriptor slice, noted for the queue.

## The three failure modes of this specific sprint (watch for them by name)
1. **Day-1 slip:** the linter or Postiz eats the evening and issue #1 doesn't ship → the whole unlock chain stalls. Rule: **ship #1 on the slow loop if needed** — the fast loop is for issues #2–200.
2. **The QuackResearch pull:** "we have a spare slot, let's start the build" mid-sprint → it consumes the voice/watcher capacity that Monday actually needs. It has a named slot next week; leave it there.
3. **Brand-3 perfectionism:** polishing profrod/AIPE identity docs instead of shipping their first rough posts. The identity is discovered by posting, exactly as the format was discovered by issue #1.
