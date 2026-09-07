---
sow: zeocore-resources-integration-showcase
n: 3
schema_rev: 17
project: zeocore
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp2-zeocore-resources-showcase-20260906
work_repo: profrodai/sovereign-agent-resources
work_worktree: /private/tmp/sovereign-agent-resources-zcp2-notion-main-recovery-20260906
branch: principal/zcp2/zeocore-resources-showcase-20260906
last_host: matormini-01.local
last_head_sow_repo: 352209a674f23270af728aba0955c6c2abdecc28
last_head_work_repo: 39379b3690ffec0117cf40ce90eca1d872cfcab6
requested_by: operator directive 2026-09-07
supersedes: 2
issue_first: true
restaufwand: 2
standdown_cause: RELIEVED
standdown_ground: "Operator directed a successor SeatHandover; content-addressed packet handover_48cc5567-57c4-416d-80d2-237bec34b566 carries the exact mutable cutoff and the next three acts"
next_three_acts:
  - "verify the handover manifest, re-fetch four repository heads and issue 533, claim fresh handle zcp3 under Operator seating, and file ResumeReceipt"
  - "independently review and merge Resources PR 16 at its unchanged exact head, then verify the Notion path from fresh origin/main"
  - "re-evaluate and independently review PR 14, merge normally if accepted, run make check-all KEEP_GOING=1 from fresh main, and file SOW-04 closeout"
---

# SOW-03: Principal seat handover

## Outcome

The Operator directed outgoing Zeocore Principal `zcp2` to prepare and execute a
successor handover. The complete packet is filed at:

`projects/zeocore/handover/principal-zcp2-20260907/`

Its identity is
`handover_48cc5567-57c4-416d-80d2-237bec34b566`. The orientation digest is
`e14158401c9aff2c77b31cb7f882e2e9060ef615c30299d0a27be9e3159df1df`.
`shasum -a 256 -c manifest.sha256`, YAML safe-load, schema/identity/digest
assertions, secret-shaped scanning, and `git diff --check` pass.

This SOW is the resting tail for the implementation stream and the outgoing
Principal session. It does not close the Resources delivery: the implementation
is complete, while independent review and merge remain outstanding.

## Exact cutoff

- Org `main`: `352209a674f23270af728aba0955c6c2abdecc28`.
- Zeocore `main`: `0a65423154c0d25384c19f534e88ee3598fef89e`;
  no open PRs; public release `v0.9.0` remains latest.
- ZEOconnect `main`: `fc82b60c0d22c1e0cf4702142e4459f3ac28e198`;
  no open PRs.
- Resources `main`: `0aa22c10df440ff0d9f156c2ff24904551a3a4f1`;
  neither new integration path is present.
- Notion recovery PR #16: `main` base, head
  `39379b3690ffec0117cf40ce90eca1d872cfcab6`, required hosted checks green,
  `REVIEW_REQUIRED`.
- Supabase PR #14: `main` base, head
  `209f99f5d419c5232d7df9de000cd3fcfee92a4b`, required hosted checks green,
  `REVIEW_REQUIRED`.
- Org recovery PR #553 merged as
  `038981c217d6e06dd78695ac448f64392eb9c5d9`; no open zcp2 org PR remains
  before this handover filing.

The registry renders Zeocore Sparring `zcs4` ACTIVE, while relay resolution finds
no Sparring instance and the Operator reports the runtime down. Master likewise
has no relay instance; its last registry handle is released. The packet preserves
this registry-versus-reachability distinction.

## Successor boundary

No Principal instance can be addressed through `zeo relay`; the command supports
Master, Sparring, and stream seats only. The successor therefore boots from the
committed packet and org issue #533. After explicit Operator seating it claims the
next free never-used handle—expected `zcp3` after a fresh journal read—with a new
binding ID. It files a canonical ResumeReceipt before deciding or mutating.

The outgoing release is recorded separately on the canonical registry issue after
the packet is remotely preserved. That journal event, not this prose, changes
occupancy.

## Live queue

The successor's first delivery act is Notion PR #16, followed by a fresh-main
re-evaluation of Supabase PR #14. A base/head change destroys the old review
surface and requires new checks and independent review. After both merges, the
successor confirms both paths from fetched `origin/main`, runs the full catalog
gate in a clean checkout, and appends SOW-04.

The inherited native ZEOconnect Slice B → Resources Slice C → live Slice D path,
meeting-v1 sequencing decision, post-0.9.0 version decision, and credential
admission hold are fully enumerated in the bundle. None was silently resolved by
this session.

## Channel audit

All decisions, incidents, and handover facts from this session are filed in the
SOW chain, the content-addressed handover bundle, or canonical enveloped issue
messages: yes. No decision is left solely in provider chat.

## Resume pointer

Read `handover.yaml`, `manifest.sha256`, and `orientation.md` to EOF. Verify the
digest and every mutable object, then read issue #533 and the registry issue #182.
Do not begin from PR #13's merged badge; begin from PR #16 and fresh Resources
`origin/main`.
