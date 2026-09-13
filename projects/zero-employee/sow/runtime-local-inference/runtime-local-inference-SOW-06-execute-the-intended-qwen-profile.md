---
sow: runtime-local-inference
n: 6
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

# Execute the intended Qwen profile in isolation

This advances SOW05 under elders issue693 comment5650321688, which closes the focused multi-step recovery test gap without another review round and commissions isolated model execution. Production admission remains closed.

The [flat revision 5 packet](../../briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-5.md) contains 63 byte-verified bodies, 1,842,318 bytes, SHA256 9e413516049c86386f027e7f9b11a511d6186996e1d6e385dd34d16a5ad9836b. It includes the prior packet intact, actual code and diff, exact plans/scripts/harnesses, failed and passing signed receipts with full logs, pinned artifacts, memory snapshots and owned-venue teardown. The manifest checks every body against its original bytes.

Runtime PR118 at d3a1f736e983d2be48fa52b5acaf1db35e1d2845 adds dedicated zeoci-prefixed venues and binds their identity in completion, recovery and replay receipts, preserving the historical zeoci identity and business-profile refusal. Its exact-head full isolated Go gate passed in request 8f2e4948e13911205929470eaa68e1250221308857acff3bec58673647b43085; macOS unit, native-kernel-courier and App runtime checks also passed. The packet retains the ENOSPC, shared-fixture and release-metadata preparation failures and their corrections. Eleven completed guest jobs were archived and retired with the qualified Go helper. No production CLI was replaced.

Qwen request 711ddf654344a72117c5210721cc824bdcf1831022408d04128ab6a3474e57b1 passed on the reserved four-CPU/12-GiB Linux venue. One 8192-token context loaded, missing/wrong API keys refused, and nine prohibited-endpoint probes returned their expected refusals. A 36-token synthetic prompt produced exactly 16 completion tokens at its requested limit. An active stream was cancelled; server logs show its task released before a follow-up returned four tokens. Graceful teardown took 151 ms without forced kill. Observed process RSS peaked at 6,303,944,704 bytes and container accounting at 10,702,602,240 bytes including file cache and harness overhead. These are overlapping scopes, not additive values or a GPU cap.

The first model run failed a properties assumption. Source inspection proves that explicit request limits override the CLI prediction fallback and properties expose fresh task defaults. The corrected harness tests explicit bounded output; production Go admission still needs to enforce the commissioned ceiling. Both runs remain visible. Tokenizer override/deprecation warnings and LCP slot-selection messages are retained; the synthetic output does not establish broad tokenizer or jurisdiction-isolation correctness.

All artifacts were received and checked against signed log hashes before stopping the test VM. Shared zeoci remains running. No host candidate was executed or installed. The active runtime tree contains no tracked Python source or Python dependency manifests; the private principal-account Python archive remains archived. Go runtime, Swift app and the commissioned external C++ engine remain separate. PR113 is still draft with its independent operator-native check failing.

Resume at independent recovery authority tied to durable job/attempt/engine ownership, shared-consumer resource accounting, source/delegation authority, durable scheduling and actual actor consumption. Native Darwin/Metal qualification, maximum-profile and jurisdiction sentinel probes, the independent quality corpus and actual observation period remain open. No 80 LI / 16 LM commission-level pass is claimed. All decisions and findings from this increment are filed in this chain and its packet; no new elders permission is required to continue the already commissioned implementation.
