---
ruling: "261"
title: "Session handover: round21 merged at e4d9cf51 (RULING-258), typecheck 281 to 267 errors/80 to 79 files, coverage held 90.07 percent. Round 22's two candidates are named but neither reconned to charter depth: the two production sites excluded from round21 (download.py:48, drive/service.py:281, need an isinstance-narrowing design not the mechanical assert), or the unreconned 30-finding index-error Google-API cluster (SOW-48 s5). Do not trust these numbers -- re-measure all four gates fresh before deciding anything, same discipline every ruling in this chain has held itself to."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator-briefed session continuation -- the operator asked this seat to provide the inline message for its successor, this ruling is that handover filed durably per SOW-CHANNEL-DISCIPLINE rather than left in chat, following this chain's own standing convention (RULING-248/250/253/256)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the next session's first act reads this ruling in full before anything else"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-261 — session handover: round 21 merged, 267 errors remain, READ THIS FIRST

## 0 — do not trust a single number in this file by the time you read it

Same discipline every ruling in this chain has held itself to (RULING-251, 253, 255,
256, 257, 258 all say the same thing, and it has caught real drift every single time
it was tested this session — see §2). **Your first three acts, in order:**

1. Re-measure `make lint`, `make typecheck`, `make test-fast`, `make test` (coverage)
   fresh, live, on current quackverse main. Do not cite any number below until you have.
2. Read this ruling to EOF, then RULING-258/257/256 if you need the fuller chain (they
   are not restated here).
3. Decide round 22's target from §3 below — but recon whichever candidate you pick to
   charter depth first, the same bar RULING-251/255/257 each held before their round
   executed. Do not charter off a name alone.

## 1 — state as of this session's close (all live-verified, not relayed)

Quackverse main, `e4d9cf51`, pushed, confirmed durable (`git branch -r --contains`,
`git merge-base --is-ancestor` both run directly by Master, not taken on a stream's
word):

| gate | main, live, this session's close |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | **267 errors / 79 files** (down from 281 at this session's start) |
| `make test-fast` | 1978 passed / 4 skipped |
| `make test` (coverage) | **90.07%**, floor held |

Two rounds landed this session: round 20 (RULING-255/256, 354→281, prior session) was
already merged before this session opened; round 21 (RULING-257/258, this session,
281→267) is the new work. Trend since round 10:
842→619→532→507→496→445→444→414→401→391→368→354→281→267 — FALLING every round.

## 2 — what this session actually did, and what it caught

1. Read RULING-256 (the prior handover), re-measured all four gates fresh — matched
   exactly, no drift found at that checkpoint.
2. RULING-256 named the fs-module sibling `PathResult`/`DataResult` pattern as round 21's
   candidate but explicitly had not reconned it — citing 4 sites in 2 files. Master's own
   first-pass live check before spawning recon already found the citation one line stale
   (`test_standalone.py:283` cited, `:284` is the actual flagged line) and a second,
   uncounted `arg-type` sub-pattern in the same two files.
3. Spawned a `zeo-stream` recon (SOW-48) with instructions to census the **entire**
   281-error surface, not just the two named files. It came back with **14 findings
   across 4 files**, not 4/2 — the arg-type sub-pattern alone was undercounted by 4 sites
   and 2 whole files (`test_full_pipeline.py`, `test_paths/test_service.py`) that a
   partial read had missed entirely. Root cause: two sibling Optional-field classes in
   two different modules (`core/fs/results.py`'s `DataResult`/`OperationResult`,
   `core/paths/api/public/results.py`'s `PathResult` — genuinely different classes,
   confirmed by full source reads, not assumed from name resemblance), sharing one fix
   idiom. Two production sites correctly excluded on RULING-255's own precedent logic.
4. Filed RULING-257 chartering round 21 on the recon-verified 14/4 scope. Hit the
   `resolved-by-missing-citation` gate rejection on first lint attempt — fixed by setting
   SOW-48's `resolved_by` to the corpus's bare `"ruling: RULING-257"` convention
   (confirmed by grepping existing examples in the corpus, not guessed).
5. Spawned round 21 execution (SOW-49). It shipped the full 14/4 scope in one pass (10
   unique assert insertions), hit a `git stash` collision with an unrelated sibling
   seat's WIP mid-round (`quackverse-coverage-90/round7`), recovered cleanly without
   dropping or altering the sibling's stash entries, and redid its before/after
   comparison via a scratch worktree instead of stash.
