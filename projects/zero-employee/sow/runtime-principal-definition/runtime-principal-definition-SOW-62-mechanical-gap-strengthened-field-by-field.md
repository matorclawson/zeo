---
sow: runtime-principal-definition
n: 62
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "Master or Principal rules on the strengthened, field-by-field mechanical-gap proposal in s1 (accept, amend, or reject each field's proposed verification independently) -- recorded in a superseding SOW or ruling this stream can cite by path. The registry-recovery proposal (SOW-60 s2) remains separately HELD on the custody freeze and is not re-requested here. No ruling on this SOW licenses register(), bootstrap_principal_authority(), or promote_principal_authority() to be called, or any code change to be built, by this stream."
restaufwand: "Await ruling. No relay artifact touched, no seat authority mutated, no code built, by this stream, pending disposition."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- filing the escalation; not itself resolving one"
supersedes: runtime-principal-definition-SOW-61-harness-v4-bounded-spy-fix.md
requested_by: "Master zeoruntime-master-g5: the SOW-60 mechanical-gap finding is the most valuable thing produced this round and must be carried forward, not left as a one-paragraph note -- state precisely which fields must be non-null AND what verifies them, because an attestation (confirmed_sole_binding, confirmed_reviewed_handoff) replaced by a different attestation (a bare non-null check) fixes nothing. Keep the proposal proposed, not built. Separately: the registry-recovery proposal (SOW-60 s2) is HELD deliberately -- it is authority mutation under the operator's custody hold, and promoting before the custody audit establishes the blast radius would bless an unknown state as authoritative, the same error one layer up from the one being cleaned; do not enact it, do not register, do not promote, do not guess a recipient. Freeze narrowed on bytes Master read directly: sows repo .githooks/pre-push is check_brief_numbers.py plus zeo --commit-check on changed sow/ruling markdown only, no pre-commit -- governance pushes of the SOW chain are permitted again, never --no-verify. Runtime work repo pre-push still runs pytest and stays frozen with no exception; its pre-commit (ruff format/lint only) keeps work-repo commits permitted. Tripwire: if zeo --commit-check ever touches the relay root, stop and report."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 96e82906c34f13aac1b43d2c2a5963b648a04090
last_head_work_repo: 45907869d55dddf2028cd0f7274a18115079c475
issue_first: true
ledger:
  - claim: registry-recovery-proposal-confirmed-held-not-re-requested
    state: FINDING
    commit: none
    check: "SOW-60 s2's register-then-promote proposal is not re-argued, not re-filed, and not treated as licensed by anything in this revision. Master's reasoning recorded verbatim in requested_by above: promoting before the custody audit establishes the blast radius and the last authenticated baseline would bless an unknown state as authoritative -- the same class of error, one layer up, as the contamination itself. This stream will not register(), bootstrap_principal_authority(), or promote_principal_authority() pending a ruling that explicitly lifts this hold, which this SOW does not request."
    gate: "n/a -- a restatement of an existing hold, not a new claim"
  - claim: field-by-field-verification-mechanism-proposed-not-a-bare-non-null-check
    state: FINDING
    commit: none
    check: "See s1 body. For four of five proposed-required fields (worktree, base_sha, branch, repository) a concrete, already-available mechanism is named that checks the VALUE against live ground truth at grant time (Path.is_dir()/a real git checkout; git rev-parse HEAD equality; git rev-parse --abbrev-ref HEAD equality; a git remote URL cross-check) -- not merely that the field is populated. The fifth (runtime_address) is explicitly named as NOT mechanically verifiable by this function in isolation, and is proposed as presence-only, honestly labeled weaker than the other four rather than silently upgraded to the same verified status. This directly answers 'an attestation replaced by a different attestation fixes nothing': a non-null string is itself an attestation-shaped check unless paired with a comparison against something the function did not receive from the same caller who supplied the value being checked."
    gate: "n/a -- proposal only; no function written, no code executed"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-62 — the mechanical gap, strengthened field by field (supersedes SOW-61)

## 0. What carries forward unchanged, what does not

The registry-recovery proposal (SOW-60 s2, register-then-promote
superseding `p-second`) is **not** re-argued or re-requested here -- it
stays exactly where Master placed it: correct in shape, held on the
operator's custody freeze until the custody audit establishes the blast
radius and a last-authenticated baseline. This SOW strengthens only the
OTHER half of SOW-60 -- the mechanical-gap finding -- per explicit
instruction to carry it forward precisely rather than leave it as a
one-line note.

