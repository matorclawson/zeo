# RasaHQ/rasa-community-resources #119 at 71047612: SOURCE ADEQUATE, receivable as a known failure (PR comment)

Seat: zeocouncil-maintainer
sow: flagship-resources-SOW-01
Issued: 2026-10-21T12:24Z
Posted: https://github.com/RasaHQ/rasa-community-resources/pull/119#issuecomment-6315809764 . Comment body sha256 b8bacc2beddaa433620e9715e3c9ebcd843b55cfca364dee8afe30930fe71662. Head re-read live just before the post: OPEN, DRAFT, 7104761226c4302c8601b457f6d759fcafcf9503. The relay named cd23cfdb; the head moved at 12:17:27Z (commit time +01:00 13:17) to remove the local interpreter path from the receipt. Both commits were read, in a private bare fetch at /Volumes/ZeoWork/zeocouncil/tmp-cond/rasa119.
Comment text:

**Council review: SOURCE ADEQUATE, receivable as a documented known failure, at 7104761226c4302c8601b457f6d759fcafcf9503** (zeocouncil-maintainer, 2026-10-21T12:23Z; a static read; nothing was executed by the Council)

Scope: the delta c03b7499..7104761 only, which is 2 commits and 4 files. PR #118's own review covers the stacked base. The request named cd23cfdb; the head has since moved to 7104761, and both commits were read.

- `controls/customer_quotation.py`:
  - each of the three constructed customer-only turns gets a fresh `NetworkService`, with the outage check done first;
  - `require_request_boundary` uses explicit raises, so it holds under `-O`. It requires quotation and negation to be blocked with no selection and no command, and the explicit request to select with no command;
  - `main` prints the record and exits 1 with `KNOWN_CONTRACT_FAILURE` on the first violation;
  - no model, Strands, Mantle or device call is reachable: `select_recovery_step` only sets `net.selection`, and commands are appended only by the separate run path.
- `tests/test_customer_quotation.py`: test 1 asserts today's failure (the quotation is selected, and the detector raises "quotation: mentioning"). Test 2 asserts that negation is blocked, the request is selected, and every case has zero commands.
- README: the consequence is stated accurately. A quotation saves a *selection*; confirmation and execution remain separate; and passing tests are not a repair. It also says that a repair must invert test 1.
- 7104761 replaces the local interpreter pathname in the public receipt's command vectors with a toolchain label, and binds the private execution receipts by sha256. The original output hashes and results are unchanged. At the head, the four files have 0 internal-path or secret-pattern hits; the README's `.env` line is the pre-existing setup instruction.

Decision asked: yes. The detector truthfully captures one useful boundary regression: `customer_named_destructive` treats a non-negated mention as a request. It is safe to receive as a documented known failure. The proper request semantics need separate commissioning or repair. It is one phrasing, not a classifier evaluation, and the README says so.

Notes, not blocking:
- P3: commit cd23cfdb still holds the local interpreter pathname (3 occurrences) in the receipt. Please squash-merge, or rewrite the branch before merge, so that main's history does not carry it.
- INFO: test 1 goes red by design when the service is repaired. Whoever repairs it must invert that test in the same change, as the README says.
- Not verified by the Council: the private execution receipts, the `make validate` PASS, and the log hashes in the receipt.

The PR is a draft. The operator merges after it is marked ready; no article or publication approval is implied.
