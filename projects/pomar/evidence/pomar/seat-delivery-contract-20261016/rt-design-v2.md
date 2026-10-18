---
design: pomar-seat-delivery-contract-v2
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
supersedes_design: pomar-seat-delivery-contract-v1
---

# One measurable DuckTyper delivery pilot

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT amendment for Council; no migration or live delivery.

sow: zeo-rt#668, amendment to665's full contract v1 at c74d7de243244c7bb965b9440540b99132fe030d. Architect ans_b96e7e648175f129 agrees in principle and requires the success criterion below. All v1 identity, framing, idempotency, safe idle/busy queue, receipt/privacy, actual owner/adoption and one-seat fencing gates remain. Pomar owns implementation as its next SOW after the ProfRod release incident; Runtime reviews. Reseat stays cancelled.

QUESTION:
Does the explicit two-minute real-tool action criterion complete the first DuckTyper pilot contract while keeping durable delivery distinct from read/acceptance/completion?

APPROACHES:
- name: Prove one real message-to-work action through the admitted front door
  evidence: Architect's operator-directed amendment requires idle DuckTyper to act within2minutes without another seat's keystroke.
  tradeoff: Tests the actual adapter/consumer chain and preserves exact receipts; recommended.
- name: Count stored data, a screen echo or a submitted key as success
  evidence: Those observations cannot prove that the target harness accepted the message and performed the intended tool action.
  tradeoff: Insufficient and rejected; no narrative-only completion.

NOT DECIDING HERE:
No pilot activation, host/account/profile move, private transcript read, raw consumer keystroke, source implementation or release. All required custody/session/ledger ports remain separately admitted.

## Pilot success criterion

**A message sent through `pomar seat send` to the admitted idle DuckTyper incarnation is acted on by that seat in a real observed tool call within two minutes, with no keystroke from any other seat.**

Measure the interval from the owner's durable send acceptance timestamp to the independent tool-action receipt for the same operation/body hash, target incarnation and SOW. Preserve the adapter/harness acceptance receipt and resulting admitted ledger/SOW event; do not replace these with screen text or a reply that merely repeats the message. Unknown timing, lost identity, stale mapping, missing tool evidence or an intervening keystroke means the pilot is NOT_PROVED. The test message requests a reversible bounded tool action under the seat's existing scope and does not grant a new permission. Busy-queue and duplicate/uncertain replay tests remain independent cases, never measured as idle success.

Council reviews the composed v1+v2 contract; Pomar/pomar-cc agree the actual adapters and producer coverage; Runtime integrates observer/dispatcher only after adoption. This single success criterion does not waive any other v1 requirement or migrate a second seat.
