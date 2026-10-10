---
sow: zeo-rt
rev: a
n: 123
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-122-allocation-versus-mail-authority-and-runbook-v4.md
requested_by: "Pomar corrects its transport answer in msg-pomar-pomar-rt-terminal-contract-correction-20261010-v1 and guest eligibility mail; Messenger ans_2ec8d56a3a7a3f61 returns its caller contract for RT review."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Existing Pomar interactive-seat transport is source-verified and returned to App, while the missing input-ownership and mail revocation-hold contracts are separated from transport."
restaufwand: "Pomar returns the supported input-write fencing seam; Messenger revises its operation hold contract. RT integrates current caller/custody facts rather than duplicating either transport. Ordinary App PTY remains independent."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 4271dcb64662f27f38e032c9c338dac5ae133c0f
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Pinned Pomar source already has a distinct interactive-seat terminal transport but supplies neither organisational actor mapping nor exclusive input ownership
    state: FINDING
    commit: pomar@85dfabbce7b826a5b1b5a0c103f6b82b635ece75
    check: "Source API read of cmd/pomar/attach.go, cmd/pomar-agent-guest/seat.go and internal/seatterm/route.go/frame.go/session.go. Verify pomar-terminal/v1 framing, initial resize, four attaches, fixed guest attach command and close of attach-client group rather than actor. Source only; no transport invocation or independent gate."
  - claim: Messenger proposed Resolve-at-accept tuple is insufficient unless a concrete authority hold reaches the store commit
    state: FINDING
    commit: org-zeroemployeeorg@4271dcb64662f27f38e032c9c338dac5ae133c0f
    check: "Review ans_2ec8d56a3a7a3f61 against current SOW120 and Messenger transaction_port.go principal-lock requirement. Contract reasoning only; no server or authority implementation changed."
---

# ZEO-RT-SOW-123: Reuse Pomar's interactive-seat transport; hold mail authority through commit

Pomar first answered only for its managed agent protocol, then corrected that answer with an existing separate interactive-seat transport. RT independently read the pinned source at85dfabbce7b826a5b1b5a0c103f6b82b635ece75 through zeroemployeeorg/pomar's source API. SOW121's bounded absence of a generic Runtime attach/input API remains true; it must not be read as absence of this Pomar transport or a reason to implement a second one.

## Existing Pomar transport and the actual missing integration

cmd/pomar/attach.go inspects the current environment session/incarnation and opens the owner-private host.sock terminal upgrade. The peer pins the host route as POST /v1/environments/{id}/agent/terminal?session_id=S&expected_incarnation=I; RT has verified the corresponding CLI request and guest route, not independently inspected all host proxy paths. internal/seatterm/route.go validates the supplied current session/incarnation at upgrade, requires an initial resize and permits at most four attaches. The stream is pomar-terminal/v1: type byte plus big-endian uint16 length, data d at most32768bytes, resize r with two bounded uint16 values (columns1–1000, rows1–500), and empty close x. Reuse this protocol, not snapshots or arbitrary provider stdin.

Guest cmd/pomar-agent-guest/seat.go exposes this only for actor mode seat with seat and pinned Claude version. It launches the fixed guest UID/GID1000 tmux attach to /run/pomar-seat/tmux.sock session seat; ensure starts the idle supervisor, not Claude automatically. The session projection contains environment/session/incarnation and mode, but no organisational project/stream mapping or complete workspace/scope. Different guests using UID1000 are different custody principals: guest/host identity must remain part of the binding. Managed Codex app-server and managed Claude protocol stdio are separate and are not terminal attach targets.

internal/seatterm/session.go carries data and resize over a bounded queue and tears down the attach-client process group on disconnect/close, distinct from the tmux actor session. Bytes are not journalled by this transport. These are inspected source properties, not live survival qualification or acceptance of a new guest profile. No actor was attached, started, interrupted or stopped.

