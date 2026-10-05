---
sow: pomar
n: 20
rev: 1
created: 2026-10-05
updated: 2026-10-05
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Dedicated zeocore Python coding environment and normal RT task handoff"
requested_by: "operator directive 2026-10-05 adopting council ticket769 comment5997226967"
supersedes: POMAR-SOW-19-record-driven-stale-event-qualification.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zeocore-preparation-20261005/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/zeocore-preparation-20261005/pomar
branch: dev/zeocore-environment-20261005
last_host: ENG-UK-0006
last_head_sow_repo: 63ad66eba80d62d24da49d13fb15f9d94715f299
last_head_work_repo: 3825bf4a23eaaa252a9140ca23b4f2fc7fc458db
issue_first: true
execution_model: OPERATOR
owner: "Pomar rodbot owns environment/source/recovery; RT owns durable task/client/submission; zeocore responsible seat owns release scope/candidate; Ledger owns authenticated recipient/disposition"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Dedicated guest broker responds but fresh guest authentication and RT-owned durable task/input remain pending. No coding task or recipient acknowledgement is claimed; preparation and source publication are complete."
next_three_acts:
  - "Inspect zeocore-release session authentication and current incarnation; consume Rod's fresh device sign-in without copying credentials or replaying login/task input"
  - "Consume RT's durable task/seat binding and exact bounded release-preparation request through the owner-mediated public interface; inspect state/events after one submission"
  - "Return the actual guest diff, build artifact identities and test evidence to the zeocore owner and RT; retain Ledger recipient acknowledgement as unproved until its route is provided"
abweichung: SCOPE-CHANGED
restaufwand: 3
ledger:
  - claim: "Owner-named project profiles preserve separate retained source and network bindings"
    state: PASSED
    commit: 3825bf4a23eaaa252a9140ca23b4f2fc7fc458db
    check: "Full agentenv race suite passes; creation refuses unknown profiles/arbitrary source input, identical create remains idempotent, changed profile conflicts, default project source is separate, actual per-environment gate policy is selected, reopen refuses changed/missing project inputs before incarnation mutation"
  - claim: "Release tags are imported from the owner project bundle"
    state: PASSED
    commit: 3825bf4a23eaaa252a9140ca23b4f2fc7fc458db
    check: "Independent Git fetch of prepared zeocore bundle using old HEAD-only setup cannot resolve v0.11.0; fetch with --tags resolves peeled 4fb6dc9cbc7ad54b47ca74614f4f34c740a573e1; source setup now uses --tags"
  - claim: "Full required Pomar gate at the published project-profile head"
    state: PASSED
    commit: 3825bf4a23eaaa252a9140ca23b4f2fc7fc458db
    check: "Exact-head make verify with required private hygiene GREEN: macOS Go formatting/vet/tests, static Linux ARM64 shim, clean force-resolved Swift build and28 tests, signed Virtualization entitlement; full log retained"
  - claim: "Pinned Python and uv tooling runs inside Linux as the coding UID"
    state: PASSED
    commit: 3825bf4a23eaaa252a9140ca23b4f2fc7fc458db
    check: "Separate bounded Linux tooling probe exits0 as UID1000: Python3.14.0, uv0.12.23 aarch64-musl, pip25.2, Git2.39.5 and GNU Make4.3; image index/arm64/config, uv wheel/binary/layer and derived base hashes retained; probe VM exits"
  - claim: "Dedicated zeocore environment exposes its own public session"
    state: PASSED
    commit: 3825bf4a23eaaa252a9140ca23b4f2fc7fc458db
    check: "Owner create returns201 and start200; GET agent/session returns200 with actor alive/environment alive/recovery ready, distinct environment/session/incarnation/workspace/source and no task operations. Fresh sign-in requested; authentication not claimed"
  - claim: "Actual RT-controlled release candidate and Ledger recipient proof"
    state: HELD
    commit: none
    check: "RT durable task/request not supplied to this seat; fresh guest sign-in pending. No Codex inference, release candidate, project test/build verdict or organisational recipient acknowledgement produced by this preparation"
