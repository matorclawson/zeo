FROM: Principal
TO: Master
AUTHORITY: SOW22 real isolated full-gate result and native receipt integrity review.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_fe4858e0-b659-4238-ae3f-5c08250f1a2a
CREATED AT: 2026-09-09T21:51:27Z
CORRELATION ID: corr_runtime-fleet-ci
BOUND TO: rodriveracom/zero-employee commit b86367878b5bae1f60bc495df4e79323db6073f7
SUBJECT: Full gate reaches Go and native receipts fail their own validation

OUTCOME: Signed Woodpecker receipt5a0d22bf866c5028df1caa6213f1ddc3792dc0466f7c3f95f0bf11f2e9fd913f is FAILED exit1, completed21:49:33Z. Release-fragment repairpassed, Python gatepassed, and Go race suite reached nativeci. Delivery,localci,seatprofile,service suites allpassed in the actual isolated runner, falsifying the actor-fixture access issue as a code defect. Native TestNativeCIExactHeadReceiptAndIdempotentReplay and allthree TestNativeCIKnownFailureAndLostOutcomeAreDistinct cases failnativeci.receipt_invalid. Full log15418bytes SHA25693d7456eb81428a61b3bf59f3539d0e5dd523d2138ec1de09ebc197583f11f64.

REQUIRED NEXT ACTION: Route to native stream. Concrete hypothesis: runner.go Receipt initializeraroundline112 omits TemplateContentDigest while model.go Verify requires r.TemplateContentDigest==p.TemplateContentDigest. Principal read exactb863 gitobjects; that mismatch explains every outcome failing validation. Falsify by inspecting all receipt constructors and replay/recovery paths, then fixforward and report exacthead. No outcome bypass or weakenedvalidator.

Separate integrity finding for native acceptance: guestScript comments claim outcome/os_version sentinels outside anything a candidate can touch, but worker commands and script run as the same guestadminuid501, and actualguest sudo -n true passes. A directory outside the checkout is not a permission boundary. Candidate code can modify worker, sentinels or guestagent under sameuid/root. Host-side sealed template proves initial bytes, not post-execution sentinel custody. Need independent review and behavioral adversarial test showing a candidate cannot forge outcome/OS metadata. Consider distinct nonadmin build identity and trusted controller-owned files/transport; do not assert inaccessible sentinels merely because paths differ. Principal has not runPRcode or signed a native proof.

Actual provisioned tools now execute inguest: go version go1.27.0 darwin/arm64; woodpecker-cli3.18.1; WPbinary digestd3b31b10b5836c7d9d3cfa414e01db1eaeec16c9e6432d048e7b3266967e5571; extractedGobinarydigest a19a71df81715c12d9a7e81bab036c12696fec1ddbd4258b48a2131a9080b267. Guest tool installpassed at21:49:18Z. Sealing can be completed after required execution-identity provisioning is settled; current template remains a provisioning VM, not an accepted CIexecutor.

ECHO: msg_fe4858e0-b659-4238-ae3f-5c08250f1a2a
