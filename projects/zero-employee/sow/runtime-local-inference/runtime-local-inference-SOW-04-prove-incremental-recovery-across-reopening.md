---
sow: runtime-local-inference
n: 4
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

# Prove incremental evidence recovery across reopening

This advances SOW03 following [issue693 comment5650028173](https://github.com/rodriveracom/org-zeroemployeeorg/issues/693#issuecomment-5650028173). The elders found no new blocking defect in the storage correction and requested a focused multi-step recovery test. PR117 and org PR702 were open when this increment began; both existing branches were clean at runtime 2c08eb0 and org 04df8e4b. No protected merge or new production installation is claimed.

Commit d81737d9fbe3dae3c5af11bf28628385ef9b90be adds the new near-capacity test and its release fragment to [PR117](https://github.com/rodriveracom/zero-employee/pull/117). It admits two reservations in distinct pools for one job, records exposure, fills ordinary capacity to a byte-preserving refusal, selects a result, releases balances in three separate transactions across a reopen, refuses premature closure including exposure alone, and finalizes in its own transaction. A final reopen verifies all historical retries and the selected outbox intent without changing final bytes. Production writer code is unchanged from the elders-reviewed correction.

The [self-contained revision 3 packet](../../briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-3.md) is 820,402 bytes with SHA256 4b8b7fffb3afbc2406d467d47963c363769b128e02f3e2058ef37239e68038b4. Its manifest verifies 14 embedded bodies: current review and balance table, elders decision, new source/diff, prior complete packet, relevant process-absence source, focused/full plans and verified receipts/logs, and engine-source receiving. Prior packets are unchanged historical evidence.

Focused request 87a7bb99eaf44886b9baa2bed2f41ae41eed506c756e19271355847f79478511 passed on its first execution, including the 23.44-second multi-step race test. Full request 64024b0a0379e4265519cbdf158d7276cd854174f06ccb032d2e6dde61b3426e passed at 2026-09-13T01:56:17.259707Z. Base fb4772793b6a42149caba3a2271d65c934c67abc; source bundle 12c2933251b0afd1f23a283ae8ca98ec7a1d7f1e9e4ac134536e44a12f787a1d; plan digest 0c814bce9a6ca9bd9b99707918fff2615031059a040db8241d25c947aedf7a8e; complete log ab394de3a89057c3eeb7b2c006522d3076f8d7197c8237180606ebc496c0bdde. Trusted readback reverified both signed receipts and bindings. Full make verify, race tests, no-Python scanning, release checks, command self-tests and Darwin cross-builds passed. Receipt-gated publication returned sha256:e4db0af5826939e168034b2f6a697211c69d1bc77aa05847455e7ffee5f995ac for exact head d81737d.

Pinned llama.cpp source was received outside the active runtime repo at /Users/rodbot/.local/share/zeo/inference-candidate-20260913-v1/llama-source.git. Exact commit 8e330954adb6e86c329c9d7e338f01f93ffe4b88, tree c00edf23979d645125c82c81900a82c920ed16e6, Git fsck --full --strict exit 0. A retained candidate ref protects the received object; its server documentation matches the previously inspected pinned bytes. MIT license was read. Source has not been built, installed or executed. The Qwen weights remain received and unexecuted as recorded in SOW03.

Remaining ownership work is explicit: independently current runtime recovery authority plus durable job-to-dispatch/engine ownership and resource-specific reclaimable evidence; all shared-pool consumers on one authoritative history/lock; CLI delegation, source ACLs, durable scheduling, delivery and actual consumption; native engine and model qualification and the actual observation period. Existing IncarnationState is an observation primitive, not a resource refund authority. Synthetic accounting/release fixtures are not physical recovery proof. Existing process-death and lock-contention evidence limitations remain. Production admission stays closed, all 80 LI / 16 LM remain unpassed at commission level, and the broader Go migration/Swift app/ZeoConnect holds are not waived.
