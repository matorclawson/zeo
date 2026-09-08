---
sow: zeo-creator-causal-proof
n: 7
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-07
branch: principal/dtp3/resume-20260907
incarnation: principal-ducktyper-dtp3-20260907-codex
issue_first: true
last_head_sow_repo: c7dbe728df40806a316b3be07cea38f07e137a7a
last_head_work_repo: da2c58956aa23992cd98233c4f5e8ce1e179cfb2
last_host: Mac-mini.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp3-resume-20260907
supersedes: 6
---

# SOW-07: Fresh release absence and P0B execution hold

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `HELD`

## Decision and authority

Principal DTP3 continues the Operator-directed DTP2 handover. SOW-06's release
and SOW-04's complete P0B predicate stand. P0B remains HELD on an absent immutable
release; no attempt directory was created and no provider effect was issued.
This revision supersedes SOW-06's current-state observation, not its scope.

DTP3 occupancy: org issue #182 comment 5570042999. ResumeReceipt: issue #412
comment 5570057718. Session worktree: org-worktrees/principal-dtp3-resume-20260907.

## Fresh evidence

At 2026-09-07T11:35–11:38Z, both origin/main refs were fetched successfully.
DuckTyper origin/main is da2c58956aa23992cd98233c4f5e8ce1e179cfb2.
`git ls-remote origin 'refs/tags/engine/v0.1.9*'` returned no rows with exit 0;
`gh api repos/rodriveracom/ducktyper/git/ref/tags/engine/v0.1.9` returned 404;
`gh release view engine/v0.1.9 --repo rodriveracom/ducktyper` returned
`release not found`. These are fresh absence observations under RULING-426.
No tag-owned workflow or release-based proof can be accepted from those facts.

Org PR #593 merged at df765839a258048eddd2263cb39c793f6566121b, preserving
handover head eb84b7456345b716d5dc1d67365e5a1af0e3d985. PR #142 remains
merged at the DuckTyper head above; its quality changes do not supply P0B.
The predecessor's successful tests are historical receipts, not tests rerun here.

## Released execution packet

Master owns release cutting and execution. The next bounded act is to re-fetch
and review the intended protected-trunk source, run the full release gate,
then use the existing release-cut path for annotated engine/v0.1.9. Require
origin-durable tag-object and peeled-commit identities, the complete successful
tag-owned workflow, and a published GitHub Release. Never move v0.1.8 or reuse
v0.1.9 if another actor creates it first; reconcile that exact release instead.

Only then use a detached release checkout and a new single-use output directory
for the packaged `dt producer run` path. Re-verify the retained accepted brief,
Creator wheel, catalog/schema pins, engine/assets/fonts and launcher before
execution. Follow the existing negative-control suite; enumerate each control
and its intended refusal from the producer tests and original proof packet.
A suite summary or P0A pass cannot replace individual negative receipts.

The proof must retain newly produced attempt-local artifacts, digest-bound real
gate receipts, installed Creator validation, all immutable dependency identities,
and provider-effects count zero. Neither a cached artifact nor an earlier failed
attempt may become fresh evidence. A missing prerequisite produces a new measured
hold, not a bypass. Fresh directories are required for every attempted proof.

## Acceptance and continuation

Sparring independently grades the exact release and complete receipt set.
Principal accepts P0B only on SOW-04's full conjunction and never self-accepts
work performed by this binding. Top-level SHIPPED requires accepted P0A and P0B.
No publication, actor launch, or credential/provider authority is granted here.

Next act: Master acknowledges the release packet on issue #412 and returns the
immutable release/proof receipts, or the precise new blocker. The rich-prop and
record-only charters may proceed while this prerequisite is held; that does not
waive or deprioritize the original proof.

All decisions/ruling-requests this session are filed in the SOW chain: yes;
the other fronts have their own SOWs in this same Principal filing.
