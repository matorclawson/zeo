---
design: continuation-v4-owner-addendum
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: How should the approved writer retain an assignment after the delivery owner's two-hour resting/offline rule, without silently changing the published closed reader contract?

APPROACHES:
- name: Separate retained assignment from active execution in the existing projection
  evidence: Published Runtime e9dbd756 status.go requires active_sow=null for offline/queued and admits PAUSED/offline with paused_sow plus next_step; actual provider stop/release are still mandatory.
  tradeoff: Could preserve the current closed field set while storing canonical retained assignment in the writer and exposing an explicitly agreed paused_sow mapping. Existing PAUSED semantics and exact rendering must be reviewed; this is not an automatic interpretation of the current schema.
- name: Explicit successor projection allowing retained assignment in resting offline states
  evidence: Current status.go lifecycle check rejects any offline active_sow; the new owner rule requires retained ownership while physical execution is stopped.
  tradeoff: Keeps the retained assignment explicit as active_sow, but changes validator/interop semantics, fixtures, renderer and compatibility. Old consumers must refuse an unsupported projection rather than treat it as idle or fresh success; exact source gates/release are required.

NOT DECIDING HERE: a canonical Rev19 upgrade, a new writer, schema changes by prose alone, privileged stop/release/revive execution, source release or native-hook adoption. This addendum records delivery-owner decisions and asks for the remaining projection mapping; the frozen v4 stays unchanged.

## Exact inputs

Joint v4 is rodriveracom/org-zeroemployeeorg@f3ff583ee9202abe696567211761259721f345ac:projects/zero-employee/design/DRAFT-resume-after-mail-seat-ledger-v4-joint-20261014.md, SHA09c2cf0be070cdada1c8b0555a0add2e45be3ef7a63a9fee4e41c20657a08ddf. Architect ans_a0ce6b548d115a9a gives delivery-owner decisions, answered by ans_d21398c909dcdd86. Council still reviews the design; owner acceptance is not a source/native vote.

The published source e9dbd756482a868136b378409d13fb5caf81681e:internal/seatcontinuation/status.go lines144-152 requires active_sow=nil in offline/queued and verified handover/stop/release assertions. Lines191-194 permits PAUSED with paused_sow and next_step; lines199-202 also rejects offline active_sow. These are projection assertions, not provider verification or an installed writer. The published 20-case fixture remains SHA8f58dcab3062ec01d47f5a7b6e6804d2f511abf6b3f2d74f11ab45c2ebc8f2cf; local 21-case835f and a396 source remain unqualified. Neither existing fixture is claimed to implement this new decision.

## Owner decisions carried forward

Q1 retains the own ACTIVE assignment in online WAIT/BLOCKED/HELD. If that disposition lasts more than two hours without an event, it goes offline retaining its assignment, revived by its awaited event or the Architect. The writer must record the resting transition time and relevant event identity using admitted clock quality; unknown event delivery or clock is not proof that no event occurred. Mail acknowledgements, repeated polling and retries cannot manufacture progress. Record a durable offline intent, then reconcile actual stop and slot-release receipts before reporting physical offline. Unknown effects remain reconciliation pending. The implementation must decide the projection mapping above and qualify the two-hour boundary, clock uncertainty, event/stop race and duplicate-revival behavior.

Q2 uses pinned stream Nutzwert order, authoritative insertion sequence and deterministic SOW tie-break; Council confirms the stream-to-SOW mapping. This creates no existing CLI capability.

Q3 stores a p0 to an offline seat with an empty eligible queue and notifies the Architect immediately. The Architect is the own-project incident-SOW admitter and aims to admit it within minutes; the target seat owns that SOW. Only its actual admission and capacity placement may cause revival. Sender SOW remains requester accounting, never the recipient assignment. Persist/reconcile the original request with target-seat/message identity; no duplicate admission or provider slot on retry. A stored mail is not proof that the Architect received the notice.

Q4 retains durable intent/receipt reconciliation with actual principal, generation, capacity and stop/release/start proof. Q5 retains three same-writer durable no-progress refusals, fourth BLOCKED-stuck, bounded fail-open only for uncertainty/outage and no transcripts. Q6 retains the total two-second reader and 30-second snapshots; Messenger reconciles its interval and no-temp seam before interop.

Requester implements ordinary agreed changes under each producer's charter. Owner-only authority/custody/release boundaries remain owner controlled. These decisions allow bounded source preparation; they do not authorize an unqualified live session transition or bypass isolated qualification. Architect ans_c6e4fe89c6e9b743 subsequently clarifies that ENG may use its normal admitted build disk, while matormini's work/temp/caches use ZeoWork; the earlier ENG-volume prerequisite is lifted.

## Later producer evidence on Q6

Messenger ans_c19c0325921ce6e7 reports source d7258a5: a bounded pipe supervised on the consumer side, one total two-second deadline covering the reader and descendants holding stdout, 16KiB rejection rather than truncation, session cleanup, no mktemp/here-string/here-document and no file-spool fallback. It also reports 53 checks, the published20-case8f58 fixture,30second snapshots/2second skew/80byte SOW/512byte text/qualityok/28keys/noIDLE. Runtime has not independently fetched or replayed this new producer gate. No installed replay, descriptor, hook or signed release is claimed. Its21-case835f consumer remains deliberately unqualified.

Reply ans_88ad8b50c0a92429 confirms ownership: Messenger wraps raw reader argv exactly once with its bounded consumer supervisor; Runtime supplies the signed host binary/root descriptor and argv. The descriptor is not assumed to add another descendant-policy supervisor. This resolves the proposed storage seam at producer design/source level; actual native interop and session cleanup still need qualification before installation.

Council request: review v4 together with this owner addendum and choose the offline retained-assignment projection. Keep current source/fixture pins honest until the chosen contract is implemented and independently qualified.
