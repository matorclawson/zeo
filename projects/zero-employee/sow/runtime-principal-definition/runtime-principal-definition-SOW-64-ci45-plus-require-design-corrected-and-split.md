---
sow: runtime-principal-definition
n: 64
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-11'
updated: '2026-09-11'
restaufwand: "The finite recovery packet (SOW-60 s2, register-then-promote superseding p-second) is UNBLOCKED by this correction -- it works within today's existing, attestation-based mechanism and does not need the longer-term authorization design finished first. It remains held on the custody audit alone. The longer-term mechanical-verification design is NOT further pursued by this stream past s2's stop-point below, pending direction: it has surfaced a dependency on NATIVE_SESSION_BINDABLE_SEAT_TYPES excluding principal today (RULING-442 Amendment 1), which is a cross-cutting scope question, not a require()-shaped fix."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- a self-correction and scope-split record, not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-62-mechanical-gap-strengthened-field-by-field.md
requested_by: "Master zeoruntime-master-g5, relaying the Principal's read of SOW-60/SOW-62 in full: register-standby then reviewed promotion preserving contamination history REMAINS the recovery proposal, subject to custody findings, but the require() design carries five corrections before any implementation. (1) a real git checkout and matching origin establish CHECKOUT PROVENANCE, not the identity of the LIVE ACTOR -- the design conflates the two claims. (2) origin matching must parse and compare CANONICAL REPOSITORY IDENTITY, never substring containment -- substring standing in for identity is the exact defect class this correlation already paid for (old_daemon_gone false against a tmux server). (3) base_sha is ordinarily the assignment's BASELINE; requiring HEAD == base_sha after legitimate commits would reject valid reseating -- verify the required baseline/lineage separately from observed current head, exact-match only where the assignment explicitly pins it. (4) runtime_address presence alone cannot establish active native identity -- bind expected instance, provider, native terminal and process incarnation from EXISTING runtime/provisioning evidence, and revalidate uniqueness and liveness AT GRANT TIME. (5) if the function cannot reach that evidence, put the verification at the real controller/authority boundary and require its validated receipt -- do not call four git checks authenticated-seat authority. The correction under 4/5 is the design's own finding turned around on itself: confirmed_sole_binding/confirmed_reviewed_handoff are human-attested booleans never mechanically verified, and the git-checkout remedy would replace human attestation with another caller-supplied, caller-controllable fact -- a different unverified assertion is not verification; the fix must reach evidence the caller does not author. Sequencing, held firmly: keep the finite recovery packet separate from the longer-term authorization implementation -- if the packet starts needing the full authorization stack, that is a signal two scopes have merged, split them again and report. No generic schema change, no live promotion, no register, no promote. Custody audit and the explicit hold still apply. CI-45's 35+7 stands."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 147ac39d43515c68552ac30fa29b8faa20d37233
last_head_work_repo: 45907869d55dddf2028cd0f7274a18115079c475
issue_first: true
ledger:
  - claim: ci45-full-pass-record-carried-forward-unaffected-by-the-design-correction
    state: SHIPPED
    commit: "zero-employee@45907869d55dddf2028cd0f7274a18115079c475"
    check: "Unchanged from the prior (uncommitted, superseded-before-filing) draft: CI-45, root's own isolated run, harness-v4's full 35 cases plus root's own unchanged 7 real-entrypoint transition cases, all passing against zero-employee@45907869d55dddf2028cd0f7274a18115079c475. Log 14242 bytes, sha256 357cebfe9dcfded91b538ae1e483e24d80eac415264a90232c891232900902b9, request ec27f73f0e305216ba8eafb092240190ad4a59ab6d86710d5cf551a382c880dc -- cited as received from root, not independently re-hashed (no access to root's own CI artifact store). phased-daemon-transition-v12.py unchanged, 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3, across all four review rounds. This claim is entirely independent of the require()-design correction below and is not affected by it."
    gate: "n/a -- root's own isolated CI result, relayed and cited, not re-executed by this stream"
  - claim: require-design-retracted-wrong-axis-named-precisely-not-merely-conceded
    state: FINDING
    commit: none
    check: "The prior git-checkout-based require() design (never committed to this stream's own chain; superseded before filing) is retracted as solving CHECKOUT PROVENANCE -- does a real, on-disk git worktree exist, matching claimed branch/commit/remote -- when the actual question is LIVE ACTOR IDENTITY -- is the entity requesting authority right now the same one that worktree belongs to. These are independently satisfiable: an actor with git and network access could clone the real repository, check out the exact claimed branch and commit, and point a registration at that worktree, passing every one of the four proposed checks without being the intended live actor at all. This is the SAME category error the design's own SOW-62 finding named in the abstract (an attestation replaced by a different attestation fixes nothing) but did not apply to itself: a caller-supplied worktree path and the git state found there are still facts the caller controls the shape of, not evidence independent of the caller's own say-so."
    gate: "n/a -- the retraction is a logical/design correction, not a runtime claim; no code was ever written or executed for the retracted design"
  - claim: two-independently-valid-sub-defects-in-the-retracted-design-recorded-for-the-record
    state: FINDING
    commit: none
    check: "Recorded precisely even though the overall approach is retracted, since each is a real, distinct, independently-diagnosable defect a future design attempt must not reintroduce: (a) the retracted design's repository check used `inst.repository not in actual_remote_url` -- a SUBSTRING test, exactly the shape that made old_daemon_gone falsely read the tmux console server as the daemon earlier this session (a shorter claimed identity matching inside a longer unrelated string) -- the correct shape parses both the claimed repository field and the live remote URL into a canonical identity form (e.g. normalizing SSH and HTTPS remote forms to the same org/repo tuple) and compares for EXACT equality, never containment. (b) the retracted design required `git rev-parse HEAD == base_sha` exactly -- base_sha is ordinarily a BASELINE the assignment was made against, not a live pin, so a worktree that has legitimately advanced via new commits since registration would be wrongly refused; the corrected shape is `git merge-base --is-ancestor base_sha HEAD` (base_sha is real, reachable lineage, not necessarily the tip) UNLESS a specific assignment explicitly pins an exact commit, in which case exact equality is the correct, narrower check for THAT assignment only, not the general rule."
    gate: "n/a -- design corrections, not runtime claims; no code executed"
  - claim: native-session-binding-explicitly-excludes-principal-today-a-real-cross-cutting-dependency
    state: FINDING
    commit: none
    check: "Investigated, read-only, whether existing runtime/provisioning evidence already reaches what corrections 4/5 ask for. relay.py's bind_native_session() (own docstring, read in full) durably binds a SeatInstance to the exact native terminal session it is reached over, and explicitly states 'a principal instance is refused by this today.' Independently confirmed against the actual constant: NATIVE_SESSION_BINDABLE_SEAT_TYPES: frozenset[SeatKind] = frozenset({'master', 'sparring', 'stream'}) (relay.py:1456) -- 'principal' is not a member, by RULING-442 Amendment 1's own deliberate scoping, not an oversight. This means the natural existing candidate for 'evidence the caller does not author' does not currently cover the exact seat type this whole recovery concerns. Extending it to principal, or building an equivalent receipt mechanism at whatever IS the real controller/authority boundary for principal seats, is a cross-cutting design and ruling question of its own -- not a require()-shaped fix this stream can complete inside the finite recovery packet's own scope."
    gate: "grep -n NATIVE_SESSION_BINDABLE_SEAT_TYPES relay.py, run this round, and direct read of bind_native_session's own docstring -- both confirm the exclusion precisely, not assumed from the name alone"
  - claim: scopes-split-per-explicit-instruction-finite-recovery-unblocked-authorization-design-stopped-here
    state: FINDING
    commit: none
    check: "Per explicit sequencing instruction, the finite recovery packet (SOW-60 s2: register the real Principal as a normal standby via the existing register() path with genuine values, then promote_principal_authority(..., supersedes_instance_id='p-second')) is NOT reinterpreted as depending on the require()/receipt design above -- it works entirely within TODAY's existing mechanism (register()/promote_principal_authority() as they exist NOW, gated by confirmed_sole_binding/confirmed_reviewed_handoff's human attestation, the same attestation-based discipline every principal-authority transition in this codebase already uses), and remains blocked SOLELY on the custody audit resolving the last authenticated baseline -- unaffected by whether the require() design above is ever built. The longer-term mechanical-verification design work stops at this SOW's own finding (s above): it has surfaced a dependency on a seat-type-scoping ruling (RULING-442 Amendment 1) this stream did not author and is not positioned to widen unilaterally. This is reported, per instruction, rather than pursued further without direction."
    gate: "n/a -- a scope determination, stated and reported, not a runtime claim"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# runtime-principal-definition SOW-64 — the require() design retracted on the right axis; CI-45's record kept; scopes split as instructed (supersedes SOW-62)

