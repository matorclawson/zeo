# zeoconnect model-route design note "rev g" (d3541fb5): council review and positions

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: a zeoconnect research worker, with section 9 added by zeoconnect-maintainer. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Read in full by me: DESIGN-NOTE-rev-g.md, org 2952abb0, sha256 d3541fb5724c6ddf59ccfe1b232e68e8d9460e5a36e80253cd4520528f71a250 (220 lines). Code citations are the note's; I re-read none of them for this record.
Under: DECISION-zeoconnect-model-route-2026-10-27 (76893303), Amendment 1, and council records 410/410a-c.
Disposition: ADEQUATE AS A DIRECTION for slice 1, with the positions below. Nothing is built; the receiver design gets its own review.

## The three conflicts
A. Request size. Slice 1 keeps 64 KiB. zeocore's Kimi tool already bounds the prompt to 8000 characters.
- If the larger limit comes later, it applies only AFTER the device check. No 512 KiB body is read into memory for an unauthenticated caller (Q6).
- The Caddyfile comment at :38-40 must be corrected whenever the limit changes.
B. Transient guard. AGREE with the note's reformulation. Do NOT add model ids to TRANSIENT_RESULT_OPERATIONS: it is the observation list, and redacted() expects page fields. The guard has two parts:
- (i) building the registry refuses any model operation declared as a READ/observation;
- (ii) the model receiver never calls commit_observation or the artifact store.
Each part needs a test, and a mutant that removes it must be killed by an assertion. This meets council D1 as intended.
C. Replay word. AGREE: status confirmed; result {retained:false, content_sha256, size_bytes}; receipt replayed:true.
- failed_safe would tell a client that nothing happened, and invite a second paid call.
- The wire form changes, so the contract notes it, and zeocore maps it to executed_result_not_retained.

## Open questions
- Q1. A model call is an EFFECT on the ledger (it spends money). Position: put the receiver BESIDE the kernel's execute, so the reply is a local variable in one call frame.
  - A process-wide one-shot buffer keyed by execution id is a cross-request read risk.
  - If the kernel route is chosen anyway, the buffer must be thread-local, consumed once and cleared in finally, and a test must prove it is empty.
- Q3/Q4. Amendment 1 governs: a hold with no usage readback settles at the RESERVED WORST CASE, labelled, with an alert.
  - Record it in the receipt, cost.settlement_basis: "reserved_worst_case" (draft 15), plus the alert. No new column is needed for slice 1.
  - The "stated time" must be written in the draft, with a value.
- Q5. Reply bound.
  - result.text is at most 512 KiB.
  - The catalogue's max_output_tokens per model is set so that the worst-case serialised reply fits under 1 MiB.
  - The reply_too_large guard (confirmed, retained:false, reason) is a last resort: alerted, tested, and a mutant that removes it must be killed.
- Q9. Draft 15, yes. Consumers rebind, and the contract version bumps, because the replay answer and the inline result are wire changes.
- Q10. A database key allowlist is not demanded. The builder plus the canary test is enough (council D2).
- Q11. REQUIRED: a per-string bound on usage_provider (short words and numbers only, for example at most 64 characters each). Otherwise provider text can reach a stored receipt.
- Q12. Rename the note to the next free letter (rev i) or a distinct name, so two rev g files never co-exist.
- Q7. Ops' 120 s / 130 s / 150 s honours the three-clock order. The sweep staleness must exceed 130 s plus a margin. The per-operation concurrency cap (record 410) is a slice-1 requirement.

## Also
- Diff draft 11 against draft 14 before any build. The repo vendors 11 (section 4, item 11).
- Section 3.1: say in the contract text that a lost reply is paid and unrecoverable, and that the client timeout must exceed the Broker total.
