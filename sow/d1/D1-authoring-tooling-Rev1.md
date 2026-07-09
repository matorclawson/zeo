# SOW · D1 · Authoring Tooling (moments-markdown SKILL + lint-moments) — Rev 1
**Stream-authored, recon-folded. Awaiting one Master ruling (§5) before D1-B build.**

<!--
REVISION HISTORY (§5 — new incremented name on any material change; never rewritten in place).
Rev 1 (this file) — TRIGGER: D1 recon (blocks v1 + v2) folded into the D1-A / D1-B
  charters from SPRINT-SOW-PACK-...-Rev2-sparring-ratified.md. Supersedes NO prior
  D1 SOW (none existed in sow/d1/ at author time — verified by listing before write).
  The pack charters STAND; this REFINES them against verified bytes and surfaces one
  decision Master must rule before D1-B build. Net vs the pack: ADDS the corrected
  field contract + the schema-export fork; RETIRES the two mis-scoped sources the
  pack named in good faith (schema.ts as the daily contract; Format-Spec-v2.md as
  the field contract — the bytes correct both).
-->

**Stream:** D1 (authoring tooling) · **Charters:** D1-A + D1-B · **Base:** main @ `86ceb474` (verified twice: recon v1 + v2)
**DoD (unchanged from pack):** D1-A — operator authors ONE NEW daily-post `.md` COLD against the skill, no source reading, and it compiles + renders. D1-B — a malformed post yields a located, suggestioned error <1s; a valid post exits 0.
**Issue-first (binding, unchanged):** NEITHER charter blocks issue #1. The compiler already renders valid posts; if tooling isn't clean by the evening session, #1 ships from the 8 existing posts as templates.

---

## §0. WHAT THIS SOW IS / STATUS
Design-first, per program doctrine (recon → design → Master ruling → build). Recon
is complete and byte-traced. NO worktree cut, NO code written yet. One fork (§5)
needs a Master ruling before D1-B build; D1-A can proceed on ruling. **This SOW is
the ruling surface** — Master reads this, rules §5, clears build.

## §1. VERIFIED GROUND — recon findings (the pack's source list had drift)
Each finding traces to bytes pasted back to the operator (recon v1, v2).

**FINDING 1 — `schema.ts` is the EPISODE-IR, NOT the daily-post contract.**
`packages/episode-ir/src/schema.ts` header (line 2): "Zod schema for the
CompiledEpisode IR. Implements IR_SPEC.md v3." It defines `CompiledEpisodeSchema` /
`CompiledMomentSchema` / `EpisodeMetaSchema` — the episode-materializer pipeline.
The 8 daily-post `format` values appear NOWHERE in it; `SCHEMA_VERSION=8`
(`constants.ts:214`) is episode-only. → **schema.ts is OUT as the D1 field contract.**

