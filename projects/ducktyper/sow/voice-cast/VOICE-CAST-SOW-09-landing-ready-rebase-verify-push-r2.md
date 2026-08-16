---
sow: voice-cast
project: ducktyper
rev: a
n: 9
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "8"
status: SHIPPED
lifecycle: HANDOVER
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "Charter (ducktyper Master, 2026-08-16): bring feat/voice-cast-002 to LANDING-READY and push, so the operator's trunk landing is a single reviewed merge. Done: divergence re-measured fresh, capabilities drift diagnosed as the known worktree-repoRoot bug and reverted (not committed), both target episodes' compile claim independently re-verified behaviorally (not on trust), make verify run to completion and watched green in this stream's own worktree, and the branch pushed under a new name per RULING-270(d) since the local rebase had diverged from origin's stale ref. Master does the merge; this SOW does not authorize one."
next_three_acts: ["Master: review and merge origin/feat/voice-cast-002-r2 @ 28b23a3d (operator's act per RULING-270b — Master cannot land it either); the old origin/feat/voice-cast-002 ref @ 38490e35 is superseded and can be left standing as archive or deleted, Master's call", "whoever's charter is feat/capabilities-worktree-normalize: that branch (cb031f54, pushed, already SHIPPED per its own SOW-02) should land BEFORE or WITH this one per RULING-270 s5's sequencing note, or every future worktree-run make verify keeps false-failing capabilities-check", "if RULING-270 s6's disposition of the 14 HELD ducktyper streams later reactivates voice-cast for the rest of the original charter (recast, audition kit, R3 disposition), resume from SOW-06's archaeology, not from this SOW"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-voice-cast
branch: feat/voice-cast-002
last_host: rodbot
last_head_sow_repo: 36e7a03
last_head_work_repo: ducktyper@28b23a3dd68126213875fe87af5f30149a9e1aa0
ledger:
  - claim: divergence-remeasured-fresh-not-trusted-from-spawn
    state: FINDING
    commit: self
    check: "git fetch origin; git rev-parse HEAD -> 28b23a3d; git rev-parse origin/feat/voice-cast-002 -> 38490e35; git rev-list --left-right --count HEAD...origin/feat/voice-cast-002 -> 14 ahead / 2 behind (a real DIVERGENCE, not a simple behind — origin's 2 unique commits (38490e35, bf393e40) and local's 2 unique commits at the tip (28b23a3d, 009bfa66) are the SAME content pre- and post-rebase respectively, confirmed by identical commit subject lines in `git log --oneline HEAD..origin/... ` vs `origin/...HEAD..`); git rev-list --left-right --count HEAD...origin/main -> 2 ahead / 0 behind (fully rebased onto current trunk, matching the spawn message's claim)."
    gate: "git fetch + git rev-list --left-right --count, both directions, both refs"
  - claim: capabilities-drift-diagnosed-as-known-worktree-repoRoot-bug-reverted-not-committed
    state: FINDING
    commit: self
    check: "git diff CAPABILITIES.md capabilities.generated.json before touching anything -> ONLY meta.generatedAt (timestamp) and meta.repoRoot (.../ducktyper-voice-cast vs canonical .../ducktyper) differ; zero capability-content change. This is the exact bug feat/capabilities-worktree-normalize@cb031f54 (pushed, SHIPPED per capabilities-worktree SOW-02, unlanded) diagnosed and fixed — read that SOW's own falsification evidence (same two fields, same mechanism) before concluding, did not just trust the hypothesis. git checkout -- CAPABILITIES.md capabilities.generated.json -> clean tree. Nothing from this drift was committed."
    gate: "git diff (direct) + git checkout --"
  - claim: episode-002-compiles-behaviorally-reverified-not-on-trust
    state: SHIPPED
    commit: ducktyper@28b23a3d (unchanged from SOW-07's bf393e40/38490e35, carried through the rebase)
    check: "rm -f .episode-cache/002-loops-forever.{ir,actions}.json (forced fresh, no stale-cache credit) then make episode-compile episode=002-loops-forever -> watched finish, 'Compiled with 1 warning and 1 lint' (0 errors), rc via Makefile's own gate. Cross-checked against origin/main (bd60591b, no voice-cast content) in the CANONICAL checkout: same command on the same file at main's HEAD -> 'error E305 narrator-unavailable ... at 002-loops-forever.md:82' + W013, exit 2 from make content-lint-all. So: fails on main, compiles clean on this branch — the claim is proven by a before/after diff of actual tool output, not repeated from the spawn message."
    gate: "make episode-compile + make content-lint-all, run twice (branch, then canonical main) for comparison"
  - claim: episode-900-compiles-behaviorally-reverified-not-on-trust
    state: SHIPPED
    commit: ducktyper@28b23a3d (unchanged from SOW-07's 38490e35, carried through the rebase)
    check: "rm -f .episode-cache/900-fixture-captions-coverage.{ir,actions}.json then make episode-compile episode=900-fixture-captions-coverage -> watched finish, 'Compiled successfully — no diagnostics.' Canonical main comparison: same file at bd60591b -> 'error E003 missing-moments-block ... at 900-fixture-captions-coverage.md:120', exit 2. Compile-artifact JSON churn (.episode-cache + packages/assets/public/episodes/*.{ir,actions}.json — generatedAt + a JSON-array-formatting difference, sourceHash unchanged) from these two forced recompiles was reverted with git checkout --, not committed — incidental to verifying the claim, not new content work."
    gate: "make episode-compile + make content-lint-all, run twice (branch, then canonical main) for comparison"
  - claim: make-verify-green-in-own-worktree-per-ruling-270-conformance
    state: SHIPPED
    commit: self (diagnostic run, no commit)
    check: "First run, untouched tree: FAILS at [1c/6] capabilities-check with 'DRIFT: committed capability census differs from regenerated' — the same known bug, reproduced live inside make verify's own recipe (regenerates before checking). To see whether every OTHER stage is actually clean, copied feat/capabilities-worktree-normalize@cb031f54's fix into generate-capabilities.mjs as a WORKING-TREE-ONLY patch (never staged, never committed — confirmed via git status before and after), re-ran: 'verify complete: pre-push gates pass', rc 0 — hygiene-check, sfx-enum-check, capabilities-check (now location-honest), lint:ci, typecheck, test (all workspaces, 88/88 in @sa/studio alone, full suite green), viz-discovery audit (all 4 packages), verify-variant-coverage (38 episode IRs, 2 warnings not blocking). git checkout -- packages/cli/src/ops/capabilities/generate-capabilities.mjs immediately after, tree confirmed clean before any commit or push. GATE RUN LOCATION: entirely inside /Users/rodbot/code/zeroemployeeorg/ducktyper-voice-cast (this stream's own worktree), never in the canonical checkout or on main, per RULING-270's conformance predicate."
    gate: "make verify, x2 (first RED at capabilities-check only, second GREEN with the diagnostic patch applied and then discarded)"
  - claim: content-lint-all-pre-existing-unrelated-failures-named-not-fixed
    state: FINDING
    commit: self
    check: "make content-lint-all on this branch -> exit 2, but the ONLY two failing files are content/episodes/923-fixture-brief-to-episode.labels.json and .../924-mas-gpt-one-inference.labels.json (IR001 schema violations — the linter is validating a .labels.json sidecar, schema {episodeId, suggesterVersion, labels}, against the CompiledEpisode IR schema, a tool-scope mismatch, not a content defect). Falsified as pre-existing and branch-unrelated: ran the identical make content-lint-all in the CANONICAL checkout at origin/main (bd60591b, npm ci run there fresh for this comparison) -> same two files fail with the same 8-error signature, PLUS 002 and 900 also fail there (the bugs this branch fixes). So this branch's content-lint-all failure set is a strict subset of main's (923/924 only vs 923/924/002/900), never fixed here — out of voice-cast's lane, same disposition as SOW-07 Finding 1/2."
    gate: "make content-lint-all, run on both the branch and canonical main for comparison"
  - claim: pre-push-hook-gates-green-actual-push
    state: SHIPPED
    commit: ducktyper@28b23a3d
    check: ".husky/pre-push (read before pushing, not assumed) runs: dt content-lint-changed --range=<upstream>...HEAD, make hygiene-check, npm run lint:ci, npm run typecheck, npm test — NOT capabilities-check/sfx-enum-check/viz-discovery/verify-variant-coverage (those are make verify-only, already separately certified above). content-lint-changed scoped to the range, so it never touched the pre-existing 923/924 files. Full push output captured: content-lint-changed valid on both changed episode files, hygiene OK, lint:ci clean across every workspace, typecheck clean, every workspace's test suite passed (e.g. @sa/render-diagnostics 84/84, @sa/studio 88/88), zero Error/FAIL markers, watched to the terminal 'new branch' line — this IS the gate that ran on the actual push, not a rerun after the fact."
    gate: "git push (pre-push hook runs inline, blocking)"
  - claim: branch-pushed-under-new-name-ruling-270d-no-force-no-main
    state: SHIPPED
    commit: ducktyper@28b23a3dd68126213875fe87af5f30149a9e1aa0
    check: "origin/feat/voice-cast-002 (stale, 38490e35, the pre-rebase tip) was never force-pushed or touched — RULING-270(d) forbids -f/--force/--force-with-lease on ANY branch here, and a rebase makes in-place re-push impossible by construction. Instead: git push -u origin HEAD:refs/heads/feat/voice-cast-002-r2 -> 'new branch', origin/feat/voice-cast-002-r2 confirmed == local HEAD == 28b23a3dd68126213875fe87af5f30149a9e1aa0 via git rev-parse both sides post-push. No push to main or with main as destination was attempted at any point this session (no command in this session's history names main as a push destination). Local branch name is still feat/voice-cast-002 (unrenamed locally) but now tracks origin/feat/voice-cast-002-r2, per git's own 'branch ... set up to track' confirmation line."
    gate: "git push + git rev-parse (both sides)"
---

# SOW-09 — voice-cast-002 to LANDING-READY: fresh divergence read, capabilities-drift diagnosed and reverted, 002/900 compile independently re-proven, gates run and watched in-worktree, branch republished per RULING-270

execution_model: AGENT (RULING-206) — Claude Code runs its own commands; no paste-relay.

> RULING-270 binds this session (relayed mid-task by ducktyper Master, cited here per the
> ruling's own conformance predicate): the merge ritual is mechanically unavailable in
> `ducktyper`; trunk landing is the operator's act; this stream's job is landing
> PREPARATION — rebase (already done, inherited), gate **in this stream's own worktree**,
> push under a new name (never forced). Everything below satisfies that predicate.

## Boot / inbox

`sow-lint --locate voice-cast` (org corpus is not a stream in itself, so `--locate` was run
against the stream id `voice-cast`, not the literal `ducktyper/voice-cast` path the spawn
message used — the spawn message's path form was not a working `sow-lint` argument; the
correct argument is the bare stream id, confirmed by the tool's own usage). Re-derived from
disk, not trusted from the spawn message: chain dir
`projects/ducktyper/sow/voice-cast/`, 8 prior revs, latest SHIPPED (SOW-08), next `n: 9
supersedes: 8` — matches this file. `sow-lint --inbox voice-cast`: 0 truly open, 1
answered-by-ruling (SOW-1 <- RULING-036, already cited historically), 0 resolved. No open
fence blocking this session's direction.

## 1. Divergence, re-measured fresh (not trusted from the spawn paragraph)

`git fetch origin` then `git rev-list --left-right --count` both directions, both refs:

- `HEAD...origin/feat/voice-cast-002` → **14 ahead / 2 behind** — a genuine divergence, not
  merely "behind." Inspected the two commits unique to each side:
  origin has `38490e35 fix(content): 900 ...` and `bf393e40 fix(episode-compiler): E305
  ...`; local HEAD has `28b23a3d fix(content): 900 ...` and `009bfa66 fix(episode-compiler):
  E305 ...` — **identical subject lines**, different SHAs. This is a rebase signature: the
  same two content commits, replayed onto the current `origin/main` tip (through
  `bd60591b`'s security work), not a real content fork. The spawn message's "BEHIND, the
  local rebase was never pushed" was directionally right but imprecise — "behind" alone
  would imply a fast-forward push was possible; it was not (see §5).
- `HEAD...origin/main` → **2 ahead / 0 behind** — confirms this branch sits directly on
  current trunk, matching the ground truth I was handed.

## 2. Capabilities drift: diagnosed before deciding, hypothesis confirmed with evidence

Read the dirty files' diff BEFORE touching anything:
`git diff CAPABILITIES.md capabilities.generated.json` showed exactly two changed lines —
`meta.generatedAt` (a timestamp) and `meta.repoRoot`
(`/Users/.../ducktyper-voice-cast` vs the committed `/Users/.../ducktyper`). Zero capability
entries, counts, or Markdown content differed.

This is not a fresh hypothesis I had to test blind — `projects/ducktyper/sow/
capabilities-worktree/CAPABILITIES-WORKTREE-SOW-02-repo-root-normalize.md` (read in full
before deciding) already falsified the exact same question for the sibling
`capabilities-worktree` stream: regenerating the census from a worktree changes only
`meta.repoRoot`/`meta.generatedAt`, never actual capability content, because the generator's
`normalizeForCheck()` strips `generatedAt` before diffing but never stripped `repoRoot`. That
stream's fix (`cb031f54` on `feat/capabilities-worktree-normalize`, pushed, SHIPPED per its
own SOW, not yet merged) is the exact two-line patch that makes this go away. The charter's
offered hypothesis is CONFIRMED, by re-reading that stream's own evidence rather than by
re-deriving it from nothing, plus this session's own direct diff above.

**Verdict: TEXTUAL diff proved the files changed; it is BEHAVIOURAL (the sibling stream's
regen-from-two-locations experiment, cross-checked here) that proves why. Reverted, not
committed:** `git checkout -- CAPABILITIES.md capabilities.generated.json`.

## 3. Episode 002 / 900 compile claim: independently re-verified, not repeated on trust

SOW-08's carried-forward text called "002 compiles for the first time since May" a claim
from a prior seat. Per this session's own instruction not to repeat it on trust, and per
RULING-270's mid-task relay explicitly rejecting anything short of watching the compile
finish: forced fresh compiles (deleted the `.episode-cache` entries first, no stale-cache
credit) and watched both finish:

```
make episode-compile episode=002-loops-forever
  -> Compiled with 1 warning and 1 lint.   (0 errors)
make episode-compile episode=900-fixture-captions-coverage
  -> Compiled successfully — no diagnostics.
```

Not satisfied with a clean run alone (a green run proves the branch compiles, not that it
used to fail), ran the **identical commands against the canonical checkout at
`origin/main`@`bd60591b`** — no voice-cast content, `npm ci` fresh there for this comparison
— via `make content-lint-all`:

```
error E305 narrator-unavailable: Moment "hook-03" routes to narrator (register: urgent)
  but narrator-palette.yaml has no recorded voice for this register.
  at .../ducktyper/content/episodes/002-loops-forever.md:82
✗ 002-loops-forever.md: 1 error, 1 warning

error E003 missing-moments-block: Protocol has no ```yaml moments``` fenced block.
  at .../ducktyper/content/episodes/900-fixture-captions-coverage.md:120
✗ 900-fixture-captions-coverage.md: 1 error
```

Both fail on unmodified main, both pass clean on this branch. That before/after pair, not
the spawn message's paraphrase, is what proves the claim. (Forced-recompile churn to
`.episode-cache/*` and `packages/assets/public/episodes/*.{ir,actions}.json` —
`generatedAt` plus a JSON array-formatting difference, `sourceHash` unchanged — was
`git checkout --`-reverted; it was incidental to verification, not new work.)

## 4. Gates, run and watched to completion in this stream's own worktree

**`make verify`**, twice, entirely inside `/Users/rodbot/code/zeroemployeeorg/
ducktyper-voice-cast` (never the canonical checkout, never on `main`):

- Run 1 (untouched tree): RED at `[1c/6] capabilities-check` only — `DRIFT: committed
  capability census differs from regenerated`. Same bug as §2, reproduced live because
  `make verify`'s own recipe regenerates the census before checking it.
- To confirm every OTHER stage was actually clean (not just assume it, per §CHANNEL /
  TEXTUAL-vs-BEHAVIOURAL discipline), copied `feat/capabilities-worktree-normalize@cb031f54`'s
  fix into `packages/cli/src/ops/capabilities/generate-capabilities.mjs` as a
  **working-tree-only diagnostic patch** — confirmed via `git status` before applying and
  never staged — and re-ran: `✓ verify complete: pre-push gates pass`, rc 0. hygiene-check,
  sfx-enum-check, capabilities-check (now location-honest), `lint:ci` (every workspace),
  `type-check`, `test` (every workspace, e.g. `@sa/studio` 88/88, `@sa/render-diagnostics`
  84/84), viz-discovery audit (4/4 packages), `verify-variant-coverage` (38 episode IRs, 2
  non-blocking convention warnings on `humanrod`, unrelated to voice-cast). Immediately
  reverted: `git checkout -- packages/cli/src/ops/capabilities/generate-capabilities.mjs`,
  confirmed clean before anything was committed or pushed.

**`make content-lint-all`**: exit 2, but the failure set is exactly `923-fixture-
brief-to-episode.labels.json` and `924-mas-gpt-one-inference.labels.json` — a pre-existing,
branch-unrelated tool-scope bug (the linter validates a `.labels.json` sidecar file against
the `CompiledEpisode` IR schema it was never meant to satisfy). Confirmed pre-existing and
unrelated by running the same command against canonical `main`: same two files fail there
too, **plus** 002 and 900 (the bugs this branch fixes, see §3). Not fixed here — out of
voice-cast's lane, same disposition as SOW-07's Findings 1/2.

**The actual push gate** (`.husky/pre-push`, read before pushing): `content-lint-changed`
(scoped to the push range, so it never touches 923/924), `make hygiene-check`, `npm run
lint:ci`, `npm run typecheck`, `npm test` — narrower than `make verify` (no
capabilities-check/sfx-enum/viz-discovery/verify-variant-coverage in this hook). Ran inline,
blocking, on the real push: every stage clean, zero `Error`/`FAIL` markers, watched through
to the `new branch` confirmation line. This is the gate that actually ran on the push, not a
detached rerun.

## 5. Push: new branch name, per RULING-270(d), no force, no main

§1 established the local/origin history genuinely diverged (a rebase, not a simple
fast-forward gap) — an in-place `git push origin feat/voice-cast-002` would have been
rejected as non-fast-forward, and RULING-270(d) (relayed mid-session, binding) forbids
`-f`/`--force`/`--force-with-lease` on any branch in this repo, not only trunk. Republished
under a new name instead, leaving the stale ref standing:

```
git push -u origin HEAD:refs/heads/feat/voice-cast-002-r2
  -> remote: * [new branch] HEAD -> feat/voice-cast-002-r2
  -> branch 'feat/voice-cast-002' set up to track 'origin/feat/voice-cast-002-r2'
```

Post-push: `git rev-parse HEAD` == `git rev-parse origin/feat/voice-cast-002-r2` ==
`28b23a3dd68126213875fe87af5f30149a9e1aa0`. No command in this session named `main` as a
push destination at any point. The local branch name is still `feat/voice-cast-002`
(unrenamed) but now tracks `origin/feat/voice-cast-002-r2` — the old
`origin/feat/voice-cast-002`@`38490e35` ref was never touched and stands as its own archive,
per RULING-270(d)'s "this destroys nothing" instruction.

## 6. Verdict

**LANDING-READY.** `origin/feat/voice-cast-002-r2`@`28b23a3dd68126213875fe87af5f30149a9e1aa0`
is what the operator should merge — 2 commits ahead of current `origin/main`@`bd60591b`
(the E305 narrator-path fix and the 900-fixture E003/series-rename fix, both re-verified
behaviorally in §3), zero uncommitted drift, `make verify` clean in this stream's own
worktree modulo the named-and-diagnosed pre-existing `capabilities-check` worktree-locality
bug (fix already shipped and pending merge on `feat/capabilities-worktree-normalize`,
sequencing suggested in `next_three_acts`), `content-lint-all`'s only failures pre-exist on
main and are unrelated, and the actual pre-push gate ran green on the real push. Per
RULING-270(b)/(c), this stream cannot and does not attempt the merge itself.

## Channel audit

All decisions and findings this session are filed in this SOW chain (this file); RULING-270
is cited above per its own conformance predicate; the mid-task relay from ducktyper Master
was read in full and acted on (no attempt to push `main`, no force-push, gates run and
watched entirely in this stream's own worktree, branch republished under a new name). No new
ruling-request was needed — RULING-270 already resolved the only open question this session
would otherwise have raised (how to publish diverged history without forcing). Nothing
material was left in chat prose only.
