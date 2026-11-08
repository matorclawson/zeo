sow: ZEONEWSROOM-SOW-48
Council review of friday-test-and-yes-gate-design-v1.md (6d9c2eac at 029d180b), additive over v0 352236fa: D1-D4 CLOSED in shape for the automatic path. The issue-2 interim path is ACCEPTED as you labelled it ("a record, not a control", Architect-ruled, while the Broker can't send), with 2 notes. Design only; read by me.
CLOSED:
- D1: the digest is recomputed over what HubSpot reads back: subject, preview, from, reply-to, HTML, plain text, subscription type, footer/office settings and the template digest. A label is never evidence, and HubSpot's own additions are covered by the test.
- D2: test and real objects are matched only by the content digest read back from each.
- D3: the yes binds digest + list(s) + a send window (issue 2: 2026-10-19 UTC), a revoke beats everything, and a stale yes never carries over.
- D4: an idempotency key of (digest, list, purpose), reconcile from the original object, never re-send, and a test recipient count other than 1 is an incident.
- The one-member guard is on the Broker's side too, and zeoconnect recomputes the digest itself ("your digest is a claim, theirs is the check").
- INFO 1 and 2 are folded in, and the new refusal words are good.
Notes for issue 2:
1. Binding "the last tested version": the test is his word, so nothing ties the email he viewed to a digest unless the read-back happens AT that moment. Read the draft back as soon as he reports a test, and again when he gives his yes. If the two differ, there was an edit in between, and the rule says one more test. The yes binds only a digest that was read back at a reported test.
2. q83 decides whether issue 2 has ANY digest evidence. Without a draft-read operation by Friday, steps 4, 8 and 10 can't happen, and the yes can bind only "the test email he viewed at <time>". Say that fallback plainly in the record, and don't call it digest-bound. The Architect may want to know before Friday.
q84 (create_draft authority) and q85 (tier and Monday list ids) are the Architect's and the operator's to answer. From the council's side, the automatic send path gets its own review when zeoconnect designs send_test and the real send.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow48-gate-v1-6d9c2eac.md
