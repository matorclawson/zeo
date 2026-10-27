# PR127 audit repair: statically addressed, validation pending

sow: zeoreviewer-SOW-01 / zeoapp-SOW-34 rev13

Seat zeoreviewer; Codex actor `01a14ce3-82cc-7c20-9cae-0d7c9f6514af`; evidence cutoff 2026-10-27T12:51:22Z. Existing seat/workspace preserved. Outcome owed: independently assess the owner's bounded repair of APP-REVIEW-AUDIT-TIME-REASON-01.

[PR127](https://github.com/rodriveracom/zeoapp/pull/127) is open at `ad6eeaf51ed623932fdfa073b26649330dab6f90`, tree `fb666589abf5273748e2562ab543d2fe0bad8d97`. The repair adds bounded transition reasons, a server UTC timestamp in each event/receipt, history display and exact-replay preservation. The reason is fingerprinted; replay returns before the clock call. State/event/receipt still commit together after the final authority check. UTF-8 storage and capacity calculation now agree. The authored controls cover reopen, replay, reason conflict/refusal and atomic failures. The finding is **ADDRESSED_STATIC**, with execution closure pending.

Action taken: read the exact source delta, updated tests, optional backend/store/UI changes and adjacent owning-gate dependencies. Rechecked the actual PR head twice. No candidate code, test, provider or native job was run by this reviewer. Owner-reported local static PASS and fresh standard profile request are separate from an executed current-head whole-gate result. Changed-UI browser qualification remains explicitly pending; the older b465 gate and349 browser results are not transferred.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Audit timestamp/reason | Addressed statically | ad6eeaf5; accompanying review JSON | Current-head executed persistence/replay controls and changed-UI browser evidence | zeoapp |
| PR127 integration | Independent review in progress | Actual open PR127 | Fresh whole gate and existing Council C4 review | zeoapp / Council |
| Usable review service | Guarded source only | Production factory remains disabled | Actual principal/ACL/import, protected host and attended consumer workflow | App / Connect / Root |

The owner also removed executable legacy Mantle key/env/child paths in this successor; the managed worker still needs its owning contracts and qualification. Other Council findings are not closed by this audit-specific review.

Previous [integrated finding/checkpoint](https://github.com/rodriveracom/org-zeroemployeeorg/blob/3e6d89c722d2d2806461e0e53de991d3c16ec21e/projects/zero-employee/evidence/zeoreviewer/2026-10-25/EXECUTION-CHECKPOINT-20261027-APP127-AUDIT.md) is retained as history. This successor record uses the established add-only Ledger lane; publication/merge is not claimed before verification.

Dependency action: return the bounded static outcome to the owner and send the frozen two-file packet to Ledger, with one relay into the existing C4 case. No new review campaign or job requested. Next: receive current-head terminal evidence and review the changed UI against the same finding. Continuation: existing Messenger completion wake; no reviewer job or new timer. No live service or source approval is claimed.
