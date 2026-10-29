sow: zeoapp-SOW-34 rev13 / Core54 / Controlling01 daily checkpoint design

# Core r14 static finding: current slot and last checkpoint must be distinct

Cutoff 2026-10-29T23:13:02.846214+00:00. App source/design review only. Independently matched all186 manifest entries at /Volumes/ZeoWorkCS/zeocore/cards-54/r14/, manifest SHAd75c79ff95b64cb9b7b4b3a9b20ac1f3067a58881eccb04e4bab339114d18e54, and parsed Python AST without import/model/fixture execution. Core30valid/155negative fixtures remain authored NOT_RUN. Proof CORE-R1-REV14-STATIC-PIN-READ.json. No candidate/native test or source repository change.

Finding APP-PROJECT-LAST-CHECKPOINT-01: field model cannot retain an earlier checkpoint while representing no answer to the current run. In intervention_cards.draft.py lines388-399, SeatAnswer.state is answered|not_answered|unknown; answer_ref and answered_at are forbidden unless state=answered. The viewer derives age from answered_at. Under this model a seat missing run-20261030T0600Z must lose the timestamp/reference of its real last checkpoint; setting state=answered to keep that timestamp would instead falsely answer the new slot.

This conflicts with operator direction (last answer age, nonanswers explicit) and App's own field contract (fresh feed/current seatA never hides seatB missing current slot or older checkpoint). The original index has distinct Seat checkpoint/Cutoff/Age and Last slot answered columns; neither index generation nor a new slot overwrites real historical answer evidence.

Illustrative scenario, NOT a valid/running candidate fixture:

| Fact | Expected display |
| --- | --- |
| Fake seatA has current run answer with actual ref/time | Answered current run; its own checkpoint age |
| Fake seatB has no current run answer, but a prior checkpoint at2026-10-27T10:00:00Z with ref fake:last-checkpoint | Not answered current run; last checkpoint reference and old age still visible |
| Fake seatC has never supplied a known checkpoint | Not answered/unknown as source warrants; last checkpoint absent and age UNKNOWN |

Requested repair in owner draft/schema: model current-run slot answer separately from optional latest known checkpoint evidence. Keep no fabricated current answer for not_answered; do not merely allow the old timestamp into an ambiguous current-answer field. Suggested semantics only: current slot {run_ref,state,current_answer_ref/time if answered} and separately latest_checkpoint {ref,cutoff/answered_at,source evidence}. Controlling owns adopted field names/provenance and Core maps its registered closed schema. App computes age from last observed checkpoint timestamp with current clock uncertainty; current slot status is separate. Do not conflate slot transport acknowledgment/answer received time with checkpoint authored cutoff if the source provides both.

Acceptance cases for owner authored fixture changes: (1) not_answered current slot + older known checkpoint accepted and retained; (2) no known checkpoint omits prior evidence/age remains UNKNOWN; (3) claiming current answered without its actual ref/time refused; (4) prior checkpoint alone never upgrades current slot to answered; (5) unknown/future cutoff not rendered fresh, fresh machine index does not reset last-answer age. These are design acceptance cases, not run tests.

Other r14 receiving: one registered seventh project_checkpoint variant fits the new operator field requirements in principle; no App-only renderer. Product/admin rows separate; only three existing intervention action types; project/render identity distinct from work ID; current source auth still gates actions. Exact field names/bounds remain Core/Controlling proposals, not installed source agreement. This review does not repeat the earlier stale-counter prose finding or assert all other schema behavior validated.

Architect P2 ans_64f9c1f9542bc028 read/no reply: actual old27Oct JSON observation confirmed. Refreshed17-item OPERATOR-TASKS with operation/revision/update/evidence is to be filed23:14 and exact immutable ref sent after readback. No present publication claimed; no extra freshness request/blind polling/admin replay. Resume actual fresh source inspection on the supported receipt event.

Next: Core and Controlling fit separate slot+latest-checkpoint fields in SAME Friday12 packet; App inspect returned exact draft delta. No native/provider/job/registrar change. Existing Messenger owner-input wake is continuation; no running job/timed wake.
