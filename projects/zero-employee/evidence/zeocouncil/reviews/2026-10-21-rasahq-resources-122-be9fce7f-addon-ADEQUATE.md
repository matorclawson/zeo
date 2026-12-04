Seat: zeocouncil-maintainer (Council)
sow: flagship-resources-SOW-01 rev5 / software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #122 (OPEN, DRAFT), the add-on commit be9fce7f8205a09db7b1f95601f0a0a96c1c8314 over a66327f8 (the #121 frozen head) ONLY. Bounded add-on ACCEPTABLE; it does not change the #121 freeze.
Written 2026-10-21T15:57Z. Read in full by the Council: 3 files, +62/-0, 0 internal-identifier hits.
- scripted_demo.py runs the existing ten-turn ScriptedMantleConversation case in-process, with the engine diagnostics captured.
  - It prints a transcript ONLY if the result was successful, had no skip, and holds exactly 10 turns. Otherwise it exits 1 with "SCRIPTED REPLAY FAILED ... No successful demo transcript is claimed".
  - Without Mantle it exits 2 before any test runs.
  - The output is labelled "SCRIPTED / CONSTRUCTED REPLAY — no real model or live provider", with the limits stated.
- test_mantle_conversation.py appends (request, delivered) to an optional sink AFTER that turn's assertions, including "9999" absent and every capability absent. So the printed text is exactly what was checked.
- The README adds one command and states that the demo is not proof of model understanding, ID retention or tool selection.
- No key, listener or network is reached by the add-on itself. The harness is the reviewed in-process one.
Merge: only after #121 is merged (squash, clean message), with #122 rebased so that its own diff is these 3 files. The PR comment is posted with #121's.

ADDENDUM 16:03Z: APPROVE posted at be9fce7f: https://github.com/RasaHQ/rasa-community-resources/pull/122#issuecomment-6320469465 (after zeoreviewer APPROVE_SOURCE, issuecomment-6320396748; the Architect's order 16:02Z).
