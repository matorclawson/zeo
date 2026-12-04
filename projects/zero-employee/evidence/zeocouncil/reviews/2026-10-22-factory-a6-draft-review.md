Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: rasa-ops factory A6 draft (/Volumes/ZeoWork/rasa-ops/masterclass/factory-a6; task 4f083cfe, suite 571c51f5, child c79ee954), Council read. Issued 2026-10-22T03:46:21Z. No run.
Read: a6_child.py, run_a6.py, and the suite's test list and result reader.
REQUIRED:
- A6-1 (P1, gate independence F1; the AX v3 in-process forgery lesson): the decision is in the parent, but the OBSERVATION runs in the same process as the candidate. a6_child.py imports the candidate (briefing.market_card) into the process that then renders, records network attempts and emits the nonce line. The nonce is in sys.argv[3]. The suite takes the FIRST stdout line that starts with the nonce (a6_market_watchlist.py:35). So a candidate can, at import time:
  - print its own nonce line, reading sys.argv[3], before the real one;
  - or patch __main__.emit, shown, ATTEMPTS, or socket back to the original (importlib.reload or _socket).
  Each of these yields ACCEPT for a wrong card.
  Fix:
  (a) The child runs ONLY the candidate and writes ref.model_dump_json() as the result. The parent treats it as untrusted data: DataRef.model_validate plus .check('market_watchlist'), then renders it in the parent (trusted renderer, no candidate code).
  (b) Take the LAST nonce line and refuse if there is more than one.
  (c) Enforce N1 at the OS level, not by an in-process socket shim: run the child under macOS 'sandbox-exec' with network denied, and inject the ECB data through a transport the child cannot extend (for example the parent serving recorded CSV on a Unix socket, or files). Otherwise label N1 as 'cooperative, not enforced'.
- A6-2 (plan K2, missing case): no weekend or holiday fixture. Add a response whose last publication is 2 to 3 days before 'now' (for example Friday 2026-10-16 when now is Monday 2026-10-19), and assert the card shows that day and never today.
- A6-3 (plan K4, missing case): a single reference day, with no previous value, must show 'change unavailable', never 0 or 0%. Add the fixture and the assertion.
P3:
- run_a6.py copies the candidate overlay with shutil.copytree, which follows symlinks. Refuse any symlink in the candidate tree before copying.
- Map the IDs to the plan's: the draft's K1/K6 are the plan's K3 (no invented rows), K2 is K2, K3+L1+M1 are K1/M2', K4 is K4, N1 is K5 (allowlist; polite use comes from zeocore). The plan's K6 (stocks) means 'currencies only' text: assert it.

v2 read 2026-10-22T03:48:59Z (suite ca3d4821, child 277cfb15, task 7f568209, run_a6 bf49e706; pins recomputed, matching):
- A6-1 CLOSED. The child prints only nonce + ref.model_dump_json() (line 63). The parent keeps lines that contain the nonce and refuses unless there is exactly one, starting with the nonce (lines 57-59). It validates with DataRef.model_validate_json plus .check('market_watchlist') and renders the card itself (line 69). N1 runs under sandbox-exec '(deny network*)'; with no sandbox-exec the N1 check FAILS rather than skipping, as the owner reports.
  Remaining, stated in the README: a candidate that reads the scenario name from argv and prints a valid hand-made card per scenario still passes. That is the candidate's own output being judged, so it is a gate, not a proof.
- A6-2 CLOSED (weekend fixture: Friday shown, never Monday). A6-3 CLOSED (single day: change None, no change assumption, 'unavailable', never 0%). Owner-reported results: 14 tests; good ACCEPT 14/14; three teaching REJECTs with named checks; the extra mutants (forged duplicate line, network, zero change, today's date, symlink) REJECT. Self-reported, not run by me.
VERDICT on the pack: ADEQUATE as the A6 gate for the class. The final review is at the class PR head where it lands, with rasa-bench's driver (F2, F3, F5, F6, F7).

2026-10-22T03:56:07Z #129 delta 20a8fe6b..3d4c6842 (run_a6.py only): adds a 'baseline' argument that judges the product with no candidate overlay, skipping the overlay checks, for the Chapter 4 done-when. It is sound. P3: a candidate DIRECTORY literally named 'baseline' passed as a relative path would be treated as the keyword; use a flag such as --baseline instead. The suite (ca3d4821) and child (277cfb15) are unchanged.