## 0. What stands, unaffected

CI-45's full pass (harness-v4's 35 cases plus root's own unchanged 7
real-entrypoint transition cases, `zero-employee@459078...ac5`) is
carried forward exactly as filed in the prior (uncommitted, superseded
before it ever reached the chain) draft. The transition-script review
packet (SOW-59) stays closed. Nothing about this SOW touches that
record.

## 1. The require() design, retracted -- and why the retraction is the correct outcome, not a failure

The prior git-checkout-based design (worktree exists; `HEAD == base_sha`;
`branch` matches; `repository` found in the remote URL) proved CHECKOUT
PROVENANCE -- a real worktree exists on disk with the claimed shape. It
never proved LIVE ACTOR IDENTITY -- that the entity requesting authority
right now is that worktree's actual, current, unique operator. These are
different claims, and anyone with git and network access can satisfy the
first without being the second: clone the real repository, check out the
exact claimed branch and commit, point a registration at it. All four
checks pass. Nothing about that act requires being the intended actor at
all.

This is the same error the design's own earlier finding (SOW-62: "an
attestation replaced by a different attestation fixes nothing") named in
the abstract but did not turn on itself -- a caller-supplied worktree
path, and the git facts found there, are still shaped by the caller.
Corrected: the fix must reach evidence the caller does not author.

