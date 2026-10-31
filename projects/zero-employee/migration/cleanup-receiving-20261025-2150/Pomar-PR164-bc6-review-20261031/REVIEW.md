# Pomar PR164 source review and execution checkpoint

sow: zeo-rt-SOW-715 rev100 / pomar-SOW-87 rev45. Seat zeo-rt generation1; Codex/OpenAI actor 01a0ffc3-1300-7a00-b419-3ce1c331b012. Evidence cutoff 2026-10-31T21:47Z. Existing records worktree and branch retained; no competing seat actor observed. Native source reads used existing ENG-UK UID503 owner route; no candidate execution or installation this cycle.

Outcome owed: safely deploy Pomar and move the selected low-risk rasa-bench seat while retaining disk/history and predecessor custody. This cycle delivers an actionable independent source finding on PR164, not deployment acceptance.

## Verdict: AMEND — HIGH POMAR-PR164-STALE-PREDECESSOR-AFTER-UNKNOWN-01

Exact reviewed source: zeroemployeeorg/pomar bc6a0f1f367e6d10777f0e140a5171d01e6d218b, tree bc6b22317a0406ece46bcde83ac40fa3cee66b2d, base 2aa204bd7fca6231a7cc74ee7cde07d3c6ed4a97. Native Git head, clean worktree, exact 20 postimages and source delta were read independently. See SOURCE-PINS.json. Review stopped at this blocking lifecycle finding; remaining source is not blanket approved.

`internal/agentenv/predecessor.go:23-57` chooses any historical completed positive reconciliation for the incarnation, sorted by operation ID, then returns it after only checking the retained evidence file hash. It never checks whether a later reconciliation has invalidated that observation.

Reachable production sequence with unchanged session/incarnation and valid retained evidence:

1. Positive reconciliation A completes for incarnation I. Keep its evidence file unchanged.
2. Explicit reconciliation B, with a distinct valid operation ID, probes the same I and reports incomplete coverage, an access issue or an error. `reconcile.go:310-329` records B as execution_unknown, sets environment execution_unknown and LastFence unconfirmed. A remains completed and positive in Actions. New reconciliations are explicitly admitted from fenced/stopped states at reconcile.go:186.
3. Call an ordinary new stop operation for I. The action route does not prohibit stop from execution_unknown (`host.go:868-875`). `stop`, at host.go:645-699, can set stopped/confirmed using the existing identity-matched vm_stopped status and departed helper. It does not repeat the native process/disk access probe that just reported uncertainty. Thus a still-live foreign rootfs accessor or incomplete process coverage need not be resolved by this stop.
4. Call start or replace. `host.go:555-572` calls ensurePredecessor; predecessorOperation skips B because B is not completed and reuses A. No new probe runs, and start advances the incarnation and may launch despite B's unresolved contrary observation. The cross-harness selection path also uses ensurePredecessor.

Impact: a newer observed inability to establish exclusive disk/process custody can be bypassed by ordinary lifecycle calls, contrary to the source's stated rule that failed observation never grants launch authority. This is a static control-flow finding, not an observed live overlap or an executed regression.

Requested repair: retain an authoritative ordered reconciliation state per current incarnation, invalidate superseded positive launch authority when a later observation begins/fails, and refuse advancement until current positive evidence is established. Lexical operation IDs are not observation order. Preserve immutable historical receipts and replay of the ORIGINAL action; do not clear the unknown by deleting history or minting a fresh operation ID as a bypass. The owner chooses the implementation.

Focused regression acceptance: using the existing reconciliation fixture, establish positive A; inject a subsequent failing probe B through the reconciliation handler; retain a valid matching vm_stopped status and make helper departure observable; run ordinary stop then start/replace through the public handler. Assert incarnation unchanged and no successor launch while B is unresolved, including save/reload. Also verify a genuinely newer successful reconciliation restores eligibility, and original request replay never redispatches. Run through the owner's existing admitted native gate; Root has not run candidate tests on the author Mac.

## Gate evidence retained

Root independently inspected full Q10 raw stdout: 85,278 bytes, SHA256 12082e77d6b915c2a86c62c5a97881aaf8cd7f739f1bb9c813ff56f7bc6e1049. It ends with 89 Swift tests passed, unchanged full make verify GREEN and exit 0. The reported original cover-full-Pomar-ActorBC6-SHORT-ONE1800-10 ran 21:12:34–21:21:25Z with clean bounded custody and final receiving before its 21:42:34Z deadline. This passing result is preserved; it does not cover the missing regression and is not retried by this review.

Producer reports PR164 open at the same exact head. Root's GitHub API access was rate-limited earlier; no alternate API/account or proxy read was attempted. Native exact source objects were independently inspected. Live PR state/head must be verified by the authorised merger at action time. This record does not approve merge or installation.

## Continuation and delivery state

Governing operator priority remains Pomar deployment first and low-risk rasa-bench first; Root remains the recovery controller. No source actor was stopped, no VM or service installed, no target binding created. Existing P2 controller 58388 was last reported WAITING_NO_GATE; its candidate stack is not silently rewritten or restarted. Pomar owns repair and assessment of the stacked P2 source. Send the exact successor and focused regression/full-gate result through this same review conversation for Root recheck. Messenger completion wake is supported; no new timed wake or runner is claimed.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR164 actor switching | Source reviewed with HIGH AMEND | Exact bc6 source pins and control-flow finding above | Repair current reconciliation authority; qualify regression and exact successor | Pomar; independent review |
| Q10 full gate | Completed PASS, retained | Full raw hash above; 89 Swift tests | Preserve original; qualify only changed successor as required | Pomar native owner |
| First real seat move | Prepared, not installed | Existing Mini ps1 inode 313684850 and field-only P3 contract | Qualified deployment payload and current source-owner custody/backend binding | Root / Pomar / Seats / rasa-bench |
| Current delivery report | Prior add-only filing pending | 04ecf631 dated 2110 checkpoint on records branch | Filer returns canonical result; no duplicate carry request | zeo-ledger |

Latest detailed delivery checkpoint: [dated 2110 report](https://github.com/matorclawson/org-zeroemployeeorg/blob/04ecf631b9861fa6f2b29f075e134b87b206c911/projects/zero-employee/migration/cleanup-receiving-20261025-2150/2026-10-31-runtime100-current-delivery-checkpoint-2110.md). Current unresolved review finding is recorded above. This review record is on the records branch until the normal filer confirms integration.
