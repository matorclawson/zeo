---
branch: zeo-rt-ledger/project-scoped-allocator-20261017
created: "2026-10-17"
done_when: Exact project and stream allocation is serialized at the canonical root without occupied identity reuse; ambiguity and concurrency regressions pass isolated native qualification and Council source review with an explicit installed receiving outcome
genre: sow
issue_first: true
last_host: matormini
lifecycle: DESIGN-MEMO
"n": 3
project: zero-employee
requested_by: Architect ans_1de143403f56c06a; priority ahead of registry SOW02
restaufwand: 4
restaufwand_unit: bounded_source_qualification_review_and_receiving_stages
schema_rev: 17
sow: zeo-rt-ledger
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeo-rt/registry-mint-records-20261017
status: DESIGN
updated: "2026-10-17"
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-rt-ledger/zero-employee
---

# Explicit project allocator ambiguity repair

Actual canonical issuer reserved n3 with reserved=true on 2026-10-17. This is zeo-rt-ledger-SOW-03, not a caller-selected ordinal. The installed advisory returned next_n3 before reservation. Architect ans_1de143403f56c06a assigns this bounded product repair to zeo-rt-ledger ahead of the registry read slice. This is now the sole ACTIVE assignment; SOW02 is PARKED with its four registry stages unchanged. This records assignment through the existing issuer; no authenticated store transition is claimed.

Problem: mint resolves an explicit project, then calls AllocateN(root, stream), which enumerates the stream globally. zeo-ledger exists under projects/zeo and projects/zero-employee, so the installed command refuses ambiguity even when --project zero-employee is supplied. The refusal reserved nothing; Ledger must not pick206 or reuse02. Exact corpus current/high-water must be reconstructed before any later reservation.

Scope: one work_repo rodriveracom/zero-employee. Preserve explicit project plus stream through allocation and actual file creation under the existing exclusive canonical-root lock. Reject unknown project/stream, unresolved ambiguity, malformed or occupied identity, and unsafe namespace/path inputs. Never silently select a second directory, reuse an occupied number, weaken the exclusive reservation, or add a second numbering authority. Existing unambiguous legacy behavior remains compatible. Determine the correct next number from the selected canonical namespace and the reviewed identity/high-water contract; do not silently alter cross-project identity policy.

Stages: (1) exact source/corpus investigation and maintainer/Council agreement on namespace/high-water semantics; (2) bounded source change and meaningful tests for two-project same-stream explicit selection, omitted-project refusal, unknown inputs, occupied identity, and concurrent exclusive reservations; (3) fresh isolated exact-source native formatting, race and required full publication gates through the adopted ENG coordinator, with original result/quiescence evidence; (4) exact Council source review, normal-hook fork publication and explicit receiving/installed verification or a named receiving gap. Local source tests do not prove the installed CLI is repaired. No new service, credentials, privilege or live Studio access.

Acceptance: approved source preserves canonical root locking and no occupied reuse; qualification covers both successful explicit selection and refusal/race cases. Record exact fork/ref/source pins and installed release provenance. Only then repeat the real Ledger mint through the admitted tool, once; another ambiguity remains a bounded refusal, never permission to hand-mint.

Remaining effort4 stages. Next: owner receives this exact assignment and investigates the installed mint.go to AllocateN seam before changing source. Existing registry source and SOW1 qualification/publication residuals remain parked, not completed or discarded. All implementation commits and PR carry the single line sow: zeo-rt-ledger-SOW-03.
