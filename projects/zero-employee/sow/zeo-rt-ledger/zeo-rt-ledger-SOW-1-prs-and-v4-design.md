---
sow: zeo-rt-ledger
n: 1
rev: d
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: "2026-10-17"
updated: "2026-10-17"
supersedes: zeo-rt-ledger-SOW-1-council-design.md
requested_by: "operator directive 2026-10-17 commit outstanding work and report PRs; Architect msg-architect-20261017T021455Z-34f6bc under ACTIVE SOW-1"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeo-rt-ledger/records-repo
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-rt-ledger/zero-employee
branch: records/zeo-rt-ledger
last_host: Mac-mini.local
last_head_sow_repo: 443990d532f16a748b176897b01d4dc11c419f24
last_head_work_repo: 612e9fd3fcedab4e6a7ee66afc815d5df7b34e40
restaufwand: "First read-only PR status slice prioritized; full ledger foundation and admitted reports/projection remain"
ledger:
  - claim: "V4 council fixes, VPS authority boundary and read-only zeo prs slice proposed under assigned SOW-1"
    state: HELD
    check: "Design re-review and producer/read-port decisions pending; no implementation qualification claimed"
done_when: "Owner/council-approved source; exact-head isolated verify/verify-publish receipts; Architect signature and merging-app acceptance"
next_three_acts:
  - "Read inbox and apply council v4 or owner slice-plan amendments as new records"
  - "Obtain explicit producer/read-port and priority agreement for zeo prs with Runtime, council and Architect"
  - "Implement the read-only slice only after agreed shape using the admitted worker/publisher receiving route"
---

# ZEO-RT-LEDGER-SOW-1 — v4 and read-only PR status priority

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on
design/producer/read-port and sequencing decisions. The charter SOW remains
ACTIVE. This is rev d of assigned SOW-1, not a self-allocated next SOW.

## Operator request and commits

Operator requested an uncommitted-work check, commit under a matching sow:
line, open-PR audit, Architect status/next-objective/guidance update and
continuation of the current SOW. Runtime checkout had exactly two untracked
docs-only review files. They are now committed as
`rodriveracom/zero-employee@612e9fd3fcedab4e6a7ee66afc815d5df7b34e40`,
message first line `sow: ZEO-RT-LEDGER-SOW-1`. These frozen-v2 historical design
candidates are not represented as consolidated v4 implementation or approval.
Source checkout is clean; source commit is local/unpushed pending the admitted
worker/publisher and Runtime source queue. No executable source was changed.

Prior records head443990d5 was D2-REFUSED because SHA256SUMS entries used full
repo paths while D2 resolves relative to the manifest folder. Correct that
manifest forward in this commit, keeping old bytes in Git history and every
design/verdict/charter byte unchanged. `shasum -a 256 -c SHA256SUMS` from its
folder passes all four entries. Fresh D2 is required at the new head.
This is a fixed-name checksum index correction, not a rewritten SOW history.

## Continued assigned work

Council v3 verdict `zc-rtledger-sow1-v3-design-v1` closed13 findings and requested
a small v4 delta on three partial P1s plus N1/N3-N6. The exact new proposed
[v4 delta](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-v4/design-v4-amendments.md)
addresses signing-key/trust-root custody, objective dispatcher evidence,
custody config and store/WAL/SHM/ancestor checks, authoritative main-ref status
and sticky terminals, the full known working-status contract, reciprocal journal
peer checks, ledger-only extension refusal, explicit PR-binding conflict/merger
gate, and15min records-status freshness separate from60s projection heartbeat.
No finding is self-closed; the frozen v2/v3 composition remains unchanged.

The binding VPS decision v2 hash79382d90 and council early E1-E10 are reflected
in the [VPS authority addendum](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-v4/vps-authority-addendum-v1.md).
One runtime store on runtime.zeo.ac, separate service custody from Messenger,
shared709 client, finite host-local verbs, signed local council projection,
local journal forwarder and exact authority gates replace matormini-only or
resident-agent assumptions. Council lane and App key stay on internal disk.
Joint708 coordination is queued; this seat's active SOW remains SOW-1.

Architect explicitly prioritized `zeo prs --waiting/--json` under this SOW.
The [slice plan](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-v4/prs-slice-plan-v1.md)
was sent to Architect and Runtime before03:15UTC. Actual baseline ports are
survey.Source/GHSource, StatusRegister, LoadServed, OpenReadStore and stored
LastRead/LastRepoRead; the present schema lacks persisted body/diff-stat
summary evidence, full exact-head verdict/signature and dependency graph.
Therefore the plan requires an owner-admitted extension to the SINGLE finite
collector and versioned snapshot port, not a new writer/shadow DB or an alias
that falsely claims the complete requested table. The report itself never
collects, writes or migrates. Source candidate estimate is one working day
after shape/gate availability; first4h targets pure renderer/read wiring.
Deployment remains dependent on review, receipts and queue clearance.

## Open PR audit and Architect guidance

At2026-10-17T02:25UTC, GitHub reads of both repositories show NO own open PR.
Runtime has rodriveracom/zero-employee#264 (zeoarchitect grammar/hook work).
Records repo open PRs are#872 consolidated records, #873 Pomar remote guard,
#874 zeocore shared-client design. They are others' PRs; no body was altered.
Our source change and future read-only slice need one governed fork PR with
line1 exactly `sow: ZEO-RT-LEDGER-SOW-1`; none is opened before the agreed
source queue and qualification. Records go through zeo-ledger D2/integration,
not a competing own super PR.

Ask Architect to confirm the read-only slice's priority relative to
264 ->692 ->ledger source order, identify the admitted worker/publisher route,
and guide missing producer/read-feed ownership. Also request his recorded
acceptance of credential-free report pull versus the FILED API-report wording.
No implementation/source PR/deploy permission is inferred from this request.

## Verification and resume

Static whitespace/checksum/schema checks only; no source build/candidate
behavior tests or live store/service/root-file/SSH/credential/session operation.
Local historical notes/packets/handoffs are archived under this own evidence
revision, explicitly historical snapshots, not current installed authority.
Read inbox first, process new review/owner guidance, then carry the authorized
read-only slice toward implementation under the same assigned SOW.
All decisions/ruling requests this revision are filed in this SOW chain: yes,
through this record and its exact evidence files. SOW-1 is not complete.
