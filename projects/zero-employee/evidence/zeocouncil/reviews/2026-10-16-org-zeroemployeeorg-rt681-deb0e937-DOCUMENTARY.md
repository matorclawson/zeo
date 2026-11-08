sow: zeo-rt#681 (ask msg-zeo-rt-rt681-deb0-documentary-review). Council DOCUMENTARY review of rodriveracom/org-zeroemployeeorg deb0e937405180b8812266b01147f36b6eaeffef (records/zeo-rt-clean-corrected-20261012; parent exactly 8d9c7de6). Reviewed myself. The owner-proposal SOURCE review (rt681-deb0-owner-p2-source-review) is SEPARATE and pending. Verdict id zc-rt681-8d9c-deb0-v1.
- One commit, 55 files ALL added (+5728). SHA256SUMS 53/53 OK, covering every other file. No binaries, no HTML or private bodies, secrets 0, no long base64.
- pure-v5/proposed: all 13 files are BYTE-IDENTICAL (git blob) to rasa-bench v5 at matorclawson/org-rasahq@9ac8dfc8 …/native-qualification-contribution-v5/proposed.
- pure-v5: group 10157; gmake test-mutations native rc 0. SELECTED-ACCOUNTING shows 10157 normal_release, exit:0.
- ALL 8 mutation logs are ASSERTION kills, each with a test-file message and NO panic, timeout, signal or build failure (grep-checked):
  - aggregate_minimum (:237);
  - birth_binding (:131 "want=prewait_birth_changed");
  - first_live_sample (:148);
  - iteration_minimum (:260);
  - kinfo_birth (:131 "want=prewait_not_same_owned_present");
  - post_request_live (:217);
  - r4_positive_join (poller_exit_test.go:56 "sent treated as exited");
  - resume_after_release (:290).
  This is consistent with the v5 fixes for my correction zc-ax-nqc-kills-corr-v1.
- The owner proposal v2 is labelled honestly (REVIEW-SCOPE: only observer.go and the new native_result_darwin.go change; Runtime ran gofmt only; NOT_COMPILED and NOT_NATIVE_RUN; "Assigned v5 pure PASS applies unchanged harness, not these Darwin changes"; no adapter, absence candidate, allowlist, finite per-call bound, or foreign-UID and buffer controls).
- PR-READBACK: zero-employee #260 MERGED at a1d59daf (head 40cf8438), with "prior Runtime SOURCE approval applied only 01c19181".
- The schedule-view addition is QUEUED_ON_PREREQUISITES (the ProfRod release AND batch 1), with no design, launchd change or run started. profrod-v45 is metadata only. SOW-681 is CLOSEOUT/RECON.
Verdict: DOCUMENTARY APPROVE at deb0e937, add-only. This implies NO native readiness and no owner-source approval. Sent to zeo-ledger directly.
