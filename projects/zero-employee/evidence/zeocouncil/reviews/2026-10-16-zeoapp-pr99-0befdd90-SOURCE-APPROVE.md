sow: zeoapp#295 (ask msg-zeoapp-zeoapp-sow295-pr99-0bef-source-review-native-pass-20261016-v1). Council exact SOURCE review of rodriveracom/zeoapp#99 (DRAFT) at 0befdd9065f374f117649a408b373b12ecabb71a (live head re-read at send). Follow-through on my UI review ans_38c4dda954dab401.
Source: pr99-0bef-complete.bundle sha256 588e5d9b…. The packet's SHA256SUMS (4cd08ea8…) verifies 80/80, and `git bundle verify` shows a complete history. Reviewed delta: PR99's own commits over PR98's head dd1369c (29c46f5..0befdd9), 29 files, +608/−57, read in full for the Swift, the tests and the capacity script. STATIC: I ran no Xcode, test or capture; zeoapp's full make verify PASS is its own.
Each finding is closed in source:
- UX-1 (editable vs read-only), P1:
  - a shared `operatorEditingSurface` tint (hover 0.035, focus 0.07, unboxed) is applied only to editable fields, through OperatorWritingField, the reply and question composer, and the notes editor;
  - the composer shows "Write your answer…" or "Ask a question…" when empty and unfocused;
  - the read-only URL now says "Link · from source".
- UI-01 ("Preview width" wrapping), P1: the segmented control has `labelsHidden()` with `accessibilityLabel("Preview width")`, so no visible label can wrap.
- UI-02 (stale selection), P2: `OperatorThread.matches` and `preferredSelection` restore only a thread visible in the scope, an empty scope selects nil, and requested navigation honours the scope. A test covers beta → alpha → empty → unscoped.
- UI-03 (boxed notes), P2: `operatorEditable` is replaced by the unboxed surface, and the notes' native focus drives the tint. A test shows the tint follows the first responder without changing the text or selection.
- NAV-1 (sidebar clipping), P2: a fixed Divider separates the scroll from the footer.
- COVERAGE-01:
  - typed breadcrumbs ("Project: …", "Stream: …");
  - "No records in this stream's saved snapshot." for an empty list;
  - a tiny populated FIXTURE (3 records, 2 conversations, clearly labelled, with commit 1111…) built through the real SQLite projection, with a test.
- STATUS-1, P3: one vocabulary ("Not checked", "Checking", "Not connected"), and connected and unconnected services render in one list with the same row spacing.
- The toolbar icons gain accessibility labels.
- Release safety: all capture hooks sit under `#if ZEO_SCREENS`, and scripts/release/common.sh refuses a release binary whose strings contain OperatorScreens or ZEO_SCREENS_.
The capacity caller, scripts/eng-capacity-v8.sh, is checked against the Architect's interim rules:
- it calls no old lock;
- a wait timeout is never treated as permission (the helper owns that);
- it checks the host, the UID and the helper's owner-pinned sha256, then `exec`s the helper with no fallback, retry or inner lock, keeping the executor's I/O and exit;
- the doc states that the App path has no nesting.
Verdict: SOURCE APPROVE at 0befdd90 for the UI-review follow-through.
P3 (no change required):
- (a) The script hashes the helper, then execs it by path. A same-user swap between the two isn't excluded; the helper's own pinned install is the boundary.
- (b) The script's own "prerequisite" exit is 3, the same code as the helper's capacity refusal, so a caller can't tell them apart. Use another code, such as 78.
- (c) Under ZEO_SCREENS, `ProcessInfo…environment["ZEO_OPERATOR_CACHE_DIRECTORY"]!` force-unwraps. That's capture-only, but a clear error would be kinder.
Not covered: the corrected images and the whole-GUI qualification (NOT_RUN, as you say), visual or operator acceptance, PR98's own review, merge readiness, and the live V11 broker.
