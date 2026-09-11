---
sow: runtime-bridge-supervisor
rev: ac
n: 29
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: aa7c3b06
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 28
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): Scope 1 assignment, a trusted operator-to-effect authorization contract, source and contract only, no live effect, required first and to be returned before Scope 2 (a shared controlling contract for cost) begins. Instruction: map existing source (seatprofile, the settings allow rules, the classifier's observed behaviour), name missing behaviour and edge cases, define acceptance evidence, state app-versus-runtime ownership, stay in reviewed scope. A later message supplied Scope 2 grounding (BindingReceiptID, ActionRelease, InvocationAuthorization.LeaseID, WorkPacket) and a per-relation SUPPORTED / EXTENSION-REQUIRED / BEHAVIOUR-UNVERIFIED classification discipline, explicitly as preparation for Scope 2, not a reprioritisation -- Scope 1 stays first and is what this SOW delivers"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: eee359a1
last_head_work_repo: 60b134150cae1deec226db2767435ad4c6d19022
open_questions:
  - id: q24-where-does-the-grant-type-live
    status: OPEN
    text: "Does the proposed OperatorAuthorization/grant type extend internal/lifecycle/admission_reservation.go's own shape, or does it live as a new package? This stream's own first draft of this question leaned toward extending admission_reservation.go, on the premise that its request-to-deterministic-ID-to-immutable-write-to-verify pattern was a proven shape needing only new fields. Master's own re-check retracted that premise before this SOW was committed: none of the file's ten functions release, cancel, refund or revoke anything, and deterministicReservationID (admission_reservation.go:333-336) hashes requestData plus label with no per-instance nonce, so two concurrent, identically-parameterised reservations collide on the same ID -- the pattern cannot represent two concurrent reservations at all, which is disqualifying, not a missing quantity. This stream is therefore NOT leaning toward extending that file. Genuinely open, undecided here -- Master's ruling owns this fork, and any future answer should be tested against concurrent-overcommit and duplicate-request cases from the outset, not assumed sound and patched later."
  - id: q25-operator-identity-attribution
    status: OPEN
    text: "How does WHO granted a specific authorization get recorded verifiably? No existing mechanism this stream found records operator identity on a grant in an auditable way (seatprofile's own Authority field is always literally the string NONE by design). This directly overlaps Scope 2's own newly-relayed grounding (BindingReceiptID at internal/meetings/store.go:197-205, ActionRelease/AdmitPacket at store.go:414-454, WorkPacket at internal/organization/work.go:14-29) which this stream has not yet mapped, per Master's own explicit sequencing that Scope 1 comes first. Carried forward for Scope 2's own mapping pass, not resolved here."
  - id: q26-standing-mandate-citation-format
    status: OPEN
    text: "This SOW proposes a standing mandate be cited as a dated ruling with a landing_commit, reusing this org's own existing ruling/landing_commit vocabulary (found in CONTEXT.md's own glossary this session). Whether that is the actual, correct binding format, or whether a standing mandate needs its own distinct citation shape, is not settled here -- proposed, not ruled."
ledger:
  - claim: existing-source-mapped-for-authorization-contract
    state: FINDING
    commit: "none -- a recon finding grounding the design below, not a code landing"
    check: "none -- a general-purpose research agent read internal/seatprofile/*.go, internal/nativecourier/guard.go, internal/lifecycle/admission_reservation.go, scripts/phased-daemon-transition-v6.py through v9.py, and searched the work_repo plus ~/.claude/settings.json for allow-rule shapes and any standing-mandate concept, live this session, reporting file:line citations for every claim below. This stream did not independently re-verify each citation byte-for-byte against the live files before drafting; the design below is built on the agent's own read, named as such."
  - claim: operator-to-effect-authorization-contract-drafted
    state: DESIGN
    commit: "none -- a design document, no code written, no package touched, per the standing no-live-effect instruction"
    check: "none -- a design/contract proposal for future review; no automated check applies to a document. Acceptance evidence for the PROPOSED mechanism itself is stated in section 7 below (a consumed grant must refuse a second use even for an identical exact effect, an expired grant must refuse even if otherwise exact-matching, a digest-mismatched artifact must refuse under an otherwise valid grant, an unreadable/malformed grant record must fail closed) -- these are proposed behavioural tests for a not-yet-built mechanism, not results of any test run this session."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-29 — the trusted operator-to-effect authorization contract (Scope 1)

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 29`, supersedes `n: 28`.
New scope, assigned this rev: a design/contract document, no live effect, no package
touched, no spend, no publish. `bridgewatch-uninstall-v3.sh` and the whole supervisor
plist/install scope from `SOW-1`–`SOW-28` are unaffected and unchanged.

## 1 — Why this document exists, stated plainly

This org's live effects — persistence, launches, installs, spend, publication — currently
have **no single, named place** where "who authorized this, for exactly what, until when"
is recorded in a form a later reader (human or Claude) can verify without trusting a
relay. This session alone produced two direct, lived proofs of the gap: `SOW-26` corrected
this stream editing an already-evidence-consumed instrument in place, and `SOW-27`/`SOW-28`
then showed Master relaying an *unverified* correction into the exact same class of act —
a relay, however well-intentioned, is not itself authorization, and this session paid for
that lesson twice in three rounds. This contract exists to make that distinction load-bearing
rather than a norm everyone has to re-derive under pressure.

## 2 — The four layers

**OPERATOR AUTHORIZATION.** The only source of real permission for an effect that reaches
outside this org's own internal bookkeeping. Granted explicitly, in-session, by the human
operator, **or** by a pre-existing **standing mandate** — itself a dated, citable ruling
(this org's own glossary already ties "mandate" to a ruling carrying a `landing_commit`;
`CONTEXT.md:46`, read live this session), never inferred from silence, never assumed from a
prior similar act. Operator authorization is the root; nothing downstream can manufacture it.

**RUNTIME PERMISSION.** The tool-safety classifier plus saved allow rules (Claude Code's own
`settings.json` mechanism). A **mechanical** gate answering *"can this exact command
syntactically run at all, right now, in this sandbox"* — necessary, never sufficient. A
command being allowed says nothing about whether it is authorized for this specific effect.
`internal/seatprofile`'s own package doc states the identical principle one layer down:
*"Authentication evidence grants no actor authority"* (`profile.go:1-2`, read live this
session) — and its own `Verification.Authority` field is hard-set to the literal string
`"NONE"` on every call (`profile.go:274`). Runtime permission proves shape; it never proves
authority.

**MASTER SEQUENCING.** Master's ruling that an **already-authorized** effect may proceed
now, in this order, relative to other in-flight work. Sequencing answers *when* and *in what
order*, never *whether*. Master can hold an authorized effect; Master cannot originate
authorization the operator never granted. `SOW-27`'s own history is the direct evidence:
Master relayed an instruction to edit an artifact without first verifying the underlying
claim, and the seat's compliance with that relay — however good-faith — produced a real
violation. **A relayed instruction is not self-authenticating.** This is why this stream did
not blindly execute Master's follow-on relay instructions and instead independently checked
before acting.

**SEAT EXECUTION.** The stream that carries out the mechanical steps once authorization is
confirmed, permission is granted, and sequencing says now. A seat never originates
authorization — it verifies and, exactly once, consumes it.

## 3 — Effect classes, and what each requires

Five classes, drawn from this stream's own charter and this session's own lived work:
**PERSISTENCE** (a daemon transition, a plist install/uninstall — anything that survives a
restart or logout), **LAUNCH** (bootstrap/bootout, starting a supervised process),
**INSTALL** (binary staging, code signing, a new dependency), **SPEND** (a paid call beyond
a pre-cleared budget envelope), **PUBLICATION** (a push to a shared/canonical branch, a
release, anything made visible outside this org).

**Rule:** every act in one of these five classes requires either (a) fresh, in-session
operator consent bound to the exact artifact/digest about to be acted on, or (b) a
pre-existing standing mandate meeting the citation bar in §2 — narrowly scoped to a named,
repeated class of action, never a blanket grant of trust in a stream. A standing mandate is
a *form* of consent, pre-granted; it must be exactly as traceable as an in-session grant, not
a looser substitute for one.

**The gap this closes, named with evidence, not assumption:** `scripts/phased-daemon-
transition-v6.py` through `-v9.py` — the actual, real mechanism that would perform a live
persistence/launch act in this repo — **never mention "operator" anywhere in their own
canonical record** (confirmed by direct `grep -i operator` against the live `v9.py`, zero
hits, this session). Their own header discipline is thorough about digest pins, fleet
identity, and independent re-proof, and **silent** about who authorized running them at all.
That is not a disclaimer; it is a hole this contract is written to close for every future act
in these five classes.

## 4 — Consent binding: digest-pinned, single execution, non-transferable

Two mechanisms already exist in this codebase, proven, and this contract reuses them rather
than inventing new guarantees:

- **Re-verify at the moment of use, not only at the moment of grant.** `seatprofile.
  checkReference` (`profile.go:278-308`) stats before opening, opens, confirms `os.SameFile`
  against the pre-open stat, hashes, then **stats again** and compares size/mtime/mode —
  closing exactly the window where a file changes out from under an already-issued
  reference. Applied here: a grant names an exact digest; the artifact must be re-verified
  byte-identical to that digest **at the instant the effect actually runs**, never trusted
  from the moment the grant was issued.
- **Claim exclusively, only after every other check has already passed.** `nativecourier/
  guard.go`'s `claim_exclusively()` (`guard.go:67-89`) performs an atomic `os.O_CREAT|
  os.O_EXCL` claim strictly after content validation — a wrong attempt is refused without
  ever touching the claim, so a wrong-then-right retry can still succeed once, but a
  second, otherwise-*correct* attempt is refused (`guard.go:76-79`'s own doc comment states
  this directly: *"RULING-442's own requirement is at-most-one-send-per-dispatch, not merely
  refuse-the-wrong-ones"*). Applied here: a grant is claimed — marked consumed — exactly
  once, atomically, at the moment the effect is about to run, never claimable twice even by
  two independently well-formed requests.

## 5 — Expiry: the named gap

**Neither existing mechanism implements this today.** `admission_reservation.go`'s own
function list (`grep -n "^func "`, ten functions, read live this session) contains no
Release, Expire, or Cancel — `OwnershipTTLSeconds` is carried as a request field but this
file does not itself enforce it. `guard.go`'s claim file carries no TTL at all. This contract
requires a non-optional `ExpiresAt` on every grant, checked **before** the exact-match check,
not as a tiebreaker after it: an expired-but-otherwise-perfectly-matching grant is refused
exactly as firmly as a mismatched one. This is new; it does not exist anywhere in the
codebase today (see §7's classification).

## 6 — Refusal recorded durably, before the attempt

Reuses `RULING-440` Amendment 2's own principle, already implemented in the daemon-
transition scripts' `note()` function (`phased-daemon-transition-v9.py`, read live this
session): every phase, success or failure, is written to disk and `fsync`'d **before** the
risky call it describes, never buffered to be logged only on success. Applied here: every
consent-check outcome — granted-and-consumed, expired, digest-mismatched, already-consumed,
malformed-or-unreadable — is written durably before any effect is attempted, in every case,
not only the refusals.

## 7 — App-versus-runtime ownership, stated plainly

The **runtime** (Claude Code's own `settings.json` plus its classifier) owns **mechanical
possibility** — what can be typed and executed in this sandbox at all, with zero awareness
of org doctrine, rulings, or intent. The **app** — this org's own doctrine, Master's
rulings, and the operator's direct word — owns **permissibility**: whether a mechanically
possible act *should* happen. This split has a sharp, evidenced edge: no `settings.json`
exists anywhere in `work_repo` (confirmed by direct search and `git log --all` against
`**/settings*.json` this session, turning up only an unrelated fixture), and the one found at
`~/.claude/settings.json` is scoped to a different repo entirely. **A repo-level review can
never audit the actual granted runtime permissions directly** — that audit trail is local to
the operator's own machine. The permissibility trail, by contrast, must live entirely in this
org's own SOW chain and rulings, never assumed present in, or inferred from, the runtime's
own local allow-list.

## 8 — Per-relation classification (SUPPORTED / EXTENSION-REQUIRED / BEHAVIOUR-UNVERIFIED)

Applying the discipline Master named for Scope 2 to this Scope 1 proposal as well, since a
claim without a declared evidence class is a guess wearing a citation:

| Piece of this contract | Class | Evidence |
|---|---|---|
| Digest-pin + re-verify-at-use | **SUPPORTED** | `seatprofile.checkReference`, `profile.go:278-308`, proven, directly reusable |
| Atomic single-use claim, exclusive-after-validation | **SUPPORTED** | `nativecourier/guard.go:67-89`, proven this session, root-CI-confirmed across all fifteen courier cases |
| Expiry (`ExpiresAt`, checked before exact-match) | **EXTENSION-REQUIRED** | no existing mechanism implements this; `admission_reservation.go` has no Release/Expire/Cancel function; `guard.go`'s claim has no TTL |
| Durable pre-attempt outcome logging | **SUPPORTED** | `phased-daemon-transition-v9.py`'s own `note()`, fsync-before-risky-call, already proven in that script's own design |
| Verifiable operator-identity attribution on a grant | **BEHAVIOUR-UNVERIFIED** | no mechanism found records WHO granted an authorization in an auditable way; `seatprofile.Authority` is hard-set `"NONE"` by design; overlaps Scope 2's own `BindingReceiptID`/`WorkPacket` grounding, not yet mapped (`open_questions#q25`) |
| Standing-mandate citation via ruling + `landing_commit` | **SUPPORTED-AS-A-REUSE** | this org's own existing ruling vocabulary already carries `landing_commit` (`CONTEXT.md:46`); reused, not invented, though whether it is the *correct* binding shape for THIS purpose is an open question (`open_questions#q26`) |
| Reuse of `admission_reservation.go`'s own request/ID/write/verify shape as the grant's own home | **DISQUALIFIED, not a candidate** | this stream's first draft treated the shape as proven and additive; Master's own re-check found none of its ten functions release, cancel, refund or revoke anything, and `deterministicReservationID` (`admission_reservation.go:333-336`) collides two concurrent, identically-parameterised reservations onto one ID -- the pattern cannot represent concurrency at all. Not a missing field, a disqualifying defect. This stream is not leaning on this file for the grant type's own home (`open_questions#q24`, genuinely open) |

## 9 — What this contract does not do

It does not replace the runtime permission classifier — that is Claude Code's own mechanical
gate, a different system, untouched by this proposal. It does not grant Master any new
authority — Master can still only relay and sequence authorization, never manufacture it,
and this session's own `SOW-27`/`SOW-28` sequence is the reason that line is drawn this
firmly. It does not apply to read-only or non-effecting acts — those need no consent record
at all; the operator's own standing charter already covers them.

## 10 — Corrections received while drafting this SOW, applied before filing, and one
## operational finding carried forward

Two of Master's own messages arrived after §8's table was first drafted and before this SOW
was committed — caught and corrected here rather than filed and corrected later:

- **`admission_reservation.go` retracted as a reuse candidate.** An earlier draft of `q24`
  and §8's own table leaned toward extending that file's shape. Master's own re-check found
  the lean was built on a false premise (the shape is not proven with a missing quantity; ten
  functions, none of which release/cancel/refund/revoke, and `deterministicReservationID`
  collides two concurrent, identically-parameterised reservations onto one ID — disqualifying,
  not a gap). Both `q24` and the table row are corrected above to remove the lean and record
  why, rather than left pointing at a shape Master has since named unsound.
- **The real Scope 2 relations already exist**, named for completeness though Scope 2 itself
  is not started this rev: `ActionDecision` (`internal/meetings/types.go:112-123`) is the
  commitment; `InvocationAuthorization` (`:137-151`) is the reservation, with `ProjectID` as
  cost centre; `InvocationDisposition` (`:153-158`) is `EXECUTE | RECONCILE | REPLAY_FINAL`;
  `InvocationReconciliation` (`:190-198`) is actual evidence (`EvidenceSHA256`,
  `ProviderObjectID`, `Outcome`); `ActionRelease` (`:200-208`) is release. Per Master's own
  framing, the controlling gap for Scope 2 is narrower than this stream's own first
  assumption: none of these structs carries a currency amount, an estimate-versus-actual
  pair, an envelope remaining, or an incurred-versus-unspent split, and an unknown cost must
  be preserved as its own distinct state, never silently read as zero.
- **A fleet-wide operational finding, not this stream's own scope to fix:** Master reported
  ten seat worktrees holding zero-byte `index.lock` files with no holding process, one
  recreated forty-two minutes after being cleared during read-only work — a plausible root
  cause for the intermittent `git` hangs this stream independently hit and recorded in
  `SOW-26`'s own resume pointer. This stream checked its own `work_worktree`'s real gitdir
  (`/Users/rodbot/code/zeroemployeeorg/zero-employee/.git/worktrees/master-zeoruntime-repo2/`)
  this session and found no `index.lock` present at the time checked — nothing to clear.
  Per Master's own instruction, clearing is scoped to a seat's own lock, by reversible `mv`,
  never `rm`, never another seat's — this stream did not, and will not, touch any other
  worktree's lock state. The root-cause hunt itself is named as needing a permitted actor,
  not this stream.

## 11 — Resume pointer

Holding for Master's ruling on the three open forks above (`q24`–`q26`), none of which this
stream decided unilaterally. Per Master's own explicit sequencing, **Scope 2 (the shared
controlling cost contract) is not started this rev** — the newly-relayed grounding (§10
above) is recorded, carried forward, and will be mapped against Scope 1's own accepted shape
once Scope 1 returns. No git operation this rev touched `work_repo` at all — this is a pure
`sow_repo` filing. **No push attempted**, per the standing Operator permission checkpoint
(`SOW-27`'s `open_questions#q23`, unchanged) and Master's own reiterated instruction this
rev: commit locally.
