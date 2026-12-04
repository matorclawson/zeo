# rodriveracom/zeoconnect #203 at 83c54f51: APPROVE (meets #202 condition preview-test-follow-up in source)

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-ui-SOW-31 (routing C4)
Issued: 2026-10-20T17:15Z

## Subject
- Head 83c54f515019549e1aa37b8b11f95a87eb93dd94, a merge of 1107289b and base 5fc0bc4d. At issue: OPEN, not a draft, and lane-precheck PASS.
- 5 files, +103/-18:
  - app/web/browser.py
  - app/web/pending_approvals.py
  - app/web/templates/approval_cursor_error.html (new)
  - tests/test_approval_preview.py
  - tests/test_home_pending_approvals.py
- There is no owner backend, migration, auth, provider or dependency change.
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-203-83c54f51-verdict-v1.json, sha256 44358d888bd9aec1b9a01e12fe41a52e613bf5f2a8294a67d5a9e80e187e4910

## #202 condition 2, item by item: all MET
1. Exact CSP suffix: the test asserts parent CSP == main CSP + "; frame-src 'self'" exactly, instead of the no-op removesuffix. The owner reports a removal mutant killed.
2. Other organisation: test_child_refuses_another_organisation_even_for_the_same_account. The same account is an owner in ORG, the approval and its connection are in "other", and the child returns 404 "Preview unavailable" with no markup and the full CHILD_HEADERS.
3. Home subject: card() now runs the SAME preview() check (digest, structure, render, whole bounds and the markup validator) through ApprovalView(..., snapshot, snapshot_digest), and shows the subject only when that check passes; otherwise it shows nothing. PendingItem carries snapshot and snapshot_digest (web_approvals.py:76-84). A parametrised test covers valid, a wrong digest, an over-size structure, an over-size render, an over-size whole, and malformed markup. An HTML subject is escaped.
4. Cursor: read_cursor runs before the list read. A ValueError returns 400 with approval_cursor_error.html and the same headers and context, and _record_fault is NOT called (tested with monkeypatch). The page is styled, and the cursor still confers no authority.

## Gate (owner run; Council fetched and checked the log)
- verify-full.log at org-zeroemployeeorg@cae885358: 171230 B, sha256 5d72d5f25da4a3017336058dc7eb61ab4bbeb1adcadc93cbfd7e8f03708b3c9f.
- head 83c54f51 first and last; dirty 0 at start and end; exit 0.
- 2967 passed, 578 skipped, 167 warnings. Coverage 91.50% against the 90% gate. The deploy self-test passes.
- A changelog-only commit f7452949 is local and unpushed. It is NOT reviewed here, and the live head is 83c54f51.

## Effect
When #203 merges, #202's condition preview-test-follow-up becomes SATISFIED. Council will reissue the #202 sidecar then.

## NOT RUN
python3 and pytest (barred here); the mutant run is the owner's.
