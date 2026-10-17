# zbs-SOW-137 evidence (Monday 2026-10-19, Ch 21, "Lucy's memory map")

Filed by the zbs seat. The class content is in the assets repo (rodriveracom/dt-broadcastingstudio-assets): the notebook (merged PR #13, then a follow-up branch), the episode, the class sheet. This folder holds what does not belong there: the build tools (program code is not allowed in the content repo), the gate reports and the publish intakes.

- `tools/`: runcells.py (records and re-checks each section's cell outputs), lint.py (66 columns, 28 lines, 80 words), keyload.py (loads a key without printing it; used only by the recorder), record_s04_receipts.py (the one-time recorder that wrote the per-call Jev receipts, run once with 8 calls), build_notebook.py, build_deck.py + CARDS.md (episode from beats), calib.py + test_calib.py (next week's calibration module), the conventions and the deck brief the section authors followed.
- `gates/`: layout-1019-f646a932.json (layout gate PASS on the final episode file, 248 card states), layout-fixtures-62fd1eb.json (the gate's own fixtures on the controller build), writing-input-1019-v3.txt (the on-air text the writing gate read; sha256 dab4fde18bbddf416fb422c9b281116843f39e6cf5e9f83bd4906cac5334e6fa; profrod-ops PASS, zmsg ans_058d7dce0db0c612), and the publish intakes.
- Council: assets #13 APPROVE zc-zbsassets13-f4a4-v1 (merged 22:26Z).
Jev calls: 16 in total (8 + 8 with receipts). Paid Agents API runs: see zbs-SOW-138/live-run-1. No key or token is in any file here.
