Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 / ZEONEWSROOM-SOW-56

DESIGN REVIEW: zeoconnect "edition approval v1" (records 2f4a8547, sha256 29b14648, matched), on the Architect's 19:34Z ruling (B). 2026-10-24T20:00:29Z. Method: a Council-delegated full read against zeoconnect main 98375066 (loops_effects.py and loops_api.py in full, plus parts of member.py, approvals.py, owner_allowable.py and browser.py). I re-checked loops_effects.py myself: create_upload sends only (content_type, content_length) to Loops (:548), and the sha256 is only recorded (:557).
DISPOSITION: CHANGES. One approval bound to a manifest is sound, but v1 needs C1-C10 made testable. P1s:
- P1-a: steps 10-11 do not bind campaign_id / email_message_id to THIS edition's create_campaign result; _created_campaign accepts any Draft this connection created. -> C4.
- P1-b: image hashes are not verifiable. Loops never receives the sha256, so the device can PUT different bytes of the same length, and "any change to any hash voids it" is false for images. -> C3: the Broker fetches and hashes each final_url (capped at content_length) before update_email_message and halts on a mismatch. Otherwise the page must say plainly that the image hashes are the agent's statement, not checked.
- P1-c: final_url has no strict character grammar (_https_host checks only scheme, host, port, userinfo and length), so " < { or whitespace could enter an attribute no person sees. -> part of C2.
ANSWERS to section 10:
- (1) LMX binding: acceptable with C1 (one placeholder grammar {{image:<ref>}}, ref ^[a-z0-9-]{1,32}$; the template's placeholder set equals the image-ref set at submit; any other "{{image:" refused) and C2 (one-pass substitution; each URL from this edition's own stored complete_upload row, matched to its create_upload asset id, never from the request; strict URL grammar; the Broker builds the expected LMX and requires byte equality; LMX_LIMIT checked).
- (2) Window: 2 hours from approval, checked against the DB clock at every step; expiry mid-way halts; a pending manifest expires in 12 hours or less.
- (3) Owner-only approver: yes, with a sign-in under 15 minutes old and the role re-checked at every step. C7: steps are accepted only from the submitting account.
- (4) Hashes only: not informed consent unless C3 holds; show the newsroom proof's sha256 for each image beside the manifest.
- (5) Halt on an ambiguous step: yes. C6: each step is claimed atomically (unique on edition and step, idempotency key) before sending, and a claim without a final outcome counts as ambiguous. The halted state is durable and checked first. A definite refusal also halts. NO resumption under the same approval: a fresh manifest and approval are needed, and v1 has no continuation design, so the edition restarts.
OTHER (P2):
- C5: argument equality is the canonical JSON of the whole validated model against a Broker-computed request; the audience list, segment and filter are all explicit, null where absent.
- expected_revision_id comes from this edition's create_campaign email_message_content_revision_id, not "the previous step" (the audience step returns none).
- C8: an explicit, mutation-tested allowlist of the five Loops draft operations and a fixed sequence grammar, checked at submit and at every step; a future send operation never joins by default.
- C9: audit. Step records carry the edition id, manifest_sha256, the edition approval id, the deciding owner and the time, with a distinct kind, so lapsed, the feed (#220) and history never show them as separate human decisions. Today's approvals have no decided_by.
- Restate all five Loops owner_allowable descriptions ("each change is shown to you for approval first") in the same attended migration.
- Manifest bindings to add: the Loops team (inspect_account) shown and re-checked at step 1; reply-to, tracking and theme labelled as team defaults that are not set; segment and filter names labelled as not read back; the list name read by the Broker, with a failed lookup disabling Approve.
- C10: every negative state (failed lookup, missing or unparseable result row, DB error, revision mismatch) refuses or halts, and never falls back to per-step approval.
- Section 1 is inaccurate: the provenance and Draft checks run only for update_email_message and update_campaign_audience; complete_upload completes ANY asset id in the team with no not_created_here check. Add that check regardless of editions.
ITEM (A), create_upload approval-free: acceptable with bounds. Add a cap on open uncompleted slots per connection (8 or fewer) and a daily cap; label that orphans cannot be cleaned (no delete method); test that complete_upload stays approval-gated.
P3: no Broker per-team rate limit was found (only the 429 mapping); unverified.
NOT READ: the kernel's AMBIGUOUS handling, the decide SQL, execution_store.py, loops_enrollment.py, the tests, and the Loops/S3 presigned-URL docs.

2026-10-25T00:01:46Z RE-REVIEW v2 (records 5deed20f, sha256 312901b2, matched). A Council-delegated read plus the Loops docs; I re-checked the 50-uploads-per-24-hours text on complete-upload myself.
DISPOSITION: ADEQUATE WITH CONDITIONS. P1-a/C4, C1, C5, C6 (no resume, consistent with the contacts v2 departure statement), C8, C9, C10, C11 and the window are CLOSED and testable. P1-b/C3, P1-c/C2, C7, item (A) and the owner_allowable texts are PARTLY.
CONDITIONS (each testable):
- E1: one shared constant pins the exact asset HOST(S) (not suffixes; today's code accepts .loops.so and .vialoops.com, and .loops.so also covers app.loops.so) for both C2 and C3, EXCLUDING app.loops.so; test that a final_url on app.loops.so or another *.loops.so halts.
- E2: the C2 path grammar has no %, ?, &, = or fragment (the "encoded newline" test contradicts allowing %; a legacy entity without ";" decodes inside attributes); a query grammar is written only if Loops returns one.
- E3: C3 limits in numbers: a deadline in seconds; Accept-Encoding identity, with the cap and hash on the decoded bytes; refuse a non-public resolved IP; never go through _call (test: no Authorization header on the fetch); record the observed sha256 in the step record.
- E4: BEFORE the build, a venue probe on a TEST team: upload known bytes, complete, fetch and compare; also probe whether the presigned PUT still works after complete. If the bytes are transformed or a re-PUT is accepted, the design returns to the Council; switching to the "unchecked" fallback is never an implementation-time choice.
- E5: reword section 4: the bytes were checked at <time> before the draft write; later changes on Loops' side are not checked.
- E6: name what C7 binds to (account id, device id, or both).
- E7: an open slot is one not completed and younger than TICKET_LIFETIME (1 h) on the DB clock; the daily cap is a rolling 24 h; the page says Loops' 50-per-24-h upload limit is shared by the whole team (a 429 halts the edition and leaves a public orphan asset).
- E8: the PR quotes all five owner_allowable texts verbatim.
- E9: say where the "newsroom proof's hash" comes from; if the agent supplies it, label it as the agent's statement.
P3: refuse case and whitespace variants of "{{image:".