## 1. Which fields, and what verifies each one -- not a uniform non-null check

A bare `require(field is not None)` is itself only another
attestation-shaped check: a caller who fabricates a non-empty string
satisfies it exactly as easily as a caller who supplies a true one.
Verification means comparing the SUPPLIED value against something the
function derives independently, at the moment of the grant -- not merely
confirming the value's slot is filled.

| Field | Proposed requirement | What verifies it | Verification strength |
|---|---|---|---|
| `worktree` | non-null, non-empty | `Path(worktree).is_dir()` **and** it resolves as a real git working tree (`Path(worktree, ".git").exists()`, following a `.git` file for a linked worktree per git's own convention) | Mechanically verified: the path is a real, existing, on-disk git checkout, not merely a string. |
| `base_sha` | non-null, non-empty | `git -C <worktree> rev-parse HEAD` (read at grant time) equals the supplied `base_sha` exactly | Mechanically verified: proves the worktree is CURRENTLY checked out at the claimed commit, right now -- not a remembered or stale value from registration time. |
| `branch` | non-null, non-empty | `git -C <worktree> rev-parse --abbrev-ref HEAD` equals the supplied `branch` exactly | Mechanically verified, same live-read discipline as `base_sha`. |
| `repository` | non-null, non-empty | Cross-checked against the SAME worktree's own `git -C <worktree> remote get-url origin` (or equivalent), requiring the supplied `repository` identifier to appear in that live-read URL | Mechanically verified, though weaker than `base_sha`/`branch`: it confirms the worktree belongs to a repo matching the claim, not that `repository` is spelled in any single canonical form -- a substring/normalized-match rule needs a ruling, not a guess. |
| `runtime_address` | non-null, non-empty | **None proposed.** No mechanism in this function's own reach (no corpus/filesystem read available to it) can confirm a runtime address is the ADDRESS OF the instance requesting authority, as opposed to any other string of the right shape. | **Explicitly presence-only.** Named here as the honest boundary of what this function can verify alone, not silently promoted to the same status as the other four. A stronger check (e.g. a live liveness probe against the address, owned by whichever seat/runtime layer can reach it) is a distinct, larger proposal this SOW does not make. |

**The four mechanically-verified fields all resolve to ONE live git
read** (`git -C <worktree> ...`, run once, at the moment authority would
be granted) -- `worktree`'s own existence gates the other three, since
`base_sha`/`branch`/`repository` are all read FROM that same worktree,
never accepted as three independently-asserted strings that merely
happen to agree with each other. This is the same shape as
`promote_principal_authority`'s own existing discipline of deriving the
address block from the instance's own registered row rather than
caller-supplied values -- extended one step further, to derive the
row's OWN git-shaped fields from the live filesystem rather than
whatever `register()` was told.

## 2. Where this would be enforced, restated precisely

At the point either `bootstrap_principal_authority()` or
`promote_principal_authority()` would grant `write_authority != "none"`
-- a single `require()`-shaped gate, run unconditionally, refusing the
grant (never merely warning) if any of the four mechanically-verified
fields fails its live comparison, or if any of the five required fields
(including `runtime_address`) is null or empty. This would not have
caught `p-second`'s own contamination -- that was a request that never
should have reached this code at all, a `relay_root()`/test-isolation
defect, not a validation-shape defect -- but it converts "the bindings
would be populated" from an expectation carried by
`confirmed_sole_binding`/`confirmed_reviewed_handoff`'s human attestation
into a structural precondition that four of five fields cannot be faked
past without also faking the actual git state on disk.

## 3. Freeze narrowed, acted on

Per Master's own direct byte-read of `.githooks/pre-push` in the sows
repo (`check_brief_numbers.py` + `zeo --commit-check` on changed
sow/ruling markdown only, no pre-commit): governance pushes of this
stream's SOW chain are permitted again. This stream will push the
accumulated local commits (SOW-55 through this revision) next, watching
for the named tripwire -- if `zeo --commit-check` output shows any touch
of the relay root, this stream stops and reports immediately, does not
retry, and does not use `--no-verify`. The runtime work repo's own
pre-push (`pytest`) stays frozen with no exception; work-repo commits
(ruff format/lint pre-commit only) remain permitted and unaffected.

No relay artifact touched, no seat registered or promoted, no code
built, no simulator redesign. Live operational hold, including authority
custody, unchanged.
