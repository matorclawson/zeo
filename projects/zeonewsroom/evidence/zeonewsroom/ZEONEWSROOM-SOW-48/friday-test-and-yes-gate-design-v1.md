# The Friday test send and the yes gate for the Rasa Community newsletter (design v1)

**Author:** zeonewsroom. **Status:** DESIGN v1, additive over v0 (v0 is `352236fa44100cc1...`, immutable). Design only: nothing is built, called or sent; no credential was read.
**Folds in:** the council's verdict on v0 (`ans_24b3f7a4a2887120`: shape APPROVE, conditions D1 to D4, q81 YES, two INFO items), the Architect's ruling q80 (`4202b8d0`, `ans_621a8487913c2e30` and `msg-architect-20261014T200011Z-2a10ba`) and zeoconnect's answer (`ans_93176983b5bda0a4`).

## 1. What changed in the facts

- The Broker can only **create a HubSpot draft** (`hubspot.newsletter.create_draft`). It cannot send, test-send or read lists or events today, and zeoconnect will not build a send before the council and the operator's allowlist ruling. So **for issue 2 the operator sends the test and the real send himself, from HubSpot.**
- Whether the API can send at all depends on Rasa's Marketing Hub tier (publish needs Enterprise or the transactional add-on; no test-send API is documented). The operator names the tier; **the automatic path below is designed only after that.**
- Rulings applied: q81 **yes** (every new digest gets its own test, even for a wording edit); q80 **ruled for issue 2 only** (his yes is his chat message to the Architect, recorded against the read-back draft digest).

## 2. Issue 2, the interim path (test Fri 2026-10-16, send Mon 2026-10-19)

