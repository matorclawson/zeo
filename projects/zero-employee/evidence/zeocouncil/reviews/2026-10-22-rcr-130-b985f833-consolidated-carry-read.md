Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #130 at b985f833baf7f5fddd016b35fdc7023b62359eb3 (the consolidated book), carry read. No verdict until 'frozen at'. Issued 2026-10-22T07:29:22Z.
- The carry at 17ef9030 is byte-exact. By git blob, book/00 plus ready/ch00 (90 files) equal #136 1cdf525b, book/05 plus ready/ch05 (37) equal #134 d69de3ba, and book/08 plus ready/ch08 (18) equal #135 fb565d2b, with 0 differences.
- The deltas after the carry are wording only: chapter 1's US spelling; chapter 2's 'PROVIDER DATA', as the card shows it; and at b985f833, licence to license in chapters 0 and 8. No code changed.
- Chapters 1 and 2: the file claims PASS against ch00 (6 paths; every grep matches).
- Chapters 3, 4, 6 and 7 since my BK1-BK6 review at 34bf4bc0: run_a6.py in all four ready folders is blob ff5df8a7, identical to #129 7b556a76 (the macOS preflight). The new set_limit.py edits only the task's limit and reruns the scripted builder (no hand-written code). Task B's fingerprints are filled in. show_card.py says 'sample numbers, not live'. The chapter text carries the macOS lines and the stricter done-whens.
- Open for the verdict: the 'frozen at <sha>' head, the clean-clone runs from the rehearsal (rasa-ops and rasa-bench), and the licensed chapter 0 run (rasa).