**Two narrower defects, recorded even though the design is retracted,**
so a future attempt does not reintroduce either: the repository check
used substring containment (`x in y`) rather than parsing both sides into
a canonical identity and comparing for exact equality -- precisely the
shape that made `old_daemon_gone` false-positive against the tmux console
server earlier this session, now found a second time in a design meant
to prevent exactly that class of error. And the `base_sha` check demanded
exact equality with live `HEAD`, which would reject a worktree that has
legitimately advanced since registration -- `base_sha` is ordinarily a
baseline (an ancestor check, `git merge-base --is-ancestor`), not a pin,
except for an assignment that explicitly says otherwise.

## 2. Where the real fix would have to reach, and why this stream stops here

Corrections 4 and 5 ask for evidence independent of the caller: bind
expected instance/provider/native-terminal/process incarnation from
EXISTING runtime or provisioning evidence, revalidated at grant time; or,
failing that, require a validated receipt from the real controller/
authority boundary. Investigated directly: `bind_native_session()`
already exists in `relay.py` for exactly this kind of binding -- but its
own `NATIVE_SESSION_BINDABLE_SEAT_TYPES` constant, read directly, is
`frozenset({"master", "sparring", "stream"})`. **`principal` is
deliberately excluded, by RULING-442 Amendment 1, not by oversight.**

The one seat type this entire recovery concerns is the one seat type the
existing native-session evidence explicitly does not cover today.
Reaching the evidence corrections 4/5 require would mean either widening
that exclusion (a ruling on a different stream's settled scoping
decision) or designing a new receipt boundary for principal specifically
-- both are the "full authorization stack" Master named as the signal to
stop and split, not continue building inside this recovery's own scope.

## 3. The split, held firmly

**The finite recovery packet is unblocked by this correction, not
further blocked.** Register-then-promote (SOW-60 s2) works entirely
within today's existing mechanism -- the same `confirmed_sole_binding`/
`confirmed_reviewed_handoff` human-attested discipline every principal-
authority transition in this codebase already runs on. It does not gain
a dependency on the require() design above; it remains held solely on
the custody audit resolving the last authenticated baseline.

**The longer-term mechanical-verification design stops at this SOW.**
It has surfaced a real, cross-cutting scope question (widening
native-session-binding, or building an equivalent boundary, for
principal seats) that this stream is not positioned to resolve
unilaterally. Reported, per instruction, rather than pursued further.

No generic schema change. No live promotion. No register, no promote.
Custody audit and the explicit hold apply in full. Committed locally.
