---
branch: records/zeo-rt-ledger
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
sow_worktree: /Volumes/ZeoWork/zeo-rt-ledger/records-repo
status: HELD
updated: "2026-10-17"
work_repo: rodriveracom/zeoruntime
work_worktree: /Volumes/ZeoWork/zeo-rt-ledger/zero-employee
rev: a
supersedes: zeo-rt-ledger-SOW-03-explicit-project-allocator-ambiguity-repair.md
last_head_sow_repo: c16bcaf55360e049f7d0507991449eedc212a5f5
last_head_work_repo: 8addbd094cdeb734c6204b556b07f9779aab6049
ledger:
  - claim: "Actual issued03 received as soleACTIVE; allocator seam investigated without candidate execution"
    state: HELD
    check: "Exact c0006a8d4 issuer record read; mint/CreateSOW resolution then unbound AllocateN calls inspected; source/records clean"
next_three_acts:
  - "Obtain owner/Council namespace/highwater agreement and fresh source base approval"
  - "Implement selected-target allocation and refusal/concurrency regressions under exact03"
  - "Receive isolated exact-head native qualification, Council source review and installed proof or named gap"
---

# SOW03 — allocator investigation and namespace proposal

Exact issuer c0006a8d4 read in full; sole ACTIVE03, registry02 and SOW1 residuals parked. No new mint/number chosen. Maintainer/Council namespace agreement is required BEFORE code per issued stage1. Work repo has been renamed rodriveracom/zeoruntime, numericID1328057021 unchanged; no historical identifier edited. Source and own linked worktrees clean, source hooks active. Updated origin/upstream URLs once in shared Git config, upstream push DISABLED, all linked worktrees inherit it. Other remotes unchanged. Source base freshly fetched8addbd094cdeb734c6204b556b07f9779aab6049; ask owner to approve initial/integration base.

Reproduced seam by source inspection only (no host candidate execution): mint.go ResolveSOWTarget obtains explicit project and chain, then both advisory and locked reservation invoke AllocateN(root,stream), which calls streamDirectories globally and refuses len>1. CreateSOW similarly resolves first and then invokes the same unbound allocator inside withLock. runMint also suppresses resolution failures except string-containing ambiguity, falling back root/sow/stream; positional root is applied after first resolution. These are part of the target-selection repair, not permission to weaken global ambiguity.

Proposed shape: preserve AllocateN(root,stream) unqualified ambiguity refusal for compatibility and callers without a selected namespace. Add an internal selected-chain allocator used only after validated target resolution by mint and CreateSOW. Resolve optional positional root FIRST, canonicalize it, reject unsafe project/stream and symlink namespace aliases; explicit project must never fall back to a legacy chain or another project. Omitted-project multiple matches refuse even when shell cwd happens to be in one chain. Existing unambiguous legacy root/stream paths remain accepted through an explicit resolver result, not error suppression. A new stream under a known selected project is existing mint behavior; preserve it rather than treating every absent stream as unknown. Explicit unknown project refuses in mint. Existing CreateSOW project construction remains its supported behavior, with safe target binding before allocation.

NAMESPACE QUESTION / proposed conservative answer for owner+Council: selecting project binds the destination, NOT a fresh sequence or reset. Keep the existing stream identity and root-wide observed filename occupancy; read frontmatter n for every identified chain of the same stream (including the selected legacy-declared chain). Use max observed positive ordinal +1 across those chains and matching filename imports, with no project-local reset. Example: stream X old project max205, selected project max2 -> allocate206 in selected project, not3. Local corpus coverage is only interim occupancy, never canonical-main/admitted highwater proof for future SQLite mint. This is conservative preservation of interim disk numbering, NOT the unbuilt ledger's admitted-highwater/claim policy or a second writer authority. If the accepted contract actually requires per-project sequences, that must be an explicit ruling before code; do not silently interpret --project as identity split. A caller collision or title change must not reuse any observed identity. Foreign project malformed/overflowing occupancy must refuse rather than derive a new low number.

Canonical-root withLock remains around scan + atomic PublishSOW/CreateSOW write. Root symlink aliases normalize to the same .zeo/authoring.lock; namespace symlinks remain refused. Keep exclusive flock and no-replace link/fsync publication; no alternate lock/store, no remote fetch/Git side effects for SOW allocation. Re-read resolution/containment within lock before commit to avoid writing a stale/unverified selected path. Advisory remains reserved=false and cannot be used as a reservation receipt. Failed ambiguity/input/occupancy validation must create no SOW file; a lock file by itself is not an allocated identity.

Tests proposed on isolated native worker: two projects same stream explicit advisory/reserve select exact destination; high ordinal in other project prevents reset; omitted project ambiguity/no writes regardless cwd; explicit unknown/unsafe project/stream and wrong/symlink target no fallback; legacy unambiguous chain/new stream compatibility; frontmatter-only occupied ordinal and import filename occupancy with different title never reused; malformed/overflowing occupied identity refuses; concurrent reservations across two project destinations and canonical-root aliases all unique, with stable historical bytes; CreateSOW under same lock competes safely with mint. Keep regression fixture for actual zeo-ledger duplicate projects/zeo and projects/zero-employee, without touching live records.

Scope excludes protected runtime pool/schema/auth/signing, registry source, production installation and live mint. Source docs and patch release fragment only. After shape agreement implement bounded source, obtain one formatter return if necessary, normally commit sow line, then exact approved-base race tests for internal/authoring, full verify-publish and verify with original native closure. Publish only through owner receipt-bound path, Council exact source review, installed receiving proof or explicit named gap. Only owner repeats real Ledger mint once after installation; no206 hand-pick, no direct gh PR mutation or source push.

PR audit: no own PR; source265 and267, records873/874/877/878 are other lanes. Ask Council whether one small allocator PR should contain target-resolution/selected-chain allocation, native concurrency/refusal regressions, docs and patch fragment; existing registry PR shape conditions remain parked. Architect gets status and namespace question via owner/Council, no idle self-selection of work.

Carry forward Council registry amendments: repo-enrolled extra prefixes map codex to actual ducktyper seat, planned/pending rename names distinct from current/former, one canonical seat/repo relation, gold projection test for32-label Council and26-entry merger; consumer-only App/forkowner/architectprefix/expiry not registry. New provider renames invalidate current-name observations pending future refresh. Scheduler broader-scope safe-in-direction vs required missing enrollments remains attributed documentary input, no union/auto-grant. No registry implementation started.

Artifact HELD on shape agreement, sole Runtime assignment03 ACTIVE. All decisions/ruling-requests this session filed in SOW chain: yes.
