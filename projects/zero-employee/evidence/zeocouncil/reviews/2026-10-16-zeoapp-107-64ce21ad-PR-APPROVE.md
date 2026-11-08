sow: zeoapp#294 (ask msg-zeoapp-app294-pr107-64ce-fullpass-ready-final-verdict-20261016-v1). Council FINAL PR verdict for rodriveracom/zeoapp#107 at 64ce21ad729f5dfc6064114c8d58dc3d956d482c (open, READY, base main; the live head at send), following the source carry zc-zeoapp107-64ce-src-v1 (the source is unchanged) and the DESIGN AMEND zc-zeoapp294-closefail-c714-v1. lane-precheck: RESULT PASS. Verdict id zc-zeoapp107-64ce-pr-v1.
- GATE (the owner's venue; Council checked the receipts). Packet /Volumes/ZeoWork/zeoapp/reviews/kernel-close-qualified-64ce-sow294-20261016:
  - SHA256SUMS hashes to 1e9529cf…84bc, with 64 entries, all OK; head.txt = 64ce21ad; full.log sha256 423723a7…41c8b6, as stated;
  - receipts at 64ce21ad: focused exit 0 in 8.73 s; full make verify exit 0 in 794.60 s (source_unchanged_clean); Screens build exit 0 in 106.58 s; qualification exit 0;
  - admission: KILLED ignore-close-result → KILLED omit-poison → START full → START screens-build → "ALL QUALIFICATION STAGES PASSED" → "capacity RELEASED id=zeoapp-sow294-kernel-close-64ce21a-v2-original result=exit:0"; coordinator.exit = 0;
  - COUNCIL-CURRENT-SOURCE.md is byte-identical to my record zc-zeoapp107-64ce-src-v1.
- THE EXPERIMENT RESULTS (full.log:729-735):
  - "FD_LIMIT child_before=2560 child_after=4096 hard=… parent/global unchanged" (the P2-1 headroom fix working);
  - "PASS kernel-close Stage1: precheckEBADF; postcatch_errno=9 corroboration only; threads=1";
  - "PASS kernel-close Stage2: threads_before=3 threads_after=3; poison/refusal/restart/zero calls; placement guard, not one-thread evidence";
  - the line-733 "FAIL close fixture: real close unexpectedly returned; reuse or invalidation failure, not evidence" is the DELIBERATE known-owned reuse (dup2) control, which must fail with exactly that message, and the parent then prints the full label line ("PASS deliberately invalidated kernel EBADF only: programming-error class; lock already released; not EIO/EINTR/unknown completion, App restart or signed approval; does not lower the unknown-completion recovery requirement").
- CONTROLS, all with the exact intended messages (controls/*.log): ignore-close-result → "real close unexpectedly returned; reuse or invalidation failure, not evidence"; omit-poison → "kernel-close poison allowed another acquire"; reuse-known-owned-object → the reuse message. Empty compile logs; control-proof-supplement.json verifies all 3 binary and source hashes and the diagnostics. The collector correction is disclosed (a read-only scp of the good reuse binary; no rerun or second admission).
- The static helper-leakage and real-helper-without-condition compiler controls are in the API harness (full.log:909-913).
- DISCLOSED: a non-hermetic SwiftPM clone plus module cache without independent cache-byte attestation; the two cosmetic P3s carried.
- CLAIM SCOPE (as labelled): a deliberately invalidated kernel EBADF, programming-error class, with the lock already released. NOT EINTR, EIO or unknown completion; not ordinary production close failure, App restart, signed-action exclusion or custody. No production code changed.
Verdict: APPROVE at 64ce21ad for #107, this exact head only.
