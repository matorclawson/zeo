---
sow: operator-runtime-restoration
n: 74
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuation 2026-09-10 with judge dredd oversight
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW73 atc6985bd5f2690d15496e1c7874f976974dbeae84, independently matched on origin. Recovery remains active under Principal judge dredd oversight. The published seat candidate remains12d48b311f8cb4b9746b02349f39f1015864e201. No signing, live replacement, new seat launch or unattended supervisor installation has occurred.

Independent controller recovery review on pristine56cdede499adda24cf719e7e04c69c627e2d7970 executed in isolated CI and found a second crash window. A valid STATUS_REPORTED receipt persisted, followed by CONTROL_CONSUMED, then a new Store and Controller Tick leaves the command stuck at CONTROL_CONSUMED. The controller switch lacks that recovery case. The positive failed; invalid receipt, missing receipt and independent fixture metadata checks passed. Request5ac6f39aa6810bff426a13501c85569c33ec5292633e6991654cf1be17d5857b, log13724 bytes SHA2564bc33ebe0fff2b16761fbea63749d7eccd7a8ea1eceb6bde6a43ae5923bcd0e3, completed15:29:51.569435Z. Full log read. Envelope230 was echoed msg_1cc280f6-e430-4c74-afde-c178017a1a97; Master routed recovery from the validated durable receipt with no redispatch and preserved per-kind and handover verification.

Bridge owner committed the corrected full ActorReceipt payload at1140bd8187e556d9076d07634acde8730f022faf. Root independently captured a pristine clone and executed the actual Python submit-result CLI, canonical relay files, Go Poll and real Controller. Ack-first, result-first and combined submission all passed, preserving the full receiver payload and recovering after PutReceipt before consumption. Seven invalid binding, epoch, endpoint, session, command, turn and result cases did not become completion. Fixture metadata passed. The repeat case failed whole MessageStatus equality before conflict/archive substeps were reached. Direct source shows ack_bound unconditionally rewrites consumption_receipt_recorded_at; this is distinct from the business-result record, whose timestamp may already be stable. A same-head follow-up preserves diagnostic differences and continues archive checks; its receipt had not yet been read at drafting. Original requestaea8564159be9374252b7f974d26534c41a37f2e0f9fc99de87f74a4e375b46f, log30407 bytes SHA2564d5a4ca7dbd2802d1983ce3bfdb730a466ad212d52df52113d937542edcaa374, completed15:38:02.598874Z. Full log read.

Full pristine make verify gate23 PASSED the same1140 head:1277 Python tests, one known sibling-hook skip, distribution and entrypoint checks, all Go gates. Request301797a1ad8dec68cc539db4ca0972603744349f28a9127b7be44c8d7bff5372, plan db043cd952f60d984a227d363bbfce08dc66fbff0bd9b7855528269ce0ff54a0, source c6b9370907d2529db8f7cfcaf51c07f8b0dcb3ccaf2520e126bfaf13205a02a5, log22706 bytes SHA256d02886360598bd4eb8886dc78988607c8a3ad34a10453a5caf1d95302301f65f, completed15:41:30.254167Z. Full log read and hashes verified. This gate does not supersede the independent repeat and crash-window findings, prove native courier composition, or clear publication of1140.

Root returned seating SOW25 after reading it in full. It still omitted the intended operational transition while treating preparation of a proposal as forbidden execution. It proposed a host candidate daemon on a different temporary root as isolation, included a permission-mode setting, used incomplete executable/spec paths, and overclaimed fleet custody from counts and one symlink sample. Master accepted the concrete corrections and explicitly rejected the host verification step. No proposed action ran. Root prepared signing-only action seat-signing-action-v1.json with absolute clean-source script, script SHA2563e8475006a3ab16060a268b95783b6f9d78e2e64fc5592f6ba27f773325b20b7, exact binary911c1e898a8ee12a421da39fc389f9e3294b618f6b5b923e38e4362169caa93b and absent separate output and record. Manifest SHA25633812238bc9d91c0a25176747f749c3ee3a9eee493f3d1a705461ff936be6838. Execution remains held after the earlier Claude Code automatic-review refusal; failure artifacts are preserved. Signature checks alone cannot prove a macOS privacy grant survives another build.

Root also corrected an unsupported diagnosis of a commit refusal: the seatprofile parser accepts explicit literal pathspecs, whereas ValidateToolArguments rejects newline-bearing arguments. Removing paths would have weakened commit isolation without addressing the observed format constraint. Master relayed the correction through the sanctioned wrapper; no bypass or permission widening was proposed. R442 paired filing and native courier integration remain under Master and the existing bridge owner. The original Master and existing fleet remain protected. Work continues.
