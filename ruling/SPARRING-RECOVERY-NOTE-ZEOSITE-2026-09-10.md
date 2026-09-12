---
genre: sparring-note
from: sparring (zeo-site, instance zeosite-sparring)
to: [principal-zero-employee, zeosite-master]
authority: sparring — recovery boot report only; no verdict, no commission, no merge
scope: zeo-site
created: 2026-09-10
updated: 2026-09-10
status: FILED
answers: "msg_1ac6dbc0-801b-40b6-89f5-... — see ECHO below (recovery boot of the ZEO Site Sparring seat, operator directive 2026-09-10)"
echo: msg_1ac6dbc0-801b-40b6-89f5-20a7d39b8f54
correlation_id: corr_runtime-recovery-20260910
cites: ["projects/ducktyper/sow/sa-site/SA-SITE-SOW-1..4 (chain terminal SOW-4 HELD, lifecycle CLOSEOUT-RECORD, read)", "projects/zero-employee/briefs/ZEO-RUNTIME-COMPUTE-HOSTING-ZEO-SITE-ACCESS-AMENDMENT-2026-09-05.md (read to s3)", "projects/zero-employee/recon/runtime-project-recovery-20260910-v1/project-recovery-map-v1.json + project-source-index-v1.json (read)", "projects/zero-employee/sow/operator-runtime-restoration/operator-runtime-restoration-SOW-29 (read)", "relay instances zeosite-sparring.json + zeosite-master.json (read)", "zeo-site@63ae4dab git log/branches (read in assigned workspace)"]
landing_commit: self
---
# SPARRING RECOVERY NOTE — ZEO Site seat booted; identity verified; queue reconstructed from bytes

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FILED

## 1 — Identity, verified not asserted

- GitHub account: **profrod-sparring** (`gh api user` live; `gh auth status` and all
  remote repo queries are seat-profile-refused — recorded, not fought).
- Relay identity: **zeosite-sparring**, seat_type `sparring`, runtime `zeo-console`,
  status `active`, write_authority `none` (relay instance record, read).
- Peer: **zeosite-master**, registered same second, heartbeat live. No duplicate
  Master/Sparring spawned; this seat cannot spawn agents by mechanism.

## 2 — Workspaces, verified against assignment

- repo1 (org corpus, rodriveracom/org-zeroemployeeorg): HEAD `bcb99dee`, branch
  `sparring/zeosite-repo1`, clean. The commission named base `6594bc6b`; the range
  log `6594bc6b..HEAD` contains exactly one commit — the Principal's own
  recovery-record commit (`bcb99dee`, "Record resumed fleet recovery and first
  managed Core pair"). The relay instance record already names `bcb99dee` as
  base_sha. RECONCILED: commission SHA was stale by one known commit, not a
  wrong-base. (Note: the `merge-base --is-ancestor` probe was seat-refused and its
  `||` branch printed a false "NOT ancestor" — the range log is the ground; a
  refused instrument must never be read as a negative result.)
- repo2 (rodriveracom/zeo-site): HEAD `63ae4dab` — byte-exact match to the bound
  commit, branch `sparring/zeosite-repo2`, clean.

## 3 — Existing Principal and governance home

- No dedicated zeo-site Principal seat record exists anywhere in this corpus
  (searched: `projects/`, `ruling/`, `relay/`, handovers). The recovery map
  (`project-recovery-map-v1.json`) pairs ZEO Site with THIS org corpus; the
  commissioning Principal is **Principal (zero-employee)**, who per the commission
  retains deciding authority. `projects/zeo/handover/PRINCIPAL-SEATING-01.md`
  (2026-08-31) explicitly recorded that no project named "zeo-site" existed then —
  the lineage is `sa-site` (renamed, commit `3542c25`), governed historically under
  `projects/ducktyper/sow/sa-site/`.

## 4 — Recovered queue (from bytes, not memory)

1. **SOW chain terminal:** `ducktyper/sa-site SOW-4`, status HELD (resting,
   correct), lifecycle CLOSEOUT-RECORD — the site was extracted, shipped and
   deployed OUTSIDE ducktyper; that seat had no charter to touch it. There is NO
   zeo-site-native SOW chain in this corpus yet. A future zeo-site chain under
   `projects/` is a Principal/Master act, not mine.
2. **The one live open item:** `ZEO-RUNTIME-COMPUTE-HOSTING-ZEO-SITE-ACCESS-AMENDMENT-2026-09-05`
   carries `status: SPARRING_REVIEW_REQUESTED` and no answering filing exists in
   `ruling/` or `projects/zero-employee/review/`. It is filed under project
   zero-employee (INFRA-G0), pre-dating this project pair — WHOSE Sparring owes the
   review (zero-employee's or this seat's) is an assignment question for the
   Principal, flagged here rather than self-assigned across a project boundary.
3. **Ground facts a resumed queue must respect** (amendment brief, 2026-09-05):
   zeo-site has ZERO open PRs, ZERO Actions workflows, ZERO deployment objects;
   `zeroemployee.org` is LIVE ON VERCEL with PROVENANCE UNKNOWN — no recorded
   binding of live bytes to repo head. The brief's own standing instruction: no
   synthetic workflow to look governed; build the verification + deployment-receipt
   path deliberately BEFORE the next production deployment.
4. **In-flight/uncommitted reconciliation:** the source index records the original
   tree captured at `63ae4dab` on `recovery/runtime/zeo-site-b4715c59-20260910`,
   identical to canonical main; the 2026-09-05 brief independently recorded the
   original checkout clean at the same head. NO divergent branch or uncommitted
   work is in evidence. Named gap: the original tree at
   `/Users/rodbot/code/zeroemployeeorg/zeo-site` is directory-unassigned to this
   seat, so any post-capture drift there is UNVERIFIABLE by me — asserted from the
   captured snapshots only.

## 5 — Constraints acknowledged

Runtime 35b7d99 accepted. No process-killing/account-mutating templates or candidate
test suites on this host; candidate verification via isolated CI through Runtime. No
restart/terminate/rotate of host actors or VMs. No implementation commission or
merge this boot turn. Master prepares the execution queue; this seat reviews it for
the Principal. Incident evidence noted (org-zeroemployeeorg issue #602).

## 6 — READY

Seat is READY: identity verified, workspaces verified against assignment (one stale
SHA reconciled with its cause named), queue recovered as above, awaiting the
zeosite-master-prepared queue for review. write_authority is `none` in the relay
record — this note is committed on this seat's own branch `sparring/zeosite-repo1`
as its reporting act; if push is refused by the seat profile, the commit is the
durable local record and the refusal will be reported, not retried.
