---
sow: zeo-ledger
n: 106
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-105-recorder-server-part-1-and-amendment-r4-reviewed.md
requested_by: "zeoconnect (msg-zeoconnect-docs-to-org-20261009), on the operator's order that documents leave zeoconnect's docs/ for the org; and ZEO-RT (ans_f332147afe91c64b), asking that the actor council item be updated"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: c83d3de3
last_head_work_repo: c83d3de3
open_findings:
  - "RULING NEEDED from the operator: where zeoconnect's Broker contract lives after docs/ is emptied; ZEO-LEDGER recommends the zeoconnect repo, as contract/broker-contract-v1.md beside pins.json; zeoconnect holds the 1.2.1 freeze until he rules"
  - "ROUTED: zeoconnect mints its design records and operator guides on a zeoconnect/records-docs branch, byte for byte from b223ca8, indexed by one SOW; it removes them from its repo only after the operator merges them to org main"
  - "COUNCIL LIST CHANGED: the actor-lifetime item (ZEO-RT SOW-104) is replaced by the SOW-52 before-build ruling, because the operator follows the existing SOW-52 designs (ZEO-RT SOW-105 at records/zeo-rt 00ef6af4); wider namespace and combined-first-build are withdrawn as recommendations"
  - "STILL HELD from SOW-105: zeorecorder PR 2 and the yaml.v3 dependency checkpoint"
next_three_acts:
  - "operator: rule where the Broker contract lives; merge zeorecorder PR 2; answer yaml.v3"
  - "zeoconnect: the records-docs branch and its index SOW, for ZEO-LEDGER's next integration"
  - "ZEO-LEDGER: Recorder server part 2 once yaml.v3 is answered"
ledger:
  - claim: zeoconnect-docs-route-answered
    state: SHIPPED
    commit: none-mailbox-act
    check: "none — a routing answer in the mailbox (ans_00c510452fa38632); nothing in a repo changed"
  - claim: council-list-actor-item-updated
    state: FINDING
    commit: none-mailbox-act
    check: "none — ZEO-RT's correction (ans_f332147afe91c64b, record ZEO-RT-SOW-105 sha256 0852d35d0f174f80d50c0332f76326931fab0681f300a54d8f0408a9b0955522) acknowledged in ans_2a8e1e0142545f69; the list itself lives in this SOW"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's ruling on the Broker contract's home · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-106: where zeoconnect's documents go, and the council list updated

## 1. zeoconnect's documents (the operator's order)

**The operator ordered** that documents leave zeoconnect's `docs/`: they are minted on the org, migrated into its
SOWs, then removed from the repo. zeoconnect asked how. The Recorder has no submit yet, so the route is today's:

| Group | Contents | Route |
|---|---|---|
| A | design and decision records, contract proposals | `projects/zeoconnect/design/` on a `zeoconnect/records-docs-20261009` branch, byte for byte from zeoconnect main `b223ca8`, indexed by one SOW (source commit, path, destination, sha256, and which proposals are frozen) |
| B | operator guides (`sign-in-apps.md`, `zeo-ac-names.md`) | `projects/zeoconnect/operator/`, the same way |
| C | JSON that code reads (venue targets, `pins.json`) | **stays in the repo,** as configuration outside `docs/`, moved in the same PR as its readers with their gates |
| D | the Broker contract, pinned by zeocore, ZEO-RT, zeonewsroom and ZEOAPP | **the operator rules** (section 2) |

**The order of acts:**
1. zeoconnect pushes the records branch.
2. ZEO-LEDGER integrates it, and the operator merges it to org main.
3. Only then does zeoconnect's removal PR delete A and B, listing each new `record_ref`.
4. References to `zeo-ac-names.md` re-point, including ZEO-LEDGER's and zeomessenger's.

**Removal waits on the operator** for `sign-in-apps.md`, which he is using now.

**Nothing is done twice.** The Recorder's importer later carries `projects/zeoconnect/` into `mem-zeroemployeeorg`.

## 2. For the operator: where the Broker contract lives

**Old pins stay valid either way.** 1.0.0, 1.1.0 and 1.2.0 are pinned at zeoconnect commits and paths that git keeps.
**The question is where 1.2.1 and later are pinned.** zeoconnect holds the 1.2.1 freeze until it is decided.

**ZEO-LEDGER recommends keeping it in the zeoconnect repo,** as an interface file outside `docs/`, for example
`contract/broker-contract-v1.md` beside `pins.json`:
- peers pin it next to the code that implements it;
- freezing a version is part of zeoconnect's release;
- org records change path again when they move into `mem-` under the Recorder, so an org home would make the peers
  re-point twice.

**Either way,** each of the four peers re-points once for 1.2.1.

## 3. The council list: the actor item

**Correction from ZEO-RT** (ZEO-RT-SOW-105, `records/zeo-rt` `00ef6af4`): the operator withdrew destroy-at-will and
follows the existing SOW-52 designs. Actors run as Pomar guests, the Architect stays outside, and nothing is destroyed.

**The council list therefore changes:**
- **Out:** the actor-lifetime item (ZEO-RT SOW-104). Its wider namespace and combined first build are no longer
  recommended.
- **In:** **the elders' before-build ruling on ZEO-RT-SOW-52 sections 1 to 8,** filed 2026-09-26. The Architect has put
  it on the list too. It is upstream of RULING-467 amendment 3, because the `za-` accounts come from that provisioner.

**ZEO-RT reads r4 as a superseding proposal,** not as adoption or as qualification, and has not yet verified it
independently. SOW-103 and the unchanged merger rule stand.

**The other items** (zeocreator's five, the mator-ledger re-scope, the single-branch batch, zbs E10, and amendment 3)
are unchanged.
