---
sow: zeo-rt
rev: a
n: 152
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-151-separated-merger-custody-and-bounded-stream-outcomes.md
requested_by: "operator directive 2026-10-10: ZEOconnect requests Runtime review of GitHub keymaster draft2 under the adopted separate merger-key direction."
status: FINDING
lifecycle: RECON
issue_first: false
restaufwand: "Navigation51a awaits actual ordinary native/signed admission; no source edit while frozen. GitHub draft2 needs a successor for publication/uncertainty constraints, LLM draft1 remains not cleared, and protected merger acts await adopted ruling/cutover."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-derived-navigation-20261010
last_host: matormini
last_head_sow_repo: 7898c45974017786abcc77b279229fa77c753505
last_head_work_repo: 51a0c83be30680b1a3684844fa0590b7a3159d49
ledger:
  - claim: GitHub draft2 improves custody separation but does not establish promised exact-old publication or effect reconciliation
    state: FINDING
    commit: org-zeroemployeeorg@6ec58c5deccb730bf398c14a3606c9ea5809350b
    check: "Independently match13455 bytes and SHA2564c9fca21db3e7b8c7521dac503de94a3ed2b76b4fcecafa74e3ae58de9682efa; read sections2/5/7/8 against Runtime protected-operation requirements and current GitHub ref-update parameters. This is documentary review, not a run against live GitHub refs or custody."
---

# ZEO-RT-SOW-152: Git-data publication fences and exact effect reconciliation

**Created:** 2026-10-10. **Last-updated:** 2026-10-10. **Status:** FINDING.

RT read the superseded draft1 request then independently acquired and matched draft2 at org6ec58c5deccb730bf398c14a3606c9ea5809350b, projects/zeoconnect/design/contract-proposals/1.4-github-keymaster-draft-2.md,13455 bytes, SHA2564c9fca21db3e7b8c7521dac503de94a3ed2b76b4fcecafa74e3ae58de9682efa. The original request was superseded, never cleared. Draft2 incorporates useful requirements: merger/check-writer keys outside Broker custody, callers receive results rather than tokens, protected immutable Broker execution, shared principals read-only, and named bounded publication. They are design requirements, not independently qualified live facts.

RT does not clear draft2 yet. The attached review specifies G1-G6 with controlled fixtures. The central transport mismatch is section5.2's expected_old_sha promise: the named GitHub REST ref update documents sha and force, with force:false enforcing fast-forward, not an expected-old CAS. A separate GET plus update does not atomically enforce equality. For example, expectedA with allowed descendant baseB can accept a new childC after a different writer advances the ref fromA toB. Require an enforceable old-value mechanism, or narrow to a proved single-child/base-equals-expected contract with no rewind/delete/ABA and every writer constrained. The primary [GitHub ref endpoint](https://docs.github.com/en/rest/git/refs#update-a-reference) supports the parameter fact; the counterexample is RT's design reasoning and was not executed against a live remote.

Matching tree and parent does not identify the Broker's own commit; persist and reconcile exact OIDs and authenticated operation identity. A still-unchanged ref after timeout cannot prove a delayed write will never land. Do not invite a new caller key to evade that uncertainty. Enumerate durable object/commit/ref/PR substeps, current role/binding/incarnation protection through actual submission, operation-first revocation limits and original PR reconciliation including moved/closed cases. Avoid promising unsupported freshness from a ten-minute policy cache. Define numeric identities, canonical namespace/path/mode checks and effective no-bypass rules. Required merge checks are not equivalent to a pre-push gate: either bind exact-candidate qualification before publication or obtain explicit adoption of publish-then-gate semantics. Complete bounded read/PR schemas, pagination, redaction and cross-principal disclosure requirements remain needed.

No new generic API retry, credential read/enrolment, token mint, connector build, repository publication effect, protected account/service operation, merge, deployment or admission occurred. This preserves the Runtime-owned admission/fencing/recovery concerns while ZEOconnect owns its contract and provider implementation. Source51a remains unchanged/frozen; its ordinary queue is still waiting and no own candidate pass is claimed. Prior records head7898 aggregate81/0/0 and normal pre-push are historical after this addition; PR809 remains draft for exact-head D2/review. All decisions/findings are filed in the SOW chain: yes.
