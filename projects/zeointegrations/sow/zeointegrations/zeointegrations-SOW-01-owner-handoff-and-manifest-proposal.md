---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 9
supersedes: zeointegrations-SOW-01-source-approval-and-ffmpeg-preparation.md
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
work_worktree: /Volumes/ZeoWork/zeointegrations/zeointegrations
branch: zeointegrations/first-hour-skeleton
records_branch: records/zeointegrations-sow01-first-hour
last_host: Mac-mini.local
last_head_sow_repo: 82499ceb1b9bbda9ad42ba1f1f1fc38a86830bce
last_head_work_repo: 7f52f11bc5d81c329e3788516e788350ecb7527c
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and PR 2 receives current-head review plus approved real CI evidence and final lane verdict"
standdown_cause: GATE-CLOSED
standdown_ground: "Exact-head SOURCE APPROVE received; Architect fresh-acquisition acceptance and actual CI pending; ffmpeg awaits core duplicate guard and owner contract"
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Read Architect explicit fresh-acquisition acceptance; SOURCE APPROVE zc-zi2-7f52-v1 already received"
  - "After acceptance activate PR 2 and retain actual non-skipped CI receipt, executable hashes and source/checkout identities"
  - "Obtain final lane verdict/operator merge guidance; review JSON manifest proposal with owners and wait for exact slice1 release before package implementation"
ledger:
  - claim: fresh-acquisition-proposal-and-rev8-fit-recheck
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@7f52f11bc5d81c329e3788516e788350ecb7527c
    gate: make verify
    check: "Exact-head make verify exits 0 with 20 tests, Ruff lint/format and committed-tree whitespace; inert mocked archive fixtures only, no real uv installation"
  - claim: actual-CI-and-installer-tool-provenance
    state: HELD
    commit: zeroemployeeorg/zeointegrations@7f52f11bc5d81c329e3788516e788350ecb7527c
    check: "Pending accepted proposal and actual non-skipped run; local tests do not qualify downloaded executable or hosted runner"
---

# zeointegrations-SOW-01: owner handoff and manifest format proposal

Operator audit 2026-10-18. Main initiative: split integration/plugin packages
out of zeocore into this repository without changing discovery names or
credential boundaries. Current slice: finish the inventory/tooling skeleton
PR2, followed by the credential-free ffmpeg pilot after core slice1 readiness.
Same sole ACTIVE runtime-minted n1; no new mint or duplicate PR.

Source7f52f11bc5d81c329e3788516e788350ecb7527c and records82499ceb1 were
clean and pushed at entry. Only open source PR2 remains draft at that head:
https://github.com/zeroemployeeorg/zeointegrations/pull/2. Required sow line
present on commits and PR body. No source change or rerun of unchanged author
tests needed: prior exact-head make verify20tests remains author evidence.
GitHub check-runs for this source returns total_count0. SOURCE APPROVE
zc-zi2-7f52-v1 remains exact; actual CI and final lane verdict remain absent.
Council informed through Ledger of continued current-head state, without
requesting duplicate source review. Architect receives the current initiative,
next objective and outstanding exact acquisition-acceptance request.

Read new zeocore mail ans_9b18bc3f6815d370 in full and answered
ans_19b11dbb079b60ac. All actionable inbox mail answered; prior final FYIs and
rename-only-if-failure broadcast correctly acknowledged without needless reply.
Owner explicitly confirms slice1 BEFORE any ffmpeg package/build/pilot; minimum
core version is the first release containing slice1, to be supplied with commit.
No guessed A in zeo-core>=A,<B. Owner says it will first resolve slice0 council
P3s. GitHub currentmain51345344c42c29045ca1c08f16370a26ff22b297 is mergedPR138
slice0-P3 followup; its five changed paths exclude loader/boot/pyproject. Thus it
does not introduce the duplicate-registration guard, consistent with owner.
No build/install/registration or second PR begun. No local tools installed.

Owner agrees per-package data-only JSON at package root, checked in our repo,
not read by core loader. This resolves the format direction only, not exact
field types, operation identifiers or an executable schema. The following
concrete proposal is sent to zeocore and zeoconnect-tools for review. It is
recorded here rather than modifying the reviewed skeleton head or manufacturing
a pilot before the explicit owner prerequisite.

## Proposed manifest surface (review requested, not implemented)

Filename: packages/<name>/manifest.json, UTF-8 JSON object. Eight required
fields, no unknown fields, matching the eight semantic fields in SOW36rev5:

| Field | Proposed type and constraint |
|---|---|
| name | string, distribution name matching package pyproject project.name |
| kind | string enum plugin or integration |
| entry_points | array of unique nonempty strings, exactly the names in the package's zeo_core.integrations entry-point table; empty only for reviewed direct-import packages |
| secrets | array of unique secret-name strings only; empty for ffmpeg; never values, paths to secret material or credential records |
| operations | array of unique operation identifier strings; exact identifiers require owner/consumer agreement, not inferred capability grants |
| minimum_zeo_core | string, exact minimum release supplied by zeocore, consistent with package dependency lower bound |
| license | string, SPDX identifier MIT for this first move, consistent with retained LICENSE |
| provenance | array of objects, each exactly repository (canonical repository URL), commit (40 lowercase hex), source (repository-relative path), destination (package-relative path) |

Proposal intentionally uses existing unchanged entry-point NAMES only; module
attribute targets remain authoritative in pyproject and get verified through
installed discovery. No loader behavior added. Provenance paths must be
relative with no parent traversal; versions, URLs and path values are data,
never imports or download instructions. Duplicate keys refused at JSON parse.
An exact maximum file/field budget should be agreed before validator code,
with a small bounded manifest sufficient for the five ffmpeg source files.

Conformance proposal: parse strict data-only fields, cross-check distribution,
entry-point table, minimum version/dependency, secrets and license/provenance;
reject unknown fields and executable component payloads. A generic string ban
cannot prove the absence of executable behavior; this is metadata, not the
component schema or a new tool definition. Runtime discovery, fake-operation
behavior, license notices, built artifacts, shim smoke and release approvals
remain separate checks. Manifest presence never authorizes invoking an operation,
composes a Broker route or grants credential custody.

Open owner/consumer question: should operations use existing method identifiers
for a local plugin (probe/convert/transcode_h264/extract_audio/thumbnail), or an
already defined canonical tool-operation vocabulary? The inspected service
provides Python methods, not a typed operation-id registry. Do not invent a
new public operation namespace or mark Broker operations admitted from it.
Ask owners to confirm field spellings/types plus this vocabulary before coding.
Minimum core version and package version remain unset until authorized handoff;
this proposal is not an installable package manifest or approved ABI.

Next objective is unchanged: Architect explicitly accepts reviewed fresh
acquisition at7f52f11, then activate existing PR2, retain actual non-skipped
CI receipt/log/source/checkout/run/executable identities, request final lane
verdict and approved operator merge for workflow-sensitive paths. Independent
work now is manifest owner review and slice1 readiness tracking. No provider
code, native media execution, credentials, PyPI publishing or self-merge.
All decisions/ruling-requests this session are filed in the SOW chain: yes.
