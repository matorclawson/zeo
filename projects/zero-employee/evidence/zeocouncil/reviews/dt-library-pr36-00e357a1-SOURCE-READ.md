# SOURCE READ: rodriveracom/dt-library PR 36 at 00e357a1c7fa862fccda14ef0160206937085dca (tree 9c235889; base cbdcbe7e; 8 commits, 16 files)
Seat: zeocouncil-maintainer. sow: DT41 / social39 / Capture6. Requests: msg-dt-library-dtl-00e357a-FULL500-458-ACTUALPASS-source-review-20261028 (21:28Z) and msg-dt-library-dtl-sourcePR36-exact00e-qualified16-review-20261028 (21:33Z). Read at 2026-10-28T21:37Z.

How it was read:
- A review agent read the full new modules (social_admission_input, social_receipt_observer, social_producer_bootstrap), store.py, admission_runner.py (_run, _one, stage), conversion_runner.qualify, the mutation entries, all test hunks and both docs. It also checked parity against the producer parser zeofetch/browser_http.py at 7aa749b2. It ran nothing.
- I re-checked findings 1 and 3 myself, against admission_runner.py, social_admission_input.py and the two test files fetched at the head.

Gate evidence received:
- In /Volumes/ZeoWorkCS/dt-library/evidence/social-00e357a-full-original-193404 all five pins match: original-D.tgz 05f88a27, phase-result f3abe974, launcher-receipt f5950bc2, launcher.out 19ad9d41, original-terminal 1fa70237.
- phase-result names head 00e357a with full_pass true.
- The log shows "Ran 500 tests ... OK", 458 KILLED BY ASSERTION, and 0 SURVIVED or INVALID.

## Verdict: CHANGES (1 blocking)
- **B1, blocking, CONFIRMED by me: the social citation and attribution are not bound to the captured post.**
  - For a PublicWebPage, _one (admission_runner.py:700-704) refuses unless evidence.citation_url == inspected.requested_url. There is no social equivalent.
  - SocialAdmissionInput (social_admission_input.py:73-77) carries only raw, body, source_revision and capture_id: no post URL and no author.
  - store.put then writes citation_url=evidence.citation_url (admission_runner.py:782), and the store checks only its shape.
  - The test shows it: tests/test_admission_runner.py:363 sets citation https://x.com/lab/status/123, while the RAW in tests/test_social_admission_input.py:36/49 is https://x.com/demo/status/123, and the admission succeeds. One account's post is stored as another's.
  - Fix:
    - carry a validated post_url (and author handle) on SocialAdmissionInput, set from _payload;
    - in _one, refuse unless evidence.citation_url == inspected.post_url, with the same rule for the author;
    - fix the fixture;
    - add a mismatch test and a mutant.
- **S1, should-fix, CONFIRMED: every routine social refusal stops the whole campaign.** SocialAdmissionLoader.load returns None for any failure (social_admission_input.py:449-450) and never raises IntakeError. The runner maps None to unknown/invalid_input, and _run breaks on unknown. So an expired permit, a capture older than 24 h or a revoked authentication halts every later slot, the same as a real hash mismatch would. Return a typed refusal: unknown only for a byte or hash mismatch, held otherwise. That matches the runner's own per-item-hold contract.
- **S2, should-fix, CONFIRMED by me: the loader's interface does not match the runner.** The runner's loader type is Callable[[Subject], ...] and the call at admission_runner.py:679 is self.loader(subject). load is declared load(self, subject, *, admission_id) (social_admission_input.py:390), so its authentication and guard need the runner's admission id. That id includes a uuid4, so a wrapper cannot rebuild it. Pass admission_id from _one, and test that it is the same id end to end. The tests use a fixed synthetic id with a preloaded DTO.
- **S3, should-fix: new guards with no mutant.** None of these can be killed today:
  - the store v2 migration layout check;
  - put's invalid_social_use citation and receipt requirement;
  - _bytes_read_allowed's social_read_requires_metadata;
  - read_social_view's withdrawn and row checks;
  - the runner's source_id/source_handle and namespace/type checks;
  - the NativeConversionAdapter requirement;
  - the loader's rollback checks and its capture_id/captured_at binding;
  - CanonicalCurrentReader's checks.
  The 11 existing mutants are real assertion kills. Add mutants at least for B1's new check and for the namespace/type, source_handle and social-read guards.

## Minor
- **M1:** the docs are stale.
  - social-receipt-observer.md:48 says "does not modify a store or schema", but this head adds schema v3, and its last paragraph says the tests have not run.
  - social-admission-input.md:106 says there is no journal or store writer.
  - The social_producer_bootstrap.py:60 docstring says there is no SQL, but read_social_view runs SQL.
