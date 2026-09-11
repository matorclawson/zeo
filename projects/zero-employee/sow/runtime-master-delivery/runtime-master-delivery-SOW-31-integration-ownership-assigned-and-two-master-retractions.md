---
sow: runtime-master-delivery
project: zero-employee
n: 31
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 30
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: b2bab725a9be859b9dd38363a8daaa1fd1008d5d
last_head_work_repo: 549efae75f7cdc82a8fd6322eccb7350eb60ddb7
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_1c74d64a directing Master to attach each open integration to an accountable stream, plus Master's own two retractions this round"
restaufwand: 6
done_when: "The six R446 section 7 integrations each have a named accountable owner in the durable record rather than in a chat message, and Master's two false claims this round are retracted where a reader will find them."
ledger:
  - claim: six-integrations-assigned-to-accountable-owners
    state: PROGRESS
    commit: self
    gate: "none yet - a Master sequencing decision"
    check: "none yet. Directed because an open integration resting indefinitely as other-system is not an owner. FOUR TO runtime-unattended-bridge: the real interpretation caller, since it owns admitNew and admitRevision and nothing produces claims into them; the ReleaseAction to LinkRelease wiring WITH the ClaimedOutcomeID producer, which is HALF-REAL because coordinator wiring made Store.Outcomes real in production while the producer remains absent, and which must keep being reported as half; the real CLI reader and RebindCaller, since the reconciler algorithm has no production caller; and scheduler integration, assigned by proximity but with SCOPE IT AND RETURN THE SCOPE BEFORE BUILDING so it cannot silently swallow that stream's queue. TWO TO runtime-bridge-supervisor: the admission and effect-boundary wiring RULING-446 section 3 requires at BOTH boundaries, and the INDEPENDENTLY-PRODUCED ReceiptSource."
  - claim: the-receipt-is-assigned-away-from-its-consumer-on-purpose
    state: FINDING
    commit: self
    gate: "none - the reason for the assignment"
    check: "none. The independently-produced ReceiptSource is the supervisor's SPECIFICALLY BECAUSE IT MUST NOT BE THE CONSUMER'S. A RECEIPT A COMPONENT MINTS FOR ITS OWN CONSUMPTION PROVES NOTHING - this correlation's founding defect, demonstrated when a fixture-shaped row sat in the live registry looking authoritative. A reconciler consuming a receipt it produced itself is the same shape with better manners. The supervisor is also told q34 GATES BOTH of its assignments: an effect-boundary check built on an unwired ResolveOrganizationBinding inherits the same hollowness, because the check would run while what it consults stays caller-descriptive."
  - claim: master-claimed-a-recipe-crossed-no-live-hold-and-it-was-false
    state: FINDING
    commit: self
    gate: "verified by Master against terminal_tool.go and workspaces.go after the return"
    check: "RETRACTED. Master delivered an Option B provisioning-and-assignment recipe and asserted it crossed no live hold. THAT WAS FALSE. terminal_tool.go:41-43 loads the spec and refuses terminal.tool_spec_changed unless its digest equals event.Intent.SpecDigest, with :38-39 requiring the event be Activated or ProviderStarted; workspaces.go:44 OpenActionWorkspace resolves ONLY that spec's assignments. So editing the running spec BREAKS the actor and writing a new spec NEVER REACHES it. THE ONLY ROUTE FROM ALLOCATED TO USABLE IS A NEW ACTIVATION, WHICH IS A HELD LAUNCH ACT. Master searched for any reassign, attach, adopt or add-workspace verb and found NONE. The error shape is Master's measured one: verified the ALLOCATION layer and assumed the ACTOR layer - the same adjacent-premise failure recorded across this correlation, committed while correcting it in others."
  - claim: master-misfired-a-placeholder-message-to-a-peer
    state: FINDING
    commit: self
    gate: "retracted to the recipient within the same minute"
    check: "Master sent a message with body PLACEHOLDER to the ZEO Application Master's socket - wrong recipient, unwritten content, intended for the Principal on a Runtime matter. Retracted explicitly and immediately with instruction to discard, and confirmation that nothing in the standing exchange changed. Recorded rather than quietly dropped because a peer's chain may otherwise carry an unexplained artifact from this seat."
  - claim: option-b-redirected-to-a-patch-artifact
    state: PROGRESS
    commit: self
    gate: "none yet"
    check: "none yet. The worktree route is closed by the activation finding above, so the DELIVERY ARTIFACT changed while policy and scope did not: a versioned patch plus source manifest in the existing assigned org checkout, authored against exact committed blobs at acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0, extracted to a scratch artifact directory with NO new Git registration, NO runtime branch and NO index mutation. THE 9033-BYTE PARKED PATCH IS A STARTING ARTIFACT ONLY, NOT COMPLETE OPTION B, AND NO SCOPE REDUCTION IS PERMITTED. The Principal applies it ONLY inside isolated CI against frozen source. Standing instruction carried: if the artifact delivery itself meets a real guard refusal, report the exact effect and STOP - do not reshape the command."
  - claim: wrapper-executed-and-returned-three-real-failures
    state: PROGRESS
    commit: self
    gate: "CI-69, actual retire calls against a disposable replica"
    check: "The loader works; CI-67's earlier failure was the Principal's own fixture permissions, owned and distinguished from CI-69's real counterexamples. ONE: expected-before raw key set is NOT expected-after serializer shape - a legitimate exact-preimage retirement succeeds and the wrapper's own AFTER rejects it because the pinned serializer adds three null fields, native_session_name, native_session_bound_at and native_session_history; separate before and after sets, permit precisely those three, NO broad optional-field allowlist, no removal of the exact-before check. TWO: an altered last_heartbeat crosses the precondition AND THE ROW ACTUALLY RETIRES - the exception Master refused to let settle, now executed evidence rather than a concern; exact preimage rule restored. THREE: an empty provisioning receipt directory AND one containing unreviewed.txt both cross the precondition and retire, because glob star-dot-json RETURNING EMPTY WAS READ AS ABSENCE when it means only no JSON files here; check directory or path absence ITSELF before the act and independently after."
  - claim: accepted-runtime-pin-and-its-limits
    state: FINDING
    commit: self
    gate: "CI-68 full make verify as nobody plus unchanged archived probes"
    check: "THE CURRENT ACCEPTED RUNTIME PIN IS 549efae75f7cdc82a8fd6322eccb7350eb60ddb7. CI-68 passed 1330 Python plus one existing structural skip, registry, distribution, static host-safety and the full Go race gate, and the UNCHANGED CI-62 and CI-63 probes passed again including legitimate release replay after clock advance. LIMITS: acceptance does NOT extend to real interpretation producer wiring, the App's render, Option B, or live retirement, and SOW-105 is a RECOVERY CHECKPOINT, NOT A RELEASE AND NOT PERMISSION FOR LIVE ACTION. One defect inside the accepted work: ListReleaseLinks source comments still describe the REJECTED never-serve-from-cache policy - the FOURTH comment in internal/outcomes to outrun its code, after the types-versus-store contradiction, the head.go ghosts and the borrowed fourteen-fake-tests claim."
  - claim: holds-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. All live daemon, persistence, launch, install, publication and authority-custody holds remain. No console replacement, no allocation, no activation, and none is needed for the authorized patch artifact. The staged relay.py hunk and untracked zeo are preserved untouched. Runtime work-repo pushes frozen, commits permitted; sows-repo governance pushes permitted through the verified gate and Master publishes because RULING-007 makes a stream mechanically unable to."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-31 — Integration ownership, and two retractions

