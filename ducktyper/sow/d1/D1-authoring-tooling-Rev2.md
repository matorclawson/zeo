# SOW · D1 · Authoring Tooling — Rev 2 (Master ruling folded — CLEARED TO BUILD)
**Supersedes Rev 1's OPEN QUESTIONS (§8). Rev 1's Findings (§1) + Field Contract (§2) STAND unchanged — read Rev 1 for those; this file does not duplicate them.**

<!--
REVISION HISTORY (§5 — new incremented name; never rewritten in place).
Rev 1 — recon (v1+v2) folded into the D1-A/D1-B charters; surfaced the export fork
  + 3 structural questions for Master. See D1-authoring-tooling-Rev1.md.
Rev 2 (this file) — TRIGGER: Master's ruling on Rev 1 (a paid decision, not folding).
  Net vs Rev 1: RESOLVES all of Rev 1 §5/§8 (R3 chosen, docs/authoring confirmed,
  packages/lint-moments confirmed); ADDS two BINDING riders (A: unknown-video-key
  WARNING → new D1-B DoD line; B: avatarDataUri DON'T → D1-A skill); PROMOTES
  build-step-1 from a check to a STOP-OR-ESCALATE GATE. Findings/contract carry
  forward by reference — nothing in §1/§2 of Rev 1 changed.
-->

**Stream:** D1 · **Base:** main @ `86ceb474` · **Status:** CLEARED TO BUILD (Master), sequence in §7.
**Issue-first (unchanged, binding):** neither charter blocks issue #1; if not clean by the
evening session, #1 ships from the 8 existing posts as templates.

## §1. MASTER'S RULINGS (authoritative — this is the durable record of the chat ruling)
- **R-1 Export fork → R3 (tonight).** Define the daily-post frontmatter schema ONCE as an
  exported const in `content-collections.ts`; use it in BOTH the `dailyPosts` collection AND
  the export (define-once-use-twice). Gate behavior provably unchanged (`markdownSchema`
  wraps the identical object). lint imports the PURE Zod consts only. **R1 (module extraction)
  is QUEUED as a named seam-cleanup charter**, brief = Rev 1 Finding 2 (the 3-way format-
  vocabulary drift), paired with the colors-fork + stale-cache items. **R0 rejected** (render
  schema is a different contract).
- **R-2 Skill path → `docs/authoring/moments-markdown-SKILL.md`, confirmed.** The
  `dailyPosts` glob is `**/*.md`; a skill file under `content/daily-posts/` would be VALIDATED
  as a post and FAIL THE BUILD. Now DOCTRINE: author-facing docs never live under a
  content-collection glob root. `docs/authoring/` is clear of every collection glob.
- **R-3 lint-moments home → `packages/lint-moments`, its own package** (NOT a `@sa/render-cli`
  bin). Keeps the authoring tool out of the render runtime's `.ts`-value-import resolution
  path; imports the pure Zod consts; makes the future R1 repoint trivial.

## §2. BINDING RIDERS (fold into build; both change a DoD/artifact)
- **Rider A — lint SURFACES the silent-strip hazard (NEW D1-B DoD line).** Top-level/`social`/
  `items`/`tweet` are `.strict` (unknown key throws); `VideoBase` is NOT strict (unknown
  `video.*` key is SILENTLY STRIPPED). So a misspelled OPTIONAL video field (`livingBackgroud`,
  `matorVarient`) vanishes with no error and yields a subtly-wrong render behind a green gate.
  → **lint-moments emits a WARNING (not error, not non-zero exit) for unknown `video.*` keys**:
  `unknown field video.livingBackgroud will be silently ignored; did you mean 'livingBackground'?`
  via the same levenshtein primitive. **Exit code stays faithful-to-gate exactly** (warnings do
  not flip 0→1). This is lint earning its keep beyond mirroring: the gate can only fail-closed on
  strict blocks; lint ADVISES on the non-strict one.
- **Rider B — `tweet.avatarDataUri` named DON'T (D1-A skill).** `tweet` is `.strict` and
  `avatarDataUri` is render-injected → a hand-authored one throws "Unrecognized key." The
  tweet-spotlight template in the skill OMITS it and notes it's render-injected (one line; an
  author copying a RENDERED example rather than a template will otherwise hit a confusing fail).