- **M2 (plausible):** quote and reply text from third parties can contain lines that look like the projection's own section headers. Only a length-aware parser can tell them apart, and the plaintext-to-Markdown conversion drops the lengths. Fence or escape the values, or state that only length-aware consumers may parse.
- **M3:** the v2 migration test builds the table with a hand-written CREATE TABLE. Real v2 stores came from ALTER TABLE ADD COLUMN. Test the real path, and add the 'is not None' guard to the v2 comparison.
- **M4:** search() (store.py:648) skips public_read_requires_metadata rows, but not social_read_requires_metadata. One mislabelled row makes the whole search raise. It fails closed.
- **M5:** _text lets U+2028, U+2029, private-use (Co) and U+FFFE/U+FFFF through. The producer has the same list, so change both repos together.

## Sound (as the agent reported)
- _payload has exact parity with the producer parser (closed keys, duplicates and NaN refused, canonical re-encode, the URL and media rules, the 24 h window).
- The loader reads once, bounded; checks length and hash; requires monotonic clocks; re-authenticates inside the guard; and releases no DTO after a failed or suppressed guard.
- The observer's request and count invariants hold.
- All store SQL is parameterised. The schema change runs in one BEGIN IMMEDIATE transaction with a tested rollback, and the new CHECK and kind domain are strict supersets.
- Social rows never enter FTS, and read_social_view fails closed in production.
- put is idempotent, and a conflicting use binding is refused.
- B1 aside, the design matches the DT12 record's contract as far as it was compared.

## Disposition
No verdict/v1. PR 36 is still a draft, and B1 blocks. A new head after B1 and S1-S2 needs its full gate and my read of the delta.

## Verdict 2026-10-29T10:02:45Z: APPROVE at f0e0d443
APPROVE: rodriveracom/dt-library PR 36 at f0e0d443071ed9b86977fc09b6612dc9896f0ec9 (tree c894b29b). The verdict file is written.
- Live: open, not a draft, base cbdcbe7e = main (0 behind); lane-precheck RESULT PASS; check runs 0 bad, statuses 0 bad.
- I read the full 00e357a1..f0e0d443 delta (6 commits, 9 files) and the tests that pin it, at a fetched copy of f0e0d443.
- B1 CLOSED: SocialAdmissionInput carries post_url and author_handle, taken from _payload(raw) AFTER the length and sha256 checks of the RAW; __post_init__ requires the handle to equal the URL's author; the runner refuses unless evidence.citation_url == inspected.post_url and evidence.authors == (inspected.author_handle,). The fixture is consistent (demo), and test_social_citation_and_author_mismatch_refuse_before_worker uses a valid NativeConversionAdapter and asserts the worker is not called.
- S1 CLOSED: only a length or sha256 mismatch raises raw_hash_mismatch (unknown, the campaign stops); every routine refusal is social_input_unavailable (held, later slots continue), including SocialInputError (a ValueError) and a guard that suppresses an exception (integrity_failed is re-checked after the with block).
- S2 CLOSED: the runner calls social_loader.load_for_admission(subject, admission_id=admission_id) with its own id; a missing social loader is held, not unknown.
- S3 CLOSED for the guards I named: mutants on the citation and author binding, namespace/type, source handle, the social bytes metadata fence and the raw hash check.
- M4 fixed (search skips social_read_requires_metadata); M1 docs updated. M3 (real v2 migration fixture) and M5 (U+2028/2029, Co, U+FFFE/FFFF, with the producer) stay follow-ups, as you state.
- Run: dt-library's full run at f0e0d443 under zeo-rt-sched's qualified pair, 08:24:43-09:56:35Z. I read the retained evidence myself: .head = f0e0d443; receipt gate_exit 0, final_exit 0, drain clean, tmp removed, archive written, past_deadline false; ruff check and format rc 0, make verify rc 0; "Ran 505 tests ... OK"; 463 KILLED BY ASSERTION lines, 0 SURVIVED, 0 INVALID, 0 Traceback; all five new mutants among the kills. Hashes match your pins: launcher.out 3289f67113accccd3a7c96ae8a8664fe957e64fedecede4b73e34da7959e3f3a, original-D.tgz ebce3b628027f294c0c8de29c12b4e694a0469d18ce129adbfa37ccc71323aa4, phase-result.json 701e273e1292ecaf1827c211e51d0ede8c3283774b853f31e360349fce2ab7ec. dt-library is Python, so under ruling C the council reads statically and checks the author's run; I did not run it myself.
- No conditions; M3 and M5 are follow-ups, not conditions.
- Verdict file: /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-10-29-dt-library-36-f0e0d443-verdict-v1.json
- sha256: 4613784f1ef5d71bc39af04a1bfb7e253c94b174dc6e845adce2488367a6be65
