---
sow: pomar
project: pomar
n: 18
rev: 1
schema_rev: 17
created: 2026-10-09
updated: 2026-10-09
supersedes: 17
requested_by: "operator directive 2026-10-09 to handle independent last-push review"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/release-cli-20261009T1800Z/final/published-source
branch: pomar-codex/release-cli-c-mapped-20261009
last_host: ENG-UK-0006
last_head_sow_repo: b72f3e0e6541bf43d73e3297c21326f26cc53822
last_head_work_repo: 08e99496a76e18eed5f99a24548eac1f95e37f9f
standdown_cause: SEQUENCING
standdown_ground: "exact-head native qualification running; eligible independent review requested, no approval yet"
next_three_acts:
  - "Complete native gate and real remapped build/install/upgrade/rollback on fixed08 head"
  - "Deliver terminal evidence to ProfRod/Architect; retain the actual independent GitHub approval requirement"
  - "Prepare operator-owned release handoff, preserve records/objects and release own reproducible build scratch"
ledger:
  - claim: eligible-independent-review-request
    state: SHIPPED
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "native requested_reviewers readback names profrod-principal and profrod-sparring; active pull_request rule requires one approval, stale dismissal and last-push approval"
  - claim: independent-approval
    state: HELD
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "reviews API empty at19:03UTC; requested review is not APPROVED"
  - claim: complete-artifact-path-remapping
    state: HELD
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "75 native gate PASS but packaging refusal FAIL; 384 embedded C/C++ paths after strip diagnosed;08 adds C/C++ prefix maps and actual qualification is running"
---

# Independent review routed without changing protection

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD

Execution model AGENT. Rod reports the actual merge obstruction and requests handling it. Read-only active main rules confirm one approving review, dismiss stale approvals on pushes, require approval of the most recent push, no code-owner requirement and merge commits only. No required check appears in that active-rule response; the empty commit-status API is pending with total_count0, not a running CI check. The older branch-protection endpoint returns404, which is not evidence of no active rules. PR107 is no longer draft, author matorclawson, and has no reviews. Repository collaborator metadata names rodriveracom admin/write and profrod-principal/profrod-sparring write. No identity, protection, account or workflow was changed.

The native GitHub review-request mutation now names both eligible ProfRod accounts on exact head08e99496. Personalized zmsg requests reached ProfRod and Architect, and CC received the same final source. They must coordinate the real independent reviewer. A zmsg acknowledgement/source no-blocker cannot substitute for GitHub APPROVED. Codex cannot approve its own latest push or borrow a reviewer identity. This source head is frozen unless a genuine qualification or review correction requires another push; any later push would require current approval again. No merge was attempted.

The prior75 native gate completed GREEN but its actual release packaging failed safely: stripping and Swift mappings left384 C/C++ dependency __FILE__ strings under the builder's home. A private diagnostic confirms these are CNIOBoringSSL source paths. Installed clang advertises file/debug prefix-map flags; locald774da4 adds both via SwiftPM -Xcc. Ordinary non-force source publication yields08e99496/tree1b51b42b, independently reconstructed and SHA-verified into our own Git store. A normal two-worker holder61184 is now qualifying that exact clean head; old55/75 passes remain historical. No failed artifact was uploaded. Public final incremental bundle2836bytes passed independent strict full fsck and compared526tracked file bytes across local/public worktrees.

Ledger's later role-App message explicitly names POMAR-CC as lead under RULING-467; I acknowledged and coordinated through zmsg, avoiding duplicate App/controller/guest work. Ledger supplied record_ref/v1 for ruling/RULING-467-golden-repos.md at a7a271fc4f095411f02b70433c332fab8ac832fd, SHA25653eb2dbaf23e2e66eaaa3a28551a9bbfc4c54e47fd428dfa0c62702985783154. Exact bytes were retrieved and hash-verified. R-36l prohibits automated golden-repository tags and reserves optional gold releases to Rod. The interim Pomar wrapper remains the stated pre-migration source route; no speculative App/account/key/credential work occurred. The unexecuted earlier draft-release script is superseded both because its55artifact paths are unsafe and because release ownership must follow this binding. Newly qualified local bytes and a concrete operator publication handoff replace that plan. No public release/tag/download or service clearance is claimed.

Private SOWs remain local-only until the approved Recorder importer is provisioned. They were not moved or pushed. No original recovery worktree, permanent manager, build account, provider credential, VM or runtime actor changed. SOW14 package-overlay/multi-source/PyPI and CC seat/PTY repair remain recorded after the current CLI/release priority. All decisions/ruling-requests this session are filed in the SOW chain: yes.
