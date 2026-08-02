---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: none          # first EXECUTION rev; parent is LLMALS-HUD-Charter-Rev1 (a design memo, not superseded)
status: RULING-REQUESTED  # the gate/build-scope fork (§C) is Master's; build holds pending it
lifecycle: ESCALATION     # genre: a ruling request. recon findings live in the prose body (§B), per the skill
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows   # verified: git rev-parse --show-toplevel == this (RECON-04/05); pwd==pwd-P (no symlink divergence on this host)
work_repo: sovereignagents-platform
work_worktree: "TO BE PROVISIONED on gate-green as sovereignagents-llmals-hud; ALL recon so far done against the platform main worktree /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform @ 36187fe0 (read-only, no stream worktree cut yet — provisioning is gated behind §C)"
branch: feat/llmals-hud   # charter-declared. NOTE: HUD SOWs (rev-o/p/q) anticipate this fork as `feat/hud-ls` — reconciliation item, see §E
last_host: riverar        # this recon session ran on the operator's Mac (user riverar); which of the two desktops (§10) to confirm
last_head_sow_repo: "PENDING — captured in LLMALS-HUD-SEAM-07 §5; this SOW authored against sows/main; SHA backfills on this file's own commit"
last_head_work_repo: 36187fe0345415b80a9a56a711a811b0024a7bbd   # platform main; VERIFIED fork base (seam present at HEAD, §B-1); aaffb5cd is an ancestor (not the stale tip)
issue_first: true
# Nothing is built. The ledger carries the two DESIGN claims (planned, refined by this session's
# recon); the gate fork that governs whether the build may start is in the prose (§C) with my lean.
# Verified recon OBSERVATIONS live in §B, byte-grounded (file:line) — prose, not ledger, per the skill.
ledger:
  - claim: "hud-ls-thin-instance — classify-1-of-N (SCHEMA-DRIVEN: read the vocab from cc DailyVideoSchema._def.options at runtime, never hardcode — lint-moments precedent, §B-5) + extract-bounded-fields-per-landed-format → one frozen video: frontmatter, emitted via the existing SuggestionProvider seam"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: eval against HUD's gold prose→frontmatter pairs; emitted video: is byte-faithful AND satisfies BOTH cc DailyVideoSchema (the frontmatter gate, content-collections.ts:395) AND render-side hud VideoPropsSchema (the two-mirror risk, §E); make verify green on platform"
  - claim: "north-star-DoD — the operator authors HUDs by BRIEFING LLMaLS instead of hand-writing yaml, repeatably and SUSTAINABLY (the 365-days-without-the-4am-cost test)"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: operator authors N real HUDs via brief→LLMaLS→frozen frontmatter→render and reports it faster + sustainable vs hand-authoring (operator's perceptual verdict — the real DoD; a byte-faithful emit is necessary, not sufficient)"
---

# SOW — Phase LLMaLS-HUD · Rev A (RECON complete; gate closed to a FORK, ruling requested)

> Rev A is the first execution rev under LLMALS-HUD-Charter-Rev1. It records five
> read-only recon passes (BOOT-01, RECON-02..05) and closes the charter's HARD GATE
> — which resolved not to yes/no but to a **fork Master must rule** (§C). No build has
> started; provisioning is gated behind that ruling. The design half (read the seam,
> mirror the episode instance) is un-gated and proceeds in parallel (LLMALS-HUD-SEAM-07),
> feeding a following DESIGN rev.

## A. Where the work is
Base **verified and good**: the `SuggestionProvider` seam I instantiate is present at platform `main @ 36187fe0`, which is the current integration tip (`aaffb5cd` is an ancestor, not the stale tip the charter warned of). No stream worktree cut yet — that is a build-prep act gated behind §C, and every recon read was available on platform-main directly, so cutting a worktree just to read would have been waste. My SOWs land in `sow/llmals/` (operator-confirmed).

## B. Recon findings (byte-grounded; live bytes win over the charter)
1. **Seam present at the fork base.** `packages/narrative-author/src/suggestion-provider.ts` exists at `36187fe0` (RECON-02 [3]). The foundation the charter asserts is real on main, not assumed.
2. **Format vocabulary is 8, not the charter's 9.** `schemas/index.ts` `VideoPropsSchema` is a `z.discriminatedUnion("format", …)` of 8 arms (`:207`); `HUD_FORMATS` (the zero-import atom, `schemas/formats/index.ts`) has 8 entries. `announcement` (HUD-8a) is the 8th, `z.literal("announcement")` at `index.ts:173`.
3. **Gate = contract-frozen, vocabulary-still-growing (the crux).** HUD rev-o:67 — *"adding announcement to the union IS the freeze-extend moment … Phase LS's trigger to fork."* HUD rev-q:94 — the trigger *"fired at the 8a commit … overdue."* BUT rev-q:3 — *"Remaining cuts (strict order): 8b (job-spotlight) → 8c (shoutout) → 9 (audio) → 10 (guards)."* **8b + 8c are two more format arms → vocabulary 8 → 10.** The fork was *designed* to fire at 8a so LS runs **parallel** to the remaining format cuts.
4. **My emission target is cc `DailyVideoSchema`, a hand-synced MIRROR — one of FOUR vocab sources.** The `video:` frontmatter I emit is validated by `DailyVideoSchema` at `content-collections.ts:388` (`:395 video: DailyVideoSchema`, exported `:397`). It is a **separate parallel definition** built from cc-local `*Video` schemas (not an import of hud's `VideoPropsSchema`). Four sources total: cc `DailyVideoSchema` (my target), hud `VideoPropsSchema` (render), image-covers `dailyVideoSchema` (5 fmts, outside the render gate — rev-p bytes-correction 3), and the `HUD_FORMATS` atom.
5. **The vocabulary is already read dynamically — the de-risker.** `packages/lint-moments/src/lint.mjs:49-50` — `formatVocabulary(DailyVideoSchema)` reads `DailyVideoSchema._def.options` at runtime and never re-encodes the list. A classifier built the same way absorbs 8b/8c as **data**, not a rebuild.
6. **No gold pairs exist (eval-corpus gap).** Broad search (RECON-05, RECON-03 [7]) found zero prose→`video:` frontmatter pairs on the platform side — only episode/error-case fixtures. This is a HUD coordination item: the mechanical half of my DoD has nothing to eval against without them.
7. **The LS-HUD fork was never made.** No `feat/hud-ls` or `feat/llmals-hud` branch (RECON-02 [2]). This stream is it.

## C. THE FORK (ruling requested — Master rules; build holds until then)

> **Does "HUD-8a froze the schema" satisfy the charter's hard gate, given 8b/8c (two more format arms) are still coming?**
>
> **Option A — PROCEED now, schema-driven.** Treat the *contract* as frozen (HUD's own framing; the fork trigger fired at 8a expressly for parallel execution). Build the classifier schema-driven off `DailyVideoSchema._def.options` (never hardcode the set) so new formats are absorbed as data. Build bounded extractors **only for the 8 landed formats**; add 8b/8c extractors + gold pairs when those formats land (the additive "consolidation-pays-rent" pattern HUD proved with 8a). **This never writes per-format code against a format that doesn't exist yet — it builds against the frozen part (contract + 8 landed formats) and defers the moving part.**
>   - *Residual risk:* incremental extractor additions for 8b/8c; HUD-9 (audio) may add a base field (watch, but base extensions have been optional — `date`, `livingBackground` — so low-risk); eval corpus incomplete until 8c.
> **Option B — HOLD.** Read "frozen" literally = final vocabulary. Do design-half now, HOLD the build (`BLOCKED`/`ESCALATION`, gated-on: HUD-8c) until the set is final at 10.
>   - *Cost:* an idle sustainability-multiplier stream for the days/sessions HUD grinds 8b→8c — forfeiting the parallelism the 8a trigger was designed to enable.
>
> **My lean: Option A.** Reasons: (1) HUD *designed* the fork to fire at 8a for parallel run — waiting for 8c contradicts the design intent, corroborated by the trigger-already-fired fact. (2) The moving-target trap is de-risked by a schema-driven classifier (lint-moments precedent). (3) Option A builds only against what is frozen and defers per-format work until each format stops moving — so it does **not** violate "don't build against a moving schema"; it builds the frozen part. (4) Sustainability north star: every session LS sits idle is a session the operator can't move toward brief→author. **Guardrails if A: classifier reads the vocab from cc `DailyVideoSchema._def.options` (never hardcoded); emitter targets cc `DailyVideoSchema`; eval asserts the emitted `video:` satisfies BOTH mirrors (§E); no 8b/8c extractor code until those formats land.**
>
> This is a design/scope fork, not a self-grant. I hold the build for the ruling.

## D. Discipline ledger (gaps this session caught)
- **SELF-CORRECTION (first-class, not buried):** RECON-04 I claimed `DailyVideoSchema` was a stale name and `VideoPropsSchema` the real one — **wrong**, caused by scoping the grep to `packages/hud-sm-shorts/` only and missing that `DailyVideoSchema` lives in `content-collections.ts`. RECON-05 corrected it: both exist, are distinct mirrors, and `DailyVideoSchema` is my actual emission gate. The charter's name was right; my correction was the error.
- **Instrument bug caught (RECON-04 [4]):** `git ls-files sow/ | grep -i hud | … | tail -1` returned my **own** charter (`sow/llmals/LLMALS-HUD-Charter-Rev1.md` matches "HUD" and sorts after `sow/h…`), not HUD's newest rev. Re-scoped to `sow/hud/` in RECON-05; read the real rev-q.
- **False-positive noted:** RECON-03 [6] "instability marker" was the English word *placeholder* in a prose comment, not a schema-instability flag.

## E. Carry-forward / coordination items
- **Gold pairs (blocking eval, not build):** raise with HUD — I need prose→`video:` pairs as the eval corpus (finding B-6).
- **Branch-name reconciliation:** my charter says `feat/llmals-hud`; HUD SOWs anticipate `feat/hud-ls`. Same conceptual fork, different name. I follow my charter (`feat/llmals-hud`) unless Master reconciles to `feat/hud-ls`.
- **Two-mirror sync risk:** cc `*Video` schemas are hand-synced to hud `*Schema`. My eval must assert the emitted `video:` satisfies both, or a mirror-drift ships an emit that passes cc and fails render (or vice versa).
- **HUD-9 (audio) base-field watch:** if audio adds a `BaseVideoSchema` field, base extraction inherits it across all formats — likely optional (low-risk), but track it.
- **Circle of control:** I noted (but did not touch) that HUD rev-q flags the DailyPost-deletion-merge risk; RECON-02/03 confirm the 3 dead files are absent on main (merge held). Recorded for HUD; not my fix.

## F. Resume pointer (for a fresh Claude)
Base = platform `main @ 36187fe0` (seam present, verified). **Build is HELD on the §C ruling** — do not provision or build until Master rules A or B. Un-gated design-half in flight: `LLMALS-HUD-SEAM-07` reads `suggestion-provider.ts` + locates the episode `buildRequest`/`StructuredRequest`/`runSuggestion` to mirror as the HUD instance's template; a DESIGN rev (SOW-02) follows with the classifier + per-format extractor design for Master. Emission target = cc `DailyVideoSchema` (`content-collections.ts:388`); classifier must be schema-driven (`lint.mjs:49` precedent). Gold pairs do not exist yet (coordination item). Backfill `last_head_sow_repo` from SEAM-07 §5.

LLMALS-HUD-SOW-01
