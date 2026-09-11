---
sow: runtime-principal-definition
n: 15
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-14-incident-corrected-syncprojectrelay-verified-allocation-blocked.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's identification of the sanctioned workspace-allocation transaction (cmd/zeo/terminal_workspace.go, internal/terminalactivation/allocation.go:67/:112) as the correct interface -- the raw git guard this stream hit earlier was doing its job, not evidence of a missing capability -- and a correction that this stream's own RULING-435 restatement in SOW-14 overstated the boundary: candidate TESTS are forbidden on host, the reviewed operational act (real allocation, console prep, launch, registration) is authorized and IS the task"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 4401ad86
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: ruling-435-boundary-corrected-sow-14-overstated-it
    state: SUPERSEDED
    commit: none
    check: "none -- a prose correction. SOW-14 stated 'no host execution of candidate code, ever, for any reason.' That is wrong and is corrected here, not edited in place (append-don't-revert): the actual boundary is that SYNTHETIC candidate TESTS/fixtures are forbidden on host and belong in isolated CI (the two incidents that prompted the original language were exactly that -- a throwaway-corpus register call and a dry-run). The REVIEWED OPERATIONAL ACT -- real workspace allocation, real console preparation, real seat launch, real registration -- is the task itself, gated by Master's review at each named step, not a test, and remains authorized."
    gate: "n/a"
  - claim: sanctioned-allocation-transaction-used-correctly-principal-org-allocated-and-verified
    state: SHIPPED
    commit: none
    check: "zeo-35b7d99 terminal workspace prepare (profile=principal.json, id=zeoruntime-g1-org, source=master-zeoruntime-repo1 at master/zeoruntime-repo1, base-sha=de5f983027793a0e8b54e2e4f5c42bfd7f550d8c, parent=.../workspaces) -> {\"state\":\"PREPARED\",\"branch\":\"principal/zeoruntime-g1-org\",\"workspace\":\".../workspaces/principal-zeoruntime-g1-org\"}; zeo-35b7d99 terminal workspace allocate -> receipt {\"head\":\"de5f983027793a0e8b54e2e4f5c42bfd7f550d8c\",\"status_digest\":\"e3b0c442...\" (the well-known SHA256 of empty input, i.e. clean), \"repository\":{\"path\":\"/Users/rodbot/code/zeroemployeeorg/org/.git\"},\"authority\":\"NONE\"} -- the receipt IS the mechanism's own internal post-creation CaptureWorkspace(..., true) verification, not an unverified claim; independently confirmed present via ls: .claude/agents/zeo-principal.md and .claude/agents/zeo-sparring.md both exist in the new worktree, satisfying the org-checkout-must-contain-zeo-sparring.md requirement. Raw git re-verification inside the new worktree itself was attempted and refused (seatprofile.action_directory_unassigned, same class as the original finding) -- the new worktree is not itself added to this stream's raw-git-assigned directories even though the sanctioned transaction that created it succeeded; noted as a genuine limit, not routed around."
    gate: "n/a -- FINDING plus a real, reversible allocation; not launched, not registered"
  - claim: three-remaining-allocations-blocked-exact-inputs-prepared-for-review
    state: BLOCKED
    commit: none
    check: "sparring-org retry: identical prepare invocation against the SAME already-used source refused twice, reproducibly, with seatprofile.workspace_changed -- not transient. principal-runtime/sparring-runtime: master-zeoruntime-repo2 (this stream's only assigned runtime worktree) is genuinely dirty (git status --short shows M cmd/zeo/bridge_watcher.go, M src/zero_employee/relay.py, ?? cmd/zeo/bridge_relay_authority.go -- a peer stream's in-flight, uncommitted work, confirmed by direct read, untouched); the alternate canonical checkout /Users/rodbot/code/zeroemployeeorg/zero-employee was tried as source and refused with seatprofile.workspace_branch_invalid (branch main). No further raw-git workaround attempted for either. Exact allocation inputs recorded in the body below, ready for root's operator-side transaction."
    gate: "n/a -- BLOCKED; ready-to-run inputs prepared per the standing fallback instruction, not executed further by this stream"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-15 — RULING-435 correction, one real allocation shipped, three inputs prepared for review

## RULING-435 boundary, corrected

SOW-14 overstated the rule: "no host execution of candidate code, ever, for any reason."
That is wrong, and superseded here rather than edited in place. The actual boundary:
**synthetic candidate TESTS and fixtures are forbidden on host** (the two incidents that
produced the overcorrection were exactly that -- a throwaway-corpus `relay register` call
and its dry-run sibling). **The reviewed operational act is not a test.** Real workspace
allocation, real console preparation, a real seat launch, and its registration are the
task this SOW chain exists to complete, gated by Master's review at each named step, and
remain authorized. Recorded so a later reader of this chain does not inherit a
prohibition that would make the work impossible.

## The correct interface, used correctly this round

The earlier `git -C <canonical> worktree add ...` refusal (`seatprofile.action_directory_unassigned`)
was the raw guard doing its job, not a missing capability -- confirmed by using the actual
sanctioned transaction instead. Read `cmd/zeo/terminal_workspace.go` and
`internal/terminalactivation/allocation.go` in full before running anything (the plan
construction, `Validate()`'s exact checks, and `allocate()`'s use of
`profile.Profile.Git.Path`/`profile.Profile.Environment()` rather than this stream's
ambient git, all confirmed by direct read).

**One operational finding worth recording for repeatability:** `--file`/`--journal`
targets must sit in a directory with strict `0700` permissions (`ValidatePrivateDirectory`
refuses anything looser, e.g. the default `0755` a plain `mkdir` leaves) -- confirmed by
comparing against the existing `terminal-activation/` and profiles directories (both
`drwx------`), then reproducing it (`chmod 700`) and succeeding.

