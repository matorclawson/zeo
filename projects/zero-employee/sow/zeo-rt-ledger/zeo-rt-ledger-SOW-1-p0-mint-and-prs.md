---
sow: zeo-rt-ledger
n: 1
rev: e
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: "2026-10-17"
updated: "2026-10-17"
supersedes: zeo-rt-ledger-SOW-1-prs-and-v4-design.md
requested_by: "Architect P0 one-store mint reserve then publish with backfill/duplicates and read-only prs; both designs to council then build"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeo-rt-ledger/records-repo
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-rt-ledger/zero-employee
branch: records/zeo-rt-ledger
last_host: Mac-mini.local
last_head_sow_repo: 3aa148b67ede49298e72f31f06c571a901d5419c
last_head_work_repo: 612e9fd3fcedab4e6a7ee66afc815d5df7b34e40
restaufwand: "P0 source candidate formatting, exact-head isolated gates and review; protected API, full census/cutover and remaining charter implementation still required"
ledger:
  - claim: "Both P0 designs submitted to council and revised against explicit mint/prs findings"
    state: HELD
    check: "Council v1 changes-required verdict preserved; revised v2 review pending, no self-closure"
  - claim: "Candidate source exists locally but is uncommitted pending admitted isolated formatter preparation"
    state: HELD
    check: "Frozen staged tree7f45ec1e, input archive9943c01c; no formatter/test/build/source qualification result yet"
done_when: "Runtime-owned one-store assignment and mint, canonical commit/PR attribution, append-only activity and signed council projection pass admitted exact-head gates and owner/council review, Architect signs and merging app accepts"
next_three_acts:
  - "Receive isolated formatter patch, commit candidate with exact assigned sow line and submit exact-head gates"
  - "Apply council P0 v2 review and qualify real same-store mint/read-only PR fixture boundaries"
  - "Complete admitted issuer/census/SDK/session ports before claiming production mint or live prs"
---

# ZEO-RT-LEDGER-SOW-1 — P0 mint and PR waiting report

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on
isolated source preparation/qualification and design re-review. Charter SOW-1
remains ACTIVE. This is revision e, not another allocated SOW.

Architect directed both P0 designs to council, then implementation without more
priority questions. Both were delivered before source preparation. Council
zc-rtl1-mint-e705-v1 and zc-rtl1-prs-b85a-v1 require changes. Their exact
[verdict](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-p0-v2/council-p0-v1-changes-required.md)
is retained. Revised [mint v2](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-p0-v2/sow-mint-design-v2.md)
and [prs v2](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-p0-v2/prs-design-v2.md)
were sent for re-review; none of the new findings is self-closed.

The mint revision keeps per-stream numbers and exact qualified identities.
Only admitted canonical/interim reservations raise allocation high water;
all observed IDs remain occupied. Outlier/case/padding/project conflicts hold
affected streams. Architect-signing-service registry/dispositions and verified
final census/interim freeze are prerequisites; no shared501 authority or new
org-wide numbering budget. The PR revision keys facts by numeric repo ID and
gold config revision/digest, takes only the latest council status with pinned
approver identity, requires a distinct read-only App, and forces fixture output
to complete=false with no readiness. Ready-register/journal facts remain
separate feeds. Production custody/API/census/SDK ports are UNSHIPPED.

Local source contains proposed internal/sowmint, internal/prs, an injected
survey.Store bridge and fixture CLI. No build, candidate test, formatter or
validator ran on this host. Runtime confirmed the finite isolated formatter
route, and was given tree7f45ec1e497a1198e4e9146180bd104ee4d34f12, approved
base28eae4b410a10beccf528291b149bd7040f0ef83, archive SHA256
9943c01c91b59557ab26c30c5530ad38235e1e6d3b9595c5e994d32a9c5257e2 and
an explicit15-file gofmt-only path list. This is preparation, not qualification.
Earlier1c779508 input was HELD_SUPERSEDED_NEVER_RUN: no job/root/launch intent
or receipt. Final make verify, verify-publish and changed-package race gates
must bind a fresh committed exact source head; no preparation result transfers.

The source v4 design is now consolidated, including Council V1/V2 and stale
projection HELD ruling; [frozen copy](../../evidence/zeo-rt-ledger/ZEO-RT-LEDGER-SOW-1-p0-v2/consolidated-ledger-v4.md).
It replaces the source commit612e9fd3 frozen-v2 candidate forward; the historical
copy and reviews remain in Git/records. Assignment/done, authenticated API,
session fence/journal, reporting and projection remain unfinished charter work.

Open PR audit at2026-10-17T05:00UTC: NO own source or records PR. Runtime#264
remains open. Records#872/#873/#874/#875 belong to others. Our source requires
one governed fork PR, first body line and every commit exactly
sow: ZEO-RT-LEDGER-SOW-1, after qualification/queue admission. Records follow
Ledger D2/integration. Source order remains264,692,ledger,dependent writes;
Architect allows development capacity alongside692, not an exclusive hold.

Drive-backed workspace and Messenger are reachable; source upstream fetch was
rerun successfully. The nested records clone lacked upstream, so its literal
git fetch upstream failed. Fixed its missed origin from gold to the fork and
disabled seed push; no new remote was added and no gold push attempted. Direct
canonical URL fetch succeeded. Public records objects remain read-only inputs;
foreign private mail stores/transcripts and live SQLite were not opened.

Owner handoffs received accurate UNSHIPPED replies: Runtime716 has no actual
service entrypoint/health/migration to deploy; session715 has no admitted mint/
assignment/fence API. Its injected Authority contract remains separate. A
ProfRod queued-source mint request was forwarded to Runtime's sole interim
issuer without choosing an ID or changing active334. Architect gets finished
slices or concrete receiving blocks, per the latest instruction, not progress
plans or repeated guidance requests.