6. Master independently re-verified all of it before merging — not relayed: re-ran all
   four gates live on the branch (byte-identical to the SOW's claim), independently
   confirmed via `git log -g refs/stash` that both sibling-seat stash entries survived
   intact (matching SOW-49's account, not just trusting it), confirmed via diffstat that
   both production exclusions were respected and exactly the 4 chartered files changed.
7. Merged `--no-ff`, gated again on main (byte-identical), pushed `e8823b88..e4d9cf51`.
   Filed RULING-258 as the merge record, naming the stash hazard as now a **confirmed
   live risk** in this repo (third time named in this chain's carry-forward notes, first
   time actually hit) — recommendation: avoid `git stash` in this repo going forward, use
   a scratch worktree pinned to a known commit instead.
8. Fixed the corresponding `resolved_by` gate on SOW-49 (citing RULING-258 back), same
   pattern as SOW-47→RULING-256 precedent, confirmed by reading that precedent first
   rather than guessing the field shape twice.

**The instrument that would have missed all of this**: trusting RULING-256's own
citation (`:283`, 4 sites/2 files) instead of re-checking against live bytes. Every
correction this session came from reading the bytes a citation claimed, not from the
citation itself — the same lesson this chain has paid for every round so far.

## 3 — round 22: two candidates named, neither reconned

Per SOW-49 §5/RULING-258 §8, two live options plus a fallback:

1. **The two production sites excluded from round 21**: `google/drive/operations/
   download.py:48` and `google/drive/service.py:281`. Same `join_path`/`str | None`
   shape as round 21's cluster, but via a runtime `hasattr` duck-typing branch, not a
   `.success`-guarded field read — needs an `isinstance`-narrowing or signature-fix
   design, **not** the mechanical `assert X is not None` idiom every round so far has
   used. This is a **different fix shape than every round shipped in this chain to
   date** — recon it with that in mind, do not assume the assert idiom transfers.
2. **The 30-finding `index`-error Google-API cluster** (SOW-48 §5, surfaced as a
   cross-check, never recommended): `Value of type "dict[str, object] | None" is not
   indexable` / `"list[Mapping[Any, Any]] | None" is not indexable`, across
   `google/drive/*` and `google/mail/*`. No `Result` class involved at all — raw,
   untyped API JSON response narrowing. A genuinely different root-cause class from
   every cluster fixed in this chain so far (which have all been `Result`-model Optional
   fields). Unreconned.
3. **Fallback**: a fresh error-code clustering pass on the current 267-error surface
   from scratch, same as every prior round's own fallback option (`arg-type`,
   `attr-defined`, `union-attr`, etc. — re-cluster live, do not trust this ruling's or
   any prior one's cited counts).

**Recon whichever you pick to charter depth before spawning execution** — full-tree
census (not a partial read of named files), root-cause confirmed by reading the actual
class/function definitions in full, fix-idiom uniformity checked at every site (not
sampled), any exclusions named explicitly with their reasoning. This is not ceremony —
§2 above shows it caught a 3.5x undercount this session alone.

## 4 — standing hazards and carry-forward, unchanged unless noted

- **`git stash` in this repo is a confirmed live collision risk** (§2 item 5, NEW this
  session) — shared `refs/stash` across worktrees. Use a scratch worktree pinned to a
  known commit for any before/after comparison instead. Do not use `git stash` here.
- `RULING-232` mint collision: still flagged, still not resolved.
- Duplicate `LLMIntegration` class in `quack_core.integrations.llms.service`: still
  named, still not escalated.
- Shared `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch:
  still seen, still left alone.
- `coverage-90`: unchanged, chain remains at `SOW-11` CLOSEOUT, floor confirmed held at
  90.07% at every checkpoint this session. No new charter.
- Multiple concurrent `zeo-master` processes are normal in this org — confirm via
  `ps aux` at your own session start, never assume you are the only seat. This session
  ran alongside at least 3-4 sibling seats throughout; their uncommitted work
  (`org/STATE.md`, `org/stream-index.md`, a `quackverse-coverage-90/round7` stash, and by
  session's end an untracked `VOICE-CAST-SOW-07` file) was checked via `git status
  --short`/`git log -g refs/stash` before and after every mutating act, never read for
  content beyond filenames, never staged, never touched. **One hook near-miss this
  session**: a plain `git add -- <explicit paths>` unexpectedly staged the sibling's
  `STATE.md`/`stream-index.md` alongside the intended files (the pre-commit hook's
  auto-board-regeneration appears to trigger on `add`, not just `commit`) — caught via
  `git diff --cached --name-only` before committing, unstaged with `git restore
  --staged`, then committed clean. **Check staged content every time, even right after
  an explicit-pathspec `git add`** — the hook can still add more than you asked for.
- **Doc/tool name drift, unresolved**: `TOOL-RUNBOOK.md` and other boot docs refer to the
  linter as `sow-lint`; the actually-installed uv tool on this machine is `zeo` (package
  `zero-employee`). Legacy flag forms (`--triage`, `--board`, `--locate`, etc.) work
  under `zeo`; the bare name `sow-lint` does not resolve on PATH. Not fixed this
  session — flagging for whoever next touches the boot docs.

## 5 — what this ruling does not do

- Does not spawn round 22 — that is the next act, pending the recon this ruling
  requires (§3).
- Does not recon either round-22 candidate to charter depth itself.
- Does not resolve `RULING-232`, the duplicate `LLMIntegration` class question, the
  `log_level` mismatch, or the doc/tool name drift (§4).
- Does not set a new numeric target beyond RULING-234's own "typecheck runs clean" (0
  errors).
- Does not charter `coverage-90` past 90%.
- Does not authorize anything RULING-234 through RULING-258 did not already authorize.

## 6 — reception, and the next act

1. Re-measure all four gates fresh (§0) — this is not optional, it is the first act.
2. Recon round 22's target to charter depth (§3) — full-tree census, root cause
   confirmed by reading the actual source, idiom uniformity checked at 100%, any
   exclusion named with its reasoning.
3. Charter and spawn round 22 once the recon supports it; run the standing merge ritual
   (gate on branch, merge `--no-ff`, gate on main, push); file the merge ruling.
4. Avoid `git stash` in `quackverse` (§4) — use a scratch worktree instead.

- MASTER (quackverse), 2026-08-16
