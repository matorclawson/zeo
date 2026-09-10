---
sow: runtime-master-delivery
project: zero-employee
n: 6
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 5
status: HELD
lifecycle: ESCALATION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: fc8ace0e
last_head_work_repo: b9dc5788bef2ddb61cd556bc52795ee62a1f5750
issue_first: true
requested_by: "Principal INCIDENT msg_bac03cad-9b83-4f45-bd74-2ae47fe42d26 (corr_runtime-recovery-20260910), which read the exact bridge worker log, classified two provider API denials as neither rate limit nor local guard, and directed this seat to stop retrying the denied scope and preserve the exact request and rejection for authorized provider review"
restaufwand: 4
done_when: "The bridge scope's two provider denials are preserved verbatim with their request ids and triggering asks, the hold is recorded so no later seat resumes or re-routes that scope, and every surviving artifact is located by commit so nothing is re-derived."
ledger:
  - claim: bridge-scope-held-on-two-provider-denials
    state: HELD
    commit: self
    gate: "Principal direct read of the exact bridge worker log; classification from the actual refused command, not from the effect"
    check: "09:45:26.379Z API Error 'Sonnet 5 cannot help with this. Start a new session to continue', request req_011CeuYWxWy8PVAq3DUe18Ht, following a documentation/target update request. 09:46:50.536Z SAME denial, request req_011CeuYb7NPej4A6qx8dBcNm, following a subprocess-proof request. No explanatory category supplied. Principal confirms NOT a rate limit and NOT a local seatprofile guard - a fourth distinct refusal source."
  - claim: no-retry-no-fresh-session-no-reroute
    state: HELD
    commit: self
    gate: "standing prohibition on retry, altered provider mode, rerouting, and alternative execution to accomplish a rejected effect"
    check: "Master resumed the agent twice and both resumes terminated; a third was NOT attempted. No fresh session, model or seat was started for that scope, and the work was NOT relayed to root. Master escalated the disposition rather than deciding it, on the ground that the refused action could not be identified from the error and classifying a refusal from anything but the actual refused command is the error corrected five times this session."
  - claim: all-bridge-work-survives-nothing-uncommitted
    state: FINDING
    commit: b9dc5788bef2ddb61cd556bc52795ee62a1f5750
    gate: "live git read of both worktrees, content-addressed"
    check: "work_repo b9dc578 clean: ProviderPaneRelationship recognising both measured target shapes, both-shape regression, PIDs-correct-for-the-other-shape refusal, birth-bound same-process check, CanaryPayload. sow_repo 4c3d4b65. NO uncommitted or staged work in either worktree."
  - claim: bridge-remains-hollow-and-that-is-the-open-work
    state: FINDING
    commit: b9dc5788bef2ddb61cd556bc52795ee62a1f5750
    gate: "CLAUDE.md sec6 Level-4 data-flow trace"
    check: "CanaryPayload has NO CLI caller. There is no durable dispatch, no ack, and no background watcher. A production constructor alone is not wiring. Still owed: that implementation plus actual subprocess crash and recovery tests. Same hollowness as RealSendKeys being uninvoked, one layer out."
  - claim: ruling-439-proved-itself-end-to-end
    state: SHIPPED
    commit: 7260a879
    gate: "RULING-439 sec1 - pinned, digest-verified, version-asserted"
    check: "Three-deb build exit 0, no network, no apt, existing Colima unchanged. Image SHA256 93d0d69b1ca8d0aaca00014f76c4b721b503b50e17ca674bfaa5ce27fadcdd64 on base 08bc43b48f881f67e27f156d0942506fe4bbd3d876779b5e3365f646ac3b803f. All three SHA256 checks and package versions asserted. Independent read-only no-network container prints tmux 3.3a - the tool answering for itself from inside the image, which is the check the ruling exists for."
  - claim: fleet-push-blocked-by-this-seats-own-sequencing-error
    state: BLOCKED
    commit: fc8ace0e
    gate: "tools/hooks/pre-push-batch-v3.sh runs zeo --commit-check across the whole changed sow/ruling range"
    check: "RULING-439 fails resolved-by-missing-citation because it names runtime-seat-replacement SOW-11 as asker before that chain could cite it back. sow-lint grades this a WARN; zeo --commit-check grades it a FAIL. A clean self-lint therefore does NOT predict a successful push. Fix is one resolved_by field in the replacement chain's next rev, routed."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# SOW-06 — The bridge scope is held on two provider denials

## 1 — Why this is a filing and not a message

A provider denial that exists only in chat is not preserved. Principal directed
that the **exact request and rejection be kept for authorized provider review**,
and a later seat must be able to learn — without this conversation — that the
bridge scope is HELD, why, and that resuming it is not theirs to decide.

## 2 — The denials, verbatim

Both terminations carried the identical text and **no explanatory category**:

> `API Error: Sonnet 5 can't help with this. Start a new session to continue.`

- **09:45:26.379Z** — `req_011CeuYWxWy8PVAq3DUe18Ht`, after a documentation and
  target-update request.
- **09:46:50.536Z** — `req_011CeuYb7NPej4A6qx8dBcNm`, after a subprocess-proof
  request.

Principal read the exact worker log and classified these as **neither a rate
limit nor a local guard** — a fourth distinct refusal source alongside the
Claude Code auto-mode classifier, the classifier rate-limit, and
`seatprofile.tool_arguments_refused`.

## 3 — The hold, and its exact width

**Do not retry the denied scope. Do not start a fresh session, model or seat to
get around it. Do not relay the same work to root.** Preserve the request ids
above.

**All other work continues** — Principal authority repair, replacement
validation and its fixture defects, the publisher, and the signing hold are
unaffected. The hold is on one scope, not on the program.

## 4 — Why Master escalated instead of deciding

The provider's own message says "start a new session," which reads as a
supported remedy. It is also indistinguishable, from where this seat sits, from
**alternative execution to accomplish a rejected effect** — the thing the
standing prohibition names. The error supplied no reason, and reading the
agent's transcript was not available.

**Classifying a refusal from anything other than the actual refused command is
the error this session corrected five times** — a `timeout` wrapper that did not
exist, a `--help` that dispatched a mint, a refused `git reflog` read as reflog
content, a refused `merge-base` read as a divergence verdict, and a refused
`git rev-list` that nearly produced a false "ruling absent from origin." Each
was a label trusted over provenance. Guessing here would have been the sixth,
with a bypass as its consequence rather than a wrong sentence.

## 5 — Discipline ledger

- **The seat that could not push delivered its rulings anyway, by accident.**
  RULING-438 reached origin because unrelated streams filing SOWs from the same
  shared worktree carried the commit out with them. `EXPLICIT-PATHSPEC` stops a
  commit shipping another actor's files; **nothing stops a push shipping another
  actor's commits.** Master ruling delivery currently depends on an unrelated
  stream happening to file.
- **A self-lint that passes does not predict a push that succeeds.** `sow-lint`
  and `zeo --commit-check` grade the same condition at different severities, and
  only the second gates the push. The filing ritual in CLAUDE.md sec5 names the
  weaker instrument.
- **Filing a ruling that names an asking SOW BEFORE that chain can cite it back
  guarantees a batch-gate failure window** — and the batch gate blocks every
  seat, not just the author. Order the disposition and its receipt together, or
  accept that you have blocked the fleet.
