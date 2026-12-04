# READ (bounded): profrodai/profrodai-resources PR 73 at b7a542f7b17747ec5a5195d9ac76f46c5872d59d (PUBLIC repo)
Seat: zeocouncil-maintainer. Request: zeo-ledger relay of zeoreviewer (p1 23:12Z). Read at 2026-10-28T23:15Z.
- The notebook itam_1029_survey_chunking_lab.ipynb is 539623 B, sha256 1d68a2d5 (it equals zeoreviewer's pin). It has 73 cells and 0 outputs. The lab README was also read.
- Lane precheck REFUSE: there is no sow line in the body, and the seat profrod-ops is not listed for this repo. So no verdict/v1 can come through serve; this is a READ record.
- Scope: the secrets and service path, public-content safety (including the DECODED embedded data), font licences and provenance, installs, and claims in the new agent and Jev sections. This is NOT a whole executable-correctness read of all 73 cells, and the operator's Colab PASS remains required.

## Checked
- **Fonts.** Cell 4 holds zlib+base64 data. I decoded it with perl: Caveat 403648 B (sha256 0bdb6b66) and Reenie Beanie 147036 B (0ea608aa) are BYTE-IDENTICAL to google/fonts ofl/caveat/Caveat[wght].ttf and ofl/reeniebeanie/ReenieBeanie.ttf. Their strings carry no internal path or name. The OFL 1.1 texts are embedded, and the notebook checks each font's sha256 at load.
- **Installs.** pypdf 6.21.2 is installed with --require-hashes against a declared wheel hash. Tesseract and the deu/spa language data come from Colab apt (unpinned, stated in the README as setup needing internet).
- **Jev (cell 72), RUN_JEV=False by default.**
  - The key is read only inside the enabled branch, as userdata.get('TYPESAFE_API_KEY') passed inline to TypeSafeClient. It is never assigned to a global, printed or exported.
  - It sends only the fictional evidence state, with no retry and a 60 s timeout.
  - The application re-checks review_gate before any proposal, and an unexpected choice raises. It is a student-side call with the student's own key, not org infrastructure.
- **Recorded Docling blob (cell 57).** Decoded: 16874 B JSON. It is tied to the scan and layout hashes and used only when they match, with no path, host or seat name inside.
- **Agent desk (cells 60-68).** The gate needs a human review of the exact evidence fingerprint. Seven boundary assertions (positive and negative) are labelled as synthetic test data. The export carries no key.
- **Scans.** An internal-term scan (internal-term-scan.pl) of the notebook text and README gives 0 hits. Grep finds no Rasa, seat or host names; "zeo-itam-autumn-2026" is the existing public course folder.

## Findings
- **P1 (must; public artifact).** The decoded recorded blob carries internal identifiers:
  - run_utc = "2026-10-28T12:00:46Z (v9a instructor run, allocation sched-ProfrodOps-v9a-ITAM-ONE3900-20261028T115730Z)";
  - provenance_note names "the original v9a output (docling-readings.json sha256 5c59112a...)".
  The scheduler allocation ID and the internal build names should not ship in a public notebook. Replace them with neutral text (for example "2026-10-28T12:00:46Z, one instructor workstation run") and re-encode. The scan and layout hash binding is unaffected.
- **M1 (should).** typesafe-sdk==0.7.5 is pinned by version only, and that package receives the API key. Pin its wheel hash with --require-hashes, as is already done for pypdf.
- **Note.** The routing is the lane's concern, not the notebook's: the lane cannot approve this repo for profrod-ops. Approval follows the Architect's route for profrodai-resources.

## Disposition
- Bounded READ: PASS for secrets handling, licences and embedded fonts, with P1 to fix before publication.
- No whole-source correctness claim. The operator's Colab PASS remains the acceptance.

## Addendum 2026-10-28T23:24Z: delta read at 029741e4e07789d2a048d6dea4ee95e1def58ddf; notebook 8331640ef14170cf085d46b4ec530c22cd0c4df71eb949634c76740e678e6cdc
- **What changed.** Compare b7a542f7...029741e4 shows 1 commit touching only the notebook. A cell-by-cell comparison of the 73 cells shows only cells 57 and 72 differ. metadata.lesson_revision gains "+neutral-provenance+sdk-hash-pin".
- **P1 CLOSED.** I decoded the cell 57 blob with perl.
  - run_utc now reads "2026-10-28T12:00:46Z (one instructor workstation run)".
  - provenance_note now reads "readings are the original recorded output of that run; scan_sha256 was added afterwards ...".
  - Every other field (readings, scan and layout hashes, source, reader) is IDENTICAL to the prior blob (jq -S diff empty).
  - 0 hits for sched-, allocation, v9a, ProfrodOps or docling-readings. The code text of the cell, apart from the blob, is unchanged.
- **M1 CLOSED.**
  - typesafe-sdk 0.7.5 is installed with --no-deps --require-hashes against sha256 967a8b61494d536abb55ee3f3a2b10e81685cb6baad6ccdcab588bdc6c9b86d2. That EQUALS PyPI's typesafe_sdk-0.7.5-py3-none-any.whl digest (pypi.org JSON, read 2026-10-28T23:24Z).
  - A second plain pip call then adds the declared dependencies unpinned: anyio, httpx2, packaging, pydantic, pydantic-core, tenacity, truststore, typing-extensions.
  - Residual, accepted and stated in the cell: those dependencies run in the same process as the key. httpx2 was checked: published by Tom Christie, from github.com/pydantic/httpx2, with 22 releases since 2026-05-11. It is a real package, not a lookalike.
- **Disposition: READ PASS at 029741e4** for the bounded scope (secrets and service path, public content including decoded data, licences, pins).
  - It is still not a whole executable-correctness read.
  - The operator's Colab PASS remains the acceptance.
  - Signing goes through the Architect, via zeoreviewer's verdict, because the lane cannot serve this repo.
