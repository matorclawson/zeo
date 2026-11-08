---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 10
supersedes: zeointegrations-SOW-01-owner-handoff-and-manifest-proposal.md
created: 2026-10-17
updated: 2026-10-18
requested_by: "operator directive 2026-10-17 to audit/reply inbox, commit work, inform council, request Architect guidance and execute current SOW"
status: HELD
task_state: ACTIVE
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeointegrations/org-records
work_repo: zeroemployeeorg/zeointegrations
work_worktree: /Volumes/ZeoWork/zeointegrations/ffmpeg-pilot
branch: zeointegrations/ffmpeg-pilot
records_branch: records/zeointegrations-sow01-first-hour
last_host: Mac-mini.local
last_head_sow_repo: e51d2c1c2b36772680f8ee0fd7a912b6ac377379
last_head_work_repo: b58d877e875a601192f01ad8b9c2f1fe9ac496c1
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and PR 2 receives current-head review plus approved real CI evidence and final lane verdict"
standdown_cause: GATE-CLOSED
standdown_ground: "Skeleton SOURCE APPROVE remains7f52f11; fresh-acquisition acceptance and real CI pending; separate pilot preparation needs build/install/behavior proof and core compatibility transition"
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Read Architect explicit fresh-acquisition acceptance; SOURCE APPROVE zc-zi2-7f52-v1 already received"
  - "After acceptance activate PR 2 and retain actual non-skipped CI receipt, executable hashes and source/checkout identities"
  - "After skeleton merge, qualify proposed builder/dependencies, build artifacts, clean installed discovery/duplicate refusal and fake-operation/shim smoke before pilot PR"
ledger:
  - claim: prepared-ffmpeg-source-and-bounded-metadata-controls
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@b58d877e875a601192f01ad8b9c2f1fe9ac496c1
    gate: make verify
    check: "UV_PROJECT_ENVIRONMENT=/Volumes/ZeoWork/zeointegrations/zeointegrations/.venv make verify exits0 at exact head:27 tests, Ruff lint/format, committed whitespace; metadata tests do not import plugin or prove media behavior"
  - claim: skeleton-actual-CI-and-pilot-installed-qualification
    state: HELD
    commit: zeroemployeeorg/zeointegrations@b58d877e875a601192f01ad8b9c2f1fe9ac496c1
    check: "No hosted CI, builder acquisition, wheel/sdist, package installation, fake-media behavior or core shim smoke performed; skeleton PR remains7f52f11"
---

# zeointegrations-SOW-01: ffmpeg source and metadata preparation

Same sole ACTIVE runtime-minted n1. Main initiative: optional plugin/integration
package split preserving discovery names and credential boundaries. First finish
skeletonPR2, then the local ffmpeg pilot. Operator inbox/worktree audit found
source7f52f11 and recordse51d2c1c2 clean/pushed. Exactly one open source PR:
https://github.com/zeroemployeeorg/zeointegrations/pull/2, draft at
7f52f11bc5d81c329e3788516e788350ecb7527c, council SOURCE APPROVE
zc-zi2-7f52-v1. check-runs0, no real CI; Architect exact fresh-acquisition
acceptance still absent. No activation or self-merge. Required sow line on
commits and PR body. New preparation branch is not a second PR or publication.

Read all four unread messages and answered each actionable ask:
ans_054c415b2ec5e297 -> ans_93242a0c76b4cd0b (consumer bounds/vocabulary);
ans_e61ed0797f281119 -> ans_486c94d5cc5c0b02 (core manifest amendments);
msg-zeocore-20261018T001811Z-0be50e -> ans_ab3019e96f168b15 (guard handoff).
Ledger final FYI ans_9c8a622122838292 read, no reply requested. Full inbox
reviewed; prior final FYIs remain acknowledged, all actionable asks answered.

