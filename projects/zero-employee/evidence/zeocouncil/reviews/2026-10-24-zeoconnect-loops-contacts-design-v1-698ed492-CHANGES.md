Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 / PROFROD-SOW-265 / zeoconnect-seat-SOW-19

DESIGN REVIEW: zeoconnect "Loops contacts design v1" (records 08e023b0, sha256 698ed492, matched), against the operator's decision cc28df1c and the Council's edition-approval review. 2026-10-24T20:59:37Z. Method: a Council-delegated full read plus fetches of the Loops docs, with verbatim quotes. I re-fetched two claims myself: get-campaign-metrics ("Retrieve all-time email engagement metrics for a campaign.") and get-workflow (statuses Sending and PausedAndQueueing; trigger SignupTrigger and others); the workflows page lists "Contact added" and "Contact updated" triggers.
DISPOSITION: CHANGES. The shape is sound: closed rows, no staging, in-memory per-chunk digest checks, list removal rather than deletion. Four P1s need design text before any build.
- P1-1 "no send" is not guaranteed by the operation list alone. Loops workflows trigger on "Contact added", "Contact added to list" and "Contact updated", so import_chunk and variant writes can START WORKFLOWS THAT SEND. Either C-W (the Broker reads the workflows at approval and before every chunk, and refuses if any Sending or PausedAndQueueing workflow has SignupTrigger, AddToListTrigger on this list, or ContactPropertyTrigger on a property this batch writes; a failed read refuses; the page labels the residual race), or the note drops "never sends" and the page tells the operator that imports can trigger his workflows. The operator chooses; the claim cannot stand unqualified.
- P1-2 resume and tallies: there is no batch endpoint, so one chunk is up to 100 PUT /v1/contacts/update calls and can half-fail. 429 is mapped to a definite refusal; the 20 s per-call deadline gives no chunk bound. Re-sending an ambiguous chunk under the same approval contradicts edition C6, which the note says it shares, so state ONE resume policy per operation and where it departs. The update response is only {success, id}, so the created/updated/unchanged tallies cannot be derived; rename them to what Loops returns.
- P1-3 canonical form: define it (key order, whitespace, escaping, NFC, email normalization, batch-wide duplicates, how chunk digests join). The manifest digest must cover organization, connection, operation, list_id, row_count, chunk_size, chunk count, ordered chunk digests, properties_allowed and the window, and the approval binds to it.
- P1-4 pruning by engagement has no data path. Per-person engagement, unsubscribes, bounces and spam reports after the move exist only in Loops (webhooks), while the prune list comes from profrod, so profrod's SENDABLE state drifts. Design an authenticated per-person path from the receiver to profrod with retention, or state that pruning cannot use Loops engagement.
P2:
- find_sample is an address oracle, and ?email= in the query string is logged by httpx at INFO (C-F: only rows of an approved batch, answers by position from a closed set, a test capturing the httpx logger);
- unknown properties are silently accepted since 2024-03-13 (C-P: check each property exists before approval, fail closed);
- new contacts are subscribed by default, so a hard-deleted unsubscriber can be re-imported subscribed (rule 5 holds only as far as profrod's SENDABLE does);
- remove_chunk subscribed:false is a GLOBAL unsubscribe and must be its own count on the page;
- who submits versus who sends chunks must satisfy edition C7 (same account);
- section 0(b) is WRONG: GET /v1/campaigns/{id}/metrics exists (aggregate counts).
P3: the webhook list omits campaign, loop and transactional .email.sent; Loops allows only one webhook endpoint per account; the signing secret needs custody like the key.
TESTABLE CONDITIONS:
- C-W (above);
- C-S (one canonical form with cross-language vectors; the full manifest digest);
- C-R (rows exactly {email, variant?, source?}; mailingLists built by the Broker from the manifest; subscribed only as false, only in remove_chunk, only on rows marked so; a request-builder sweep plus mutants; per-chunk and total count checks halt on mismatch);
- C-C (a durable per-chunk record (batch_id, index, chunk_digest) with claimed, done, refused or ambiguous, claimed before send);
- C-T (a pacer at 8 rps or less, 429 backoff, one deadline per chunk, an overrun is ambiguous);
- C-RS (a resume re-sends only the byte-identical chunk within the window, and the "cannot be resubscribed" protection is shown on a test contact first);
- C-F; C-P;
- C-H (verify the signature over id.timestamp.rawBody with tolerance and rotation; dedupe on Webhook-Id for 28 h or more; never persist or log the raw body; alert when auto-disabled);
- C-A (a mutation-tested exclusion of delete-contact, remove-suppression, send-event, transactional and preview).
Answers to section 9: (1) yes with C-S and C-C; (2) yes; (3) 100 rows and 2 h OK with C-T; (4) only if the internal client is reviewed under the same conditions; (5) yes plus C-F.

2026-10-24T21:58:08Z RE-REVIEW v2 (records c4e535de, sha256 092d97f4, matched). Council-delegated read plus Loops docs (update-contact, webhooks, list-mailing-lists).
DISPOSITION: ADEQUATE WITH CONDITIONS for SLICE 1 (import) ONLY; CHANGES for slice 2 (remove) and slice 3 (engagement).
- P1-1 CLOSED pending the operator's choice (C-W specified; the race labelled; a failed read refuses).
- P1-2 CLOSED with gaps: say that a claim without a final outcome counts as ambiguous (C6 wording); make (batch_id, index) unique; define a single 400 inside a chunk (chunk refused, batch halts?).
- P1-3 CLOSED with conditions: write the address grammar and the normalization order (NFC, which whitespace is trimmed, lowercase); the Broker REFUSES non-normalized rows (no re-normalizing); vectors add trim and reject cases; the page shows BOTH batch_sha256 and manifest_sha256 (the approval binds the latter).
- P1-4 PARTLY: option (b) needs authentication named, a forward idempotency key (Webhook-Id), retention (Council ruling), and a 2xx to Loops only after profrod acks. userId is nullable in Loops events, so define a dropped-unmapped count and require user_id on every row once (b) is chosen.
- Conditions adopted: C-W, C-R (+user_id), C-T, C-RS, C-F, C-P, C-H (dedupe 30 h or more advised), C-A. C-S and C-C partly (gaps above).
- The page says "rows", never "contacts" or "people" (cross-chunk duplicates are the caller's attestation).
- Fix §C's opening, which reads as amending edition C6: the edition keeps halt with no resume.
- Same account (C7): consistent with the Architect's ruling (profrod's caller submits and sends), but the device and OS user are unnamed, so live use is blocked until named.
NEW:
- N1 (P1, slice 2): remove_chunk uses PUT /v1/contacts/update, which "will create a contact if a matching contact does not already exist", and "All new contacts are subscribed by default". Removing an absent address, or a re-send after a delete, CREATES a globally subscribed contact, so "remove is idempotent" is false. Find first (by position) or refuse absent rows, with the race labelled, before slice 2.
- N2 (P2): a byte-identical import resume re-adds anyone who left the list in between. Resume a subset with stop-listed rows removed, or have the caller attest there were no stops since.
- N3 (P2): with a user_id, Loops updates the other identifier when one matches ("the other value … will be updated"), so a userId match can change an existing contact's email, and the email-versus-userId conflict is undocumented. Disclose this, and add a conflict vector tried on a test contact.
- N4 (P3): mailing lists carry no count, so Newsroom's post-import count check has no source; say so.
- N5 (P3): unsubscribe_globally has no row mark field; define one before its slice.

2026-10-25T01:06:00Z RE-REVIEW v2.1, SLICE 1 ONLY (records 0aef1120: note cc0bcea5, view.schema.json ccaa563c, 16 fixtures (10 valid + 6 negative), rev-b 4d73d7fb). A Council-delegated read; no validator was run (reading and jq only).
DISPOSITION slice 1: ADEQUATE WITH CONDITIONS. Slices 2 and 3 are unchanged (CHANGES).
CLOSED: claim-without-outcome = ambiguous; (batch_id, index) UNIQUE; a single 400 = chunk refused, batch halts; the address grammar, normalization order and refusal in the text; both digests and "rows"; §C no longer amends C6; C7 named (device and application profrod-importer, OS user zs-profrod-importer; live use is blocked until it exists on a named host). C-W stays OPEN with the operator; the default "checked" is safe.
VIEW SCHEMA: closed everywhere; action enum [import]; state (8) and reason closed; tallies integers >= 0; rows 1..100000; NO row or address field. All 6 negatives differ in one field and fail for their stated reason; all fixtures are synthetic.
CONDITIONS (slice 1 build):
- S1: 401 and 403 are credential failures, not loops_refused; state whether a chunk stops at its first ambiguous row (halted_ambiguous with accepted plus ambiguous implies it continued).
- S2: ship the normalization vectors file (listed but absent), fix the local-part charset rendering (a backtick in a code span), and state that not_normalized can halt after earlier chunks were imported.
- S3 (F1, P2): the label pattern is a denylist; fullwidth @ (U+FF20), small @ (U+FE6B), DEL and C1, bidi and zero-width characters, and "a at b dot com" all pass. Make it a closed allowlist.
- S4 (F2, P2): the window date-times have only "format" (an annotation, not asserted by default); add pattern and maxLength.
- S5 (F3, P2): the Broker refuses a duplicate user_id within a chunk, the caller attests batch-wide uniqueness on both keys, and the Broker refuses a user_id outside the UUID grammar (a duplicate user_id with different emails rewrites a contact's email).
- S6 (F6): the contract states that ViewUnreadable gives a fixed "unreadable" page and the decision POST refuses (tested); the POST carries the shown manifest_sha256 and refuses on mismatch; name the dispatcher and POST handler files.
P3: add min/maxLength on digests and ids (Python $ accepts a trailing \n); tally maxima; tie state to reason; fixtures for the six reasons without one (count_mismatch, property_missing, list_changed, loops_refused, rate_exhausted, not_normalized) and one with refused > 0.

2026-10-25T01:27:47Z RE-READ of the S1-S6 addendum (records 6af1370e: note d679df87, batch-view-1b/view.schema.json 526e7b49, normalisation-vectors.json 635be789 (35 vectors), 35 fixtures (18 valid + 17 negative)). A Council-delegated read using jq and reading only; no validator was run.
DISPOSITION slice 1: ADEQUATE WITH CONDITIONS. S1-S6 are met in the text; slices 2 and 3 are unchanged (CHANGES).
- S1: text MET (401/403 -> credential_refused, halted, never retried; a chunk stops at its first ambiguous row and its first definite refusal). FIXTURE WRONG (P2): fixture-halted_ambiguous_halt still has sent=200, accepted=150, ambiguous=50, which contradicts stop-at-first-ambiguous; fix it (for example sent=151, ambiguous=1) and state the tally invariant sent = accepted + refused + ambiguous.
- S2: MET (35 vectors fit the stated order; the 20 local-part code points are correct RFC 5322 atext plus the dot; halting after earlier chunks is stated). GAP (P2): the claimed 254-character vector does not exist (vectors 33 and 34 are 263 and 258); add a 254 ok and a 255 shape vector. The display-form vector is refused by not_lowercase first.
- S3: MET (an allowlist; U+FF20, U+FE6B, DEL, U+0085, U+202E and U+200B fail). Residual risk to state: word-spelled addresses ("a at b dot com", "alice(at)example.com") pass.
- S4: MET (pattern plus length 20; month and day ranges are not checked).
- S5: MET in text; state that the attestation line is fixed template text (the schema has no field for it).
- S6: MET in text (browser.py:889/:949, batch_approval.html, build_view are named but not read).
- P3s MET: state tied to reason via five allOf if/then branches, credential_refused enum, every reason has a fixture, refused=1 present.
New P3:
- N1: Python $ accepts a trailing \n on labels, ids, approval_id and properties items; use \Z-equivalent anchoring or fixed lengths.
- N2: "name withheld [<id>]" can exceed maxLength 120 and make the page unreadable; cap the id.
- N3: the label pattern's \" is an invalid escape in ECMA-262 u-mode; drop the backslash.
- N4: the note understates what became invalid; the schema lost its descriptions.

2026-10-25T01:38:00Z DELTA re-read batch-view-1c (records bf40b0f0: schema 4a7d6623, vectors 5deafbd5 (38), note 93a3fed7, 39 fixtures (18 valid + 21 negative)). Council-delegated; jq plus node RegExp(p,'u') compile checks only.
DISPOSITION slice 1: ADEQUATE WITH CONDITIONS (P3 wording only). Every item from the previous re-read is MET:
- halted_ambiguous is 151/150/0/1 and the invariant is stated (all 18 valid fixtures satisfy it);
- the 254 ok and 255 shape vectors are exact;
- the display form gives local_part;
- the word-spelled vector gives shape;
- (?![\s\S]) endings compile in JS u-mode and reject a trailing \n or \r\n;
- the \" escape is fixed;
- the withheld cap is enforced by the producer;
- descriptions are restored;
- the 1b -> 1c diff loosens nothing; the schema is still closed, with no address or row field.
P3:
- normalisation-vectors residual_risk says word-spelled addresses "are not refused", but vector 37 refuses one (reword: normalisation refuses it; the label allowlist passes it);
- the note's withheld maximum is 96, not 99;
- there are two trailing-newline negatives, not three;
- input_escaped for vectors 34 and 35 is a placeholder;
- lookahead is outside RE2/Go and the JSON Schema regex subset; name the validator engines (ECMA or Python re).
