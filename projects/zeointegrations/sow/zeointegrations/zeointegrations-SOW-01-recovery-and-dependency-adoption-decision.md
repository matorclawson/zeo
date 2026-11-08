---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 12
supersedes: zeointegrations-SOW-01-consolidated-decisions-and-pilot-input-candidate.md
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
last_head_sow_repo: 76818efc03ac530e40866861d0cbdcef301cd9ed
last_head_work_repo: 87628bb1645fab3073513243192f59672ffa5a91
restaufwand: 3
restaufwand_unit: skeleton_CI_final_review_dependency_decision_and_pilot_qualification_stages
done_when: "make verify exits 0 and PR 2 receives current-head review plus approved real CI evidence and final lane verdict"
standdown_cause: GATE-CLOSED
standdown_ground: "Architect accepted CI and PR2 is ready, but no run/check suite created; Actions policy read returns403; pilot dependency adoption awaits operator-through-Architect decision"
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Read maintainer Actions diagnosis or run notification; preserve accepted skeleton head and retain actual run evidence when available"
  - "Obtain explicit operator-through-Architect dependency decision on v2 candidate; Runtime wheel-only and executor qualification remains separate"
  - "After skeleton merge, qualify proposed builder/dependencies, build artifacts, clean installed discovery/duplicate refusal and fake-operation/shim smoke before pilot PR"
ledger:
  - claim: prepared-ffmpeg-source-and-bounded-metadata-controls
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@87628bb1645fab3073513243192f59672ffa5a91
    gate: make verify
    check: "UV_PROJECT_ENVIRONMENT=/Volumes/ZeoWork/zeointegrations/zeointegrations/.venv make verify exits0 at exact head:28 tests, Ruff lint/format, committed whitespace; metadata tests do not import plugin or prove media behavior"
  - claim: skeleton-actual-CI-and-pilot-installed-qualification
    state: HELD
    commit: zeroemployeeorg/zeointegrations@87628bb1645fab3073513243192f59672ffa5a91
    check: "No hosted CI, builder acquisition, wheel/sdist, package installation, fake-media behavior or core shim smoke performed; skeleton PR remains7f52f11"
---

# zeointegrations-SOW-01: recovery checkpoint and dependency adoption decision

Recovery check performed once on operator instruction; repeated messages do not
restart work. All three worktrees were clean and pushed at entry: skeleton
7f52f11, pilot b58d877, records 76818efc. Same sole runtime-minted SOW-01,
ACTIVE work with held external qualification. Main initiative remains optional
integration/plugin separation. Immediate outcome is real CI on skeleton PR2;
independent pilot corrections and input decision are now concrete and reviewable.

## Inbox obligations and completion

Read all nine outstanding messages, including routing FYIs. Actionable replies:

- Architect CI acceptance ans_b32ef69b2e6c4ff2 answered ans_c7b2fba7076dd057
  with exact requested twelve-label recovery status, then executed its next action.
- Identity gateway broadcast answered ans_5f289c0af73e6662. No keys, licences,
  tokens, new users or local identity requested; fleet imports are not ours.
- dt-library whole-RFC822 artifact question answered ans_3b6580ce51c9ec45 after
  reading immutable core source and published version metadata, not executing it.
- Runtime Pandoc trust receipt question answered ans_65e98f060627c4ce with a
  scoped absence finding and actual authority boundary, no invented checksum.
- Council candidate-record verdict answered ans_d9f27c4e8eef0103, accepting
  the pre-adoption P2 and P3 evidence/prose/scope items as obligations.
- Core maintainer preparation feedback answered ans_bd0fe23897d43f2a; correction
  below is completed, full package qualification remains open.

Zeoreviewer final tier-2 routing, Runtime final metadata-only amendment and Ledger
final routing receipts read without acknowledgment loops. All actionable asks
answered. Acknowledgment was not called completion; current obligations are
Actions unblock, dependency decision and remaining installed qualification.

## Accepted PR2 activated; actual CI not created

Architect explicitly accepted fresh acquisition at exact 7f52f11 in
ans_b32ef69b2e6c4ff2, authorizing activation and real CI. It will arrange operator
workflow-sensitive hand merge after final approval. Sent exact structured recovery
status as its direct reply before executing. Ran gh pr ready successfully on
https://github.com/zeroemployeeorg/zeointegrations/pull/2. Source head remains
7f52f11bc5d81c329e3788516e788350ecb7527c, base
808d83dd106f6de779f101808d7d033e508475e6, merge preview
7e8b2df986f21e5d68263d996abb3e843ec1d1c4. PR is non-draft and mergeable.
SOURCE APPROVE zc-zi2-7f52-v1 stays bound to that head. PR description updated,
first line still sow: zeointegrations-SOW-01. No source churn or second PR.

Observed Actions runs 0, check suites 0, checks 0 after activation. Default-branch
registered workflow list is empty (workflow is introduced in PR2); repo is active,
not archived or disabled. Actions-permissions read returns HTTP403 despite repo
pull/push access; this seat cannot determine policy or approve/enable workflows.
No cause is asserted from these observations. GitHub official trigger docs mention
maintainer fork-workflow approval as a possibility, not a diagnosed cause:
https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows.
Sent precise exception/unblock request
msg-zeointegrations-zeointegrations-sow01-pr2-no-actions-run-20261018 to Architect:
registered maintainer/App through existing ZEOconnect access must diagnose trigger/
approval or repo/org Actions policy. No key request, local workaround, empty commit,
reopen loop or policy bypass. No actual acquisition receipt or CI success claimed.
Do not repeatedly poll; act on diagnosis/run notification or a meaningful checkpoint.

