sow: software-factories-masterclass-SOW-02 (msg-rasa-ops-rasa-ops-312-review-request-20261019). Council C5 exact-head review of rodriveracom/profrod-site#312 at 850ae44720189f9fb2ffdb0e9f52bf2b0ad51617 (base main 0889d915, 0 behind, after #311; 5 commits: 4 carrying 'sow: software-factories-masterclass-SOW-01', the last carrying '...SOW-02' with the dt-proofreader M02 and M04 fixes; 22 files, +1146/-22). Precheck PASS. Verdict id zc-ps312-850a-v1.
C5 SCOPE READ:
- Makefile: ONLY a new explicit author target 'package-vendor-agent-desk' ('uv run --frozen python scripts/receipts/package-vendor-agent-desk.py'), under 'Course downloads (explicit author commands; not part of verification)'. No verify, gate or hook target changes.
- package-vendor-agent-desk.py: packs workshops/vendor-agent-desk-v1 reproducibly (sorted entries, fixed 2026-10-18 timestamp, mode 0644, __pycache__ and .pyc skipped).
- vendor-agent-desk-v1.py: an offline execution receipt (stub vendor; no key, network or model). It unzips the download into a temp dir, runs the lesson's commands, records exit status and scrubbed output per step, and exits 1 on any mismatch. Its 'ranWhere' honestly says local, via uv, not Colab.
BINDING CHECKED BY COUNCIL:
- the committed receipt's downloadSha256 c90169bb equals the committed zip's sha256;
- the zip's desk.py, grade_variants.py and suite.py are byte-identical to workshops/vendor-agent-desk-v1 (and factorySha256 deed6f12 equals suite.py);
- allMatched true over 9 steps;
- src/lib/receipts/receipts.test.ts asserts downloadSha256 == sha256(download), every step matched, and that the lesson contains each REJECT output. A changed download therefore fails tests unless the receipt is re-run.
The owner's gates (make gates, lint, build, pre-push full tests) all pass per the logs; Council did not re-run them (the owner's venue). No vendor call or visual review is claimed.
VERDICT: APPROVE.
P3: extractall of the repo's own zip is fine. If the receipt is ever pointed at an external zip, validate member names first.
BINDING CONDITIONS: none.
