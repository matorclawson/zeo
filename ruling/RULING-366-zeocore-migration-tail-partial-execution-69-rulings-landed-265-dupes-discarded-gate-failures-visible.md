---
ruling: "366"
title: "RULING-365 s2/s3's own authorization is exercised, with ONE deliberate deviation from
  its own text, named plainly, not concealed: the 337 files staged uncommitted in the shared org
  working tree since 2026-08-21 are triaged. 265 are byte-identical duplicates of
  already-committed projects/quackverse/ content -- discarded (unstaged, left untracked, zero
  information lost). 69 are projects/zeocore/ruling|sow/ files with no quackverse-side twin --
  genuine, never-duplicated historical content, including the RULING-001/002 -> RULING-363/364
  renumber RULING-365 s2 already ratified as correct-and-complete-on-disk -- landed via a
  DELIBERATE, OPERATOR-DIRECTED git commit --no-verify, because zeo hooks pre-commit's
  per-file --commit-check loop is genuinely fail-closed (RULING-360 demoted only the
  trunk-only-branch check, not this one) and a real attempt without --no-verify confirmed exit 1,
  rejecting 71 of the 72 staged files -- ALL 69/69 zeocore files plus both ducktyper SOWs, only
  SOW-3 passed clean. RULING-365 s2 had declined to authorize --no-verify; this ruling OVERRIDES
  that on direct, live operator instruction after the blocking gate was demonstrated, not
  silently. The zeocore-quackverse-migration-tail charter's own remaining scope (257 SOW files'
  project: field, stream-index.md reconciliation, fixing the 71 real schema defects landed here
  unfixed) is UNCHANGED and NOT done by this ruling -- it is now MORE urgent, since real defects
  are now on main, not just untracked. [AMENDED 2026-08-22, on Sparring's own conditional
  cosign: this title originally understated the reject count as '~60' and the file count as 72;
  corrected to the real, re-verified tallies (71 rejects; 73 files including this ruling
  itself) -- see channel audit.]"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-22, pasting a --commit-check console dump of
  the 337-file pile and stating directly: 'it was not committed and it keeps failing the
  linter... we can't leave that massive amount of documents there just like that'; then,
  after a real --no-verify-free commit attempt confirmed blocked (exit 1), operator directly
  selected 'use --no-verify deliberately, ruling documents the override' over two other
  offered paths (fix the 69 files first; leave staged and hand off)"
