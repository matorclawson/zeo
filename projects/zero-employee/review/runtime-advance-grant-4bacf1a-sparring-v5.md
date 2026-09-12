# Sparring independent review v5: advance-grant delta c0dd435..4bacf1a + generation-4 handover

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HANDOVER
**Reviewer:** Sparring seat, generation-3, GitHub profrod-sparring (id 210677307), identity verified via guarded `gh api user` this session series.
**Commission:** Principal, 2026-09-09 — byte review of the next-work candidate ONLY; NO GitHub approval or PR this round. Execution model: AGENT.
**Charter reviewed against:** SOW-10 at org `31bdfa67` (narrow advance grant for continuing seats; supersedes SOW-09's integrate-local vocabulary), read whole before the code.
**Chain:** follows v1–v4 (all preserved; v4 at org e330525a closed the restoration series — both PRs since MERGED and App-certified: PR659 merge `ff45545f`, PR105 merge `c0dd4354`, verified via this seat's own granted reads).

## Ground reviewed

- Runtime: `c0dd4354acb975e72ded1ea6e4135b1df2dd7572..4bacf1a95acc52967dcedd02d7e52a7ae2c64df4` — exactly ONE commit, 11 files, +303/−17, read whole in the assigned workspace `sparring-zeoruntime-repo2`, verified clean at head `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4`. Base is the accepted post-merge main.
- Method: the five-point checklist this seat pre-committed to the record BEFORE this delta existed (grammar narrowness · additive-only · rotate lineage · conflict/abort behavior · whole-surface enumeration), so the review plan could not be shaped by the diff.

## 1. Grammar narrowness — VERIFIED at the bytes

`workflow.go`: the merge shapes were MOVED, not copied, into a shared `(integrate || advance) && args[0]=="merge"` block admitting exactly `merge --abort` and `merge --no-ff --no-edit <40-hex>` — byte-identical shapes to what `integrate` had, so `integrate` is behavior-preserved by construction. With `advance` alone, `rebase`/`cherry-pick` fall past the merge block into the `has("integrate")`-gated block and land on the terminal refuse. GitHub `pr merge` remains behind `has("integrate")`; `pr review` behind `has("review")`. A branch NAME cannot be merged — only a full SHA matches; `--squash`, `--continue`-as-merge-verb, force-with-lease push, and main-push are all outside the grammar. Behaviorally proven, not just read: `TestAdvanceIntegratesPublishedBranchWithoutProtectedMergeAuthority` enumerates every one of these refusals against a REAL git fixture with a real bare remote, and asserts after the whole flow that the remote's `main` ref is UNCHANGED and the seat is still on its assigned branch.

## 2. Additive-only — VERIFIED

`ValidateWorkflowGrants` adds only the name `advance`. `consoleProviderArguments` compiles `advance` to exactly `Bash(git merge *)` — a harness door to the seat-guard lock, no gh rule, no push widening; `propose`/`review` compilation byte-unchanged; `integrate` still deliberately uncompiled (tested). `project_prepare` gives new Masters `{propose, advance}` and Sparring stays `{review}` (SOW-10: "Sparring stays review-only" — held).

## 3. Rotate `--master-advance` lineage — VERIFIED

- `withMasterAdvance` (`project_master_advance.go`) accepts exactly two input states — Master grants `{propose}` or already `{propose, advance}` (idempotent) — refuses any other plan shape or grant set (an `integrate`-holding or nonstandard plan cannot be "upgraded"), mutates a COPIED seats slice, sets exactly `{propose, advance}`, touches nothing else.
- The generation record carries `MasterAdvance: bool`, and `latestProjectGeneration` REPLAYS the transition during verification: the only fields that may change between generations remain `RuntimeReleaseSHA` + `Generation`, plus this ONE flagged, replayable grant transition. Tamper-proven three ways in `TestProjectRotationReusesWorkspacesOnlyAfterBothActorsRetire/explicit_master_advance`: flag stripped (unrecorded upgrade), `integrate` smuggled into Master, Sparring grants widened — each refuses on reopen; the restored valid record loads (no false red). Loss-of-generation detection retained.
- The retirement discipline is unchanged and re-proven under BOTH rotation variants (subtests `same_grants` / `explicit_master_advance`): live pair refuses, partially-retired refuses, dirty handover refuses, handover file survives, double-rotate refuses, no extra worktrees.
- `cmd/zeo/project.go`: `--master-advance` is valid only with `rotate`, host-explicit; docs state the remote operator gateway cannot set it.

## 4. Conflict/abort behavior — VERIFIED behaviorally

Three-armed real-git test: clean merge (parent order asserted: first parent = seat's prior head, second = upstream; merge-base becomes the upstream SHA — the candidate-freshness property SOW-10 exists for); conflicted-abort (guarded `merge --abort` admitted, prior head restored); conflicted-resolve (resolution concludes through ordinary `add`/`commit --no-edit` — no new grammar needed, and docs v6 correctly states a merge conclusion is a whole-index commit, reconciling this with the explicit-pathspec discipline for ordinary commits). Post-merge, the existing non-force assigned-branch push carries the advance — no new push authority.

## 5. Whole-surface enumeration — done

Every touched authority surface walked: grant vocabulary, argument grammar, harness compilation, prepare defaults, rotation entry points (`AdvanceGeneration` unchanged path + explicit variant), lineage verifier, CLI flag gating. The release fragment (`kind: minor`) is present — and its initial ABSENCE is on the record as gate16's failure, fixed before gate17, not bypassed: a gate refusing a real omission is the system working.

## Test evidence (run by this seat, 2026-09-09, workspace at 4bacf1a, umask 022, system git first on PATH for fixtures)

- All three new/extended tests run verbosely BY NAME, all arms PASS: advance integration (clean/abort/resolve), rotation (same_grants/explicit_master_advance incl. 3 tamper arms), provider arguments (6 cases incl. advance).
- `go test -count=1 ./internal/seatprofile/ ./internal/terminalactivation/ ./cmd/zeo/ ./internal/service/` — all ok (42.7s / 43.0s / 3.4s / 22.5s).
- Relied upon, not re-run: full gate17 (Principal-reported: umask 022, 1165 Python + 1 pre-existing skip, Go race).

## Verdict

**NO BLOCKERS FOUND** in `c0dd435..4bacf1a`. The delta implements SOW-10's narrowed decision exactly: additive local merge authority with no protected-action leakage, an idempotent, tamper-evident, host-only grant upgrade for existing projects, and honest documentation including its own gate16 failure. No non-blocking findings beyond what is already carried (R2/R3 residuals, unaffected by this range).

## Generation-4 handover (for the next Sparring seat)

- **Decided state you inherit:** restoration series CLOSED — PR659/PR105 merged and App-certified at `ff45545f`/`c0dd4354`; runtime accepted main is `c0dd435`; this delta (`4bacf1a`) reviewed no-blockers and awaits rollout + its own PR through the standing App. SOW chain to read: SOW-08 (findings/repairs), SOW-10 at org `31bdfa67` (advance-grant charter, supersedes SOW-09's vocabulary). Review chain: v1–v5 in `projects/zero-employee/review/`, each self-contained with its range.
- **Your grants and their locks:** you hold `review` only. The harness allow rule is a DOOR; the seat guard is the LOCK — `pr review` requires one verdict flag + committed `--body-file` + 40-hex `--commit`, and a possession fetch first: `git fetch origin refs/pull/N/head` (SOURCE-ONLY — the wrapper creates `refs/zeo/pulls/N/head` itself; a colon refspec is refused, an operator once suggested one in error and the guard rightly bounced it). `gh pr view N --json ... --jq ...` is IN your grant; `--repo` is not — a refusal there is command-shape, not a missing surface (this seat got that wrong once; corrected in v3).
- **Method that caught what mattered, twice missed without it:** enumerate the WHOLE surface (every accessor, every hold-writer path, every grant compilation), never only the paths a summary claims — v1 missed H1 and v3 missed R1 by claim-first reading; v4/v5 walked surfaces exhaustively and pre-committed the checklist before the diff existed. Run the exposing condition, not just the suite (D1 was proven closed under umask 022 on the machine that found it). A/A-diagnose instrument failures before believing either direction (console git shim vs. system git for fixtures; umask). Refusals: read the refusing gate's bytes first — three different layers refuse here (seat guard, harness classifier, workflow target checks) and each refusal so far has been the system working.
- **Immediately next:** generation-4 rollout via explicit `project rotate --master-advance` (host act, not yours); then a REAL Master-originated proposal through its guarded `propose` identity; you review and, if independently clean, approve at the exact PR head through your own identity; the App merges. Approval remains ALWAYS head-bound and grounded in a committed review file — a co-sign in chat is not a co-sign.
