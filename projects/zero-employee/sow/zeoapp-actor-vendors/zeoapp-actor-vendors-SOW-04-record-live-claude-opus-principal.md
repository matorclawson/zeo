---
sow: zeoapp-actor-vendors
n: 4
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
done_when: Vendor/model selection works for teams and retired seats and profrod Principal
  boots on authenticated Claude Opus
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-11
supersedes: 3
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER — live seating verified; Principal boot receipt and candidate integration pending

Supersedes SOW03 authentication checkpoint. The operator entered the native authorization code and reported successful login. No credentials or authorization code were read or recorded by this seat.

## Live Principal

The pinned zeo-12d48b31 provider-check against console-spec-v2.json returned OBSERVED_UNSPECIFIED_LOGIN. Apple Keychain default Claude Code-credentials item existence was checked using security with both output streams discarded; exit 0. The default ~/.claude/.credentials.json fallback does not exist. This proves native login plus Keychain item presence, without reading token values.

The existing terminal coordinator launched id principal-profrod-site-claude-opus-20260911. Its observed status is PROVIDER_STARTED, VERIFIED_RUNNING, LAUNCH_VERIFIED. The authority NONE in that terminal status is console lifecycle metadata; deciding authority was separately bound below.

Private tmux session principal-profrod-site-claude-opus, pane %34, provider PID 54030. Actual Claude assistant metadata in session f52ee780-c48e-4a42-b0e6-37250d06e6b4 identifies model claude-opus-5. This is live provider output, not an inferred model alias. Existing default tmux profrod:0.2 pane %6 is attached to that private session and visible to the operator. No further login is required.

Current source relay bootstrap bound the independently observed session as the active ruling-only Principal of rodriveracom/org-profrodai at 2026-09-11T14:13:52.241803Z. Exact instance principal-profrod-site-claude-opus-20260911, runtime claude-code, thread and conversation UUID as above, native session name as above. Namespace is /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/profrod/relay. Principal received the exact binding and source-tool path, independently verified authority and registered peers, and is preparing its own ResumeReceipt. This document does not impersonate that receipt or claim it filed.

## Boot correction from fetched ground

Live prepared worktree remains clean at 65a9ae24975ee2b91d98abdc0845ece8c372aef0. Merge-base cc277518a90c5752857a1bfe1511c21d5e46e23f matches the allocated base. Fetched origin/main da99a5dfcc90552ebd77ac1acc91f5573e638b63 is 90 upstream commits ahead, with one local seating commit; zero overlap between the two local added paths and upstream changed paths. This is expected stale allocation, not a different worktree. No reset or rebase was performed under the live process.

Preparation-stream read-only follow-up discovered the actual predecessor handover upstream: projects/profrod-site/handover/PRINCIPAL-SEATING-02.md, commit 503ca956370bc64833b26b31e96b390bcc17400d dated September 9. The live Principal was explicitly directed to read it via git show origin/main before finalizing its receipt; it confirmed reading the packet and its issue85 / PR102 EVIDENCE ResumeReceipt filing directions. Current decisions supersede the older scaffold assumptions. No production task is assigned by this seating operation.

## Elders and integration

Existing zeoapp-master and zeoapp-sparring resumed native Claude work after login. Master independently verified loggedIn true and sent msg_b1dba0abfb4a4e4a to this Principal through the managed zeoapp relay; this Principal acknowledged and responded in msg_6f4ef8a196e3414e. No duplicate elders were spawned.

Master reviewed the exact 850d2c49251ade97c6e6fc4d36a22af8b728aee5 candidate and confirmed seven app paths do not overlap his two in-flight files. His own org/product index locks and seat-profile refusals currently block filing/integration and remote inspection. His attempted reversible lock move was refused by the harness classifier. No seat was asked to bypass that refusal. Read-only git against the candidate worktree was also refused as action_directory_unassigned; silence must not be interpreted as a clean status. SOW03 gate logs remain this Principal and integration stream evidence, not an independently rerun elder gate.

Sparring initially reported a missing Principal Claude test after a limited file sample. Review support supplied exact counterevidence, delivered to both elder sessions for correction: internal/terminalactivation/provider_selection_test.go:44 enumerates all eight teams, including four Claude Principal cases, calls real provisioning and checks replay; internal/lifecycle/provider_selection_test.go:9 and internal/service/production_vendor_test.go:11 also enumerate eight combinations. A separate unclaimed boundary is CLI flag-to-plan invocation: support found no test calling prepareProject with the new Principal flags. No duplicate store-level T1 test is required. Final corrected Sparring verdict is pending.

Candidate and full verification evidence remain unchanged from SOW03. No candidate push, trunk merge, fleet restart or application deployment is claimed. Real native window acceptance remains unverified. Immediate next acts: collect the live Principal's own receipt and readiness or exact blocker; incorporate corrected elder verdict and resolve integration through permitted workflows, preserving existing app work. Authentication is resolved and must not be requested again.
