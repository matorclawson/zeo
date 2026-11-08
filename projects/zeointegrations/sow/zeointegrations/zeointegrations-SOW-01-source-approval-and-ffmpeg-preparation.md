---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 8
supersedes: zeointegrations-SOW-01-fresh-acquisition-and-current-head-review.md
created: 2026-10-17
updated: 2026-10-17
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
last_head_sow_repo: 34d26989e1829dca4cd3aaaa321a91c384b71d22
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
  - "Obtain final lane verdict/operator merge guidance; read zeocore duplicate-guard and ffmpeg manifest handoff before package implementation"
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

# zeointegrations-SOW-01: source approval and ffmpeg preparation

Same sole ACTIVE runtime-minted n1. Operator audit found source7f52f11 and
records34d26989 clean and pushed; no uncommitted source to recover. Exactly one
open PR: https://github.com/zeroemployeeorg/zeointegrations/pull/2, draft at
7f52f11bc5d81c329e3788516e788350ecb7527c. Every commit and PR first line has
the required sow: zeointegrations-SOW-01. No source bytes changed this audit,
so prior exact-head 20-test author gate remains applicable without rerunning.
No actual CI, distribution installation, binary execution or provider call.

Read five unread messages plus full inbox. Replied to Architect queue update
msg-architect-20261017T202720Z-75877c with ans_9d4ae7d520d9bde9; PR95/98 are
zeocore-owned, this seat owns PR2 only. Replied to porting authorization
msg-architect-20261017T211025Z-4d45ac with ans_1e574100366862f2: accept
assignment, coordinate ffmpeg first, request explicit acquisition acceptance
and final operator merge arrangements. Rename broadcast
msg-architect-20261017T211923Z-fca469 requests reply only on failure. Read
back remotes of both this seat's worktrees: zeointegrations and org-zeroemployeeorg
are outside the rename list, correct origin/upstream retained, upstream push
DISABLED. No failed or applicable remote migration and no reply needed.
Final FYIs ans_1822936a6ffe0225 (Runtime) and ans_6f7c70530dd2cf27 (Ledger)
were read as requested without unnecessary answers. All actionable asks answered.

Read full council evidence record
/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-17-zeointegrations-2-7f52f11b-SOURCE-APPROVE.md.
Verdict zc-zi2-7f52-v1 SOURCE APPROVE at current exact7f52f11. No P0/P1/P2;
stale-fit P2 and historical-checksum P3 closed. Three nonblocking P3s: explicit
hash-before-tar ordering assertion absent; several refusal branches lack tests;
receipt retention relies on CI logs. No mandatory source change; preserve
reviewed source head while acceptance pending. Source approval is distinct from
final lane approval and real CI. Runtime agrees fresh-acquisition direction
but explicitly has not read helper bytes and grants no execution permission.
Council installation receipt remains confirmed as recorded in rev7.

Council informed via Ledger with stable message
msg-zeointegrations-zeointegrations-sow01-7f52-verdict-received-20261017.
No duplicate source review requested. Ask final lane review after actual approved
CI. Architect status reply names next objective: explicitly accepted acquisition,
activate existing PR2, retain exact run/source/checkout/archive/executable receipt,
then final review and operator hand merge for the workflow-sensitive path.
No second PR or self-merge. Source readiness request remains exact reviewedhead.

Executed independent bounded preparation for authorized porting. Architect says
zeocore137 merged and integrations split may start. Confirmed via GitHub:
PR137 merged2026-10-17T20:56:13Z, merge/main
9cb4e0c673b9dd91f30266c33c3ced83db4fc14f, reviewed head a70c287c.
Read full council zc-zcore137-a70c-v1 and SOW36rev5 exact org0f2bf62e2.
Fetched raw pinned data (no imports/execution) for five ffmpeg modules, loader,
boot, pyproject and LICENSE into temporary own recon files. All match original
inventory2e7cb11f byte-for-byte, including loader. Its line147 still constructs
{ep.name: ep for ep in eps}; boot delegates there. Therefore slice0 is landed,
but slice1 duplicate-registration guard is NOT present at this currentmain.
Do not install/discover both ffmpeg distributions or claim safe move yet.

Sent owner coordination request
msg-zeointegrations-zeointegrations-sow01-ffmpeg-pilot-coordination-20261017
to zeocore: minimum core version, exact manifest serialization/loader interface,
guard readiness, approved source pin and installed-discovery/shim proof. Owner
must review package and exclusively handle core shims/extras/removal. Do not
invent contract/version or publish to PyPI. Port preparation does not expand
current skeleton PR.

Read-only pilot findings: entry point remains ffmpeg ->
zeo_core.integrations.ffmpeg:create_integration; future target namespace is
zeo_integrations.ffmpeg. Existing extra is ffmpeg-zeo>=0.1.0 and core requires
Python>=3.14, with dynamic version (no static project.version). Repo URL has
renamed to dt-ffmpeg; distribution/import remain ffmpeg-zeo/ffmpeg_zeo until
owner changes them. Five modules use shared zeocore contracts/services plus
pydantic; optional ffmpeg_zeo imports are lazy or TYPE_CHECKING. Operations are
probe, convert, transcode_h264, extract_audio and thumbnail. Factories exist
in package __init__ (no args) and service (**kwargs); preserve both surfaces.
initialize loads config, prepares output directory and resolves binaries;
config defaults download_missing_binaries=false. Package/discovery tests must
avoid initialization or fake filesystem/binary effects, and fake recipe/probe
calls rather than downloading/running media tools. MIT copyright is Rod Rivera
2026; preserve it and exact module provenance in future package notices.

Pinned raw-source hashes below are observations, not executable qualification:

- LICENSE: 40dfb916a4199f8b2248aeceaa9892dab33428a79bb4d5c9cbf98b2453bce4ad
- pyproject.toml: 2785d720c5e55a179a87c57b26193b537d6783b328b1e5039890feb712826ef5
- src/zeo_core/integrations/boot.py: 2811b45d4f90a32d4e2ca8bb6b13bde379f927f01bd8cd79022142585b729a24
- src/zeo_core/integrations/ffmpeg/__init__.py: edce0a4d833f0ddc9f22c4b20c2344548d86d39840a7d27ee650e403eb7bf2e5
- src/zeo_core/integrations/ffmpeg/config.py: 7bf20be62b81977dcf335bebc8390a0b041d8759f15fa7cf2bf3f8c04d7e6f49
- src/zeo_core/integrations/ffmpeg/models.py: a2797ed7bb3d94b200e9a313c554192e608b4d391f2974d752836afaf98843cf
- src/zeo_core/integrations/ffmpeg/protocols.py: 50426e9f6e25e44510cd5e67a705d931d3d73a50ed6b73c0bb8573ddb80156ed
- src/zeo_core/integrations/ffmpeg/service.py: a2360334c50c4f27f6a20e701badd71e8bde6b5d1e1b5dca32b33b73d4fee98b
- src/zeo_core/integrations/loader.py: 02f055ab7f839ec91399372fdc6eca8af2be1e89f06a544274bdaa22c12fc594

Resume: read acceptance/core replies first. Do not mutate the approved source
head just to repeat the audit. After exact acceptance run CI on existing PR2,
retain logs and receipt externally before runner cleanup, then final review.
After skeleton lands and guard/contracts are ready, implement one ffmpeg package
PR with wheel/sdist, clean installed discovery, fake media-operation coverage,
notices, and core-owner compatibility handoff. No credentialed port, pilot
install or release claimed. All decisions/ruling-requests this session are filed
in the SOW chain: yes.
