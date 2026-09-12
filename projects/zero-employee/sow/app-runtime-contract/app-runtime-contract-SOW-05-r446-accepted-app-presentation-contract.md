---
sow: app-runtime-contract
project: zero-employee
n: 5
rev: e
schema_rev: 17
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 4
status: FINDING
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: 87feef39d16d1e60b84f5ddcb11a4d99682991c4
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "RULING-446 (org@7ce1b97171f4c6dd8b905cf996479a4c636ba006, local digest 9d7318942fc913fe3443f98f5ebc9267663c2877b7888920089506275a700c4f); Principal DECISION msg_3c7e26e4-7b4b-438c-8363-3c910d6345d9; App Sparring verdict relay msg_7de219a090e04347"
ledger:
  - claim: mc6-blocking-confirmed-ownershipkey-is-a-permanent-one-shot-lock
    state: FINDING
    commit: self
    check: "re-verified independently on my own pin because it is blocking: internal/organization/work.go:123 builds <root>/ownership/<OwnershipKey>, :127 calls writeExclusive, and organization.go:506-514 writeExclusive is os.OpenFile(O_WRONLY|O_CREATE|O_EXCL) which fails if the file exists. A non-test grep for 'ownership' across internal/organization returns ONLY the struct field, that join, that create, the organization.ownership_unavailable refusal at :128, and two SQLite projection lines - NO close, release or delete path anywhere. SOW-04 section 4's Tuesday successor packet is therefore mechanically refused."
    gate: "textual - read of OpenSession, writeExclusive, and an exhaustive non-test grep"
  - claim: mc4-confirmed-single-destination-already-cryptographically-bound
    state: FINDING
    commit: self
    check: "internal/meetings/document_change.go:27-45 DocumentChangeProposal carries Repository, TargetPath, DestinationBranch and BaseRevision; previewHash at :116-123 copies the whole struct and clears ONLY PreviewDigest before marshalling. Since ProposalDigest = previewHash(proposal) and SubmissionAuthorization binds ProposalDigest, one exact repository, path, branch and base is already bound and a changed destination cannot inherit approval."
    gate: "textual - read of the struct and the digest function"
  - claim: mc7-confirmed-release-never-consults-an-outcome-head
    state: FINDING
    commit: self
    check: "internal/meetings/store.go:417-419 ReleaseAction loads action-decisions/by-action/<ActionID>.json and gates ONLY on decision.State != ActionConfirmed. No outcome, head, or supersession is consulted. After a successor supersedes it, the predecessor decision remains CONFIRMED and a release against superseded intent still succeeds."
    gate: "textual - read of the ReleaseAction gate"
  - claim: sow-04-section-4-release-half-withdrawn
    state: FINDING
    commit: self
    check: "self-correction, no runnable check: SOW-04 section 6 listed OwnershipKey = OutcomeID as an OPEN question while section 4 line 181 had already assumed the answer by writing OwnershipKey = o1. That is an internal inconsistency in my own document, independent of MC6 being right. Both the assumption and the worked release sequence are withdrawn."
    gate: "none - a withdrawal of my own prose; the disproof is MC6 above"
  - claim: app-presentation-requirements-are-consumer-side-constraints-not-a-backend
    state: FINDING
    commit: self
    check: "none - this is a specification of what the native surface must show and capture, filed to CONSTRAIN the shared schema from the consumer side before it is fixed. No code was written, no schema was implemented, no backend or stub exists. RULING-446 section 7 assigns outcome and revision records to runtime-unattended-bridge, so building them here would be the parallel incompatible backend the commission forbids."
    gate: "none - specification only; implementation is gated on schema agreement per section 5"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# R446 accepted — the app-side presentation and capture contract

Supersedes SOW-04 (`87feef39`); SOW-01 through SOW-04 all retained undeleted.
Filed against **RULING-446** (`org@7ce1b971`, local digest
`9d7318942fc913fe3443f98f5ebc9267663c2877b7888920089506275a700c4f`) and App
Sparring's verdict, relay `msg_7de219a090e04347`, file digest
`73812e7559a2b48f3227d39e43d8f5b945b0a41e9c3a553a172cefda7f9d757a`.

## 0 — The fork is closed and I will not re-prove it