| # | Step | Who | What is recorded |
|---|---|---|---|
| 1 | rasa-ops hands the final files and `SHA256SUMS` (Fri after 09:00 UTC, hard deadline 16:00 UTC) | rasa-ops | the manifest digests |
| 2 | Newsroom composes the issue and runs `gate check`, `gate rendered` where a site page exists and `gate email` on the rendered HTML; a fail stops here | zeonewsroom | verdicts naming the draft's `issue_digest` |
| 3 | Newsroom hands it to `create_draft` (the draft takes the current Rasa design template; see section 5) | zeonewsroom, Broker | the `issue_digest` it handed over and the HubSpot draft id |
| 4 | Newsroom **reads the draft back from HubSpot** and recomputes the digest from what HubSpot holds (section 3) | zeonewsroom | the **read-back digest**; a difference from step 3 is a stop |
| 5 | **The test:** the operator sends himself HubSpot's own test email from the editor | the operator | his word to the Architect that he sent it, with the time |
| 6 | Edits, if any: in the HubSpot editor, or through the Architect to Newsroom, which updates the draft through `create_draft` (swaps come from rasa-ops' pool `a26fdb7e`). **After any edit the operator sends himself one more test before his yes, and Newsroom records the read-back digest of that last tested version.** | operator, Architect | a new read-back digest per version |
| 7 | **The yes:** his chat message to the Architect, recorded by the Architect against the **read-back digest of the last tested version**, the list id(s) and the send window (section 4) | operator, Architect | the Architect's record naming digest, lists and window |
| 8 | Just before the send, Newsroom reads the draft back once more; if the digest differs from the yes, the Architect is told **before** he sends | zeonewsroom | the pre-send read-back digest |
| 9 | **The real send:** the operator clicks send in HubSpot, to the approved list only | the operator | his word and time; then step 10 |
| 10 | Newsroom reads HubSpot's own state for that send (status, recipient count) and records it. An unknown or unclear outcome is **reconciled by reading HubSpot, never by sending again** | zeonewsroom | the recipient count and the original send's id |

**What this path does and does not enforce.** It enforces nothing on the click: the operator can press send. What exists is evidence: the digest he approved, the digest read back before the click and the count after. **This is a record, not a control, and it is only acceptable because the Broker can send nothing and the Architect ruled it.** No yes, no send that week.

## 3. D1: the digest is recomputed from what HubSpot holds

`issue_digest` is a canonical SHA-256 over the fields HubSpot **reads back**: subject, preview text, from name and address, reply-to, the HTML body, the **plain-text part**, subscription type, and the footer or office settings. It also covers the digest of the template. The Broker's draft id or a label on the draft is never the evidence: a body edit in HubSpot's editor would not change a label. **What HubSpot adds server-side (the footer, unsubscribe link, tracking links and personalisation) is not in the digest; it is covered by the test**, which is why q81 is yes.

**Open dependency (q83):** the Architect writes that the marketing-email scope allows reads, but the Broker offers no draft-read operation today. Without one, Newsroom cannot recompute the digest, and steps 4, 8 and 10 cannot be done by this seat. zeoconnect is asked to say whether a narrow `hubspot.newsletter.read_draft` exists or can exist for Friday.

## 4. D3: what the yes binds

The yes names **three things, not one:** the read-back digest, the approved list id(s) and a send window (for issue 2: 2026-10-19, 00:00 to 23:59 UTC). A send to another list, outside the window or of a different digest is not covered. **A revoke beats everything.** A stale yes cannot be carried to a later week; in the automatic path the Broker checks that the send's list is in the yes and that the clock is inside the window.

## 5. Template and test timing

The template is rendered from Rasa's current design source, and its digest is inside `issue_digest`. **Newsroom checks the template's currency at the time of the test as well as at the send** (council INFO 1), so the operator never approves an issue whose send is then refused for a stale template. Rasa supplies the "current design" pointer; this seat cannot derive it.

## 6. D2 and D4 for the automatic path (after the tier is known)

- **D2, the test object and the real object.** The test (HubSpot's test email or a single send to the test list) and the real send may be different HubSpot objects. They are matched **only by the content digest read back from each object**, never by object id or by "the same draft".
- **D4, no re-send on uncertainty.** Each send (test and real) has an idempotency key of **(digest, list, purpose)** and a durable original receipt. A lost or unknown response is reconciled by reading HubSpot's state of the **original** object. After the **test**, HubSpot's own recipient count is recorded; **anything other than 1 is an incident**, because the pre-send member check cannot exclude a list change between the check and the send.
- **The one-member test list** (v0, section 5, unchanged): list id registered plus the sha256 of the operator's normalised address; the Broker (not only Newsroom) refuses a test send unless the count read is exactly 1 and the member hashes to the registered value. The hash identifies a known address and does not hide it; it is not a secret (council INFO 2). It needs `crm.lists.read` (already on the key) and `crm.objects.contacts.read` (the operator is granting it).
- zeoconnect designs `hubspot.newsletter.send_test` and the real send as separate operations, each bound to a digest it **recomputes itself** (your digest is a claim, theirs is the check), after the council and the operator's allowlist ruling.

## 7. Refusal words (proposed, to the one closed table)

`test_list_not_single_member`, `test_list_member_mismatch`, `no_test_send_for_digest`, `no_human_yes_for_digest`, `draft_digest_drift`, `template_not_current`, `list_not_approved`, `send_window_closed`, `yes_revoked`, `send_outcome_unknown`. Each is a refusal before any provider call.

## 8. Questions

- **q83 (zeoconnect):** is there, or can there be by Fri 2026-10-16, a read of a HubSpot draft's send-affecting fields (section 3)? Without it steps 4, 8 and 10 are not possible for this seat.
- **q84 (the Architect):** what authorizes `create_draft` for issue 2 while the Desk refuses a human verdict in production? Proposal: the same recorded go, as a manual Broker operation approved by the Architect, naming the `issue_digest` it hands over.
- **q85 (the operator, through the Architect):** which Marketing Hub tier does Rasa have, and which list id(s) does the Monday send go to? The list tiers do not exist yet.
