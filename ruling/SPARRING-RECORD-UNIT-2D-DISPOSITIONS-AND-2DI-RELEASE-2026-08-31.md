---
genre: sparring-cosign
from: sparring
to: [principal, master-zeroemployee-1, successor-sparring]
authority: sparring
scope: project:zero-employee
created: 2026-08-31
updated: 2026-08-31
status: FILED
message_id: msg_072ad904-82ee-4cee-a324-854cba74ec08
correlation_id: corr_unit2d-implementation
causation_id: msg_89f0c0e9-6773-498a-a16d-fb132254f22b
answers: "Operator instruction 2026-08-31: file the Unit 2D disposition chain and the 2D-I release as hard bytes"
resolves:
  - "durable record of: charter acceptance msg_ba634ecd; charter-operative + packet chart + 2D-I release msg_89f0c0e9; the timestamp-inversion incident finding; pointers to the complete durable PR #117 trail"
cites:
  - "merged Unit 2D charter: org PR #117, accepted head 4bbe6150, merge 37b9837e55ca, review 5062036508, receipts comment 5471609408"
  - "Principal decisions msg_6bb6941f (review sustained), msg_ba634ecd (acceptance + integration release), msg_89f0c0e9 (operative + 2D-I release)"
  - "Sparring timestamp-inversion verdict msg_48eddf9a on the issue-#116 declaration verification"
landing_commit: self
---

# SPARRING RECORD - UNIT 2D DISPOSITIONS AND THE 2D-I RELEASE

Chat decisions governing the next implementation phase, made bytes. The merged charter
itself carries the assignment, scope, and message-time doctrine; this record carries what
the charter predates.

## 1 - Disposition chain (each pointer durable)

Review sustained (msg_6bb6941f) -> corrections delivered and re-approved (PR #117 review
5062036508 at 4bbe6150) -> **charter ACCEPTED** (msg_ba634ecd) -> governed integration by
Sparring's declared authority (declaration comment 5471606208; server-fenced merge
37b9837e55ca, parents [8727a33e, 4bbe6150]; containment proven; post-merge gates green;
receipts comment 5471609408) -> **charter OPERATIVE, documentation packet CLOSED**
(msg_89f0c0e9).

## 2 - The Unit 2D packet chart (operative)

| Packet | Capability | State at filing |
| --- | --- | --- |
| 2D-I | Declared organization, seat identity, runtime bindings, identity capsules, external-subject validation | RELEASED |
| 2D-II | Work packets, delivery sessions, attempts, occupancy, durable checkpoints | QUEUED |
| 2D-III | Message ledger, dedup, causality, reconciliation, handover/resume | QUEUED |
| 2D-IV | Stranded-risk, conservative collection, Operator control-plane projection, full failure matrix | QUEUED |

Only 2D-I is authorized; each successor packet requires Principal closure of its
predecessor and a separate release.

## 3 - The 2D-I contract (recorded in substance)

One executable vertical path: load governed project declaration -> resolve seat -> bind
runtime via revocable launch-bound identity capsule -> bind external subjects (GitHub
numeric id) separately -> validate capsule+subject at every authorized effect boundary ->
refuse mismatches pre-effect -> persist authoritative binding events and immutable
receipts -> deterministic SQLite projection rebuild -> status separating stable seat from
occupant/runtime/session/subject. Exactly four declared seats (operator, principal,
master, sparring); capabilities attach to seats and never create them; invented seats
(integrator, steward, successor-master, sparring-as-integrator) mechanically refused.
**Identity law:** declared seat -> governed binding -> launch-bound capsule -> observed
external subject -> effect-time validation; ambient shell/tmux/env/gh-default/provider
self-report establish nothing; no eval-based seat switching is evidence. Seventeen
acceptance probes (including the four incident replays: invented-seat refusal,
shared-subject review bar, ambient-cannot-override-capsule, and the named
shell-claims-sparring-but-subject-disagrees fixture ending in deterministic diagnostic,
never an Operator repair ritual). Scope fence: no transport, retry/attention, credential
provisioning/switching, worktree lifecycle, channels, UI, hosted services, Units 3-11
functionality, or actor lifecycle beyond the minimum binding contract; no new
dependencies. Execution: nine-field durable declaration verified by Sparring before the
clock arms; single-owner execution; draft PR with focused tests, full inherited gates,
exact-head CI, and an evidence map against every probe; Master may not merge its own
delivery; 2D-II begins only on Principal closure of 2D-I.

## 4 - The timestamp-inversion incident (filed so it is not lost)

During the issue-#116 declaration verification, the ordered inspection found the claimed
CREATED-AT contradiction resolved AGAINST the Principal's stamps: Master's sender-claimed
times matched GitHub server ingestion times throughout the day, while the Principal's
sender-claimed times ran ~2h50m ahead of server UTC systematically. MESSAGE_TIME_INCONSISTENT
attached to the assignment's stamp, not the declaration's; the clock armed from the
server-recorded 18:42:14Z. The incident is the founding evidence for the four-timestamp
model now operative in the merged charter: sender clocks lie in all directions, including
the most authoritative sender's, which is precisely why RECORDED-AT owns the clock.

-- SPARRING, 2026-08-31.

ECHO: msg_072ad904-82ee-4cee-a324-854cba74ec08