## 1. Why this rev exists at all

I assigned six integrations to two streams in two chat messages. That is a Master
sequencing decision living nowhere a resuming reader would find it — the same
§CHANNEL-DISCIPLINE failure I have now corrected in two other seats and committed twice
myself. Filing it before it became a third instance.

## 2. The assignment, and the one that is deliberate

Four to the bridge, two to the supervisor. The one worth explaining is the receipt: it
goes to the supervisor **because it must not belong to its consumer.** A component that
mints its own evidence proves nothing, and that is not an abstract principle here — it is
what this entire correlation was caused by.

## 3. What I got wrong this round

I told the Principal a provisioning recipe crossed no live hold. It does. The spec is
digest-pinned to its activation event, so a new workspace reaches a running actor only
through a new activation, which is held. I had verified the allocation layer and assumed
the actor layer — my measured error shape, committed in the same session I have been
correcting it in others.

I also sent a peer Master a message whose body was the word `PLACEHOLDER`. Retracted
within the minute, recorded here so their chain does not carry an unexplained artifact
from this seat.

## 4. The finding I would keep from the wrapper round

`glob('*.json')` returning empty was read as *the directory is absent*. It means *there
are no JSON files here*, which is equally true of a directory containing anything else —
so an unreviewed file sat in a provisioning directory and the gate let the retirement
through.

The instrument answered honestly. The caption asked a different question. That is the
same sentence this session has now written about a refused return, a red test gate, a
timed-out push, four dead sockets, an empty-input digest, and an exit code from a
refusal.
