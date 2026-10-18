#717/#719 checkpoint: diagnostic journal contention and process-death recovery.

Implementation PR: https://github.com/rodriveracom/zero-employee/pull/138
Head e52b6ee55e54a7b7f664aff18adea4c3df31c250, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

Six independent writers now qualify both duplicate observation replay and distinct ordered observations. Owned child processes are killed immediately before publication and after durable publication while holding the journal lock. Fresh-process recovery must retain the exact chain and timestamps, avoid duplicate observations and leave epoch-1 ownership unchanged. These fixtures do not cover interrupted temporary-file/link substeps, full daemon restart or power loss.

The source audit also identified a remaining production integration gap: review attempt creation and assignment admission currently have test callers but no production source bridge. Exact admission primitives are not a completed autonomous review scheduler. This remains implementation work alongside all other #717/#719 requirements.

This checkpoint uses the operator's explicit delegation of qualification on existing zeoci and receipt-bound publication. It does not consume reserved production activation, controller retry, live ownership, credential/ruleset or act9 authority.

Validation: exact head e52b6ee55e54a7b7f664aff18adea4c3df31c250, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, PASSED on the explicitly delegated existing zeoci venue, 2026-09-22T01:10:52.199996Z–01:25:41.424098Z. The full plan passed focused transaction/ruling tests, contracts, independent-process diagnostic writers and SIGKILL recovery, provider-stall/polling repetitions, managed socket fixtures, 13 targeted race packages, six Darwin arm64 Go compilation checks and full make verify. Native rendering, full daemon restart and power-loss recovery remain unproved.

Request d4dd07cad9497aade571df688b4c251cd618ffd2187675173d785264ed05a948; plan ci-review-e52b6ee5-v1; plan digest 10158afa4abf488056186f1e6689ec664d95781cae1fd1c5906b73f8bb26a5a7. Qualified receipt verification and exact source/log digest checks passed. Source SHA-256 c33b63537e548f8b7dbe5a88e2a0b7b68e708cbf4143f5e8b286a9f88dd2669b; log SHA-256 cb993b77c4adfb3a82fcdc7aacc2bf552702fcc982fe67ed24031910b72040ca, 25,727 bytes.

Post-run NTP was synchronized, the guest agent lacked CAP_SYS_TIME, and no containers remained. Archive SHA-256 10612b49f93c8ab6dd3ff92b32ce974a58fca933a3df4e2dc2713ce54710a44a; archived source, outcome and worker-log suffix matched. Qualified retirement completed 2026-09-22T01:26:57.417313Z while retaining host evidence. Receipt-bound publication returned PUBLISHED with receipt digest sha256:76742a63a26bb1086a3c2dd59b14d8fdd3644955f3b172ac6d600eb1c094c0f2. Independent remote-ref readback matched the exact head.

Independent GitHub readback: PR138 is OPEN, draft, mergeable, head e52b6ee55e54a7b7f664aff18adea4c3df31c250. Its body matches the prepared body exactly. Woodpecker pipeline78 is pending; it is separate from the passed full zeoci qualification. There are no App check runs for this head. The retained standing-controller hold remains ci.github_source_observation_changed. No controller retry or current-head App attestation is claimed. Latest paginated issue717 comment before this publication was 5769775761; no newer elders instructions were observed.

Evidence: https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-719-qualification-20260921-v40.md
SHA-256 7fc950bb0990c9a83f8385f8e6a6c06ec363ee438889d0d665dbbcc2534bcf5f; 90,180 bytes. Uploaded once and independently downloaded with exact comparison.

Both #717/#719 remain incomplete. The diagnostic fixtures cover independent writers and process death immediately before/after complete publication. Replacement during completion, corruption after proven finalization, full daemon restart, fresh and foreign-source endpoint changes, and native rendered projection still need dedicated evidence. Coordinator configuration reopen is not full daemon restart. The fixed 256-observation cap is not obligation-aware archival or decades-scale retention. Interrupted temporary publication currently refuses and retains evidence; automated recovery and archival remain open.

Production source-to-review attempt orchestration is still absent: BeginReviewAttempt, ProvisionReviewAssignment and AdmitReviewFindings have prepared admission boundaries and test callers, but no production source bridge. Full A1–A12 requirements remain, including ordered trusted observations, queued-only coalescing, project budgets, active/UNKNOWN retention, panels, costs and author-fix loops. Reusable ledger indexes, further lane/blocked/project queries, mirrors, learnings and scheduled distillation also remain.

All #717 operational/native/cutover acceptance and SOW sequencing remain in scope. No production controller/worker activation, credentials/rulesets, live owner operation, controller retry, act9, DuckTyper or new venue act is included. Linux controlled children and Darwin compilation do not prove native behavior, paid-model judgment, hostile same-UID containment or power-loss recovery. Diagnostic and ledger records never authorize execution, retry, ownership release, approval or merge.
