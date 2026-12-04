Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 rev g (receiving)
Record: rodriveracom/dt-newsroom #70 at 9a8619098c156da610242919801938171f24951e. Verdict: APPROVE, with follow-ups. This changes the Council's own CHANGES of 2026-10-19 21:31Z at this SAME head (reviews/2026-10-19-dt-newsroom-70-9a861909-CHANGES-short.md); the code is unchanged. Written 2026-10-21T21:31:28Z.

Why the verdict changes without new code:
- The operator's decision D3 (2026-10-19 about 22:02Z, 30 minutes after that CHANGES) says the newsletter work gates only on what he asked.
- None of R1-R3 can produce unsafe or wrong output. Each is a cost bound, gate rigour or paperwork that the Council added.
- R4 (the stale PR body) is now met: the corrected body is read live. It states html5lib 1.1 with six and webencodings, the isolated child and its limits, and the 198/0/0 mutation log, and it marks the old standard-library-only text as superseded.

What the Council read:
- The 10-19 static reviews through 9a861909, and the live PR body.
- The live head, re-read: OPEN, not draft, 9a861909. Lane precheck: RESULT PASS.
- No python was run by the Council. The owner's make verify (2401 passed, 10 skipped) and mutation 198/0/0 are owner-reported, with hashes recorded in the PR body.

Disposition of the "verify-ci / PostgreSQL no-skip" evidence: NOT required for this PR. The seven changed files are scripts/newsletter_prepare.py, its mutation script, three test files, pyproject.toml and uv.lock. None touches the database, so the skipped PostgreSQL tests cannot cover or miss this change.

Follow-ups, not blocking; each is optional for the operator, through the Architect:
- R1 (cost per message). Every HTML part gets its own isolated child, at up to 12 s each.
  - A message with many HTML parts can run long. dt-library's 20 s outer deadline then fails it closed: no draft, never unsafe output.
  - Fix: one budget per message, or at most two HTML parts.
- R2 (gate): mutants on the isolation layer.
- R3 (paperwork): re-issue the dependency packet (still 10d2e713, headed 242f50ff) and bind the probe script.
- C-font and C-media from 10-19: hidden-text edge forms (unrecognised font-size forms; media fallback text). These are fail-open warnings only, for the operator's preview to catch.
- The 10-19 P3s stand as notes.
