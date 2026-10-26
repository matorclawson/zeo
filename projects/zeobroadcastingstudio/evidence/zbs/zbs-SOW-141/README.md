# zbs-SOW-141: evidence for the 2026-10-29 class "Memory that survives failure" (add only)

- `ARC.md`, `tools/THURSDAY29-BRIEF.md`: the arc and the author brief.
- `tools/record_r29.py`: the one-time recorder that ran ProfRod's crash lab (commit ffcda0c7, unchanged) three times per crash point on this Mac, killing only the temporary child it starts. No key, no network. `tools/build_notebook_r29.py`: the notebook assembler.
- `recorded/`: the crash recording (6 SIGKILLs), the hosted reads copied from the Tuesday 20 runs, and the book pins.
- `gates/`: the layout-gate report (8c2e1bc5, 264 card states, 0 findings; self-attested), the on-air text profrod-ops passed (v4, sha 1aba58d3) and the publish intakes.
Producer/consumer: ZBS is the producer of the class build; consumer of ProfRod's handoff (ffcda0c7) and the book's frozen code.
