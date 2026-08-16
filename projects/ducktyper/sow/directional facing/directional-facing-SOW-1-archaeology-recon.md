---
sow: directional-facing
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 8b0f0b37b2474bdc2ce31f748a5cdad6181ff763
last_head_work_repo: 8b0f0b37b2474bdc2ce31f748a5cdad6181ff763
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'boЯ' 'projects/ducktyper/sow/directional facing/SOW-phase-df-rev-a.md' → hit at line 4"
    gate: "none — recon filing, no code-landing gate applies"
---

# RECON — directional-facing chain archaeology (RULING-241)

Per RULING-241 s1.6: this dir's name (`projects/ducktyper/sow/directional facing/`) carries a
literal space — non-conformant. This RECON and its stub file under the `-`-normalized stream id
`directional-facing`, **inside the existing space-named dir** (the rename is Master's act, never
this seat's). `sow-lint --locate "directional facing"` resolves the dir; `--locate directional-facing`
finds nothing — both checked live this session.

## 0. What was read

3 files, ALL read to EOF. Genre-first (RULING-098): none carry frontmatter (pre-schema); all three
are SOWs by body — each records work-state (a plan, a recon, an as-built closeout) — read and cited
identically to a schema-era chain.

**Git birth order does not cleanly order this chain** — the birth-order instrument itself needs a
caveat recorded, not silently trusted:
- `SOW-phase-df-rev-a.md` and `SOW-phase-df-rev-b-closeout.md` were both added in the SAME commit,
  `2995b5d` (2026-06-16, "adding all the sows that were before there") — a bulk import with no
  line-level add-order to disambiguate.
- `DF-00-census.md` was added later on disk, in `f990395` (2026-07-09, a DOCS-SORT migration) —
  but its own header states `last-code-commit: e2208b505efcd61b1a6ed4f55f3a6078ef7d6fd6` and
  `Created: 2026-06-13` (DF-00-census.md:1-4), i.e. it existed in the platform code repo and was
  authored BEFORE the sows-repo bulk import that added Rev A/Rev B, then only later carried into
  this repo by migration. Git-add order in *this* repo is import order, not authorship order, for
  this file.

**True content order**, established from internal cross-references rather than git-add position:
Rev A (the plan) → DF-00-census (the recon Rev A calls for, explicitly self-titled "Recon for the
Directional Facing program (SOW Rev A)", DF-00-census.md:8) → Rev B (the as-built closeout,
`Supersedes: Rev A`, SOW-phase-df-rev-b-closeout.md:3, and citing DF-00's findings throughout, e.g.
SOW-phase-df-rev-b-closeout.md:20-25). This RECON is written in that content order below.

`zeo --inbox "directional facing"` this session: 0 documents readable (3 INVISIBLE, pre-schema) →
0 open / answered / resolved. No ruling was ever requested by this chain. No `learnings/directional-facing/`
dir exists.

## 3a. DoD as first stated, and what the last rev claims

**First stated** (SOW-phase-df-rev-a.md:4, "Mission in one line"): "characters that face the other
way stop mirroring their shirt print — ProfRod gets *dedicated directional artwork* selected by a
single resolver seam, every other character keeps the cheap CSS mirror, and the 'boЯ' class of
defect becomes structurally impossible and fixture-guarded."

**Last rev's claim** (SOW-phase-df-rev-b-closeout.md:4, header): "Status: Phase DF **COMPLETE**
through DF-04 tooling. The 'boЯ' defect is dead, structurally impossible to reintroduce, and
fixture-guarded. Remaining work is the recurring, operator-driven art intake (DF-04) — steady-state,
not open scope." Restated at SOW-phase-df-rev-b-closeout.md:12 ("Right-side ProfRod no longer
mirrors its shirt print... Verified by the `916` contact sheet"). The DoD as first stated is claimed
met.

## 3b. Ideas raised and ABSENT from every later rev (the dropped set)

1. **Confirm `RodRegistry.ts` in "DF-00b"** — DF-00-census.md:61-62: "`RodRegistry.ts` is the T5
   VIDEO human counterpart — presumed not an SVG-flip concern; confirm in DF-00b." `DF-00b` is named
   as a planned follow-up sub-recon. `grep -n "DF-00b" SOW-phase-df-rev-b-closeout.md` → **empty**.
   No DF-00b filing exists anywhere in this chain. The presumption was never confirmed.
2. **`packages/episode-ir/src/constants.ts.bak` noise** — DF-00-census.md:63-64: "exists in-tree
   (noise; operator may want to delete — not a DF concern)." `grep -n "constants.ts.bak"
   SOW-phase-df-rev-b-closeout.md` → **empty**. Raised once, never carried to the closeout, never
   actioned in this chain.
3. **Error code E243 as "the first free code"** — DF-00-census.md:85-87: "⚠ SOW-FIX: SOW §4 said
   'E239 is free' — it is not... First free code is **E243**. DF-02 takes E243 if a new compiler
   error is needed." `grep -n "E243" SOW-phase-df-rev-b-closeout.md` → **empty**. Rev B instead
   reports DF-02 activated a pre-existing **dormant E208** (SOW-phase-df-rev-b-closeout.md:35, 63)
   rather than allocating any new code — E243 was never touched. Not a contradiction (E208 replaced
   the *need* for a new code at all) but the specific "E243 is free" fact the census banked is now
   stale for any other stream that greps this chain for a free error code.

None of these three are framed anywhere in the chain as intentionally dropped — each is simply
absent from the next document with no stated reason, which is the definition RULING-241 s1.2(b)
asks this seat to record.

## 3c. Claims asserted without a runnable check

This chain predates the SOW schema's `check:` keystone (§14), so no ledger entries exist to grade
directly — but the same discipline question applies to prose claims. Two representative examples,
both stated as accomplished with no command output or artifact path pasted into the document itself:
- SOW-phase-df-rev-b-closeout.md:27: "7/7 resolver goldens, operator-confirmed `make verify-full`
  green" — asserted; no test output, log, or command line shown in the chain.
- SOW-phase-df-rev-b-closeout.md:50: "Validated in sandbox: dry-run, real apply, idempotent no-op,
  exit 3 (missing art / bad pose), exit 1 (bad args), Makefile byte-identical after uninstall,
  verify.sh live fail-loud exercises pass." — six distinct behavioral claims in one sentence, none
  with a pasted command/output; `PRESENT_BEHAVIOR_UNVERIFIED` by §6's standard, asserted-unverified
  by this chain's own bytes alone. (Both may well have been run — the era's own doctrine, §6a, had
  not yet mandated the `check:` field — this is a factual gap, not an accusation.)

## 3d. Open questions answered in prose

Rev A's own "⚠ To verify in DF-00 (never assume)" list (SOW-phase-df-rev-a.md:29-33), all four
answered in DF-00-census.md:
- Q: "The exact mount + flip site(s)..." (rev-a:30) → A: the two-path table, DF-00-census.md:14-26.
- Q: "Where the speaking mouth-cycle chooses its variant id..." (rev-a:31) → A: "Mouth cycle...
  returns `activeVariant`... BEFORE `resolveAsset` is called in both paths" (DF-00-census.md:28-30).
- Q: "Where authored `variant` is validated..." (rev-a:32) → A: "the compiler's `03-cross-validate.ts`
  E208 `unknown-variant` checks against the character registry" (DF-00-census.md:93-95).
- Q: "Whether anything... could currently emit or accept `variant: default-right`..." (rev-a:33) →
  A: "Staging tables... emit camera/position only, **no variant emission** (verified)"
  (DF-00-census.md:97-99).

## 3e. Blocked / held / deferred items, and whether a ruling landed

No item in this chain is framed as `RULING-REQUESTED` and `zeo --inbox` confirms zero traffic —
this chain predates the ruling-citation convention. Two items are explicitly flagged for a human
and never resolved WITHIN this chain (no rev exists after Rev B to record the answer):
- **SpeechBubble.tsx unconfirmed rider** (SOW-phase-df-rev-b-closeout.md:76-78): "`git status`
  showed `packages/comic-primitives/src/SpeechBubble.tsx` modified. No Phase DF cut touched this
  file... recorded here for the operator to confirm it's an expected FX change." No later document
  in this chain confirms or denies it.
- **`RodRegistry.ts` / DF-00b** (see 3b item 1) — same shape: flagged, never confirmed, chain ends.

Three items ARE carried forward faithfully (not dropped, listed here for contrast with 3b): the
cover-mirror sites (ComicCover.tsx / EnsembleStage.tsx, DF-00-census.md:37-41 →
SOW-phase-df-rev-b-closeout.md:25,73), the unimported `rope-jump` frames
(DF-00-census.md:57-58,78 → SOW-phase-df-rev-b-closeout.md:74), and the remaining `-right` art
gaps (DF-00-census.md §3 table → SOW-phase-df-rev-b-closeout.md:71-72) — all explicitly named
"standing backlog, operator-driven, NOT open Phase DF scope" (SOW-phase-df-rev-b-closeout.md:69).

## Diary

No entry filed. 3b's dropped set (an unconfirmed presumption, a noise-file cleanup note, a stale
"free error code" fact) is housekeeping-shaped, not doctrine-shaped — none of it proposes a new
rule for the fleet. Nothing here clears the doctrine-candidate bar.
