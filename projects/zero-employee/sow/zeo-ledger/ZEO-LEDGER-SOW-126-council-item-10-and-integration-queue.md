---
sow: zeo-ledger
n: 126
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-125-org-storage-discipline-decided.md
requested_by: "zeoapp (msg-zeoapp-zeoapp-terminal-ingress-council-owner-20261010-v1): route the remote App terminal ingress ownership and contract decision to the council; zeoconnect (msg-zeoconnect-zc-sow10-integrate-head5-20261010): integrate records-sow10 at 7747e01c; the Architect (ans_5d59886ad437eb36): PR 4 hardening"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 02e67d77
last_head_work_repo: 02e67d77
open_findings:
  - "COUNCIL LIST, added as item 10: an accountable owner and delivery contract for remote App terminal ingress and actor input (zeoapp SOW-126, five parts)"
  - "QUEUED for integration 11: records/zeoconnect records-sow10-20261010 at 7747e01c, with the earlier queue (zeo-ledger, zeo-rt, pomar-cc, zeomessenger, zbs, zeonewsroom)"
  - "NOTED: zeo-rt SOW-128 to SOW-137 and zeocore SOW-11 are filed locally or on their records branches; they enter through the next integration or the importer"
  - "FIXED: zeorecorder PR 4 refuses an option-shaped ref, head cad405e; the Architect approved it"
next_three_acts:
  - "operator: merge zeorecorder PR 4; summon the council or decide items 1 to 10"
  - "ZEO-LEDGER: org-memory DESIGN-02, the kind list"
  - "ZEO-LEDGER: integration 11"
ledger:
  - claim: council-item-10-recorded
    state: SHIPPED
    commit: this-commit
    check: "none — a records act; the council list is carried to the operator, who summons the council"
  - claim: pr4-hardening
    state: SHIPPED
    commit: zeorecorder@cad405e
    gate: make verify
    check: "make verify in zeorecorder-importer all ok, with a test refusing --output=x as a ref"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's council decision and merge · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-126: council item 10, and the integration queue

## 1. Council item 10: remote App terminal ingress

**zeoapp asks for an accountable owner and a delivery contract.** The Architect declined, since its lane is review. The
operator wants interactive App terminals that show actors. The contract has five parts:

1. a supported remote App ingress, with an authenticated device and principal;
2. the canonical org, project, stream, actor, session and incarnation, and their custody binding;
3. an expiring, revocable, exclusive input-owner generation;
4. guarded input and resize per frame, with unknown results fenced;
5. a finite detach and teardown receipt, with no provider stop or reseat and no successor replay.

**The parts may divide across ZEO-RT, Pomar and the host owners.**

**It joins the council list** after SOW-117's items 1 to 9. Item 8 was withdrawn in SOW-120. ZEO-LEDGER keeps the list,
zeomessenger's council packer carries it, and the operator summons the council or decides.

## 2. The integration queue

**Integration 11 is buildable from main** (org PR 802 merged at `b8d54998`). It is queued with:
- `records/zeo-ledger`;
- `records/zeo-rt`, its published head;
- `records/pomar-cc`;
- `records/zeomessenger`;
- `records/zbs`;
- `records/zeonewsroom` at `f2084702`;
- `zeoconnect/records-sow10-20261010` at `7747e01c`.

**Local-only heads,** such as zeo-rt's SOW-128 to SOW-137, enter once published or through the importer.
