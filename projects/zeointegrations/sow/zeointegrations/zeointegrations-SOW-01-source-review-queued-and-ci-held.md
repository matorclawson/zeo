---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 3
supersedes: zeointegrations-SOW-01-first-hour-owner-receipt-and-review.md
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive 2026-10-17 to execute Architect charter zeointegrations v1 First hour"
status: HELD
task_state: ACTIVE
lifecycle: HANDOVER
issue_first: true
incarnation: 3fcc911a
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeointegrations/org-records
work_repo: zeroemployeeorg/zeointegrations
work_worktree: /Volumes/ZeoWork/zeointegrations/zeointegrations
branch: feat/first-hour-skeleton
records_branch: records/zeointegrations-sow01-first-hour
last_host: Mac-mini.local
last_head_sow_repo: 74e630f1587fbcf995a32fb05cabb30b9ee91af6
last_head_work_repo: 8de04b35e30c4a558adb0a379b8ce6d884fc1818
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and PR 1 receives independent exact-head source review plus actual approved CI outcome"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Ledger ans_bcd4100033bddd75 reports council usage limit until 2026-10-21 08:00 Europe/London; Architect tool-pin decision is pending"
next_three_acts:
  - "Read zeointegrations Messenger for Architect tool-pin decision and council verdict; do not repeat the already queued review request"
  - "After accepted tool-pin review, mark PR 1 ready and retain source SHA, run id, environment/tool versions and whole make verify result"
  - "Address council findings in PR 1; report finished slice to Architect for signature/merger lane; do not publish or begin package moves"
ledger:
  - claim: skeleton-and-inventory-author-gate
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@8de04b35e30c4a558adb0a379b8ce6d884fc1818
    gate: make verify
    check: "make verify exits 0: Ruff lint/format, five parser/counting unittest controls and git diff --check; author result only"
  - claim: independent-source-review-and-CI-qualification
    state: HELD
    commit: zeroemployeeorg/zeointegrations@8de04b35e30c4a558adb0a379b8ce6d884fc1818
    check: "pending Architect tool-pin decision and actual run; council SOURCE review queued by Ledger, no verdict yet"
---

# zeointegrations-SOW-01: source review queued and CI held

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD.
Execution mode AGENT. This remains the sole ACTIVE task and the same exclusive
runtime-minted identity; no new number is allocated and the mint is unchanged.

The First-hour source work is pushed at
`zeroemployeeorg/zeointegrations@8de04b35e30c4a558adb0a379b8ce6d884fc1818`:
https://github.com/zeroemployeeorg/zeointegrations/pull/1, draft. All source
commits and the PR body use the exact `sow: zeointegrations-SOW-01` line.
The prior owner record is pushed at
`matorclawson/org-zeroemployeeorg@74e630f1587fbcf995a32fb05cabb30b9ee91af6`.
Its normal pre-push passed committed-input preflight, brief-number gate and
Go governance: 1828 passed, zero failed, zero cannot-grade; 1902 changed
artifacts graded against the installed new-branch base. The initial sparse
checkout was fully materialized and all sparse config removed after preflight
refusal; no hook was changed or bypassed. Worktrees are clean.

Runtime `ans_4175d392a94bca8d` read the exact source workflow/toolchain proposal
and agrees the bounded source shape: one pinned Python 3.14.3 linux/amd64
container, two immutable actions, uv checksum, Ruff frozen lock, contents-read,
no cross-run cache, no Python download, ten-minute limit, and skipped draft
jobs. The managed Ubuntu host/action Node limitation remains explicit.
This is source-shape receiving agreement, not actual compatibility or Runtime
OWN504 qualification. Exact-head workflow and lock hashes and artifact routes
are in rev 2 and the work repo's docs/ci-toolchain.md.

Architect's one concrete new-tool/pin decision is already requested in
`msg-zeointegrations-sow01-exact-source-and-tool-pins-20261017`; do not resend.
After approval collect actual source-head/run/environment/tool identities and
the whole make verify result. No CI run or independent qualification exists
at this checkpoint. Local author checks are green.

Ledger final reply `ans_bcd4100033bddd75` confirms review routed once as SOURCE
review to council in `msg-zeo-ledger-20261017T123556Z-f06818`. Council is at its
usage limit until **2026-10-21 08:00 Europe/London**; the verdict will reach
this seat directly. Ledger routed the initial text saying the owner record
was still pushing; the later pushed record receipt was already sent to both
Ledger and Architect in `msg-zeointegrations-sow01-owner-record-pushed-20261017`.
No duplicate council request or answer to the final FYI is needed.

The finished inventory was delivered to Architect. It covers 84 VeyraX
directories/79 registered routers and all 17 zeocore entry points, with auth,
dependencies, sizes, overlaps and proposed order. Source commits, exact counts,
known unregistered adapters, missing HubSpot/Stripe source and full preserved
MIT notice are in the prior report and source docs. zeoconnect-tools confirms
the machine manifest/execution/component ABI remains joint owner/council work;
the skeleton does not invent it. zeocore was contacted and not edited.

This is a review handoff, not a source merge or completed migration. Preserve
the one-open-PR rule, merger-only merge, no provider credentials/operations,
and no PyPI publish. The Architect adds verify to main's ruleset after landing.
No package port starts while this first PR remains open.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