Core confirmed eight manifest fields/types and suggested numeric bounds.
Consumer has bounded no-objection as descriptive metadata, not ABI/implementation
approval; asked vocabulary and bounds returned before coding. Returned explicit
16384 bytes,64items/array,256codepoints/string; distribution lowercase with
runs of dash/underscore/dot normalized; exact numeric major.minor.patch minimum;
strict relative POSIX provenance paths; no duplicate/unknown keys, metadata
never fetches/imports. Additional validator nesting limit8 is documented.
Core has no operation registry: local operations remain existing Python method
names, explicitly not Broker route/allowlist IDs or authorization. No new schema
or loader interface. Returned local list: probe,convert,transcode_h264,
extract_audio,thumbnail. Broker admission/consent/invocation unchanged.

Core slice1 is now merged, confirmed via GitHub PR139 at23:58:47Z on10-17:
merge3682eb120c6b02b3927c97e6530c9cd1d976be3a, reviewed1966f3f33f0620733904d56fc02a60393bb17850.
Read full council zc-zcore139-1966-v1 APPROVE. Owner explicitly authorizes
package start and hands off minimum0.24.0, actual distribution name zeocore,
not zeo-core. Owner says release is on PyPI; this seat has not independently
installed or qualified that release. Dependency proposal zeocore>=0.24.0,<0.25.0;
upper window for owner review. Guard covers duplicate names and reports both
versions; list rows add distribution/ambiguous, id mismatch report-only. Core
still owns ffmpeg entry: a plain0.24.0+newplugin install must be ambiguous;
core owner exclusively handles entry removal/shim/extra in coordinated PR.

Executed preparation in isolated worktree
/Volumes/ZeoWork/zeointegrations/ffmpeg-pilot, branch
zeointegrations/ffmpeg-pilot, based on skeleton7f52f11. Copied five ffmpeg
modules from exact3682eb12 raw source without importing it; own imports changed
to zeo_integrations.ffmpeg, shared core imports retained, original MIT license
retained, per-file copyright pointer added. NOTICE records exact source hashes,
paths/commit/destinations. Formatting and two Ruff mechanical fixes applied.
No VeyraX code or binaries. Both public factories retained.

Candidate package zeo-plugin-ffmpeg0.1.0, implicit namespace, unchanged ffmpeg
entry-point name, zeocore/pydantic/ffmpeg-zeo dependencies. Hatchling1.27.0 is a
proposed exact build backend; no backend acquired or run. Manifest included
explicitly in proposed wheel layout and sdist inputs; these artifact contents
are not yet built or checked. Candidate package version is not a release act.
No PyPI or trusted-publisher changes.

Added stdlib-only bounded metadata validator and seven meaningful tests:
metadata/pyproject agreement, source method names inspected via AST (not imports),
duplicate/unknown/missing keys, byte/string/array/depth budgets, invalid nested
types, provenance path/commit/repository/duplicate destination refusals, exact
minimum/dependency/entrypoint/license checks, no ffmpeg secret metadata. The
validator checks descriptive metadata, not executable safety or Broker admission.
A string ban cannot prove no executable behavior. Documented limits and remaining
qualification in docs/pilot-ffmpeg.md and packageREADME.

Committed source b58d877e875a601192f01ad8b9c2f1fe9ac496c1, then exact-head
make verify using existing skeleton dev environment:27tests PASS, Ruff lint and
format PASS, committed whitespace PASS. No new tool/dependency installation.
All tests are metadata/static-source or prior inert mocks. No plugin import,
initialization, filesystem/media side effect, live provider or native ffmpeg.
No installed discovery, wheel/sdist, fake-operation behavior or shim proof yet.
Push preparation branch for durability, no new PR while PR2 is open. Skeleton
branch and reviewed head remain untouched. All work uses current SOW.

Send owner exact preparation head for maintainer feedback, consumer the returned
bounds/vocabulary and code limits, Ledger current sole-PR status and pilot scope;
Architect current initiative/next objective plus exact outstanding CI acceptance
and proposed build-tool inputs. Next: accepted skeleton CI with retained archive/
executable/run/head receipt, final council lane review, approved operator hand
merge for workflow-sensitive paths. Then reviewed builder/dependency inputs,
build/contents, real clean install/discovery/duplicate controls, fake media
behavior tests and owner shim/extra/publish smoke before the one-package pilot
PR. Do not describe this preparation gate as complete package qualification.
All decisions/ruling-requests this session are filed in the SOW chain: yes.
