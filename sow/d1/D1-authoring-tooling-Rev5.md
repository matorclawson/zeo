# SOW · D1 · Authoring Tooling — Rev 5 (BOTH CHARTERS COMPLETE — awaiting operator DoD + Master merge)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
(engineering complete on branch `feat/d1-authoring-tooling`; two DoD verdicts are the
operator's to render, then Master merges. Not `DONE` until those land.)

<!--
§13 note: this is the first D1 SOW carrying the Rev-6 dated status header. Rev1–4
predate §13 and lack it — they should get the retro-fit header appended (Created/
Last-updated/Status), NOT be rewritten (append-don't-revert, §5). Flagged for Master.
-->

<!--
REVISION HISTORY (§5).
Rev 1 recon+contract · Rev 2 Master ruling folded, cleared to build · Rev 3 escalation
(gate red, hypothesized unbuilt-types) · Rev 4 escalation-2 (E-a falsified; root cause
re-narrowed to bulk-eslint projectService) · Rev 5 (this) — TRIGGER: both charters built
+ committed. Records completion, the build-step-1 resolution, DoD proof, limitations,
and the commit stack. No new failure — this is the closing record, not a failure fold.
-->

## §S. STATUS — both charters engineering-complete
Branch `feat/d1-authoring-tooling`, base `86ceb474`. Commit stack:
- `ebd32c12` — D1-A: `docs/authoring/moments-markdown-SKILL.md` (the cold-authoring skill).
- `b9944666` — D1-B R3: exported `DailyPostFrontmatterSchema` + `DailyVideoSchema` +
  `DailySocialSchema` from `content-collections.ts` (define-once-use-twice; generated
  output byte-identical pre/post — gate behavior provably unchanged).
- `901a78f8` — D1-B: `packages/lint-moments/` (schema-derived validator) + its
  eslint node-globals glob + workspace lockfile link.

## §A. D1-A — moments-markdown SKILL (DONE, pending operator DoD)
Skill written from verified bytes: the §2-Rev1 required/optional table, 8 per-format
copy-paste templates lifted from real posts, the strictness teaching (Rider A hazard in
author words), the copy-a-TEMPLATE-not-a-RENDER warning, the `avatarDataUri` DON'T
(Rider B), the collection-glob hazard (R-2). Guard-verified (343 lines, all 8 formats,
both riders, no placeholders).
**DoD (operator's to render):** operator authors ONE NEW daily-post `.md` COLD against the
skill (no source reading) and it COMPILES + RENDERS. That authoring-cold-then-renders IS
the certifying verdict — not my guard passing.

## §B. D1-B — lint-moments (DONE, pending operator loop-use)
**Build-step-1 gate (Rev 2 §3) — PASSED, resolution PROVEN:** a `packages/lint-moments`
CLI imports the gate schema across the `.ts`→`.ts` value-import boundary **via `tsx`** —
the same loader the repo's own `content-collections build` uses. PROVEN by real import
(ARM A green). Plain `node` and `node --experimental-strip-types` both FAIL on the `@sa/*`
`.ts` exports (documented — the render path's own constraint), so **tsx is the required
runtime**, and the bin runs under it. This was the SEAM boundary Master flagged; it is
crossed the sanctioned way, not worked around.

**Mechanism (no hand-mirror):** read `.md` → split frontmatter → `yaml` parse with
`LineCounter` → `DailyPostFrontmatterSchema.safeParse` → map issues to file lines. The 8
valid formats are read from `DailyVideoSchema._def.options` at runtime — never re-encoded.

**DoD proof (real fixtures, Zod 4.3.6, probe D1-B-zodprobe-v2):**
- valid post → exit 0 (<0.5s incl. tsx startup); a REAL committed daily-post validates 0.
- bad format → exit 1, lists all 8 schema-derived options + levenshtein "did you mean".
- missing required → exit 1, located per field.
- **Rider A (Master, binding):** an unknown `video.*` key STRIPS silently (VideoBase is
  non-strict → Zod emits NO issue), so lint-moments COMPUTES it (authored-vs-known keys
  for the resolved format) and WARNS with a suggestion, **exit-code faithful** (warning
  does not flip 0→1). Proven: `livingBackgroud`→`livingBackground` warning, exit 0.
- idempotent (double-run byte-identical output).
**DoD (operator's):** confirm lint-moments in the production loop (malformed post caught
+ suggestioned <1s; valid post exits 0).

## §L. HONEST LIMITATIONS (not hidden — §6 don't-overclaim)
1. **Field-error line precision:** `video.*` field errors locate to the `video:` block
   line, not the exact offending field row (Rider A's unknown-key warning DOES resolve to
   the exact line). Errors are located + suggestioned per the DoD, but not field-perfect.
   Future refinement, not a blocker.
2. **`content-collections.ts` is type-unchecked by any committed gate** (discovered while
   isolating a pre-existing TS2769): repo `typecheck` is per-workspace `-ws`, there is no
   root tsconfig, and this root file is validated only by `content:gen`/tsx at runtime.
   A latent pre-existing `TS2769` on the `protocols` collection proves the gap is real.
   FOREIGN to D1 (proven identical on the pristine file via stash-compare) — recorded for
   the F-a/lint-infra charter, NOT fixed here.
3. **eslint.config.mjs insert cosmetics:** the lint-moments node-globals block landed
   between the render-cli comment and its object. Config parses + lints green; a review
   nit, flagged for Master.

## §G. GATE POSTURE (Master F-c, applied throughout)
All three commits passed the SCOPED lint of their own change (green). The repo-wide
`make verify` reds on the PRE-EXISTING bulk-eslint projectService condition — proven
present on main @ `86ceb474` too (Rev 4 §F-b), foreign to every D1 change, tracked for the
lint-infra (F-a) charter. Merge is gated by `verify-full` from the platform worktree on
Master's clearance — that full-depth gate remains the real merge bar; F-c only governed
the per-commit gate on this fresh worktree.

## §N. WHAT REMAINS (not D1 engineering)
1. **Operator:** D1-A cold-authoring render + D1-B loop-use (the two DoD verdicts).
2. **Master:** merge (rebase → `--no-ff`, verify-full full-depth, ZERO pin, twice, eyes on
   the D1-A render); the F-a lint-infra fix that unblocks repo-wide `make verify`; the
   §13 retro-fit header on Rev1–4; the Rev-2-queued R1 seam-cleanup (format-vocabulary
   triplication + stale `.content-collections` cache) which D1 did NOT touch.
3. **Issue-first (held all the way):** neither charter ever blocked issue #1; the compiler
   renders valid posts today, and both tools are loop-speed aids for #2+.

## §NEXT
D1 engineering is complete. Holding for the operator's DoD renders and Master's merge
clearance. No further build blocks from D1 absent a new ruling or a DoD-render failure.