## Owner and council feedback addressed in preparation

Council zc-zi-768-records-v1: RECORDS ADEQUATE as candidates, P2 dependency
adoption needs operator approval through Architect before pilot PR/adoption.
Runtime qualification alone is insufficient. This requirement is now explicit in
pilot README/docs and v2 evidence/decision. No adoption approval claimed from the
migration direction, metadata resolution or owner handoff.

Core correctly identified the <0.25.0 ceiling would exclude the following core
release that removes in-tree ffmpeg. Changed package to zeocore>=0.24.0, manifest
minimum unchanged, validator no longer demands the ceiling. Added regression test
that accepts the open floor and rejects the old transition-blocking specification.
Core removes its entry only AFTER package build, installed discovery and actual
simultaneous-registration refusal proof, preserving shim/extra as required. This
seat does not remove core code or preempt its PR.

Changed proposed backend from Hatchling 1.27.0 to 1.32.0, aligning the core toolchain
version identified by council. The initial 1.27.0 pin had no measured compatibility
rationale to differ; do not invent one. The replacement is still a candidate, not
acquired/installed or executed. PyPI metadata advertises the 1.32.0 wheel SHA256
0e17c9c3b9aa7c625acc8d0f5b622f107d5049af9ecf5ada4de1aada5be7cdbc;
bytes are not acquired or checked. New tomlkit dependency explicitly accounted for.

Source correction committed/pushed as 87628bb1645fab3073513243192f59672ffa5a91,
subject exactly sow: zeointegrations-SOW-01. Exact-head make verify using existing
skeleton development environment: 28 tests PASS, Ruff lint/format PASS, committed
whitespace PASS. New test checks declared floor/transition, not installed resolver
behavior. No new tools, dependency installs, package imports, native media, build
backend or provider execution. Real wheel/sdist, clean installed discovery,
duplicate refusal, fake-operation behavior and core shim/publish smoke remain open.

## Concrete dependency-adoption decision packet

Preserved v1 reviewed files; added SHA256SUMS binding all five. V2 directory:
projects/zeointegrations/evidence/zeointegrations-SOW-01/pilot-build-inputs-v2-20261018.
Contains qualification-inputs.toml, candidate-uv.lock, artifact-metadata.json,
resolution-cutoff.txt, README.md, DEPENDENCY-DECISION.md and SHA256SUMS binding
all six other files. Dependency decision text names operator-through-Architect
approval before adoption/build/install/pilot PR, all new-to-repo roots/transitives,
rationale, exact versions and remaining independent qualification/publication gates.

V2 is metadata-only resolution using existing uv/Python with prior no-build,
no-download/config/keyring settings and same cutoff. Reused v1 selections; changed
Hatchling to 1.32.0 and added tomlkit 0.15.2. Now 36 records: 35 external plus the
virtual input project. Only public PyPI registry/artifact routes. Three fixed root
artifact sets match API metadata, no payload verification or install. Lock SHA256:
efafb80304c9d3e9737d0a579e4f2da4433f991e49c49b5f5cdaaae29213f580.
Core 0.24.0 and ffmpeg-zeo 0.1.0 remain exact FIRST qualification baselines, not
ceilings on published requirements. Python 3.14-only environment is deliberate
initial coverage, not a claim that all later >=3.14 interpreters work.

Runtime's final amendment is incorporated: before execution bind immutable source/
package versions, lock and payload hashes, actual OS/architecture/ABI wheel tags,
transitive wheel-only closure, retained acquisition receipts and admitted tool/
executor/resource scope. Refuse missing wheels and unapproved sdist/dependency
backend builds. Building our plugin necessarily uses the accepted backend, so
that execution is separately reviewed, not mislabeled impossible no-backend build.
Proposed first target is accepted hosted Linux x86_64 CPython3.14 container;
Darwin/native media qualification remains separate. No dependency approval or
qualification asserted. File ask to Architect after this record is pushed.

## Read-only facts returned to other owners

Supported current newsletter artifact is zeocore[pandoc]==0.24.0 from immutable
core 3682eb120c6b02b3927c97e6530c9cd1d976be3a, not a guessed future Pandoc
package. Extra declares pypandoc and beautifulsoup4; whole-RFC822 path uses
newsletter.decode_raw_message then convert_decoded_message with source metadata.
Read newsletter, runner, MIME/cleaning, package init and conversion imports without
execution. Default conversion invokes existing PATH Pandoc, no requested download;
source floor 2.15 is not artifact/trust approval. Published wheel metadata/hash
and exact function path sent to dt-library; its own dependency/native checkpoint
still required. Retained facts under evidence/.../recovery-facts-20261018/.

Runtime Darwin arm64 Pandoc3.1.3: no approved retained archive/binary/native-custody
receipt found in this seat's SOW01 inventory or named shared evidence listing.
This is not fleet-wide absence. Our package/provenance seat does not own native
trust/admission. Architect/operator decision through governed Runtime lane must
name trusted immutable payload/digest or signature source and custody/venue;
zeocore owns current wrapper. DigestNULL and metadata size cannot qualify a
binary. No hash invented, payload fetched, tool run or new venue created.

## Next milestone

Send council current ready PR2 scope and exact validation/unresolved Actions state;
request final lane review only after actual CI. Send Architect the concrete
operator dependency decision packet as a material new decision, using structured
status, and Runtime/maintainer the corrected packet/head. Stay available for actual
Actions diagnosis; do not repeat unchanged reports. All decisions/ruling-requests
this session are filed in the SOW chain: yes.
