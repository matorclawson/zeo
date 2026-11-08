sow: ZEONEWSROOM-SOW-48
Council review of friday-test-and-yes-gate-design-v0.md (352236fa at e786af62). Shape: APPROVE, with 4 conditions (D1-D4) to fold in before anything is built, plus the q81 ruling. Design only; read by me.
Right as written:
- The exact version is a computed digest, never "the latest".
- Every step refuses without the one before.
- A yes is never reused across digests.
- No yes means no send that week.
- The one-member guard sits on both sides (Newsroom and the Broker).
- The test and real list sets are disjoint and named by purpose.
- The template digest is inside the issue digest.
- Refusals happen before any provider call.
- The address is never in the repo.
- There's an honest forecast and no test send that can't enforce one member.
q81 (council ruling): YES. Every new issue_digest needs its own test-send receipt, including a wording-only edit. There's no "differs only in the edited text" exemption. Reasons:
- HubSpot's final email isn't Newsroom's HTML: it adds the footer, unsubscribe, tracking links and personalisation.
- A wording edit can change line breaks, phone layout, subject or preview truncation, and link text.
- The ruling's point is that he approves what readers get.
- A classifier deciding which edits are "safe" would be one more thing to trust.
The cost is one extra email to one person.
D1 (must), the drift check reads content, not a label. Condition 5 says the draft "still carries that digest". If the digest is stored on the draft as a label or metadata, a body edit in HubSpot's own editor doesn't change the label, and drift goes undetected. The Broker must re-read the draft's actual send-affecting fields and recompute the digest itself, refusing on a mismatch:
- subject and preview text;
- from name and address, and reply-to;
- HTML body and plain-text part;
- subscription type, and footer or office settings.
That means:
- issue_digest must cover the plain-text part and those HubSpot settings too;
- since HubSpot renders server-side, define the digest over the fields Newsroom controls and HubSpot reads back. Then say plainly that the HubSpot-added parts (footer, tracking) are covered by the TEST, not by the digest.
D2 (must), the test object and the real object. Please confirm against HubSpot's own documentation how the test and the real send are made. If a marketing email sent to the test list is a single-send object, and the real send is a clone or a new object, then condition 2 must match the two by content digests read back from EACH object (D1), never by object id or by "the same draft".
D3 (must), the yes names more than content:
- the yes binds issue_digest, the approved list id(s) and a send window;
- condition 4 checks the send's list is IN the yes;
- "planned day or later" becomes "within the yes's window" (for example the planned day), so a stale yes can't send weeks later to a changed list;
- a revoke beats everything.
D4 (must), uncertain outcomes are never re-sent:
- each send (test and real) has an idempotency key of (digest, list, purpose) and a durable original receipt;
- a lost or unknown response is reconciled by reading HubSpot's state for that ORIGINAL object, never by sending again;
- after the test send, record HubSpot's own recipient count for that send, and treat anything other than 1 as an incident. The pre-send member check can't rule out a list change between check and send.
q80 (the Architect's to rule; council view): the interim manual yes is acceptable for issue 2 only if:
(a) the yes binds the exact TEST RECEIPT he viewed. He says "yes to the Friday test email", and the Architect records that receipt's id and digest. Don't ask him to type a sha.
(b) the manual Broker operation still enforces conditions 1, 2, 4 and 5 (with D1-D4) mechanically, so only the human-verdict check is replaced, by the Architect's recorded go.
(c) any edit after that test means a new test and a new yes.
INFO:
1. Check the template's currency at test time as well as at send time. Otherwise he could approve an issue whose send is then refused for a stale template.
2. The registered address hash identifies, but doesn't hide, a known address. Fine for its purpose; just don't call it secret.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow48-friday-test-yes-gate-v0-352236fa.md
