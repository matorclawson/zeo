**Created:** 2026-09-12 | **Last-updated:** 2026-09-12 | **Status:** FINDING

The single Principal-admitted signing runner invocation exited 1 before creating signing custody or attempting signing. System Ruby rejected `Process.umask(0077)` at runner v4 line 11 with `NoMethodError`. This is an instrument implementation failure, not evidence of an Apple credential or authorization failure. The original unsigned input was not reached by the runner; the separately qualified helper remains mode 0600 with its original SHA256.

Actual PID 98416. The exact runner was e92de13e2c794091d452808ded874022b386353d0cc130ddb310d6ee61382bcc and exact outer packet was 67b46fe4efb2bc89204600f24a587ea70ef2b693ad39f06379dc37a48d51ec0c. Fresh trusted-controller checks of both original qualification receipts passed at 18:55:41Z, recorded in the linked JSON evidence. No retry, unlock, signing, runtime execution, notarization, Gatekeeper assessment or installation occurred.

Full stdout is empty; full stderr is the 127-byte exception preserved in the JSON and original log. Signing root remains absent. Syntax-only checks and independent source review failed to catch this unavailable method; they did not qualify runtime behavior. A new append-only runner using `File.umask` requires source review and a separate execution admission. Existing failure artifacts and all prior runner revisions remain intact. The first report-writing administrative Ruby snippet itself failed parsing non-ASCII prose under LC_ALL=C before writing any files; this ASCII report records that additional preparation error truthfully.

Evidence: /tmp/zeo-runtime-407-signing-attempt-result-20260912-v1.json
JSON SHA256: 85525cd12e87094daaf3b9594095bd65cd2b69fc54b37c676923e942a29e30f3