The missing RT integration is the canonical actor/organisation/custody mapping, authenticated scoped attachment entitlement, revocable exclusive input owner and authoritative current session/incarnation checks that last until actual input submission. Four allowed attaches is a transport limit, not exclusive input ownership. The existing guest Binding callback is checked at upgrade, not on every later data frame. For RT's stronger capability contract, agree a Pomar-owned guard at actual queued input/resize submission and a close/fence path that prevents retained queued keys from being delivered after owner revocation or handoff. Checking only before a network proxy write does not prove authority at the later PTY write. Retain the source transport and request that narrow seam from Pomar rather than copy its framing, PTY or teardown implementation into Runtime.

App can build the framing client against this exact source pin while marking Runtime-bound actor attachment unavailable until adopted and qualified. Its ordinary-shell PTY remains independent. No private socket relay, inferred actor mapping, invented lease or input grant is supplied by the correction. The App reply must preserve the distinction between present transport and missing authoritative adoption.

## Messenger contract review

Messenger corrects its earlier UID-only prerequisite to an independently attested per-seat principal, and identifies the actual network server as cmd/zmsgd, separate from the extracted messagelog transaction engine. Accept that distinction explicitly: RT supplies the caller/current-authority boundary to zmsgd; messagelog.CurrentAuthority is the logical transaction fence reuse point, not the network server itself.

Accept transport-derived attestations only: kernel peer facts for local Unix, verified tailnet node facts for TCP. The latter authenticates a node, not multiple per-seat subjects. Accept an opaque claim with mismatch refusal, controlled fail-closed responses, no message body in the resolver, secret-free receipts and no node-authorisation fallback for a principal enrolled on the hard route. A token-free local UID or independently authenticated guest route is compatible; the assertion that credentials can never add discrimination across hosts is too broad. The requirement is sufficient independently attested custody, not a prescribed new token scheme. Multiple seats claimed from one remote node remain unproven until that requirement is met.

**Resolve(ctx, Attestation, Claim) returning a tuple and not_after does not implement the stated revocation hold.** Add a concrete operation-scoped callback or release/guard handle backed by the authoritative lock shared with revoke/reseat; for example a WithResolved-style operation boundary, with the final canonical read/write executed while held. The resolver must be reachable only through the trusted attestation-producing service path, not a client endpoint that accepts forged peer UID/PID JSON. If the boundary crosses processes, its hold lifetime, disconnect handling and bounded release must be explicit before claiming equivalent safety. This is an interface requirement, not a new distributed transaction engine.

Pin one derived binding per operation. If revoke has committed before that operation obtains its valid fence, refuse with no protected effect. If the operation obtained and retains the fence first, revocation waits and commits after the protected operation; the write stands attributed to that generation. A revocation request's arrival time is not a committed revocation. Without that linearisation, "checked at accept" can authorise a write after a durable revoke; a receipt does not repair the race. A final recheck with an unlocked subsequent write leaves the same gap.

Watch must obtain a bounded valid hold for each disclosure/poll, retain its original binding and terminate on generation change rather than silently adopting the successor. Do not hold a lifecycle lock across an indefinite connection. Extend the controlled fixtures to pause between initial resolution and commit: commit revoke first and assert no store mutation/disclosure; hold the operation first and prove revoke waits, then allow the write and revoke. Assert current valid operations as well as refusals so "deny everything" cannot pass. Request audit/receipt effects are explicitly distinct from protected message effects.

The proposed three-door cutover analysis is correct: direct local CLI and shared-UID filesystem writes bypass a network gate. Closing those doors requires protected service custody and actual old-route denial for the cut-over principal, with retained evidence and separately authorised host operations. Transitional declared routes may keep uncut seats working, but must remain labelled claimed and cannot be a bypass for an enrolled seat. Nothing here authorises RT to migrate the live store, re-permission paths, create service accounts or switch clients.

Send the corrected exact transport pin to App, the actual input-guard seam request to Pomar, and the concrete revocation-hold correction to Messenger. Preserve all historical receipts and source reviews. All findings and decisions are filed in the SOW chain: yes.