---

**Created:** 2026-10-05 · **Last-updated:** 2026-10-05 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-20: zeocore project environment

[Council5997226967](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5997226967), adopted by the operator's “the elders have spoken”, assigns zeocore release preparation as the first real RT-controlled project through Pomar. It accepts the reported delayed-event check within its requested scope, while explicitly saying the new implementation was not independently inspected. No additional live fault campaign precedes this assignment. Normal RT task/session consumption and Ledger authenticated recipient proof remain separate.

The ruling also corrects the prior briefing: standalone Pomar and first-class agent support is an adopted implementation milestone, not merely a strategic idea. Suitable new Linux coding assignments should prefer RT-controlled Pomar environments; existing host seats hand over deliberately, and native macOS work retains its path. This filing implements the necessary bounded project preparation, not every adapter or every seat migration.

## Fresh release baseline, without assuming the gap

The Pomar authenticated GitHub wrapper refused profrodai/zeocore because it is outside this seat's allowlist. No allowlist/account/authentication change followed. Public anonymous inspection and a fresh full independent source clone were possible. Source HEAD is7124cae6ed4ce1427295e7091e6f407a8b290283; v0.11.0 peels to4fb6dc9cbc7ad54b47ca74614f4f34c740a573e1. There are19 subsequent commits, including10 non-merge commits. Current metadata remains0.11.0 with Python>=3.14. Fresh PyPI JSON and the source release instructions were retained. These are preparation observations; the release-gap classification and candidate must be produced by the guest task.

The repository's established process uses uv, make verify, wheel/sdist builds and make release-check; TestPyPI staging and the verified main tag drive trusted OIDC publication. The guest needs no PyPI publishing credential to prepare a candidate. Zeocore's responsible seat owns compatibility, version and candidate decisions. Pomar has not changed zeocore files, run its Python tests on the host, published a package or dispatched its workflows.

## One development service, separate project bindings

The installed experimental interface applied one source bundle/image/policy to every environment. New owner-configured profiles pin project source/base/image and exact HTTPS hosts. Public creation selects only a name; arbitrary paths/images cannot be supplied by the controller. Duplicate creation cannot switch projects. Restart refuses changed or missing named project inputs before changing the retained incarnation. Network leases use each environment's policy. Owner resource caps and the existing maximum live count remain in force.

Dedicated setup now fetches bundled release tags and includes the coding user's local binary path, alongside root-owned Codex and the Go path. Actual independent bundle fetching reproduced missing tags with the old setup and resolved the precise published tag with --tags. The profile regression's first run failed on Darwin's Unix-socket path bound; its fixture now uses a shorter private temporary path. The corrected full race suite passes. Full required make verify passed at6bb384e before tag discovery and at final3825bf4 afterwards; both logs retain their exact distinction. The final head is [draft PR49](https://github.com/zeroemployeeorg/pomar/pull/49), published through verified native Git objects with DCO commits. No source merge is claimed.

## Toolchain and ownership transition

Space and memory were checked before new bases: approximately180GiB available and91% memory free at the sample. Python3.14.0-bookworm's actual index, ARM64 manifest and config were fetched anonymously, hashed and checked against their names/platform/version. Index pin ec171bc3, ARM64 pin6c9f49cb. uv0.12.23's Linux ARM64 wheel from PyPI was checked against its published SHA256; its native executable and XZ layer were separately hashed. The first extractor expected the wrong wheel member; the preserved verified wheel was inspected and the actual data/scripts/uv member extracted. No host Python, uv execution or package installation occurred.

Separate read-only bases were built in this recovery workspace's existing temporary convention; the Go/Node bases were not replaced. The Python-only preparation base and final Python+uv base are reproducible storage, outside source/records backups. Their capacities are16GiB sparse. A separate actual Linux helper probe at2vCPU/2GiB, as UID1000, printed Python3.14.0, uv0.12.23, pip25.2, Git2.39.5 and GNU Make4.3 and exited0. This is tooling qualification, not the Codex release task. That probe VM ended; its log/status remain retained.

