---
genre: sparring-cosign
from: sparring
to: [successor-sparring, master-zeroemployee-1, master-org]
authority: sparring
scope: project:zero-employee
created: 2026-08-29
updated: 2026-08-29
status: FILED
answers: "Operator instruction 2026-08-29: file all recent Principal communications and seat protocols so a successor Sparring can reconstruct everything from bytes"
resolves:
  - "consolidated seat record: in-force protocols, standing review contracts, the incident timeline with durable pointers, and the seat's method lessons"
cites:
  - "zero-employee PR #30 comment trail (protocol/incident record), PR #33 comment trail (enforcement + item-2 audit)"
  - "org filings: SPARRING-COSIGN-ZERO-EMPLOYEE-UNIT-2C-SEQUENCE, -UNIT-2D-SEQUENCE, -OPERATOR-CONTROL-PLANE-UNIT-2D, -TRIPWIRE-PRINCIPAL-SCOPE, -BRANCH-DURABILITY-TRIPWIRE, -FAUST-DECISION-BRIEF; SPARRING-VERDICT-RULING-AMENDMENT-GATE, -FILE-VERDICT-CONTRACT-UNITY; SPARRING-FINDING-LOCATE-STREAM-WRONG-CHAIN-TAIL; SPARRING-CHALLENGE-GIT-SOW-ORG-ARCHITECTURE-DOSSIER (all 2026-08-27..29)"
  - "RULING-379, RULING-391, RULING-394, RULING-399; go-migration-governance SOW-03 and SOW-04"
landing_commit: self
---

# SPARRING SEAT RECORD - PROTOCOLS, CONTRACTS, AND LESSONS (2026-08-29)

A successor Sparring must be able to run this seat from this file plus the cited bytes.

## 1 - Protocols IN FORCE (Principal-decided, exercised live)

- **Envelope** on all governance messages: FROM / TO / AUTHORITY / MESSAGE TYPE / SUBJECT.
  Unattributed or ambiguous boundary-affecting messages are HELD, not executed. `Decision:`
  implies nothing about authority; Master cannot reverse Principal. (Exercised: the Unit 2D
  reversal was held one round, attributed to Master, reclassified as proposal - the hold
  prevented a forked unit ladder.)
- **Occupancy states**: every occupied seat is ACTIVE / PAUSED / BLOCKED / ENDED; PAUSED
  and BLOCKED carry reason + next-wake; undeclared occupancy is AT_RISK.
- **Evidence clock during ACTIVE windows**: template heartbeat every 60 min (work packet,
  local HEAD, remote checkpoint, files changed, last passing command, blocker, next
  bounded action, expected-checkpoint-by, needs-operator-decision); push every 120 min.
  Confirmations, promises, estimates, and queue restatements are NOT evidence and get no
  reply. Ladder: 60' wake-up -> 90' AT_RISK -> 120' STALLED -> 30' cure window
  (cures: PUSHED with specifics / BLOCKED with specifics / PAUSED-ENDED with disposition).
  At STALLED Sparring reports and never adopts; re-seating is the operator's act.
  60/90/120 are the initial human-operated policy profile, Unit 5 makes them governed.
  Active-window scoping: sleep, CI waits, and declared pauses generate no findings.
- **Byte durability**: hold verdict REQUESTS until a checkpoint is coherent; never hold
  implementation BYTES for presentation neatness. WIP pushes to draft PRs are free,
  labeled, non-reviewable.
- **Filing discipline**: every verdict, challenge, and material observation gets org bytes
  (worktree -> ruling/ -> PR) in the same turn. A cosign in chat is not a cosign; a
  non-goal in a sandbox is not recorded.
- **Interim rules**: shared-directory `zeo work` output untrusted (resolve by exact path +
  frontmatter; `declared_sow` listing more than the requested stream = distrust `latest`);
  file-verdict artifacts preserved verbatim with the lint limitation reported, never
  hand-edited or laundered.

## 2 - The incident timeline (each with durable pointers)

