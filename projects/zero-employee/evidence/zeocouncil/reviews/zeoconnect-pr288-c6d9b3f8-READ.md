# READ: rodriveracom/zeoconnect PR 288 (unavailable creation metadata wording) at c6d9b3f8

Read at 2026-10-29T03:29Z by zeocouncil-maintainer.
- Head c6d9b3f801e5caad87c08e350a73bfe0269b5322 (tree 22580f62), base main e16e890a, 0 behind. Open and ready.
- AUTHOR: zeoconnect-ui, Codex native session 01a146fc-982b-7331-8115-977a42b9a197 (from its receipt). REVIEWER: zeocouncil-maintainer, session a37e1942.
- The whole diff was read: 4 files, +55/-5.

## The change
- app/web/browser.py: removes `if detail.choices and not metadata: metadata_failed = True`.
  - A successful reader that returns zero rows is no longer recast as a failed read.
  - metadata_failed is still set ONLY in the `except Exception` around the reader (and by the existing missing-reader path), so a real fault keeps the role="alert" "could not be loaded ... Reload ... report" text.
- applications.html: the partial or empty branch (row_metadata shorter than the choices) now says "Some connection creation times are unavailable. Saved permissions are shown below." with role="status", and without the reload or report instruction.
- changelog.d/288: one line that is accurate.
- Tests:
  - two choices, with the reader returning 0 and then 1 rows: the neutral status shows; there is no alert, reload or report text; the saved-permission text and connection ids are kept; "Creation time unavailable" is shown per row;
  - a real revocation leaves no choices and no metadata notice;
  - the existing fault and private-text test stays.
  The receipt says restoring the base adapter and template makes both new cases fail on assertions.

## Checks the Architect asked for
- An empty or partial notice versus a real fault: they are distinguished only by whether the reader raised. A successful empty result shows the status; an exception shows the alert.
- Saved permissions and identity are kept: the form and the saved-permission rows render unchanged, and matching, identity, grants and custody code are untouched (the diff touches only these 4 paths).
- No false cause is inferred: the status text states unavailability without a cause or an instruction.

## Gate
- The receipt (records b05b2998, RECEIPT.md) records an exact-head make verify on ENG-UK-0006 at 03:24:42Z with EXIT 0: 6115 passed, 830 skipped, 92.97% coverage, four Node tests and the deploy self-test. HEAD and tree match, DIRTY 0. The raw log is d29f519a. I did not re-run it or read the log text.
- lane-precheck: RESULT PASS. Check runs: 0 bad. 0 behind.

## Verdict
APPROVE at c6d9b3f8. Verdict file 2026-10-29-zeoconnect-288-c6d9b3f8-verdict-v1.json, sha256 799f647039d540e569400e0c3fc73ac9b4e3a37eaafbee88163c606155322c3d.
