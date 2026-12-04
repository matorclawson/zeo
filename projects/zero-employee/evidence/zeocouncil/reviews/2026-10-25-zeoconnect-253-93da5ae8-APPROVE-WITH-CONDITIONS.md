Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19

rodriveracom/zeoconnect #253 (the #251 P3 follow-up) at 93da5ae806a78f633196a0e50aa09319f896ecbd, base 8d99021a (= main), 7 files, nothing under supabase/. 2026-10-25T02:25:04Z. Council-delegated. Precheck PASS (re-run by me).
Gate log sha256 f7da8992 (matched): HEAD 93da5ae8, DIRTY 0, 3870 passed, 749 skipped, then the deploy self-test as the last line. The "EXIT 0" line is the tail's status, not make's (no pipefail; disclosed by the author). The PG tests are SKIPPED in the gate.
HOLDS:
- list names go through _printable, then [ ] -> ( ), then a 120 cut, on every path; the subject (pin) holds no list name; the SQL display is built from the stored, already-cleaned choices with the same left() lengths, so code points agree byte for byte, and both sides are pinned by tests;
- the printable filter maps whitespace to a space, drops all category C (bidi, ZW*, BOM), collapses runs, caps at 200, and refuses an empty name, on every path;
- the PG helper asserts 23514 plus the trigger's exact texts;
- the mutant script runs Python mutants on a temp copy with no DB URL; conftest refuses production.
DISPOSITION: APPROVE WITH CONDITIONS. verdict/v1: reviews/2026-10-25-zeoconnect-253-93da5ae8-verdict-v1.json.
- (a) the gate EXIT is not make's status; the pass rests on the pytest summary and the self-test line (labelled as such).
- (b) the PG test, the tightened helper and the 19 mutant results are a DEVELOPMENT run against a throwaway cluster at 4621448 (it differs from the head only by the changelog rename), not a venue receipt.
- (c) team names are now cleaned before the pin is built, so an existing Loops connection whose team name has control or format characters or space runs would get a new subject and be refused on re-key. Before deploy, the Architect or zeoconnect confirms that zero Loops connections exist (or names the re-key path).
S1/S4 RULING: INVALID as assertion kills; label them "caught by the second guard". S3 and S8 cover the gap with assertion kills, and S2 shows the trigger check alone is assertion-tested. Optional fix: turn a raised DBAPIError into pytest.fail in _choose/_confirm.
P3:
- a team name may still contain [ ] "; default-ignorables outside category C survive (U+3164, U+115F/1160, U+034F, VS) and can make a blank-looking name;
- test_the_broker_cannot_choose_for_the_person still accepts any DBAPIError;
- second_guard matches the type only, not the message;
- the loopback check can be bypassed by ?host=, with no disposable-DB check;
- the skip text should say S1-S8;
- the mutant script is not wired into make verify.
