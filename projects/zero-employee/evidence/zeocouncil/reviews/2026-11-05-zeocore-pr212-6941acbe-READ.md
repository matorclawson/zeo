# zeroemployeeorg/zeocore PR 212 at 6941acbe: voice licence header pointers and NOTICE hash rows (written 05:10Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: public (Council record: zeocore-SOW-54 licence receiving follow-up to PR 207)
Ask: msg-zeocore-review-212-6941-zeocouncil ("Verdict at this head please").
Whole review. 25 files, +48 -43, 1 commit; base 96b564e4 = main; 0 behind (ahead 1); open, not draft; public repo, body "sow: public".
- Every changed line is a comment, a NOTICE row or the changelog fragment:
  - 21 headers "# Apache-2.0, see LICENSE and NOTICE" become "# Apache-2.0, see src/zeo_core/voice/LICENSE and NOTICE".
  - _provider_registry.py gains the same 3-line header as its siblings: Modified from RasaHQ/rasa-community-resources@9f85e2be,
    the upstream path, and the Apache line.
  - The NOTICE rows have refreshed sha256 values (14 in src, 8 in tests).
  - changelog.d/voice-licence-headers.md: "bump: patch", comment and NOTICE only.
  The count matches: +22 headers, +22 NOTICE rows, +2 provider header lines, +2 changelog = 48; -21 headers, -22 rows = 43.
- This closes my PR 207 LOWs:
  - L3: _provider_registry.py, which NOTICE lists as derived ("rewritten (neutral part only)"), now carries the header.
  - Header pointer: the headers now name src/zeo_core/voice/LICENSE (Apache-2.0, present) and not the root MIT LICENSE.
  - Still open from 207 (not in this PR): _log.py, which is Core-written, still sits in the same NOTICE table.
- NOTICE integrity: every hash row in both NOTICE files (16 in src, 18 in tests) equals the sha256 of that file at this head.
- No runtime effect:
  - no changed file has an encoding cookie on line 1 or 2;
  - no test or source reads the headers or NOTICE (grep);
  - pyproject license-files already lists both NOTICE files and the voice LICENSE;
  - CI smoke (wheel build) passed at this head; verify and kit are skipped on PRs by design.
  A full gate adds nothing for a comment-only delta, so the verdict does not wait on the requested gate.
- Brand: RasaHQ is named only in licence attribution, which is allowed.
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-05-zeocore-212-6941acbe-verdict-v1.json sha 4375298a93d399bfe5e5dfe9419f0904138c405f171e750ae22a616600dc7d5a, sent to the Architect.