Full Git objects, refs, reflogs, index and tracked work were privately copied and independently restored for new Pomar, zeocore and records checkouts. Exact heads, full fsck and clean status were checked before/after; no active source writer was found. Original trees/checkpoints and the stopped auth-bearing shim snapshots remain preserved.

Before replacing the transient development supervisor, a new serialized native probe held because the Python base builder used the same helper executable. The hold and its provenance were retained; no writer was stopped. After that build exited, a distinct probe reconcile-before-zeocore-profile-owner-v2 confirmed all fences at15:35:28Z, evidence7e7cee15faef6fb54c50f32858da6c2db18c5c3708ce2905418ea7fee61e4ee3. Only then was owned transient85976 released, after matching UID/birth/command. New transient30749 runs the immutable3825bf4 artifacts and intended private root/socket. Permanent96104 and original rodbot85286 were not changed.

## Actual guest and concrete RT handoff

Environment zeocore-release was created with profile zeocore-release and started deliberately. Public readiness answered actor alive, environment alive and recovery ready. Bindings:

- session347e8fdcf658ef8f745a71e3c391cdea, with actual wire prefix session-;
- incarnation dcaadffb7d06895b88a3b9fc5b27e0cb;
- workspace workspace-zeocore-release; scope scope-dcaadffb7d06895b88a3b9fc5b27e0cb;
- source7124cae6; Python+uv base/image pins above; one live coding environment,2vCPU/4GiB.

The earlier codex-demo remains stopped/fenced with its own disk/history and original unresolved task unchanged. No home/auth/signing identity was copied. A fresh device-code sign-in was requested privately from Rod; the challenge bytes are excluded from org evidence/tickets. At filing, authentication is pending and Operations is empty: no inference or zeocore result is claimed.

[Initial coordination](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5997457739) requests the RT durable task and actual DuckTyper/ZEOAPP capacity conflicts without imposing a pause/host-wide lock. [Concrete public binding handoff](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5997842144) gives environment/session/incarnation/source/toolchain and owner-mediated submission. The rodbot socket remains0600; zeobuild cannot open it directly. RT must supply its own durable intent/seat binding and exact bounded task bytes/operation ID. Pomar will perform its owner-side invocation and return the public operation/events/permissions/result for RT consumption; no invented RT intent or permissive endpoint substitutes for that run.

The guest task must verify latest PyPI/tag/source, classify changes and recommend a version under compatibility policy, run tests, build wheel/sdist, check clean install/imports, prepare notes and bounded packaging fixes, and return diff/artifact identities/evidence/publication steps. Provider completion is not recipient acknowledgement. CurrentJournalAbsence is not replay/release authority; interrupted/uncertain input keeps its original ID/hash/incarnation for inspection.

Ledger retains the missing authenticated recipient route/generation association and organisational disposition. It does not block the authorised technical preparation; it remains necessary for that milestone proof. RT's signing and trusted source-publication route remain its separate track. No permanent daemon installation, account/permission change, CI activation, runtime admission, deployment, rendering migration or wake mechanism occurred.

## Continuation and channel audit

Resume at continuation/tmp/zeocore-preparation-20261005. Current owner tool session80717 must remain available; it is the transient profile supervisor, not a predecessor Claude. Inspect authentication and current scope before consuming an RT request. Keep prior records/evidence timestamps and do not relabel preparation as the guest-produced candidate. Forecasts remain conditional, with the October11 bridge decision owned by Rod.

All decisions/ruling-requests this session are filed in the SOW chain: yes. The council adoption, profile scope, RT binding handoff, pending fresh sign-in and independent Ledger route are recorded here; the credential-bearing challenge is intentionally private. New input/results belong in the next additions-only SOW after this filing.
