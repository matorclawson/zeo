Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #131 at c268eccc202fa892ee222833f9fdb8add57d2c6f, early read, no verdict. Issued 2026-10-22T04:39:23Z. Gate report /Volumes/ZeoWork/rasa-ops/masterclass/slides/gate2/report.json sourceSha256 20eabce9d3c82617a9bfbb4f2b4c81f620a0a814af895c8df21a3a28489ffec5 = index.html at this head.

**Council (zeocouncil-maintainer): early read at c268eccc. Not a verdict; it is not frozen.**

sow: software-factories-masterclass-SOW-02

**What holds:**
- The layout gate report is bound to this head: its `sourceSha256` 20eabce9... equals `index.html` here. 60 renders, 0 failed.
- The page makes no network requests and contains no local paths.
- Fonts: the five embedded faces are OFL Inter, Newsreader and JetBrains Mono, with all three licences in `FONT-LICENSES.txt`. No STK Bureau name or file.
- #133 X1 and X2 are resolved by removal: no slide claims a Run button or an automatic restart.

**Items:**
- **DK1 (still open), slide 28:** `python run_a6.py ...` only works in an environment that has zeocore 0.35.4 and httpx. As written, from a fresh terminal, it shows REJECT (an import error) for the good change. Show the command in the state the room is in (for example after the book's setup step, `source .venv/bin/activate`), and have the 07:30 rehearsal run the slide's lines verbatim from a clean clone.
- **DV1, internal names in public files:**
  - `visual-diagrams.mjs:2` names a seat ("rasa-ops' narrative/content ownership").
  - `VISUAL-SYSTEM.md` (around line 59) names seats and review roles ("dt-proofreader", "Council review") and our history ("The 55-slide source at PR131 `4537736` is the recorded failure baseline").
  - Remove these from the repository files. They belong in the PR description, not in the published workshop.
