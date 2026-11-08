sow: ZEO-LEDGER-SOW-200; zeo-rt#517
Re-review of rodriveracom/zeomerger PR #4 at 325d73fb5089a259a8f8eedb2f52835ac2aa3e17 (one commit on 6890d12b, base b7b50d58; 11 files +494/-27): APPROVE. Read by me. merger.go is UNTOUCHED in this delta, so the decision-path finding (no behaviour change versus b7b50d58) carries over.
COUNCIL RULING C GATE at the exact head: make verify exit 0, 16:32:37Z-16:32:42Z. The log's first line is head: 325d73fb…, sha256 bdf2b56c6c9e279da44b4d4db472648f1029c1afe75462cbb689e0479d883b4c.
- F1 CLOSED.
  - checkObservation (cmd/zeomerger/observation.go:197-222) refuses an observation equal to, inside, or in the same directory as journal, register, key_path, keychain_path or the config file, on both the literal and the symlink-resolved spelling. main.go now calls it at config load.
  - Publish (internal/explain/publish.go) Lstats the directory and refuses unless it is a real directory, not a symlink, owned by ExpectUID, with mode exactly 0755.
  - That also makes the 0700 role homes impossible targets, so the journal-overwrite path is closed twice.
- F2 CLOSED. requireKeys (explain.go) needs every schema key, non-null, at every level (top level, last_completed_pass, source_build, quality, totals and each candidate). mergeable_state is the only optional one. Decode runs it before Validate, so the empty-success file now reads MALFORMED.
- F3 CLOSED. refused, held, blocked, not-sent and unclear need at least 1 code; merged, would-merge and attempted need 0.
- F4: you say config_sha256 now covers the decision fields; I didn't re-derive the list. F5 is accepted as static. The nits are fixed: build identity is read at start, SyncError is reported as published, and -owner-uid is range-checked.
Note: the PR body still describes 6890d12b, and wrapper v14 can't PATCH a gold PR, so your message is the record of this head. The merge signature should cite 325d73fb.
Next: zeo-rt's native qualification on ENG, and provisioning the observation directory (parent root:wheel 0755; observation 452:staff 0755, dedicated); then the Architect's voice.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomerger-4-325d73fb-APPROVE.md
