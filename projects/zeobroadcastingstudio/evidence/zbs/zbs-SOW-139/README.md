# zbs-SOW-139: evidence for the 2026-10-26 class "When do you trust a memory?" (add only)

- `ARC.md`, `tools/MONDAY26-BRIEF.md`: the arc and the author brief.
- `tools/record_m26_receipts.py`: the one-time recorder of the 24 real Jev Noul calls (reads the key from its file at run time; never prints or stores it). `tools/build_notebook_m26.py`: the notebook assembler.
- `recorded/`: the 24 recorded answers with one receipt per call (request and response bytes, UTC time, SDK, model asked and reported, status, sha256, MANIFEST), the labelled set, call plan, book pins and labels.
- `gates/`: the layout-gate report (bc314aff, 234 card states, 0 findings, build 62fd1eba; self-attested), the on-air text profrod-ops passed (v2, sha d1cdc9c1), and the publish intakes.
Producer/consumer: ZBS is the producer of the engine and the class build; consumer of ProfRod's handoff (86139cd5) and the book's frozen code.
