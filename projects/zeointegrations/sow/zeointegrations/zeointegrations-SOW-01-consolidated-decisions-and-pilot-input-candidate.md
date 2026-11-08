---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 11
supersedes: zeointegrations-SOW-01-ffmpeg-source-and-metadata-preparation.md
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
last_head_sow_repo: d33b601f675b28f56e19bf29cee57dccaf61244c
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

# zeointegrations-SOW-01: consolidated decisions and pilot input candidate

Operator audit found all three owned worktrees clean/pushed: skeleton7f52f11,
pilotb58d877, recordsd33b601f6. Same sole ACTIVE runtime-minted n1. All work
retains required sow: zeointegrations-SOW-01. Only source PR2 remains open,
draft at7f52f11bc5d81c329e3788516e788350ecb7527c with exact SOURCE APPROVE
zc-zi2-7f52-v1, no actual CI. Pilotb58d877 is pushed preparation, not a second
PR or package qualification. Prior exact-head27-test author gate still applies;
no source bytes changed, so no repeated code tests are needed this audit.

Read new Architect reset msg-architect-20261018T024321Z-94c0db: earlier mail
had been held by its digest and it asks ONE reply with only outstanding asks.
Answered ans_25507e74117322fd with the two remaining decisions, identifying
main initiative (optional package split), next objective (actual CI on PR2),
exact source/evidence and prior message ids. (1) Explicit acceptance/rejection
of fresh acquisition at7f52f11, already SOURCE APPROVED, installed council
config prerequisite received. (2) After CI/final lane approval, arrange the
operator workflow-sensitive merge, because council reports zeomerger's token
cannot merge .github/workflows. No self-merge/permission bypass. Core guard,
manifest fields and resolved prerequisites deliberately omitted from open asks.
No new Architect status mail after that consolidated reply.

Architect reset also states register before run/merge, no new local identity
keys/users, tier0/1 zeoreviewer second review and tier2 council, frozen reviewed
heads, and pipe-free/no-double-bar operator pastes. Existing source heads
remain untouched. No new identity, secret, operator paste or permission change.
Both owned original clone remotes remain outside renamed repos; dt-ffmpeg repo
rename does not rename distribution/import. Registration/installed config
receipts from prior revisions remain evidence, not permission to skip CI.

Ledger final FYI ans_1fa3ed49f0ec7201 read: current PR2/candidate status routed
once in msg-zeo-ledger-20261018T023951Z-78b7a8; no duplicate SOURCE review.
All actionable inbox asks answered; final FYIs respected. Council gets current
PR state and next qualification evidence through Ledger; final lane verdict
request waits for actual approved non-skipped CI.

Executed independent read-only pilot input preparation while keeping reviewed
heads frozen. Fetched bounded public PyPI JSON metadata, not wheel/sdist
payloads, for Hatchling1.27.0, zeocore0.24.0 and ffmpeg-zeo0.1.0. All reported
non-yanked wheel/sdist artifacts. This independently observes published version
metadata, not package source identity, executable safety or installation. The
package's actual distribution names remain unchanged. Hatchling's four
unconditional Python3.14 dependencies require explicit review too.

Used existing uv lock in a temporary virtual project, no builds, no install,
no new tool, no Python download. Passed existing Python3.14.3 absolute path,
disabled config/keyring, removed UV_/PIP_ process environment settings, fixed
public default index and timestamp cutoff. Resolved35 package records (34
external plus virtual project), only registry https://pypi.org/simple. No
.venv created. Cache use unknown, no miss claim. This candidate resolves a
Python3.14 test baseline, not new public package requirements. Existing
ffmpeg-zeo>=0.1.0 requirement stays unchanged; baseline0.1.0 is explicitly
selected for initial qualification. Native/media effects remain unexecuted.

Evidence under
projects/zeointegrations/evidence/zeointegrations-SOW-01/pilot-build-inputs-20261018:
qualification-inputs.toml, candidate-uv.lock, artifact-metadata.json,
resolution-cutoff.txt and README.md. Candidate lock SHA256:
ad4421f3d6f69233ca5d470751176e4e5a9e679c22052ee8513670795cdde05d.
The artifact table records top-input filenames/URLs/advertised hashes and sizes;
payload bytes are not acquired or hash-checked. Full transitive/platform review
still required, and lock's sdist records do not authorize source builds. This is
concrete data for Runtime/owner input review, not tool or wheel qualification.
Static consistency check PASS:35 unique records,34 public-PyPI registry sources,
all recorded artifact routes use files.pythonhosted.org with SHA256 hashes; all
three top-input artifact sets match the separately read PyPI metadata. This
checks recorded data consistency, not downloaded artifact bytes.

Send Runtime this candidate with read-only scope and remaining limits, and Ledger
sole-PR state plus current evidence without a duplicate source review request.
No new acceptance ask to Architect beyond the requested one consolidated reply.
Current initiative remains optional package split; next objective approved real
skeleton CI and final review/operator merge, then build/install/fake-operation/
core-compatibility qualification of the one-package pilot. Work stays within
SOW01; no provider credentials, publishing or self-merge. All decisions/ruling-
requests this session are filed in the SOW chain: yes.