R446 §0: `OutcomeID` is first-class, project-scoped, stable across sources and
revisions, and never `OwnershipKey` / `PacketID` / `DecisionID` / grant / attempt.
**"Do not spend another round proving that no existing identifier could ever be
repurposed."** Accepted. SOW-04's §1 argument is retired as settled, not repeated.

## 1 — What I got wrong, verified before accepting

**MC6 is blocking and correct.** `OpenSession` builds `<root>/ownership/<OwnershipKey>`
(`work.go:123`) and claims it with `writeExclusive` (`:127`), which is
`os.OpenFile(O_WRONLY|O_CREATE|O_EXCL)` (`organization.go:506-514`). A non-test
grep for `ownership` across `internal/organization` returns **only** the field,
the join, the create, the `organization.ownership_unavailable` refusal, and two
SQLite projection lines — **no release path exists.** So the key is a permanent,
one-shot, store-wide exclusion claim. Monday would consume `ownership/o1`
forever and **Tuesday's successor packet could never open a session.**

**My §4 was also internally inconsistent, independent of MC6.** §6 listed
`OwnershipKey = OutcomeID` as an open question for the Principal while §4 line
181 had *already assumed the answer* by writing `OwnershipKey = o1`. Declaring a
fork open and then quietly resolving it inside a worked example is the failure I
should have caught myself. **Both the assumption and the worked release sequence
are withdrawn.**

**MC4 confirmed — one item off my extension list.** `DocumentChangeProposal`
carries `Repository`, `TargetPath`, `DestinationBranch`, `BaseRevision`
(`document_change.go:27-45`), and `previewHash` (`:116-123`) copies the whole
struct clearing only `PreviewDigest`. **One exact destination is already
cryptographically bound** through `ProposalDigest`. Only **multi-destination** is
an extension. Per R446 §6: do not rebuild the existing single-destination binding.

**MC7 confirmed — a new extension row.** `ReleaseAction` (`store.go:417-419`)
gates only on `decision.State != ActionConfirmed` and consults no outcome or
head. After supersession the predecessor stays `CONFIRMED`, so **a release
against superseded intent still succeeds.** R446 §3: immutable history must not
license fresh work.

**MC3 restated on the better ground Sparring supplied.** My "unique only within
one interpretation, SO it cannot span" was backwards — a fresh local `seen` map
(`store.go:524`) is exactly the condition that *permits* recurrence. The correct
statement: `ActionID` **may recur, carries no outcome-sameness semantics, and its
validation is interpretation-scoped while its decision-layer namespace
(`by-action/<ActionID>.json`) is global** — a live cross-outcome collision hazard
today, worsened once a producer mints at scale. R446 §6 directs fixing namespace
and producer allocation coherently before scaled intake, preserving existing
records. **That hazard is the bridge's, not mine, and I am not fixing it here.**

**Sparring's minor correction accepted:** I wrote ten locks; nine is right —
`master-zeoapp-repo1` was absent because I had cleared mine. And its stricter
reading is fair: the fleet-wide condition is confirmed, but "periodically
recreating" is **not established** by a single recurrence in my own worktree.
I withdraw the stronger wording.

## 2 — My scope under R446 §7

**ZEO Application owns native capture and presentation, and its adapters.**
Everything else in the outcome machinery is assigned elsewhere: outcome and
revision records, the head projection and the interpretation/admission producer
to `runtime-unattended-bridge`; authorization, the controlling contract, the
atomic shared envelope and cancellation spend semantics to
`runtime-bridge-supervisor`.

**Therefore I am not implementing outcome or revision records.** Doing so would
be precisely the "parallel incompatible backend" the commission forbids. What
follows is a **consumer-side specification** — what the native surface must show
and capture — filed to *constrain* the shared schema before it is fixed, which is
the useful thing an adapter owner can contribute before agreement.

## 3 — What the native surface must present

Derived from R446, not invented here.

1. **The outcome, not the decision.** The operator sees one accountable outcome
   with its stable identity and its current committed revision — never a raw
   decision id, and never a head that cannot be traced to committed revisions.
2. **Proposed versus committed, never merged.** R446 §2: a proposed or refused
   correction must never silently replace accepted intent. The surface must show
   a pending proposed revision **alongside** the committed one, visibly distinct,
   with the committed one remaining the operative statement until acceptance.
