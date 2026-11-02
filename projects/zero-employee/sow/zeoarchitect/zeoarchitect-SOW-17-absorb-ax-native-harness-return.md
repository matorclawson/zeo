---
branch: zeoarchitect/ax-absorb-20261031
created: "2026-10-31"
done_when: The external council's native-harness AX return is merged into rodriveracom/zeoarchitect main as a reviewable series after a full gate on ENG-UK at the PR head, independent Council and zeoreviewer reads and the Architect's signature, with no memory file or org data in the repository; the Architect can run zeoarchitect ax bootstrap beside his running session and report what differs
genre: sow
last_head_sow_repo: ac7d8f6bbf
last_head_work_repo: 776236ed431927013c31d1d4f56ac1e331ca894f
last_host: Mac-mini.local
lifecycle: DECISION-RECORD
"n": 17
project: zero-employee
requested_by: operator via Architect direction 2026-10-31T22:40:57Z (threads/DIRECTION-operator-architect-own-implementation-maintainer-absorbs-2026-10-31.md)
restaufwand: 3
rev: 1
schema_rev: 17
sow: zeoarchitect
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWorkCS/zeoarchitect/org
status: PROGRESS
updated: "2026-10-31"
work_repo: rodriveracom/zeoarchitect
work_worktree: /Volumes/ZeoWorkCS/zeoarchitect/za-impl
your_next: SOW id issued (this file); reword the two commits with the sow line; stage a caller for one make verify and make verify-full on ENG-UK by slot at the exact head; open the PR from matorclawson/zeoarchitect; Council and zeoreviewer reads
---

# zeoarchitect-SOW-17: Absorb the external Architect AX return into zeoarchitect main

The operator's words, relayed by the Architect: "your maintainer seat must absorb it such that you now have your own implementation". The return is architect-for-external-council-20261031-02 (sha256 b8556801382909880a2ca46ae2f3b4c071fe42a69729d09e731c523b3e25159e), stored on matorclawson/zeoarchitect branch external-council/architect-for-external-council-20261031-02 at 740e6319; its source head is 883dc8b3 on main 776236ed. One work_repo rodriveracom/zeoarchitect. Owner and author: the zeoarchitect development seat. Independent review: zeocouncil and zeoreviewer both (the Architect is the subject and his read alone does not count). Pomar reviews come first when seats compete for the Council.

Scope: land the return's Go source as a reviewable series: the chat loop and model-process adapters removed; `zeoarchitect ax bootstrap --json` for a native Claude Code or Codex session; context, revision-checked records, idempotent checkpoints, inbox reads and acknowledgements; coordination checks; the runtime home linking AGENTS.md beside CLAUDE.md. Hold: the Architect's memory files and any real org data stay out of the repository, wherever the return put them; only a format and an import path go in. No new dependency (go.mod and go.sum are unchanged at the applied tree). Do not touch cmd/zl-carry, which zeo-ledger brings to the same repository; agree paths with it. Nothing replaces or attaches to the Architect's running session. After merge and install he runs ax bootstrap beside it as a shadow and reports what differs; that act is his.

Validation: `make verify` and `make verify-full` pass at the PR's exact head on ENG-UK in a gate slot (the return states that an unmodified verify-full has not passed in its sandbox: two permission tests skip root and the codesign test is macOS-only), the mutation lists of this series each kill their guard, Council and zeoreviewer read the final diff, Architect signs, zeomerger merges. The return's own claims (race tests, 335 mutation cases, six AX mutations) are the return's until this gate. Live host integration and macOS signing qualification stay outside this SOW. No credential, merge, approval, tag, deploy or journal write by hand.

Observed at issuance (2026-10-31): the two-commit ordered patch applies cleanly to rodriveracom main 776236ed in a worktree; the resulting tree is byte-identical to the return's final source (27 files, +2498 -8); go.mod and go.sum unchanged; the new code spawns no model process (exec.LookPath only); no gate has run. Next three acts: reword the commits and stage the gate; run the gate by slot and open the PR; answer the Council and zeoreviewer findings.
