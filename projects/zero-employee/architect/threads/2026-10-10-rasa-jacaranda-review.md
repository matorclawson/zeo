# rasa: Jacaranda voice tutorial, website PR 112, resources PR 79, org-rasahq PR 57

**Created:** 2026-10-10 · **Status:** 112 and 79 CHANGES REQUESTED (one naming item); 57 approved, held until the names settle · **Author:** the Architect, with a read-only review agent

## Verified
- **Heads:** bcdee74c, a1f3dd12 and 885291ec.
- **Resources:**
  - `make validate` passes, with 169 tooling tests (1 skipped), lint and pin drift clean. Run in a scratch worktree at a1f3dd12.
  - All 24 `source_sha256` values in `verification.json` match the files.
  - The live guards are at `shared/bank_research/casework.py:68-71`. The only unsafe variant is built in memory with AST plus `patch.object` in `tests/test_mantle_native.py:74-92`. There is no runtime switch.
  - No secrets.
- **Website:**
  - FICTIONAL-BUSINESSES.md has 18 identities and 130 references (92 website, 38 resources).
  - The four refusal-test names exist.
  - Four guide snippets match a1f3dd12.
  - No benchmark figures, rankings or acoustic claims.
- **Org:** the record_ref exists, dated, `status: SHIPPED`.
- **Not run:** the tutorial suites, which need Python 3.12 and licensed rasa-pro. The live worker run and the browser checks are the seat's claims.

## Findings
- **Medium, both PRs:** "Magnolia Hotel" (`casework.py:8`; `FICTIONAL-BUSINESSES.md:41`) is the name of a real US hotel brand. A public tutorial showing it as a charge the caller doesn't recognise breaks the register's own "imply no relationship" rule. Rename it to an unused tree or flower name, under the COMMISSIONING rule.
- **Low, website:**
  - `FICTIONAL-BUSINESSES.md:30,33` mark Meridian Bank (a real US bank) and Amber Grid (a real gas transmission operator) as "keep". Both names existed before this PR. Recommend renaming them in a follow-up, or record an editorial decision to keep them.
  - The guide's line 88 links `casework.py#L42-L83`, but the file has 75 lines.
- **Low, resources:**
  - `verification.json:9` says "26 tests pass", but the receipt shows 26 ran, 24 passed and 2 were skipped.
  - The CATALOG.md `deepagents-to-mantle` entry is outside the stated scope; harmless.
- **Low, org 57:**
  - `requested_by: unknown`, while the body names the operator.
  - Line 43 says Magnolia appears in the website prose and diagram; it does not.
  - The same "26 tests pass" wording.
  - The release-artifacts SOW rests at DESIGN, a working status. Rev 16 wants HELD.