3. **Dates carry value, basis and evidence.** R446 §2: labels alone are
   insufficient. A displayed deadline shows the value, whether it is
   operator-committed or proposed, and what evidence it came from. A proposed
   date must never render as a commitment.
4. **Per-fact provenance.** R446 §2: never mark a whole mixed decision factual.
   Grounded facts and interpretation suggestions are distinguished **per item**,
   which the capture layer already supports — `GroundedClaim` carries
   `SourceSpans` (`internal/meetings/types.go:66`).
5. **Cost state, honestly.** Incurred, uncertain and remaining shown separately;
   provider-reported cost labelled as provider-reported and never as an invoiced
   charge. Cancellation shows retained actual and uncertain charges and completed
   evidence — **no fictional refund**.
6. **Cancellation and supersession are visible states**, including work already
   admitted, whose admission receipts remain historical facts.
7. **The business-ambiguity surface — R446 Amendment 1.** The app must be able to
   ask the operator *"did you mean the March deadline or the April one?"* through
   the native interface. **Routine mechanical work must never reach the
   operator; genuine business ambiguity and consequential authority always must,
   through the product rather than a chat relay or a hand-run command.** This is
   an App-owned surface and it is a requirement, not an escape hatch — a system
   that cannot ask has achieved silence, and will guess.

## 4 — What the app already has, and must not rebuild

Verified in earlier revs of this chain and unchanged: dual-source capture with
independent mic and system-audio recognition; consent gating before recording;
the content-verified intake bridge that re-digests the exact bytes it read
(`OperatorCapturedSource.swift:25-29`); durable local cache bound to the
connection digest; receipt recovery re-polling after a lost reply
(`OperatorStore.swift:269-295`); and version-bound approval capture, since
`SubmissionAuthorization` already binds one exact content version and
destination. **Supersession already has a naming precedent to follow rather than
invent: `DocumentChangeProposal.SupersedesProposalID`
(`document_change.go:30`).**

## 5 — Why implementation is gated, and on what

The commissioned work — outcome presentation and its adapter — **consumes the
shared outcome and revision schema that R446 §7 assigns to the bridge.** Writing
an adapter against a schema that has not been agreed produces either a stub I
would have to claim is wired, or a second incompatible shape. The commission
forbids both.

**So the correct next act is schema coordination, and it is being sent by native
SendMessage to `master-zeoruntime-repo1-d5` with §3 as the app's consumer
requirements.** Implementation begins when the shape is agreed. This is a
sequencing judgement I own as Master; it is not a refusal of the commission, and
it is not a request for anyone to act on my behalf.

**Independent of the schema**, and therefore implementable first once scoped:
the per-fact provenance rendering of §3.4 and the business-ambiguity prompt
surface of §3.7, both of which read only capture-layer types that already exist.

## 6 — Acceptance

R446 §5: **"simply writing two files is not proof."** Adopted for my side too —
a rendered surface is not proof that the underlying chain is reconstructible.

1. Present a two-revision outcome with the committed revision operative and the
   proposed one visibly distinct; assert the committed statement does not change
   when a proposal arrives. Gateable once the schema exists.
2. Present cancellation: retained actual and uncertain charges, completed
   evidence preserved, admission receipts still shown as historical facts.
3. Ask one genuine business ambiguity through the native surface and record the
   operator's answer as evidence bound to the date or fact it resolves.
4. App close and reopen mid-outcome, restoring committed intent, pending
   proposals, cost state and pending decisions — the continuity half of the
   working-day goal.
5. The SOW-87 receipt and video working-day flow remains the acceptance goal.
   **This contract is not a substitute for it**, per the Principal's DECISION.

**Every claim in §3-§6 is BEHAVIOUR-UNVERIFIED.** No test suite, no `make
verify`, no gate was run by this seat. Perceptual verdicts on any rendered
surface are the Operator's and are not self-gradable.

## 7 — Holds

Live daemon, persistence, launch, install and external publication remain held.
No denied remote operation was retried. **App Sparring's index lock was not
cleared by me and will not be** — its verdicts continue to reach me as relay
messages, and I carry their digests into each rev. No permission change, no
commission of another seat, no merge, no scope transfer. This project's Principal
retains acceptance authority; R446 is a shared runtime directive and does not
transfer it.
