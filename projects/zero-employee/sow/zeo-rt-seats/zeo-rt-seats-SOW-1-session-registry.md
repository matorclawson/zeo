---
sow: zeo-rt-seats
n: 1
rev: c
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-16
updated: 2026-10-17
requested_by: operator directive 2026-10-16
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeo-rt-seats/records
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-rt-seats/zero-employee
branch: records/zeo-rt-seats
work_branch: zero-employee/zeo-rt-seats-inventory-20261017
last_host: matormini
last_head_sow_repo: e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
last_head_work_repo: 28eae4b410a10beccf528291b149bd7040f0ef83
issue_first: true
restaufwand: 4
ledger: []
next_three_acts:
  - Submit the exact pushed v3 records head to zeo-ledger for D2 and council re-review.
  - Resolve A/B review and ask Runtime to schedule the local read-only list source slot after 692.
  - Implement only the admitted read-only list stage with isolated-worker behavioral qualification.
---

# Session registry design after council review and drive recovery

**Created:** 2026-10-16 · **Last-updated:** 2026-10-17 · **Status:** HELD on re-review and source sequencing. Assigned `ZEO-RT-SEATS-SOW-1` remains ACTIVE. Execution model: AGENT.

sow: ZEO-RT-SEATS-SOW-1

This is the first filed SOW record for this assigned identity, carrying design revision 3. It does not assign a new SOW or supersede a different filed chain. Original local drafts remain evidence. Runtime implementation has not started.

## Result and exact review bytes

Read the full seat charter and inventory on both hosts. Initial inventory: 32 sessions, including 22 resolved local conversations and three dead remote panes. The later three-seat delta is separate. No session was altered. Original inventory was sent to Architect; council route for v2 is `msg-zeo-ledger-20261016T231913Z-2be917`.

The reviewed v2 hash is `61a4dcbce9820005073fac65533a33a64e28a560391bc407f40de4598b359be2`; council verdict `zc-rtseats-sow1-v2-design-v1` is CHANGES REQUIRED. All fourteen findings are addressed as proposed corrections in [design v3](../../evidence/zeo-rt-seats/ZEO-RT-SEATS-SOW-1/design-v3.md). V3 hash: `3a603a7d561bf1507607d2f9bb77bdecdd3a851066a19935f3163639eb96d736`. The source document `docs/session-registry-v1.md` in the isolated runtime branch is byte-identical. No council closure or implementation qualification is claimed.

The council's P1 findings exposed overclaims in v2: shared UID501 did not authenticate an authorized seat, and inspection of lifecycle launch paths did not serialize those paths. V3 names one protected cross-launch arbiter and blocks mutations until all launch dispatch integrations and protected custody are admitted. Started_by records kernel peer evidence. It also defines global seat coverage, revocation/release, host IP/key admission and tmux attach's actual shell privilege, verified launcher composition, transaction-coupled event history, display-only assignment joins, no-side-effect read paths, parser routing, token-free mailbox receipt/generation, existing view keys and local-only Stage A. Section 13 maps every finding to the correction.

## Store, ledger and mailbox boundaries

The current canonical UID501 store path/config are agreed with Runtime and ledger, but not trusted protected custody. Runtime amendment `ans_a1bdad22cd6c1f1a` applies: no live store migration, shadow authority, source-P0 edits or root export laundering. One catalogue, preserved core1/2 and whole-store backup/restore/old-reader qualification precede any protected cutover after692.

Ledger v3 delta `1c96c19c64aedd98b526e843e3b9d534774d2b836980841e986bc72e9d69c0df` makes UID501 done request-only. Authenticated completion without a successor closes work admission and requests OFFLINE_PENDING; it cannot claim process exit. Section 11 requires separate exact-incarnation confirmation and native owned-idle exit; otherwise CLOSED and HELD with claims retained. Peer response `ans_1691ca70d2b9023b` records that bounded agreement, not permission for automatic exit.

Zeomessenger amendment `ans_3d3d0827be287d1d` is an unbuilt, unadmitted proposal for incarnation/previous-generation registration. Replacements are refused pending admission. Native replacement semantics and protected operation receipt/incarnation readback are still unresolved. No token is read or stored; registration, installed wake map, delivery and consumption remain separate. V3 section 10 is the consumer contract; no proposed service is treated as installed.

## Outage and filing evidence

After recovery all16 prior artifacts matched their saved hashes, and runtime upstream fetch returned unchanged base28eae4b4. No completed drive step was lost or needed rerunning. See [recovery receipt](../../evidence/zeo-rt-seats/ZEO-RT-SEATS-SOW-1/drive-recovery-v1.json), original snapshot, council review and SHA256SUMS in the same evidence directory. Artifact integrity is not a behavioral test result. The original clock/date discrepancy is resolved by Architect `ans_7be07c885be33eee`: the collector was right, the charter date was his corrected slip.

Architect via `msg-zeo-ledger-20261016T233737Z-4a258f` admits D2-v28 this seat's sow/evidence/learnings lanes, with no design directory. This record and its evidence touch only those lanes on `records/zeo-rt-seats`, based on fetched origin/main e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa. No main push, force push or source PR is authorized by that records instruction. Commit/push and D2 receipts are reported by exact head separately; a local commit is not a completed filing.

## Carry forward

Stages A/B are conditional on corrected list/attach review and Runtime source scheduling; C/D are blocked on protected principal/store custody, shared cross-launch claims, authority/assignment port, native control and registrar/remote effect admission. Stage A is local-only, shows registry unadopted and exits6 with observations; it never opens the live WAL database. Source order is peer264, P0receiver692, ledger, dependent session writes; independent list only if scheduled after692. No tests/builds of runtime candidates ran. Later code qualification uses the admitted isolated worker and exact-base gates.

Resume by reading v3 plus the council disposition, checking inbox and records remote head, and securing the local-list slot. Keep the ACTIVE SOW identity. All decisions and ruling requests made for this revision are recorded here and in exact v3 evidence: yes.
