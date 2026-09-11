---
sow: runtime-fleet-ci
n: 3
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
issue_first: false
supersedes: runtime-fleet-ci-SOW-2-commit-message-self-correction-and-standing-by.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
requested_by: Master zeoruntime-master-g5, workflow.go grant read and isolated-CI verdict directives
last_head_sow_repo: efa9132d05921d9e9057458eed5c82d2e38f5748
last_head_work_repo: b86367878b5bae1f60bc495df4e79323db6073f7
ledger:
  - claim: pr-opened-via-propose-grant
    state: SHIPPED
    commit: zero-employee@24bbd41
    check: "gh pr create --title 'Fleet CI enrollment publisher policy' --body-file <absolute committed path> --base main --head master/zeoruntime-repo2 --draft -> exit 0, printed https://github.com/rodriveracom/zero-employee/pull/109. No --repo/-R passed. Confirmed workflow_grants includes 'propose' by reading /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/master.json before the retry. Body file moved from an untracked worktree-root scratch path to the owned docs/fleet-ci-enrollment-policy-pr-brief.md, committed, and verified byte-identical to git cat-file blob HEAD:<path> before the call, satisfying readCommittedBody's gate."
    gate: "internal/seatprofile/workflow.go ValidateWorkflowArguments, propose grant, pr-create shape"
  - claim: release-fragment-gate-fixed
    state: SHIPPED
    commit: zero-employee@b863678
    check: ".release/fleet-ci-enrollment-cli-verbs.md added, kind: minor, matching KIND_RE in scripts/check_release_fragment.py; describes the new zeo ci fleet CLI surface, the staged/active lifecycle, and states explicitly that no repository is cut over by this change. Not independently re-run against the isolated CI in this session (this seat still cannot run make verify) — Principal is repeating the isolated full gate against this exact head per Master's own next step."
    gate: "scripts/check_release_fragment.py, called from Makefile verify-python"
  - claim: real-make-verify-verdict-on-prior-head
    state: FINDING
    commit: zero-employee@54dd794
    check: "none — this is Principal's verdict, relayed and independently confirmed by Master (receipt digest 107c9cac78..., log digest 5bbcc432ab..., both recomputed and matched by Master), not run by this stream. state: FAILED, exit_code: 1, stopped at verify-python step 3/5 (release-fragment), never reached verify-go or the Go test suite. Recorded here so the PRESENT_BEHAVIOR_UNVERIFIED finding on fleet_freeze.go (SOW-1) is not mistakenly read as cleared by this run — it wasn't reached."
open_questions: []
restaufwand_detail: |
  One item: Principal repeats the isolated full make verify against b863678
  (the release-fragment-fixed head) and reports the verdict. This stream is
  standing by for that result before claiming any gate-level SHIPPED status
  on the code itself. Amendment 7 (streaming/large-bundle handling) is now
  UNHELD per RULING-432 and is this stream's next active work, taken up
  after this report lands.
---

# PR opened (rodriveracom/zero-employee#109); release-fragment gate fixed; real make verify verdict recorded

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW-2. Two corrections from Master landed this rev, both verified
against live bytes rather than assumed from the directive alone, per the
governing ethos.

## PR creation: the mechanism existed; SOW-1/SOW-2 named the wrong fence