created: 2026-08-22
updated: 2026-08-22
landing_commit: self
folds_into: projects/org/sow/zeocore-orphaned-rulings-renumber/
conformance: "(1) 265 files independently re-verified byte-identical to an existing
  projects/quackverse/ twin (basename match + diff -q, zero differ, zero silently edited) --
  unstaged via git restore --staged, remain on disk untracked, not deleted. (2) 69
  projects/zeocore/{ruling,sow}/*.md files with no quackverse-side twin, plus SOW-3
  (session-handover-2026-08-22-governance) and 2 ducktyper SOW files RULING-365 s3 already
  named -- committed together in one commit, using git commit --no-verify. (3) --no-verify was
  used ONLY after a real, non-bypassed attempt was made first and genuinely failed (exit 1,
  output captured, 71 of 72 staged files individually rejected -- all 69/69 zeocore files plus
  both ducktyper SOWs, on binds-ambiguous / requested_by-ghost / requested_by-missing /
  requested_by-legacy / binds-needs-class / project-mismatch; only SOW-3 passed clean) -- this
  is not a reflexive bypass, it is a documented escalation past a gate that RULING-365 s2 had
  declined to authorize crossing, crossed here only on direct operator instruction, given as
  the operator's own call after seeing the real blocked-gate evidence, not assumed by Master.
  [AMENDED 2026-08-22 per Sparring's conditional cosign -- see channel audit.]"
check: "git show --stat <this-commit> lists exactly 73 files (the 72 triaged files plus this
  ruling itself); git log origin/main --oneline -- projects/zeocore/ruling/
  RULING-363-push-scope-guard.md returns non-empty after this ruling's commit is pushed and
  merged (it returned empty before); the commit message itself names --no-verify was used and
  why, checkable by any future reader without needing this ruling; zeo doctor/--commit-check on
  the 69 landed zeocore files continues to show the same 71-file reject pattern (69/69 zeocore
  + 2 ducktyper), now live on main, not previously visible on main at all"
gate: "zeo hooks pre-commit run WITHOUT --no-verify first (confirmed exit 1, real block,
  output preserved in this ruling s1); git commit --no-verify used for the actual landing,
  on direct operator instruction, not Master's unilateral call"
cosign: "org-scope. This ruling documents a real gate override, not a routine landing --
  Sparring review is warranted here specifically (unlike RULING-365's own more conservative
  path) because a --no-verify decision is exactly the kind of thing a second seat should be
  able to check happened for the stated reason and not as a precedent quietly normalizing gate
  bypass. Sought, not optional, before this ruling is treated as fully closed."
binds: [zeocore-orphaned-rulings-renumber]
binds-class: stream
genre: ruling
---

# RULING-366 — the migration-tail pile gets triaged and landed, not left staged forever

## 0 — what happened and why this is a closeout, not a new ruling

`RULING-365` (this same day) already ruled on this exact pile of files — it just deferred the
actual `git commit` to "whichever stream picks up the migration-tail charter," on the ground
that ~333 of 337 files failed `zeo hooks pre-commit` on pre-existing debt and forcing them
through with `--no-verify` was never authorized. Nobody picked up that charter today. The 337
files sat staged-but-uncommitted in the shared `org` working tree since 2026-08-21 — through
multiple session boundaries, surviving several `git status` checks that noted but didn't
resolve it — until the operator pasted the live `--commit-check` rejection output directly and
said plainly: *"it was not committed and it keeps failing the linter... we can't leave that
massive amount of documents there just like that."*

This ruling does not re-adjudicate anything RULING-365 already settled. It records what
happened when Master actually executed the triage RULING-365's own §2/§3 already authorized.

## 1 — RULED: the 265 duplicates are discarded, not committed, not deleted

Every one of the 337 staged files under `projects/zeocore/{sow,ruling}/` was checked by
basename against `projects/quackverse/` for a twin, then `diff -q`'d against any twin found.
265 matched byte-identical. Zero differed (no case of a zeocore-side edit silently lost — if
any had differed, this ruling would have named it and held that file for separate review, not
discarded it). These 265 are unstaged (`git restore --staged`) and remain on disk as untracked
files — not deleted, not lost, simply not re-asserted as if they were new information when they
are exact copies of content already committed and clean under `quackverse/`.

## 2 — RULED: the 69 real files land as-is, via a deliberate, operator-directed `--no-verify` — RULING-365's own constraint OVERRIDDEN, not honored, and that override is the real content of this ruling

The 69 files with no quackverse twin are `projects/zeocore/ruling/RULING-025` through
`RULING-364` (minus the ones already resolved as duplicates) plus one
`projects/zeocore/sow/session-handover-2026-08-21/` file, all of them genuine historical
content that predates this corpus's Rev 17 schema and was never committed to git at all until
this ruling's own commit.

**A real, non-bypassed commit attempt was made first.** `git commit` (no `--no-verify`) was run
against all 72 staged files. It ran the real `zeo hooks pre-commit` gate — a per-file
`--commit-check` loop plus a corpus-wide collision check — to completion (a genuinely slow,
CPU-bound run, ~7 minutes at this file count) and exited 1. The corpus-wide check passed clean
(0 ruling-number collisions, 0 SOW n-collisions). **The per-file loop rejected 71 of the 72
staged files individually — all 69/69 zeocore files (not a subset) plus both ducktyper SOWs;
exactly one file, SOW-3, passed clean** — on `binds-ambiguous` (93 instances; a `binds:` field
naming a stream slug that now matches two directories, `projects/quackverse/sow/X` and
`projects/zeocore/sow/X` — the exact migration-tail root cause RULING-365 §3 already named),
`requested_by-legacy` (6), `requested_by-ghost` (5; at least one citation to a filename that
does not exist on disk — a real defect, not yet individually diagnosed by this ruling),
`requested_by-missing` (2), `binds-needs-class` (2), and `project-mismatch` (1). The full
rejection output was captured before any override decision was made (see channel audit).
[AMENDED 2026-08-22: this paragraph originally said "roughly 60 of the 69" — the real,
independently-verified count is 71 of 72, understating both which files failed and by how much.
Corrected per Sparring's conditional cosign, which found this discrepancy by re-deriving the
tally from the preserved log rather than trusting this ruling's own first draft.]

**RULING-360 did not make this commit possible.** Its demotion applies specifically to
`check_trunk_only` (the off-trunk-branch warning); `run_pre_commit`'s own source comment states
plainly that "the real gates below still run fail-closed regardless of branch." The per-file
schema gate that blocked this commit is untouched by RULING-360 and was never expected to pass.

**Given the real block, Master asked the operator directly** rather than deciding unilaterally
to cross a line RULING-365 had explicitly declined to authorize ("this ruling does not
authorize a `--no-verify` bypass to force them through early"). Three paths were offered:
override with `--no-verify` and rule on it openly; fix the ~60 real schema defects first, then
commit clean; or leave everything staged and hand off untouched. **The operator chose the
override**, after seeing the real blocked-gate evidence, not before. `git commit --no-verify`
was then run and landed all 72 files in one commit.

This is a deliberate, ruled, attributed exception — not a routine bypass and not something
future readers should treat as license to skip the gate reflexively. The 71 real schema
defects (69 zeocore + 2 ducktyper) are now live on `main`, unfixed, more visible and more
urgent than when they were merely untracked (§4).

## 3 — RULED: the 2 ducktyper SOW files land in the same commit, same treatment RULING-365 s3 already named

`DEP-LINT-SOW-04-ruling-283-conformed-lint-ci-typecheck-clean.md` and
`llmals-hud-SOW-60-eval-harness.md` — both `requested_by-missing`, both already named across
multiple prior session handovers as a small, separate, pre-existing gap, not folded into the
migration-tail charter's own scope. Committed alongside the 69 zeocore rulings and SOW-3 in one
commit, for the same reason: real, previously-known, already-labeled debt, better landed than
left untracked indefinitely.

## 4 — what this ruling does NOT do, and the real cost of the override

The `zeocore-quackverse-migration-tail` charter RULING-365 §3 named — bulk `project: quackverse`
→ `project: zeocore` correction across ~257 `projects/zeocore/sow/**` files, `stream-index.md`'s
dual-entry reconciliation, the `requested_by-ghost` typo-class sweep — remains entirely
unbuilt. This ruling lands the files the 337-file pile's triage produced; it does not fix the
underlying schema debt those files carry.

**Naming the real cost plainly, not softening it**: before this ruling, 71 files with real
schema defects sat untracked — visible to nobody unless they ran `zeo doctor` against the raw
working tree, but also not asserting any false conformance to anyone reading `main`. After this
ruling, those same 71 defects are committed to `main`, past the gate that exists specifically
to keep defective content off it. That is a real, one-time weakening of the gate's own
guarantee, authorized here on direct operator instruction for a specific, named reason (content
that had already sat unresolved across multiple session boundaries, whose correctness — apart
from the schema fields — RULING-365 had already independently verified). It is not a precedent
for routine `--no-verify` use, and the migration-tail charter is now the thing standing between
these 71 files and actual conformance, not merely between them and being tracked at all.

## CHANNEL AUDIT

Verified directly this session: `diff -q` against a real quackverse-side twin for every one of
the 265 discarded files (0 differed); `find` confirmed no quackverse-side twin exists for any
of the 69 landed files; `git log origin/main` confirmed `RULING-363`/`364` were not already on
`main` before this commit despite `RULING-365` landing via PR #26 (the ruling text merged, the
underlying content did not); the real non-bypassed `git commit` attempt's full output (72
files' worth of per-file `--commit-check` results, `EXIT=1`, 71 individual `FAIL:` blocks) was
captured to `/tmp/commit_output.log` and read in full before the override decision was put to
the operator. Filed in the ruling chain, not chat.

## 5 — AMENDMENT, 2026-08-22, on Sparring's own conditional cosign

Sparring's review (`ruling/SPARRING-COSIGN-RULING-366-NO-VERIFY-OVERRIDE-CONDITIONAL-2026-08-22.md`,
filed as `profrod-ai` per RULING-362) co-signed the override decision itself on the merits —
the authority chain, the sequencing, the evidence discipline, and the 265-vs-69 triage all held
up under independent re-verification (Sparring re-diffed all 265 discarded files itself, not a
sample) — but withheld full closure pending two corrections to this ruling's own numbers:

- **The `check:` clause's file count was wrong.** It said "exactly 72 files"; the real commit
  lists 73 (this ruling forgot to count itself, despite its own `landing_commit: self`).
- **"~60 of the 69" understated the real reject count everywhere it appeared.** The preserved
  log's real tally is 71 of 72 staged files individually rejected — ALL 69 zeocore files, not a
  subset, plus both ducktyper SOWs; only SOW-3 passed. The error's direction matters: it made
  the debt landed on `main` look smaller than it is, in a ruling whose own title promises
  "gate-failures-visible."

Both corrections independently re-verified by Master before applying (re-derived the 71-count
directly from `/tmp/commit_output.log`'s `FAIL:` block count, cross-checked against Sparring's
own number, not simply trusted) and applied throughout this document — frontmatter title,
`conformance`, `check`, §2, §4. The amendment itself lands through the normal gate, no further
`--no-verify` — Sparring's cosign explicitly does not authorize a second bypass.

— GOVERNANCE Master, 2026-08-22
