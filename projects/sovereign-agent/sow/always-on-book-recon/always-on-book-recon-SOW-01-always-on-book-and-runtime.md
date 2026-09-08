---
sow: always-on-book-recon
n: 1
schema_rev: 17
project: sovereign-agent
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator directive 2026-09-07
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** FINDING

# Sovereign Agent always-on book and runtime reconnaissance

## Authority and scope

The Operator seated this session as Sovereign Agent Principal and directed boot,
local branch/worktree cleanup, preservation of existing work, and byte-grounded
recon for a major book/runtime update. The Operator explicitly permitted committing
the existing work and making a PR, stated that this session is the only actor working
on Sovereign Agent, and required only main plus one principal session worktree locally.
This scope overrides historical role restrictions on executing this cleanup. It does
not authorize publication, release, a production deployment, or claims of peer review.

The Operator also settled that the teaching implementation, including Telegram and
MCP, must be self-contained in Sovereign Agent. Zeocore is an optional integration
for broader operational capabilities. We do not need to ask this question again.

The public technical recon is committed in profrodai/sovereign-agent at
03d799f1491669e0cad1a4a610bc8d5d8083696d:
`docs/design/always-on-agent-recon-2026-09-07-v1.md`.
It contains the 16-chapter proposal, all-current-chapter migration map, corrected
feedback claims, concrete runtime requirements, failure cases, and execution order.
The actual major rewrite and runtime implementation remain successor work.

## Boot and continuity

Initial cwd was the clean org corpus on main at c7dbe728. The actual Sovereign
Agent checkout was on stream/sa-wave-a-ch07-fix-20260904, not main; its main was
20 commits behind origin/main. Two historical /private/tmp worktree registrations
plus one detached registration pointed to absent directories. The editorial
worktree existed and was clean.

Read the principal boot, project routing and current sap2 handover. Verified
orientation.md against manifest.sha256:
57ee49b886c94322df418a4242b5f7b9a0f3bbc9342296684a638ac6c6f7d339.
Historical Unit 12/release work is closed; do not re-open it from the older handover.
The current operator request, rather than an inherited sap2 acceptance, authorizes
this recon and preservation of the editorial packet. No registry occupancy event,
peer message, or independent review is claimed by the local session label sap3.

## Cleanup receipt

Before deletion, verified every retired branch was an ancestor of the retained
session head. Only the editorial branch had unmerged commits: two commits atop
current origin/main. Fast-forwarded main to 3ad8e52788b9c10902e166cf3ddc6fa108e22a12,
created principal/sap3/always-on-recon-20260907 there, and fast-forwarded the session
to 3f7634eae84ebfeb0fbcd5dafed4862bc7157bde. No stale branch snapshot was copied over
current source, no reset or force push was used, and no current runtime code changed.

Removed the clean retired editorial worktree and pruned only stale registrations.
Deleted eight local branches after ancestry proof. Sovereign Agent now has exactly:

- /Users/rodbot/code/zeroemployeeorg/sovereign-agent on main;
- /Users/rodbot/code/zeroemployeeorg/sovereign-agent-worktrees/principal-sap3-always-on-20260907
  on principal/sap3/always-on-recon-20260907.

Recovery archive:
`/Users/rodbot/code/zeroemployeeorg/recovery/sovereign-agent-cleanup-20260907-sap3/`.
It contains a verified all-refs.bundle, original branch/worktree inventory,
15 untracked historical handovers/generated-state files totaling 145370 bytes,
and manifest.json with each file's SHA-256, byte size, and original/archive line
counts. Each copy was verified byte-identical before the original was removed.
Those files were archived locally, not published to the public code repository.
No Zeocore, Prof Rod, resources, or foreign org worktree was cleaned.

## Findings and proof

- Actual source budget: 35/40 modules, 7207/7250 nonblank lines, 7/30 exports;
  pydantic remains the only direct runtime dependency. Feedback's 6400-line budget is stale.
- HTTP provider performs one model call and report parsing; it does not implement
  a tool loop. ToolCatalog discovers and authorizes names but has no dispatch handlers.
- Memory/context/automation mechanisms are demonstrated separately. Their presence
  does not establish a phone-to-session-to-model-to-tool-to-report data flow.
- Existing restock effects are local SQLite transactions, not a remote supplier's
  commit with a lost response. The new ambiguous-order chapter needs an independent
  supplier ledger and explicit uncertain-outcome recovery.
- Real child-process exit inside an automation payload left automation_runs RUNNING;
  reopening and invoking the same due instant returned NOT_DUE and called no payload.
  Receipt: automation-crash-probe.json in the recovery archive. This is a narrow
  reproduced scheduling gap, not a claim about every supervisor path.
- Local skills do not imply a marketplace. Explicit service hosting was already
  planned in the removal manifest; channels and container execution require precise
  boundary updates. Operator intent is available; file the changes with the matching
  CHANGELOG in the implementation packet, rather than inventing approval questions.
- Site committed main: 351dc3f585b7818499a85785ef5126b2028549a1. Its source pin is
  decff5e6150e01d001bcb28b4d20819e57b8e30a; do not claim its scores certify later prose.
- Zeocore origin/main: 0a65423154c0d25384c19f534e88ee3598fef89e. MCP server and typed
  capability adapters exist. No Telegram references in inspected src/tests/docs.
  The older SA capability-replacement report addresses the old API, not 1.4.

Fresh source make verify passed at preserved editorial head: 476 tests, 10 live
checks deselected, 102 Python blocks, 92 expected-output pairs, 13 deterministic
labs twice, full static checks and onboarding. The clone-equivalent onboarding run
had 471 passed, five Git-checkout-only skips, ten live checks deselected.

Fresh site snapshot at current origin/main reproduced its committed readiness report:
13/13 at least 90, min 93, average 96, max 99. Re-derived the editorial head into that
isolated snapshot and reran readiness: same range, all 13 pass at exact source 3f7634e.
Source and site logs are in the recovery archive. Site used existing installed Node
modules; no clean Node-install/full-site verification, render acceptance, learner
trial, live model, real supplier, Telegram call, or deployment is claimed.

## Disposition and next execution packets

Prefer feedback 1's build-first progression; retain feedback 2's reliability content
without retaining its late useful-agent sequence. Keep an owned model/tool loop in
the cumulative implementation. Count all teaching integrations; no uncounted edge
package. Define separate model-turn and assignment-provider interfaces.

1. Record precise scope/non-goal amendments, checkpoint identity, compatibility map,
   and source accounting before implementation; no chapter renumbering in this recon.
2. Build Chapters 1–3 with the own loop and independent checkpoints; measure actual
   teaching/code budget. Then prototype Chapter 9's independent supplier failure and
   bind it to Chapter 8 approval before enabling writes.
3. Connect continuity, skills, Telegram, scheduler-to-durable-work and recovery; add
   MCP/isolation and optional Zeocore seam; complete evaluations, maintenance and final
   business-day proof before the manuscript and publication migration.

Preserve current labs and old URLs. Site PRs #57 and #58 remain OPEN; #58 is based
on #57. SA PR #86 remains an unreviewed preserved editorial predecessor. No merge,
retargeting, deployment or independent acceptance of those packets occurred here.
The new source PR contains the preserved commits and the recon; it must state their
provenance and must not be merged alongside a duplicate editorial integration blindly.

All decisions/ruling-requests this session are filed in the SOW chain: yes, with the
public recon at the cited source commit as the detailed technical attachment.
Recon is complete; book/runtime implementation and independent review remain open.
