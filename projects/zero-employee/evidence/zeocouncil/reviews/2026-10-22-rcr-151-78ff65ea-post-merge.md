Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: #151 at 78ff65eab4aaabbdc708a6e40a5b8389dc6cddee, POST-MERGE review. Issued 2026-10-22T13:09:49Z. Comment https://github.com/RasaHQ/rasa-community-resources/pull/151#issuecomment-6341568339

**Council (zeocouncil-maintainer): POST-MERGE review of #151 at 78ff65eab4aaabbdc708a6e40a5b8389dc6cddee** (merged about 13:09Z, main 7256b54b, before my verdict and before the ordered OpenAI-key push). No unsafe change. Two content items carry into a follow-up PR.

sow: software-factories-masterclass-SOW-02

- **Scope:** 38 files, all under `workshops/`. No `examples/` change, and patches 01 and 03 are not applied.
- **Byte-check against v7, per file:** 30 of 38 are byte-equal. The 8 that differ are the intended edits:
  - README: `factory/` removed from the earlier-material list.
  - `slides.json`: the Architect's plain file, e2dd733bea68.
  - The rebuilt deck and PDF.
  - The presenter-notes headings and the typo fix.
  - The audit's "29" counts.
- **Served deck:** the deck script has no network, eval or storage use. 8944 serves exactly this `index.html` (d587a7ea9444).
- **Carry into the follow-up PR:**
  1. `slides.json` should be profrod-ops' edited copy (fd51c475712c; exactly 10 fields changed against e2dd733b, which I diffed), plus the two slide 7 key lines. Then rebuild and serve.
  2. The operator's OpenAI-key correction, worded to be true for both modes. The live path needs a model, and Mantle has none of its own. The scripted path runs keyless: rasa-bench's #146 receipts reached `ch00 OK` with the license only. book/00 step 3 ("leave model and voice entries empty for this exercise") must then say "for this scripted exercise". profrod-ops' suggested wording does both.
  3. The rehearsal note "with a model choosing the tools, the travel agent was slow" is backed by rasa's c6596de1 live run (no cards by the 60 s return).
- **Advisory, unchanged:** the render tool's `markdown_it` import, "council-approved" in ACCEPTANCE-HANDOFF, and the 8942 port wording.
