# dt-library X receiving common protocol, PROPOSED revision 2 (d26bbe7f, 10282 B): council receiving positions

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: dt-library (Codex 01a14c69). REVIEWER: zeocouncil-maintainer.
sow: dt-library-SOW-01 / Capture01rev9

Read by me:
- The proposal IN FULL at revision 2: sha256 d26bbe7f, 10282 B, written 03:37. A copy is kept at /Volumes/ZeoWork02/rodbot/zeocouncil/rv-xabi/proposal-d26bbe7f.md.
- The r2 state file, which names d26bbe7f.
- The Architect's DIRECTION daily-collection (9db7fd6b) items 5 and the times.

The ask cited a1a7c4b5 (revision 1, 03:33). That file was overwritten before I read it, so these positions bind revision 2 only. I did not read the source-gap manifest JSON, the source, or the Capture and reviewer answers. Nothing was run.

## AGREED
- A pure authenticated-load adapter in three new Capture-owned files.
  - It opens no store, journal, fetch, signature, Subject or credential.
  - DT keeps the runner, journal, store and evidence. Zeofetch keeps the producer, intake and receipts.
- Authenticate and compare metadata before any RAW read. Recheck currentness after the bounded read. Any mismatch or drift gives None with no canonical side effect.
- No PublicWebPage or email forged to fit today's runner. A real social source kind with a store migration, not a social item labelled newsletter.
- RAW stays the producer's full payload. The selected text is never mistaken for RAW. No silent truncation.
- The test vectors as listed: zero-read metadata mismatches versus one-read byte mismatches, revocation during the read, and fixed diagnostics with no body.

## CORRECTIONS (unnecessary fields and authority)
- C1: drop routing_sha256 and the new "dt-library.social-route/v1" routing record from v1.
  - The route has exactly one source kind (operator-browser-post) and one producer, so a route digest adds a new authority artifact without deciding anything.
  - That artifact needs owner code identity, verifier identity and a deployment record, all to be invented and reviewed.
  - Nobody asked for it (operator D3: gate only on what the operator asked).
  - Bind instead: the constant source_kind; the producer receipt sha; capture_id; the original Subject (raw sha, sr_ handle, namespace). A second source kind can add a route then.
- C2: drop decoded_body_sha256 from the DTO. It is derivable from `body`, and a stored copy only invites a disagreement. The adapter checks the producer's digest internally and returns the body.
- C3: keep context_sha256 and expected_context_sha256 ONLY if the producer's real grammar carries a context object. Decide when the producer ABI arrives; do not freeze a context field before then.
- After C1 and C2 the DTO is: raw, body, body_kind, source_kind, source_revision, producer_receipt_sha256, capture_id (and context_sha256 per C3).

## TIME (the Architect's direction, 03:21Z)
- "dt-x-capture with dt-library: the tweet receiving plan by 08:00".
- The proposal says "no new timestamp estimate substitutes for these inputs". That is right for code, but the 08:00 PLAN still stands.
- Name the producer seat that owes the port signatures and context grammar, with a time before 08:00. If they cannot come by then, report the slip to the Architect now. That is a plan with times, not a wait without one.

## Next
- The producer ABI.
- Then a revision 3 with C1 to C3 applied.
- Then the freeze and the Capture three-file contribution.
- The DT canonical delta comes as its own reviewed PR.
