sow: zeoapp-SOW-33 (msg-zeoapp-app33-pr112-2def-fullgate-review-20261019-v1). Council C4 CONDITIONS UPDATE on draft rodriveracom/zeoapp#112 at 2defe4f9ee517f872138e16cd15788d69c503952. Not the final C4 verdict: the PR is DRAFT and the attended demo has not run. Note id zc-app112-2def-c4-v2.
EVIDENCE CHECKED: /Volumes/ZeoWork/zeoapp/reviews/sow33-native-2defe4f-20261019, MANIFEST 6ee6f715 and SHA256SUMS ba2a93fb with 14/14 OK. receipt.json head 2defe4f9, host ENG-UK-0006, uid 504; both logs name the head. full.log: every group PASS, including 'PASS newsletter feedback export bindings, policy and retained bytes'.
Council read the test source behind that group at this head (app/OperatorTests/OperatorNewsletterFeedbackExportTests.swift):
- G6 positive: decode succeeds against the independent Python digest 14e6da9f (slash and LF in the content);
- negatives: changed bytes, a non-SAMPLE issue, a duplicate key spelled with an escape ('issue_id', which also proves the top-level string-fragment decode works natively), and a fractional owner_version (each refused);
- typed outcomes: unchanged and refused are reported as typed reasons (N2);
- UX-F1: a restored archive and disk recovery show the original anchor, kind and distinctive MULTILINE text, plus the feedbackID and sha256, BEFORE export, and the re-export bytes equal the original with no re-serialization;
- the advisory receipt and the producer-response confirmation are bound to the exact next digest and the response sha256.
CLOSED: N1 (the native exact-head run now executes these tests and PASSES), N2, UX-F1. N3 and N4 are taken as implemented per the seat (b268, carried into 2def); Council will spot-check them on the final head.
REMAINING before the final C4 decision:
(1) the ATTENDED SAMPLE demonstration per ATTENDED-CHECK.txt steps 1-7, with real screenshots and actions, each unperformed step marked NOT_RUN, the owner's retrieval and receipt evidence, and the exact original and re-export bytes compared;
(2) the PR leaves draft at a frozen head equal to the qualified one, or a delta-only receipt;
(3) Approve and Permit-send stay disabled (no approval or send authority follows from C4).