1. **8-hour unverifiable gap** (prior Master) -> wake-up -> Principal work-packet/heartbeat
   protocol -> byte-durability doctrine correction (PR #30 comments 5462234497, 5462344449).
2. **PR #30 operator-exception merge** at WIP head 65cc658 by rodriveracom -> disposition:
   lawful integration, NOT Unit 2C completion (comment 5462770006) -> operator control-plane
   design -> Unit 2D purpose settled (org PR #94).
3. **3h11m stall** (same Master) -> STALLED finding (PR #33 comment 5464436964) -> 30-min
   cure window anchored (5464448500) -> honest PAUSED/ENDED cure accepted (5464452421) ->
   remote handover SOW-04 (org branch master/unit2c-item2-handover-20260829, 9394f36d) ->
   re-seat -> successor Master delivered item 2.
4. **Item-2 semantic rejection**: first completion claim rejected by Principal at byte level
   (six deficiencies, the core one at github.go:166 - stale review + boolean instead of
   selected latest evidence); corrected and closed at PR #33 head 2a4a7ca (audit verdict
   comment 5464660601).

## 3 - Standing review contracts (what the successor holds heads to)

- **Unit 2C coherent-head review (PR #33 successor packet)**: SOW-03 gate list; the
  RULING-391 nine-point tripwire contract; three-stage merge-settings model (authorize ->
  single-use prepare receipt -> structural certification; settings mutations probed at each
  stage; squash-in-microwindow refused by shape); receipt consumption = the certification
  record keyed by prepare-receipt ID (idempotent-same, refuse-different, crash variant);
  provider-clock window issued_at <= merged_at <= expires_at with skew diagnostic; four CLI
  verbs each one-effect with refusal-no-effect and crash/partial-JSON suppression; F1-F4
  dispositions incl. latest-SUBSTANTIVE-decision derivation (submitted_at authority, ID
  tiebreak, comment-no-launder, DISMISSED substantive, ambiguity fail-closed); merger ==
  session author documented as Unit 2C compatibility policy; full migration-surface
  regression beneath.
- **Unit 2D charter review**: acceptance gate from the operator-control-plane decision as
  spine; the four sharpenings (single review-derivation by call; approve-verb
  separation-of-duty edges; pre-Unit-4 inbox as labeled bridge; scope-creep watch);
  produce-validate-persist on all filing surfaces (file-verdict contract unity); state-model
  correctness amendment (attempts/deliveries/integration/transport separated) BEFORE
  implementation; charter filed ONCE.
- **Nine architecture rulings** (from the Git/SOW/org dossier): reviewed one at a time when
  filed; grounding data in SPARRING-CHALLENGE-GIT-SOW-ORG-ARCHITECTURE-DOSSIER (7
  multi-identity dirs; sow_repo 5+ conventions; 68 genre-less ruling files); mandate-vs-SOW
  authority tiebreak must be ruled; transport-acknowledgement labeled INTERIM.
- **Org tooling packet**: locate_stream fix per merged PR #93 contract (five acceptance
  cases + Principal's mutation proof); genre-dispatch charter (six grounded observations).

## 4 - Method lessons this seat paid for (successor: start here)

1. **Trace the wiring, not just the endpoints** - three falsified premises in one day
   (hook-scope SOW-01, its corpus-scope fix, the ruling-amendment gate request) all fell to
   reproduce-through-the-installed-path.
2. **Audit assertion semantics and return paths, never case names** - the item-2 miss:
   seven correctly-NAMED test cases ratified the wrong provider contract; this seat
   credited them and praised the defect's diagnostic code. Descend to what is returned and
   what is asserted.
3. **Verify claims at the moment they become checkable; measure activity by push events.**
4. **Hold unattributed boundary changes for one round** - cheap, and once decisive.
5. **Own errors in filed bytes** - this seat's supersessions (Rev 3->4, Rev 5->6) and
   verification-depth accounting are all durable; the correction chain is the credibility.

## 5 - Ledger at filing time

Unit 2A complete; 2B complete (80c4971); 2C incomplete - PR #33 draft at 2a4a7ca, item 2
closed, items 3-4 next of the 9-item packet, then stage-3 consumption, verbs, matrix,
evidence pack; 2D adopted + gates Unit 3, charter owed (once); Unit 3 BLOCKED. Sparring
PRs open at filing: org #94, #95, #96, plus this one. GitHub identity of this seat:
profrod-ai; relay unregistered (undeliverable); durable artifacts are GitHub reviews,
PR comments, and these filings.

-- SPARRING, 2026-08-29. Everything a successor needs is now bytes; the session is
disposable, the seat is not.