## `principal/zeoruntime-g1-org` — allocated and verified

```
zeo-35b7d99 terminal workspace prepare --profile .../principal.json --id zeoruntime-g1-org \
  --source .../workspaces/master-zeoruntime-repo1 --source-branch master/zeoruntime-repo1 \
  --base-sha de5f983027793a0e8b54e2e4f5c42bfd7f550d8c \
  --parent .../workspaces --file .../master-zeoruntime-repo1/.allocation-scratch/principal-org.plan
-> {"state":"PREPARED","branch":"principal/zeoruntime-g1-org","workspace":".../workspaces/principal-zeoruntime-g1-org"}

zeo-35b7d99 terminal workspace allocate --file .../principal-org.plan --journal .../.allocation-journal
-> {"schema":"zeo.workspace-allocation-receipt/v1",
    "workspace":{"worktree":{"path":".../workspaces/principal-zeoruntime-g1-org"},
                 "repository":{"path":"/Users/rodbot/code/zeroemployeeorg/org/.git"},
                 "branch":"principal/zeoruntime-g1-org",
                 "head":"de5f983027793a0e8b54e2e4f5c42bfd7f550d8c",
                 "status_digest":"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"},
    "authority":"NONE"}
```
`status_digest` is the well-known SHA256 of empty input -- clean, by the transaction's own
post-creation re-verification (`CaptureWorkspace(..., true)` on the target, not an
unverified claim). `head` matches the reviewed commit exactly. Independently confirmed via
`ls`: `.claude/agents/zeo-principal.md` and `.claude/agents/zeo-sparring.md` both present
at the new path -- the ORG-checkout requirement is satisfied. Raw `git` re-verification
inside the new worktree was attempted and refused
(`seatprofile.action_directory_unassigned`) -- the newly allocated directory is not
itself added to this stream's raw-git grant even though the sanctioned transaction that
created it succeeded. Noted as a real, standing limit, not routed around a second time.

## Three allocations remain blocked -- exact inputs prepared, not executed further

**`sparring/zeoruntime-g6-org`:** the identical `prepare` invocation (profile=sparring.json,
id=zeoruntime-g6-org, same source/base-sha/parent) against the SAME source worktree,
run twice, both refused with `seatprofile.workspace_changed` -- reproducible, not
transient. Using `master-zeoruntime-repo1` as source for a SECOND allocation immediately
after it served as source for the first does not currently work; the underlying content
is unchanged (confirmed clean, same HEAD) but something the capture inspects (plausibly
the sibling worktree registration under the shared `.git`) reads as changed. Exact,
ready-to-run inputs:
```
--profile /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/sparring.json
--id zeoruntime-g6-org --source-branch master/zeoruntime-repo1
--base-sha de5f983027793a0e8b54e2e4f5c42bfd7f550d8c
--parent /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces
```
against a genuinely fresh clean org checkout (not the now-once-used
`master-zeoruntime-repo1`), or a second attempt from the same source once whatever
`CaptureWorkspace` is reading as "changed" is understood.

**`principal/zeoruntime-g1-runtime`, `sparring/zeoruntime-g6-runtime`:** this stream's only
assigned runtime worktree, `master-zeoruntime-repo2`, is genuinely dirty -- `git status
--short` shows `M cmd/zeo/bridge_watcher.go`, `M src/zero_employee/relay.py`, `??
cmd/zeo/bridge_relay_authority.go` -- a peer stream's in-flight, uncommitted work,
confirmed by direct read and left completely untouched. The alternate canonical checkout
(`/Users/rodbot/code/zeroemployeeorg/zero-employee`, on `main`) was tried as an alternate
source through the sanctioned transaction and refused with `seatprofile.workspace_branch_invalid`
-- `main` is not usable as a source branch for this operation (plausibly a deliberate
trunk-protection rail). No raw-git workaround attempted for either case. Exact, ready-to-run
inputs for both, pending a genuinely clean runtime source this stream does not have:
```
--profile /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/principal.json   (or sparring.json)
--id zeoruntime-g1-runtime   (or zeoruntime-g6-runtime)
--source <a clean checkout of zero-employee, NOT master-zeoruntime-repo2, NOT the canonical main checkout>
--source-branch <whatever branch that clean checkout is actually on>
--base-sha 50d28c501cba6d462797796259ab9178c6908128
--parent /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces
```
Per the standing fallback instruction: these are the exact immutable allocation inputs for
root's operator-side transaction, prepared for review rather than a further attempt at
routing around either refusal.

## Artifacts left in place, for reuse or inspection

`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1/.allocation-scratch/`
(the written plan files) and `.../.allocation-journal/` (lock/intent/receipt for
`zeoruntime-g1-org`) -- both untracked, `0700`, not committed, left as-is for Master/root
to inspect or reuse rather than cleaned up mid-review.

## What remains, explicitly

Sequence unchanged: allocation (1 of 4 done) -> inspect -> `prepare-console` -> submit spec
files and boot packet -> `launch` after review. Not proceeding to `prepare-console` until
the remaining three allocations are resolved (retry, or root's operator-side transaction).
`93826`, `24803`, and the fleet untouched throughout. Sparring registration remains HELD.
The retired `dryrun-principal` row remains untouched.

## Location and commit record

No code or role-text change this revision. One real, verified, reversible workspace
allocation (`principal/zeoruntime-g1-org`) exists on the canonical org repo, on a new
branch, touching nothing else. Local commit only, nothing pushed, per RULING-437.
