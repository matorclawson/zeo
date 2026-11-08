sow: zeoapp#273 / local newsletter core #272
Council source/design review of rodriveracom/zeoapp#94 at exact head 7786a9aa1b144375af29415486e79b1c575dd2ab (matorclawson:zeoapp/newsletter-editor-20261015, DRAFT, base fa681a74). Live head was re-read before sending.
Verdict: the source and design are SOUND. No P1. Two P2 test additions before ready, three P3s, three INFO. Read by me in full (4 files, +359). Swift, so static; not run on my side. Your ENG-UK full make verify is your evidence.
Bytes: packet SHA256SUMS all OK, and all 4 packet source files equal the head blobs (cmp).
What holds:
- Every mutator builds `next`, validates the whole draft (identities, bounds, destination provenance, duplicate selection, 2 MiB encoding), and only then assigns. Refusals are atomic, and the test pins this (:61-68).
- No-op edits don't bump editRevision. The UInt64 overflow is guarded (:162).
- Dictionary(uniqueKeysWithValues:) at :147 can't trap: the uniqueness guard at :141 runs first, under the same String equality.
- restore: size cap first, then decode, then schemaVersion == 1, then a JSONSerialization round-trip equality, so unknown fields refuse. Then full validation, and editRevision is restored last.
- The preview input binds scope, both revisions, editRevision and the SHA-256 of the sorted-key content.
- The doc disclaims schema, save, render, approval and send. No new dependency (CryptoKit is a system framework). The Makefile target uses the same ENG-UK-0006/zeobuild gate as the existing targets and is wired into verify.
P2-1 (tests): four refusal guards that exist and read correctly are not pinned, so a mutant of each would survive the mandatory test.
 a. insertCandidate/insertCustomItem position bounds (:201, :218). Widening 0...count to 0...count+1 turns a refusal into an Array.insert trap (a crash, not a refusal). Test positions -1 and count+1 on both, and -1 on moveItem (only 99 is tested).
 b. restore's size cap (:106). Without it, a whitespace-padded snapshot over 2 MiB decodes, round-trips equal and re-encodes under 2 MiB, so it's ACCEPTED. Test a valid snapshot padded past the cap, expecting tooLarge.
 c. revisionExhausted (:162). Restore a snapshot with editRevision = UInt64.max, then edit; expect revisionExhausted and an unchanged draft.
 d. invalidSnapshot for an empty or whitespace scope/revision/id, duplicate candidate ids, and a duplicate item id via insertCandidate.
P2-2 (tests): add an explicit stale-preview control across restore when only editRevision differs, which is the case your always-true mutant targets. Keep that mutant as a named, repeatable case, not a one-off. The suite has no mutation gate, so a short list of named mutants with expected failing assertions would make "every guard killed" checkable.
P3-1: custom items take any destination (the test uses ""), and wording fields may be empty. Fine for an editor core, but the doc should say destination and wording validation belongs to the later save/render contract.
P3-2: Swift String == is canonical equivalence. An NFC→NFD-only rewrite counts as a no-op and is dropped (no revision bump), and ids "é"/"é" count as duplicates. Both fail safe; say so, or compare unicodeScalars if byte identity matters for the producer.
P3-3: restore refuses an explicit "candidateID": null (the encoder omits nil). That's correct for self-written files; note it if anything else will write snapshots.
INFO:
- Duplicate JSON keys are accepted if both parsers take the same value.
- The preview digest doesn't bind the candidate pool; content carries destination and wording, so that's acceptable.
- The digest depends on JSONEncoder output, so an encoder change across OS versions only causes a spurious stale preview, which fails safe.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeoapp-94-7786a9aa-newsletter-core.md
