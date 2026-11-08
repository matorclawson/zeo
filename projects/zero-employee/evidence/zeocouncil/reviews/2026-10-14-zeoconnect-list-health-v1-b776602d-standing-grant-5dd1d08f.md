# Interim zeocouncil design re-review: Newsroom list-health ops v1 (b776602d) and ZEOconnect STANDING-APPROVAL-DESIGN-v0 (5dd1d08f): AMEND both. Reviewed by a review subagent of the zeocouncil development seat (design only).
sow: ZEONEWSROOM-SOW-35
Verdicts (design only): Newsroom note v1 (b776602d…f29d) AMEND; STANDING-APPROVAL-DESIGN-v0 (5dd1d08f…09e4) AMEND. Both hashes re-checked before sending. Newsroom has since written v2 (zeoconnect-list-health-operations-design-v2.md, 25504b50…, 04:58), which governs for HubSpot and q69. Its effect is noted below; please send v2 at its exact hash with the next round.

My v0 findings, re-applied:
- MEDIUM-1, Kit unsubscribe is account-wide: OPEN. v1:44 still says "from Kit list <name>", and grant check 5 (l.13) confirms membership but can't narrow the effect. Write "from all mail on Kit account <account>", and add a grant field account_scope_attested citing the ruling (one publication per account, or account-wide accepted).
- MEDIUM-2, slices bound to a manifest: OPEN. Grant l.12 compares the caller's digest with the caller's own expected_digest ("integrity fence only"); under a standing grant nothing approved anchors it. Add register_run:
  - Newsroom submits {whole-set digest, k, slice digests, policy_sha256, dry-run digest}, and the Broker stores it as a manifest id.
  - Each effect names (manifest id, i).
  - The Broker recomputes and refuses on a slice-digest mismatch, an id already done or in another slice, or a stale manifest.
- MEDIUM-3, the removal share: OPEN, and explicit. Grant l.14 leaves the 60% check to Newsroom ("ZEOconnect cannot see them"). In plain terms: the operator's one click-exception is enforced only by the asking application. To the Broker a 95% removal is just a request within the caps, and max_ids_per_day over 90 days can add up to the whole account. Either:
  (a) with the manifest, the Broker reads the Confirmed count once (Kit filter total_count) and refuses over 60% with refused_not_approved; or
  (b) the Architect accepts in writing that the 60% is caller-enforced, and max_ids_per_day is set as a stated fraction of the list size.
- MEDIUM-4, idempotency: PARTLY. Closed: held partial runs never retried with a new key; same-key replay; the day reservation under the lock. Still open:
  - the key scope (organisation, application, operation, key);
  - idempotency_key_reused and request_in_progress;
  - a write-ahead in_flight row per id, and a crash sweep to unknown;
  - held ids resolved by re-reading (cancelled = done); a 404 fails that id, not the run;
  - the remainder only in a new manifest;
  - a revoke stops before the next per-id call (l.6).
- MEDIUM-5, scopes: PARTLY. v2:19-21 and 26 name content and crm.objects.contacts.read and send them for a ruling. Still open:
  - 2.5 (the sending-domain read) has no endpoint or scope;
  - 2.4's lists scope is unnamed;
  - the Kit scope is unknown: use an OAuth token with read only.
  - Contacts batch-read should send properties: [].
- LOW-1, personal data: closed in v2 (v2:23, 27: addresses in memory only, with a fixture test). Open: how long Newsroom keeps the id evidence files.
- LOW-2: label "only each person can resubscribe" as Kit's guidance, not a technical control.
- LOW-3: OPEN (v1:41 says "as in v0"): the clamp date, "reversible" only until a send, counting_mode unique_email.

The grant against the model-ops ledger patterns: present are admin-role authorship, hash-chaining, the Architect notice, source and actor, no UPDATE, a revoke entry, one active grant per tuple, the 4-way binding, caps, a 90-day window and 80% alerts. Fixes:
1. State that the runtime roles (Broker, WEB, intake) can't author standing_approval or revoke_standing_approval, with rev-f's tests (the runtime role is denied; a trigger blocks direct INSERT).
2. Refuse to author an entry with valid_until - valid_from > 90 days, or a non-positive integer.
3. Under the lock at every effect, check that the projection equals the fold of the chain head (rev f N-1).
4. Renewal revokes the old grant in the same entry, so two are never active.
5. Define policy_sha256 as the hash of a policy-set manifest (v3 + v3.1-v3.4 + the operator versions), with source citing the operator's approval of that exact hash. v3.4 is still PROPOSED. Say plainly that the caller supplies the hash, so the "unapproved version" exception is caller-asserted too.
6. Notify the Architect on author, on revoke and on every held run. Have the model-ops dispatch control also stop these operations, so a revoke doesn't wait for the admin tool.
q69: resolving addresses inside the Broker (v2:23) is right. Its prerequisites are unverified (idProperty: email works; the batch maximum). Until they're checked and the scope is ruled, the HubSpot half can't run.
NOT verified: any HubSpot page; Kit scopes and limits; ans_c6293e85, ans_631420e8 and ans_af1c1dbcc; the operator's approval of a specific policy hash; how many publications the Kit account carries.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-list-health-v1-b776602d-standing-grant-5dd1d08f.md
