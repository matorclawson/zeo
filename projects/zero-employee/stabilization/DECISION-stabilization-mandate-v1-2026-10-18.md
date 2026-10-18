**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# DECISION: the stabilization effort (operator, 2026-10-18, about 13:25 UTC)

**Owner of the coordination:** the Architect. **Source:** the operator's message in the Architect session, 2026-10-18. The full text is kept below, verbatim in substance.

## What it requires (the binding points)
1. **Establish the actual state:**
   - reconcile seats, SOWs, trees, PRs, messages and dependencies against evidence;
   - keep ONE portfolio view, with owner, SOW, outcome and acceptance, decisions, state and evidence, PRs, reviewers, blockers, next action and milestone, and dependencies with their unblock owners;
   - label everything VERIFIED, SEAT-REPORTED or UNKNOWN, because an acknowledgment is not evidence;
   - never drop an orphaned obligation silently.
2. **Prioritize completion and limit simultaneous work:**
   - finish or unblock authorized work before starting new work;
   - park lower-priority work explicitly, with its state and next action;
   - no manufactured activity.
3. **Pilot streams:** one Architect coordinating, and two or three streams grouped by real dependencies.
   - Each stream has a principal who reconciles across its masters.
   - Every active master gets independent sparring coverage, and one sparring may cover several masters; there is no automatic permanent terminal for each pairing.
   - Sparring checks three points: the approach before substantial implementation, the result before PR review, and any material scope change. Its question is whether the work satisfies the intended outcome and the recorded decisions.
   - Appointments reserved to the operator come to him as concrete proposals.
4. **The review bottleneck:**
   - The council keeps PR approval; sparring does not substitute for it.
   - ONE shared review queue, with the states awaiting assignment, under review, awaiting author, and approved awaiting integration. Each entry records its reviewer, wait time, blocker and next action.
   - Parallel council capacity through authorized reviewers, with one review owner per PR, and extra review only for sensitive or disputed changes.
   - Priority goes to unblocking PRs, then to age and importance.
   - Every submission carries its SOW, scope, validation, decisions and limitations, and every commit and PR carries its sow: line.
   - Missing permissions are reported as the exact change and who authorizes it; protections are never bypassed.
5. **Decisions enforceable through acceptance criteria:**
   - A durable decision record carries the outcome, the constraints and unacceptable substitutes, the source, the affected SOWs, the compliance demonstration and what supersedes it.
   - Records are linked from the SOWs and consulted at start or resume, at a change of approach, and when preparing a PR.
   - Implemented, PR approved, merged and accepted are tracked separately.
   - Audit Zeoconnect against "Gmail through Zeoconnect's own app and flow; a per-user Google Console app or credentials does not satisfy it; provider constraints are surfaced for a decision, never substituted".
6. **Coordination:**
   - zeomessenger delivers, and the durable records are the authority.
   - Wake-ups never restart workflows or duplicate reports; updates come at checkpoints or when overdue.
   - Every actionable request has an owner and a closure condition, and an acknowledgment does not close it.
7. **Reporting:** one initial stabilization report, then a daily brief, in nine fixed sections:
   1. priority outcomes;
   2. accepted progress;
   3. active portfolio;
   4. review queue;
   5. blockers and obligations;
   6. decision compliance;
   7. coordination coverage;
   8. operator decisions needed;
   9. next reporting period.
   The brief is concise, links to the records, and labels unknowns. External advisers' input returns through the normal decision process.
8. **Not** a broad redesign, and **not** a new infrastructure project.

## Records of this effort (all in this folder)
- the portfolio, the review queue, the decision register, and the reports (STABILIZATION-REPORT-*).
