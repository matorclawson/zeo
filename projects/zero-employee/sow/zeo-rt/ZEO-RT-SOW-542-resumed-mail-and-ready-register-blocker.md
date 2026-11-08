---
sow: zeo-rt
project: zero-employee
n: 542
rev: 1
supersedes: 541
schema_rev: 17
created: 2026-10-15
updated: 2026-10-15
requested_by: "operator directive 2026-10-15: answer waiting p1 asks then continue ACTIVE SOW; zeo-rt#541"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 201c6a906f40d9dc638bba4f326b539fecc98d22
last_head_work_repo: 201c6a906f40d9dc638bba4f326b539fecc98d22
status: HELD
lifecycle: SELF-CORRECTION
done_when: "Exact register-owner repair/reconciliation contract reviewed and qualified; revised paste reviewed before attended retry"
restaufwand: 3
restaufwand_unit: owner_repair_launcher_qualification_attended_outcome
next_three_acts:
  - "Resolve Council issue20 owner maintenance source and exact reconciliation of29 remaining rows"
  - "Review launcher-only paste correction and bounded captured-ready diagnostic, then one admitted ENG qualification"
  - "Revise health contract on chosen B and correct server-versus-CLI receipt-chain claims while repair is externally reviewed"
abweichung: DISCOVERED-WORK
---

# Mail recovered; the attended attempt refused before policy writes

Created and last updated 2026-10-15 by the environment date; the host clock observed during this work was 2026-10-14T23:04:43Z. Do not silently equate these dates or infer a clock-offset measurement. The operator reports wake-ups were not delivered after restart. At explicit resumption, inbox contained14 waiting p1 messages dated21:03 through22:54Z. All14 were read and answered in one batch before independent new work. A subsequent zeoapp p2/final was read without reply. Runtime is ACTIVE on this blocker, not IDLE; no new persistent watcher/service or wake repair is claimed from manually checking mail.

Architect released corrected page51d0866f, then reported the original attended attempt /Users/rodadmin/.local/share/zeo-merger-rules/attempt.OyUxeHn5. Exact RESULT: status=REFUSED completed=0 rolled_back=0 lock_cleanup=complete recovery=not-needed credential_cleanup=memory-unset canary_merge=not-started remaining=none reason=surplus-or-unreadable-register-ready. The full plan printed with effects NONE, then the ready gate refused before writes. This is an attributed operator/Architect outcome, not an independently observed live acceptance. No retry was run by RT.

The v8 ready_gate reads the complete latest-ready metadata projection, then requires every row's repo/pr/head to be in the frozen intended-candidates list. It does not read each row's live PR state. Closed/merged rows remain surplus and refuse, rather than being ignored. root-observe is metadata-only. Architect's later investigation found67 surplus rows:65 closed (51 merged,14 unmerged), plus open Pomar128 and moved-head Merger4. Signed request_changes withdrew38;29 remain:23 not_open refusals and6 installation404 refusals. These figures are owner observations and no fresh register read was performed by RT.

Installed source was inspected at zeocouncil@56529d49531dbaa28f8f280d6af2c1f4e6b8a252 from an existing object database. cmd/zeocouncil/main.go exposes verdict keygen/sign/verify, journal show, serve, keycheck and submit; serve.go exposes POST /v1/decide and GET /v1/health. Internal Lane.Withdraw exists but is not an admitted maintenance command. Reconcile only completes already-journaled withdrawals; it does not discover arbitrary stale ready entries. The lastPosted path in decide can withdraw without the later live-PR validation, while other paths can reach not_open or unavailable App installation. This is consistent with the observed38/29 split, not independent proof of each row's path.

Recommendation sent to Architect: option2, the register owner's reviewed serve fix plus exact-head one-time reconciliation. No supported no-source maintenance surface was found in the installed source; the owner is asked to identify one if it exists. Direct protected-register edits and an ad hoc live-closed-row ignore in the paste are not recommended. The actuator's18-repo scope should eventually join only those18 repositories, leaving other valid org rows diagnostic; malformed global register data still refuses. That separate source predicate must receive Council/Architect review and cannot silently eliminate in-scope stale rows. Owner fix/release ETA remains external; a bounded source recommendation was promised within30 minutes, not a fabricated install time. No privileged file was read or changed by RT.

Two concrete source artifacts are prepared under evidence/zeo-rt/sow542-20261015. A launcher-only REVIEW-ONLY paste removes exactly the initial shebang and preparation comment, so interactive zsh receives the env launcher first even with interactive comments disabled; its entire suffix, including embedded body and pins, remains identical to approved v8. The old source is immutable. The original launcher failure was not counted as live success. A separate read-only diagnostic prints surplus repo/pr/head/classification from the captured attempt only, with no network, token, sudo or filesystem writes. It labels missing/unreadable/invalid capture UNKNOWN and does not pretend to read current PR state or current protected register. Both are source-only and NOT_RUN; they require exact review/appropriate admitted qualification before being offered as executable operator steps. No native test ran on Mat and original535 is not replayed.

Health next: operator decision item8 chose B, the ZEOconnect issuer with offline Pomar verifier, Runtime collector and Messenger remote route; retire the per-host client-certificate option from the selected contract. All issuer v0-v3 deltas and Messenger route throughv0.5 were read. Runtime answered exact ids must be known from an independently authoritative assignment before minting; first pilot should use explicit registered resources<=64, no broad-prefix inference or unasked second signing authority.40 passes/hour at90-second cadence is arithmetically within60/hour per instance/audience, not an activated cadence or budget. Missing assignment authority stays UNKNOWN/UNSUPPORTED. Assignment churn is UNKNOWN, not invented. Root-signed manifest versions, separately protected floor and stated stale-key/revocation/grace exposure remain explicit; a floor alone is not automatically persisted highest-seen state. Owner-reported Pomar/CC shape and local test claims are not receiving or installation acceptance.

Self-correction to540/541: Messenger withdrew its earlier assertion that zmsgd-receipts.jsonl has a ledger-held head and a no-rotation rule. That rule applies to zmsg-cli-receipts.jsonl, a different file. For the server chain, a current external head holder is UNKNOWN; rotation is unimplemented and segmented verifiable rotation is Messenger-owned source work, not categorically forbidden or exclusively ledger-owned. Fail-closed disk and measured growth costs remain. No log was rotated, truncated, rewritten or deleted. The B-specific next record must supersede the overclaim explicitly and send it to Architect/ledger.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Private resume aid conveys no authoritative ACTIVE/CAS/grant or installation authority. Remaining work is real; report no IDLE.