## §3. BUILD-STEP-1 IS A GATE (not a check) — resolution proven, or ESCALATE
Before any lint rule logic: **prove a package CLI (`packages/lint-moments`) can import the
chosen surface** — a root `.ts` using `import.meta` + `@sa/episode-ir/constants`, under
type-strip + workspace resolution. This is the SEAM `.ts`→`.ts` value-import boundary that
cost five attempts. **If it does not resolve cleanly → STOP and report to Master; do NOT work
around it.** A clean resolution may then require exporting the schema from an already-resolvable
surface — which would change the R3 shape, so it is Master's call, not a stream workaround.
Build-step-1 outcome is binary: resolution PROVEN (proceed) or ESCALATE.

## §4. UPDATED DoDs (the grade surface — supersede Rev 1's)
- **D1-A DoD:** operator authors ONE NEW daily-post `.md` COLD against the skill (no source
  reading) and it COMPILES + RENDERS. Skill MUST contain: the §2-Rev1 required/optional table
  verbatim; the strictness nuance TAUGHT (Rider A hazard, in author words); the
  copy-a-TEMPLATE-not-a-RENDER warning; the `avatarDataUri` DON'T (Rider B); the collection-glob
  hazard note (R-2). **The operator authoring a real post cold IS the certifying render.**
- **D1-B DoD:** malformed post → located + suggestioned error <1s; valid post → exit 0;
  **PLUS Rider A** — unknown `video.*` key emits a levenshtein "did you mean" WARNING with exit
  code unchanged from the gate. Prove: sub-second, no network/render, fail-closed, idempotent
  on double-run. New deps: NONE (`zod`/`yaml`/levenshtein-from-`@sa/render-cli` already locked).

## §5. §8.4 WART — recorded, NOT touched (circle of control held).
Stale `.content-collections` cache (`series` still required, pre-F-1) + the 3-way format-
vocabulary duplication → named queue entry (R1's brief covers the triplication; stale cache is a
one-line "rebuild or gitignore the generated cache" sub-item). D1 does not touch it.

## §6. NON-BLOCKING (reaffirmed). Compiler renders valid posts today; tooling is loop-speed for #2+, not a gate for #1.

## §7. BUILD SEQUENCE (cleared; riders folded)
0. Cut worktree from `origin/main` — five-step ritual, ONE STEP PER BLOCK
   (`worktree add ../sovereignagents-d1 -b feat/d1-authoring-tooling` → `.env` DEDUPED →
   `npm ci` → `make link-fonts` → `verify-full`/`make doctor`). First real block asserts
   location + branch + base hash `86ceb474` + `.env` resolves `SA_MEDIA_ROOT`.
1. **D1-A** in `docs/authoring/moments-markdown-SKILL.md` — with the strictness teaching, the
   copy-template-not-render warning, the avatarDataUri DON'T, the collection-glob hazard note.
   Commit (one concern, full committed standard). DoD verdict = operator authors one new post cold → compiles + renders.
2. **D1-B** — build-step-1 GATE first (§3: prove import resolves, or escalate). THEN R3 define-once-
   use-twice export in `content-collections.ts`. THEN lint logic incl. Rider A's unknown-key
   warning. Prove sub-second, fail-closed, idempotent. Commit.
No push. Merge on Master's clearance: rebase-then-`--no-ff`, verify-full FULL DEPTH, ZERO pin,
TWICE, ending with EYES ON the D1-A cold-authoring render (the actual certifying verdict).

## §8. OPEN QUESTIONS: none. All Rev 1 questions resolved by §1. Escalate only if build-step-1 (§3) fails to resolve.