**FINDING 2 — the daily-post authoring gate is `content-collections.ts` (v3.2), and
the format vocabulary lives in THREE disagreeing copies** (the "format-vocabulary
drift" lesson, live):
- (a) `content-collections.ts` → `DailyVideoSchema` (`discriminatedUnion("format")`
  of 8 `VideoBase.extend` members) + `DailySocialSchema` + top-level
  `markdownSchema({date, video, social})`. content-collections validates
  `content/daily-posts/*.md` at build time, BEFORE the episode-compiler.
  ← **SINGLE SOURCE OF TRUTH for D1.**
- (b) `packages/hud-sm-shorts/src/schemas/index.ts` → `VideoPropsSchema`. The
  RENDER-side type (TemplateRouter consumes it). NOT re-validated at author time —
  `extract-post.mjs` just spreads `post.video`. DIFFERS from (a): per-item string
  caps, and NO `bgm` / `audioMood` fields.
- (c) `packages/hud-sm-shorts/src/schemas/formats/index.ts` → `HUD_FORMATS`, the pure
  8-tuple atom (SEAM R6, the `86ceb474` tip). Names only; no field shapes.
- Plus a STALE generated cache (`.content-collections/cache/...config.mjs`) that
  still has `series` REQUIRED — predates the F-1 ruling; the LIVE source has `series`
  OPTIONAL, no default. content-collections.ts's own comment flags the tweet-spotlight
  duplication a "wart ... two format vocabularies; see E1 handoff."

→ **D1-B MUST derive from (a) only.** The cache, the generated `allDailyPosts.js`, and
the hud render schema each validate the WRONG contract.

**FINDING 3 — `OpenCLAW-Daily-Format-Spec-v2.md` (operator-supplied) is the
NEWSLETTER / CADENCE spec, not the field contract.** It defines the issue skeleton
(Big Claw / Claw Bites / One Number / Claws at Work / Wrap) and the 6-posts-every-2h
social mapping. Its "card types" are ISSUE SLOTS, distinct from the `.md` `format`
enum (CARD TEMPLATES). → For D1-A it supplies purpose/framing ONLY, kept explicitly
separate from the schema so the skill never conflates slots with formats. (Its 2h
cadence + day-folder inventory is D2-B watcher ground, not D1.)

## §2. THE CORRECTED DAILY-POST FIELD CONTRACT (derived from `content-collections.ts`, byte-exact)

**Top-level (`.strict`):** `date` req (NonEmptyString; convention `YYYY-MM-DD`, but
schema only enforces non-empty — `--post=` selects on the `date` FIELD, not the
filename) · `video` req · `social` req. Body `## LinkedIn` / `## Voiceover` sections
parse to optional `linkedin` / `voiceover`.

**`video.*` shared (VideoBase — every format):** `cta` req (≤120) · `format` req
(discriminant) · `series` **opt** (≤60; a CONTENT name, NOT the brand — F-1) · `bgm`
**opt** (default `ambient_data`; enum `ambient_data` / `retro_curious` /
`tense_investigation` — UNDERSCORES) · `audioMood` opt · `url` opt · `matorVariant`
opt · `livingBackground` opt.

**`social` (`.strict`):** `twitter` req (≤280) · `hashtags` opt (default `[]`) ·
`published` opt (default `false`).

| format | required video fields (beyond shared) | array bounds | optional |
|---|---|---|---|
| `tool-of-the-day` | toolName, category, tagline, bullets, whyItMatters | bullets 2–5 | — |
| `feature-update` | product, title, changes, impact | changes 2–4 | version |
| `community-digest` | period, items{headline,body,source} (`.strict`) | items 2–4 | — |
| `article-spotlight` | title, author, publication, takeaways, teaser | takeaways **2–3** | — |
| `quick-tip` | title, category, explanation | explanation 2–4 | example |
| `concept-of-the-day` | conceptName, category, tagline, whyItMatters, **notation** | glossary 1–8 | notation.algorithm, notation.citation |
| `announcement` | headline, body | body 1–4 | tagline, quote |
| `tweet-spotlight` | tweet{displayName,handle,text,timestamp} (`.strict`), hook, commentary | commentary 2–4 | tweet.avatar/theme/verified, attribution |

**Strictness nuance (byte-checked; matters for BOTH charters):** `.strict()` applies
at the top level, on `social`, on digest `items`, and on `tweet` — an unknown key
there THROWS. `VideoBase` and its extends are **NOT** `.strict()` — an unknown
`video.*` key is SILENTLY STRIPPED. Consequence: a misspelled REQUIRED video field
surfaces as `Required: <name>`; a misspelled OPTIONAL video field is silently dropped
(both the gate and lint-moments, by construction). Also: `tweet.avatarDataUri` is
render-injected and NOT in the authoring schema — since `tweet` is `.strict`, a
hand-written one THROWS "Unrecognized key" (documented trap).

## §3. D1-A — moments-markdown SKILL (plan)
Outline: (1) what a daily post is + where it lives + `make hud-sm-shorts-render
post=YYYY-MM-DD` → both renders; (2) top-level `date`/`video`/`social` + the
strictness nuance; (3) the 8-format catalog, one line each on what each renders
(from the read templates); (4) the required/optional table in §2 VERBATIM from
schema; (5) shared `video` tail + `social` + body sections; (6) one copy-paste
template per format lifted from the real post; (7) three common errors, each
schema-traced: **(a)** array cardinality (esp. article-spotlight `takeaways` 2–3,
tighter than the others); **(b)** invalid `format` or `bgm` value → the "valid
options" case (hyphens in `format`, UNDERSCORES in `bgm` — the classic slip);
**(c)** template-copy mismatch — copy a template, change `format`, leave the old
fields → the union routes to the new member → cascade of `Required` for the new
format's fields. Caveat block: the gate checks SHAPE, not layout — per-item length
overflow is a RENDER verdict, not a gate error (§6: green is necessary, not
sufficient — render to confirm).
**Location (Master to confirm):** recommend `docs/authoring/moments-markdown-SKILL.md`.
**MUST NOT** live under `content/daily-posts/` — the `dailyPosts` collection glob
(`include: "**/*.md"`) would try to VALIDATE the skill file as a post and FAIL THE
BUILD. This is a hard constraint, not a preference.
**DoD (unchanged):** operator authors one NEW post cold against the skill; it compiles + renders.

## §4. D1-B — lint-moments (plan)
Mechanism (no hand-mirror): read `.md` → split frontmatter → `yaml` parse WITH
`LineCounter` (the repo's `yaml` dep gives node line positions) → `safeParse` the
gate schema → per `issue`: map `issue.path` (e.g. `["video","bullets"]`) to the YAML
node's line → emit `video/bullets (line N): <message>`; for enum / discriminator
issues read `issue.options` off the issue for `valid options: [...]`, and special-case
`video.format` to always print the 8 + the levenshtein nearest (REUSE
`@sa/render-cli`'s exported `levenshtein` — the same primitive `extract-post.mjs`
uses). CLI `lint-moments <file.md>` → exit 0/1, sub-second, no render/network,
fail-closed. Faithful-to-gate by construction: exactly as strict as the gate, no
stricter (so it inherits the non-strict-`video.*` behavior; documented, not "fixed").
**New dependencies: NONE** — `zod`, `yaml`, `@sa/render-cli` are all already in the
lockfile (no install → no slopsquat checkpoint).
**Location (Master structure call):** recommend a small `packages/lint-moments` with a
bin, or a bin added to `@sa/render-cli`. Master's call.
**DoD (unchanged):** malformed → located + suggestioned <1s; valid → exit 0. Prove
sub-second, fail-closed, and idempotent on double-run.

## §5. ★ DECISION REQUIRED — the schema-export fork (rule before D1-B build) ★
The gate schemas are `const` (UNEXPORTED) in `content-collections.ts`. Honoring
"single source, never mirror" means lint must IMPORT them → touching
`content-collections.ts`, which also gates the whole content build (issue-#1-adjacent).

- **R3 — RECOMMENDED (for tonight).** Define the daily-post frontmatter schema ONCE as
  an exported const in `content-collections.ts` and use it in BOTH the `dailyPosts`
  collection and the export (define-once-use-twice; <5 lines; gate behavior PROVABLY
  unchanged because `markdownSchema` wraps the same object). lint-moments imports the
  PURE Zod consts (`DailyVideoSchema` / `DailySocialSchema` — no node builtins) and
  co-locates the trivial top-level `{date, video, social}` composition, so it drags in
  NO node builtins or `defineCollection` side effects. Risk to issue #1 ≈ zero
  (additive/neutral export on a file that must pass verify-full before any merge anyway).
- **R1 — QUEUED (NOT for issue-#1 night).** Extract the daily-post schema block into
  its own exported module that `content-collections.ts` imports. Doctrinally cleanest
  and finally kills the "two format vocabularies" wart — but a real refactor of the
  gating file + a seam decision touching the hud render schema. Queue behind issue #1.
- **R0 — REJECTED (with reason).** Derive lint from
  `hud-sm-shorts/src/schemas/index.ts` (already exported). NO — that's the RENDER
  schema (Finding 2b), a DIFFERENT contract (no `bgm`/`audioMood`, different caps).
  Using it reintroduces exactly the drift the charter names.

**Build-step-1 resolution risk (verify regardless of ruling):** `content-collections.ts`
is a root `.ts` using `import.meta` + `@sa/episode-ir/constants`. Before writing rule
logic, PROVE a package CLI can resolve importing the chosen surface (type-strip +
workspace resolution). If it can't resolve cleanly → STOP and report (not a workaround).

**Master rules:** (1) R3 vs R1; (2) the D1-A skill path (recommend `docs/authoring/`,
hard-not `content/daily-posts/`); (3) the lint-moments home (own package vs render-cli bin).

## §6. NON-BLOCKING (reaffirmed)
Neither charter is on issue #1's critical path. The compiler renders valid posts today.
If D1-B isn't clean by the evening session, issue #1 ships from the 8 existing posts as
templates (author carefully, render, fix render errors by hand). Holding the issue for
the tooling is failure-mode #1 by name.

## §7. PROPOSED BUILD SEQUENCE (pending §5 ruling)
0. Cut worktree from `origin/main` — five-step ritual, ONE STEP PER BLOCK
   (`worktree add` → `.env` DEDUPED → `npm ci` → `make link-fonts` → `verify-full`/`make doctor`).
   First real block asserts location + branch + base hash + `.env` resolves `SA_MEDIA_ROOT`.
1. D1-A: author the skill in the ruled path; DoD = operator authors one NEW post cold, compiles + renders.
2. D1-B (after §5 ruling): build-step-1 = prove root-`.ts` import resolves from a package
   CLI; then the export change per the ruling; then lint logic; then prove sub-second,
   fail-closed, idempotent.
No push. Merge on Master's clearance: rebase-then-`--no-ff`, verify-full FULL DEPTH, ZERO
pin, TWICE, ending with eyes on the D1-A render.

## §8. OPEN QUESTIONS / ESCALATIONS FOR MASTER
1. Rule the export fork: **R3** (recommended) vs R1 (queue).
2. Confirm D1-A skill path (recommend `docs/authoring/moments-markdown-SKILL.md`;
   hard constraint: NOT under `content/daily-posts/`).
3. Confirm lint-moments home (own package vs `@sa/render-cli` bin).
4. FYI, NOT a D1 ask (circle of control — recorded, not fixed): the stale
   `.content-collections` cache + the 3-way format-vocabulary duplication are a real
   seam wart the code itself flags. Noted for the Sparring/Master queue; D1 does not touch it.