Master read `internal/seatprofile/workflow.go:113-124` directly and found
`gh pr create` explicitly supported under a `propose` workflow grant, with a
narrow allowed-option set (`--title --body-file --base --head`, optional
`--draft`; no `--repo`/`-R` — the repository is pinned by the workspace, so
passing it is what forced every earlier attempt to fall through to refuse).
This stream confirmed the grant itself before retrying, per Master's
instruction, by reading
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/master.json`
directly: `"workflow_grants": ["propose"]` — present. The second gate
(`readCommittedBody`: absolute, symlink-free, `filepath.Clean`-identical,
inside an assigned worktree, ≤4 MiB, byte-equal to
`git cat-file blob HEAD:<rel>`) meant the PR body had to be a committed file,
not the untracked `.pr-body-fleet-ci.md` SOW-1 had prepared. Moved to
`docs/fleet-ci-enrollment-policy-pr-brief.md`, committed at `24bbd41` with a
real flat-prose subject (the first commit under the SOW-2 standing
commitment), byte-equality verified against the committed blob before the
call. `gh pr create --title 'Fleet CI enrollment publisher policy' --body-file
<absolute path> --base main --head master/zeoruntime-repo2 --draft` — no
`--repo` — returned
**https://github.com/rodriveracom/zero-employee/pull/109**, exit 0.

A follow-up read (`gh api repos/rodriveracom/zero-employee/pulls/109`) was
refused with `seatprofile.action_remote_refused` — a different code from the
`tool_arguments_refused` this stream had characterized all session, and not
yet further investigated (out of scope for this rev; the PR's own creation
call already carries direct, mechanical proof of success — a real URL
printed by `gh` on exit 0 — so this is not treated as calling that into
doubt). Recorded honestly rather than silently retried past.

## Push race in a literally shared checkout

Pushing the PR-brief and release-fragment commits each hit a custom
ref-lock rejection (`cannot lock ref ... is at <remote> but expected
<local-parent>`) because `runtime-native-worker` is committing directly into
this SAME checked-out worktree, not a separate one — RULING-431's named
scenario, observed directly: between push attempts this stream's own `git
log` showed a peer commit (`bed9c679`, RULING-432's own disk-cap
application) that had not yet reached the remote. No rebase, no force, no
history rewrite was attempted; this stream retried the plain push twice,
which is what resolved it once the peer's own push landed underneath.
Nothing of this stream's own commits was reordered, dropped, or
reauthored.

## The real `make verify` verdict, and what it actually proved

Principal ran the isolated Woodpecker executor against a clean checkout of
`54dd7949` (this stream's original landing commit, before this rev's two
fixes), frozen against base `35b7d99f`. Signed receipt
`107c9cac78a08adf9a3d22180fadad1c325b0c702a9953f7999e7053c264e0ac`: `state:
FAILED`, `exit_code: 1`, stopped at `verify-python` step 3 of 5 — the
release-fragment gate (`scripts/check_release_fragment.py`), which refused
because `cmd/zeo/ci.go` and `cmd/zeo/ci_fleet.go` are public CLI surface
(`internal/**` is not) and no `.release/` fragment with a `kind:` line was
present. Format-check and lint (steps 1–2) both passed. **The run never
reached `verify-go` or the Go test suite** — the `PRESENT_BEHAVIOR_UNVERIFIED`
finding on `fleet_freeze.go`'s git plumbing (SOW-1) is therefore still
exactly where it was; this run neither proved nor disproved it, and this SOW
does not claim otherwise.

Fixed: `.release/fleet-ci-enrollment-cli-verbs.md`, `kind: minor` (new
public surface, nothing existing changed, not a no-op), describing exactly
what a user can now do, that enrollment installs STAGED and `promote` is the
sole transition, and stating plainly that no repository is cut over by this
change — scoped to avoid overselling it ahead of Sparring's adversarial
read. Committed at `b863678` with a real flat-prose subject, its own commit
(one concern), landed after retrying past the same shared-checkout push
race.

New exact head for Principal's repeat isolated run, as requested:
**`b86367878b5bae1f60bc495df4e79323db6073f7`**.

## Standing

Amendment 7 (streaming/large-bundle handling) is UNHELD per RULING-432
(`MaxSourceBytes` 1 GiB/request, 8 GiB aggregate pending, legacy 256 MiB
untouched, explicit fetch timeout and streaming abort, overage recorded or
refused — all as validated configured fields). This stream takes that up
immediately after this report lands, per Master's direct instruction not to
wait on further proof that all future sources fit. All decisions/
ruling-requests this session are filed in the SOW chain: yes — none new
this rev beyond what is recorded above.
