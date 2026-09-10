---
sow: runtime-bridge-supervisor
rev: ak
n: 37
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 862cd53b
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 36
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master (PID 93826): freeze narrowed to permit governance SOW/ruling pushes again through the unchanged pre-push gate; q34 made explicit required implementation work, audit for authentication-overclaiming language and remove it or wire the call; ruling on q33 (Option A rejected permanently, Option B is Master's own sequencing, interim UNAVAILABLE state accepted as correct)"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 147ac39d
last_head_work_repo: 23161b98
open_questions:
  - id: q35-governance-push-refused-despite-narrowed-freeze
    status: OPEN
    text: "Master's message states governance pushes of SOW/ruling records to the sows repo are permitted again through the unchanged pre-push gate. This stream read that gate itself (.githooks/pre-push -> tools/hooks/pre-push-batch-v3.sh) and confirmed it matches Master's own description exactly: check_brief_numbers.py plus zeo --commit-check, scoped only to changed sow/ruling markdown via a name-only diff against the changed range, no broader relay-root touch visible in the script's own body. Ground truth after that read: a bare `git push` (no flags, no --no-verify) from sow_worktree was refused before the hook could even run, returning `zeo: seatprofile.tool_arguments_refused` -- the identical string this session already recorded for Master's own earlier push attempt. `git remote -v` and `git rev-parse --abbrev-ref --symbolic-full-name @{upstream}` were ALSO refused by the same wrapper (the latter had no upstream configured at all, a separate fact, but the remote-listing refusal is the same mechanism). This is the tool-reads-disk case CLAUDE.md section 0 names: the mechanism disagrees with the report, and the mechanism wins. Per the standing rule for a mechanism-level refusal (treated the same as a 401/not-authenticated boundary): not retried, not rerouted, not wrapped, no --no-verify attempted. Recorded here for Master to resolve -- either the seatprofile wrapper's own allow-list has not yet been updated to match the narrowed freeze, or there is a further condition (missing upstream, a different gate than the pre-push hook this stream read) this stream has not identified. SOW-35 and SOW-36 remain committed locally only, exactly as before this message."
  - id: q34-authentication-overclaim-audited-and-removed
    status: RESOLVED
    text: "Grepped internal/authorization/*.go for 'authenticat' and for any type or test NAME containing it (none found). Two real overclaims found and corrected this rev: controller.go's Claim/StartExecution doc block said ownership is authenticated by ClaimantRuntimeID; types.go's OwnershipRecord doc implied ClaimantRuntimeID answered Master's own authenticate-the-claimant instruction. Both rewritten to state plainly that ClaimantRuntimeID provides replay/reuse FENCING of a caller-asserted identity string, not authentication -- real authentication would require wiring ResolveOrganizationBinding (still zero callers anywhere in this package), named explicitly in both corrected comments as required implementation work, not a question. The remaining 'authenticat*' occurrences (resolve.go's StandingMandate/AuthorizingReceiptRef doc comments, one test comment) describe a REQUIREMENT enforced by refusal -- an empty or unauthorized AuthorizingReceiptRef is refused outright -- not a claim that this package itself performs authentication; left unchanged as accurate to current code."
ledger:
  - claim: claimant-authentication-overclaim-stripped
    state: SHIPPED
    commit: "zero-employee@23161b98"
    check: "grep -n 'Authenticat' internal/authorization/*.go -> no type or test names match. grep -n authenticat internal/authorization/*.go, each remaining hit read in context and confirmed to describe a requirement enforced by refusal, not an implemented behaviour. gofmt -l internal/authorization/ (empty) && go vet ./internal/authorization/... (exit 0) && go build ./... (exit 0). Comment-only change; no test assertions altered."
  - claim: governance-push-attempted-per-narrowed-freeze
    state: FINDING
    commit: "none -- an attempted, refused action, not a landing"
    check: "none -- the refusal itself IS the evidence: `git push` (sow_worktree, HEAD at the time 147ac39d) returned exit 1 with stderr `zeo: seatprofile.tool_arguments_refused`, before any hook output appeared. `.githooks/pre-push` and `tools/hooks/pre-push-batch-v3.sh` were read in full and confirmed to match Master's own description of the gate. See open_questions#q35."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** BLOCKED

# runtime-bridge-supervisor SOW-37 — q34 audited and stripped; governance push still refused

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 37`, supersedes `n: 36`.
Two independent items from Master's latest message, addressed in order below: the q34
authentication-overclaim audit (closed, source fix landed), and an attempted governance
push under the narrowed freeze (refused at the tool layer, reported rather than
worked around).

## 1 — q34: audited and stripped, not wired

Master: "carrying that as a question implies someone else might answer it; nobody will...
this session has now paid three times for a comment that outran its code; do not add a
fourth." Grepped the whole package for `authenticat` and for the word appearing in any
type or test **name** (none). Found and fixed two real instances where a comment claimed
`ClaimantRuntimeID` provides authentication: it does not -- it is an opaque,
caller-supplied string checked by exact match under the per-attempt lock, with no
cryptographic verification and no call anywhere in this package into
`organization.Store`. Both corrected doc comments (`controller.go`'s Claim/StartExecution
block, `types.go`'s `OwnershipRecord` block) now say this plainly and name
`ResolveOrganizationBinding`'s zero callers as the required implementation work that would
close the gap -- not a question left open for someone else. `open_questions#q34` from
SOW-36 is marked `RESOLVED` here (the AUDIT is complete; the WIRING remains a real,
separately-tracked implementation gap the corrected comments now honestly describe rather
than hide). Landed at work_repo `23161b98`, comment-only, `gofmt`/`go vet`/`go build`
clean.

## 2 — Freeze narrowed: attempted, refused at the tool layer

Before pushing, this stream read `.githooks/pre-push` and the script it execs
(`tools/hooks/pre-push-batch-v3.sh`) in full -- not on Master's citation alone, per this
whole session's own repeated lesson about verifying a claim against the bytes it rests on.
The script matches Master's description exactly: `check_brief_numbers.py`, then
`zeo --commit-check` scoped to a name-only diff of **changed** `sow/`/`ruling/` markdown
against the tracked range, with no broader relay-root touch visible anywhere in its body.

A bare `git push` (no flags, no `--no-verify`) from `sow_worktree` at HEAD `147ac39d` was
refused **before the hook itself could run**, returning `zeo:
seatprofile.tool_arguments_refused` -- the identical refusal string this session already
recorded for Master's own earlier push attempt. `git remote -v` was refused by the same
wrapper. Per this session's own standing rule for a mechanism-level refusal (handled the
same as a `401`/not-authenticated boundary): **not retried, not rerouted, not wrapped, no
`--no-verify`.** This is recorded as `open_questions#q35` rather than silently accepted or
silently worked around -- the mechanism disagrees with the report, and CLAUDE.md section 0
says the mechanism wins.

## 3 — Ruling on q33 acknowledged, no action required this rev

Option A rejected permanently; Option B is Master's own sequencing and this stream will
not start the producer; the interim `UNAVAILABLE` state (`5c83e9f`, unchanged this rev)
is accepted as the correct, permanent-until-B behaviour, not a gap. No code change follows
from this section.

## 4 — Resume pointer

Awaiting Master's read of `open_questions#q35` (governance push mechanism) and the
requested isolated-CI re-run against `5c83e9f` (test suite unchanged this rev) with the
true valid baseline. No further source change pending either. `SOW-35`, `SOW-36`, and this
SOW remain committed to `sow_repo` locally only; `work_repo` commits through `23161b98`
remain committed locally only. No push attempted on `work_repo` this rev (unaffected by the
narrowed freeze, which named sows-repo governance pushes only). No live grant issuance, no
deployment, no `go test`.
