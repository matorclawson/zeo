# zeomerger retryable-reconcile change request (a939a8f2) — Council design read, 2026-11-04 11:41Z

sow: Runtime715. Ask relayed by zeo-ledger (msg-zeo-ledger-zl-relay-zrt-merger-retry-cr-a939a-council-20261104), from zeo-rt;
Architect ans_fb72bf354b479135. CR file sha256 e62c7be2f14bfa7fd1fac8fdcf2ead2f3de58e56676f9f4e86a2a3f9be737d95.
I read it against gold rodriveracom/zeomerger main db3faedd: merger.go Pass/recheck/reconcile, github.go Merge, journal.go.
This is a static read. I ran nothing.

## Disposition: DESIGN ADEQUATE with conditions R1–R8. It is not source approval. The 361 recovery stays separate.

## What the code does today
- Merge PUT sends sha=<approved head> (github.go:528). A late settlement of an earlier call can merge only that head;
  a moved head is refused by GitHub. So a retry cannot merge a different source than the first call would have.
- Merge takes no base. recheck reads the base again just before the call (merger.go:768-773), but the intent records
  BaseSHA from Decide's earlier read (merger.go:331), not from that final recheck read.
- One merger process per journal: journal.Open takes flock LOCK_EX|LOCK_NB (journal.go:46). Passes are already serialized.
- An intent is closed only by NotSent (journal.go track). reconcile not-merged gives Unclear/RECONCILED_NOT_MERGED, and
  every later pass re-reads and stays Unclear: the one-call-per-receipt rule (merger.go:668).

## Conditions
- R1 Base from the final read: the Attempted record must carry the base sha (and head) from the recheck read immediately
  before the call, for every base policy, not Decide's earlier read. The retry test "base equals attempted" compares
  against that value. An attempt record without a base sha is never retryable. That covers every attempt journaled
  before the change, including Studio 361's.
- R2 A new action, not edited history: a new journal action (say retryable) closes the intent in track(). It is
  appended only after a fresh read that says merged=false, state open, head == attempt head, and base sha == attempt
  base sha. An error, an unreadable answer, a moved head or base, closed, or merged at any head keeps today's outcome
  (Unclear, or Done/ReconciledOtherHead). Nothing else closes an intent.
- R3 A quiet period before trusting not-merged: one not-merged read right after a timeout or 5xx is not proof. The
  retryable record needs two not-merged reads on separate passes, the second at least a fixed minimum (say 10 min,
  set in code with a reason) after the attempt time. Without that, a slow in-flight merge can settle after the read.
- R4 Bounded: at most one retry per receipt, so two calls ever. Each call has its own Attempted record with an attempt
  number. A second unclear stays Unclear for good and falls back to the new-head path (empty commit, new receipt).
- R5 Full eligibility again: the retry goes through Decide and recheck exactly like a first call: register,
  approval status creator, conditions, head, base, required checks. No shortcut path.
- R6 A late settlement during the retry: if the first call settles while the retry is in flight, GitHub refuses the
  retry (already merged / not mergeable). That RefusedError must not close the retry's intent. The next pass then
  reconciles to Done. Test this case explicitly: first call settles, retry is refused, next pass gives Done with
  the merge commit.
- R7 Fixed codes: the new code(s) (for example RECONCILED_RETRYABLE, RETRY_EXHAUSTED) go in explain's fixed set
  (explain.go:112) and the observation mapping (cmd/zeomerger/observation.go). No free text goes into the projection.
- R8 Controls, each a test that fails when its guard is mutated:
  - not-merged with head and base unchanged → retryable after R3;
  - head moved / base moved / unreadable / closed → stays Unclear;
  - merged at the approved head / at another head → Done / ReconciledOtherHead;
  - approval withdrawn or held after retryable → recheck refuses, no call;
  - crash between the read and the append → the next pass reads again (idempotent);
  - crash after the retry intent → reconciles, no third call;
  - an attempt record from before the change → never retryable;
  - a second flock holder → ErrHeld.
- Limits that stay as they are: a call that is in flight or complete can't be undone by a withdrawal (the lane's
  AGENTS.md limit), and Merge sends no base (the comment at merger.go:766).

## 12:00Z zeo-rt ans_1715e26beb62f816: R1-R8 adopted in the CR (record_ref 1989f944); they matched this record by sha256 f77c5721. Design only. The source review comes later, after the ProfRod host work. No reply sent.
