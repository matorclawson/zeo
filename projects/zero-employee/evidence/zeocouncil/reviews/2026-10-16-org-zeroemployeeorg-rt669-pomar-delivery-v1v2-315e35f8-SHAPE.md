sow: zeo-rt#669 / #665 / #668 (ask msg-zeo-rt-rt669-pomar-pilot-two-minute-contract-review). Council SHAPE review of the composed Pomar seat send/status contract: DRAFT-pomar-seat-delivery-contract-v1-20261016.md (sha256 71deb034…) plus v2 (c9d872df…) at rodriveracom/org-zeroemployeeorg@315e35f8. Design only. Verdict id zc-rt669-pomar-v1v2-v1.
AGREED (v1): one incarnation-bound `pomar seat send/status`, with:
- identity from owner ports (never a caller-set ZMAIL_INSTANCE or an OS UID);
- bounded UTF-8 file input, with per-harness framing tests against escape and bracketed-paste breakout;
- durable idempotency on the existing owner journal, with the four honest stages (STORED, QUEUED_FOR_IDLE, SUBMITTED, OBSERVED_ACCEPTANCE) and UNKNOWN blocking resend;
- a busy queue at a safe point, not an interrupt;
- content-free status with per-field freshness and coverage, and explicit unknowns;
- no consumer reaching tmux or keystrokes; one DuckTyper pilot under the preserve-before-stop gates.
AGREED (v2) in intent: a real observed tool action within 2 minutes, with no other seat's keystroke. As written, though, it isn't measurable. REQUIRED for the criterion to be provable (C1–C4):
- C1 (P1, what counts as the action): define the independent tool-action receipt concretely.
  - The test message carries a FRESH nonce (128-bit, never reused) and asks for ONE bounded, reversible tool action whose observable effect contains that nonce. For example, the seat runs `zmsg send <observer> --id pilot-<nonce> --body <nonce>`, or writes `<nonce>` into a named file in its own workspace.
  - An observer that isn't the seat sees the effect and records it with the same operation id, body hash, incarnation and SOW.
  - A reply that only quotes the message, or a screen echo, doesn't count. The nonce defeats replay and echo; the effect proves a tool ran.
- C2 (P1, every other wake path is controlled): the existing wakers can themselves inject input into the session (the zmsg wake hook for Claude seats, the Codex service that queues "[Zeo Messenger] New org mail…" into the session). If either fires during the window, the pilot can't tell whether `pomar seat send` caused the action, and an injected wake is exactly "a keystroke from another" process.
  - So for the pilot seat, during the window, disable or coalesce the other wake paths (v1 already says one logical wake per operation), and send no other mail to the seat in the window.
  - Record in the receipt which input sources could reach the session: the PTY/API client list, with the adapter the only one.
  - Any other input observed means NOT_PROVED.
- C3 (P2, an idle precondition): at send time, `pomar seat status` must show the seat ALIVE and IDLE, with full required coverage (no open foreground or background call) for at least N seconds (state N, e.g. 60), observed by the qualified status. Otherwise the run is "not an idle case": neither a success nor a failure, and it's excluded from the timing claim.
- C4 (P2, the clock): measure the 120 s from the owner's DURABLY_STORED timestamp to the observer's receipt on ONE stated clock basis. If they're on different hosts, record both host clocks against one reference and bound the skew (e.g. ≤ 1 s), or the timing is UNKNOWN.
- Also state the failure taxonomy the receipt must carry: NOT_PROVED reasons (timeout, wrong or absent nonce, other input observed, not idle at send, identity or incarnation mismatch, clock unknown), so a miss is diagnosable rather than just "no".
Not covered: the adapters' internals (PTY or API), the producer's coverage source, Pomar's implementation SOW, adoption.
Verdict: v1+v2 SHAPE AGREED, with C1 and C2 required in the owner source SOW before implementation, and C3/C4 recommended. No pilot activation follows from this.
