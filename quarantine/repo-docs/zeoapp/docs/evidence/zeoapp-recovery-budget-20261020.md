# Recovery capacity preflight before input identity

sow: zeoapp-SOW-33

Operator/Architect00:19 directive: independent authorized implementation continues;
08:00 review and human attention do not park SOW33. Native/shared Pomar execution
refusal is distinct and is not cleared by that directive.

OperatorNewsletterRecoveryBudget is pure arithmetic DATA. It consumes only a
complete, hold-free catalogue observation; any unavailable/changed/malformed/
unsafe result refuses. It chooses fixed33MiB plus one temporary entry slot before
new input ID allocation; observation preparation chooses known encoded length
or its fixed28MiB maximum. Exact class/count and combined remaining bytes are
checked before subtraction can underflow. Temporary creation cannot bring the
issue to its256-entry incomplete-enumeration boundary. There is no eviction.

The output Plan has private construction and contains only kind, maximum bytes
and one entry slot. It has NO ID, path, lease, owner credential or write/retry
permission. It is NOT a durable reservation: no caller, publisher, lock or UI is
wired. Before usable preparation/publication, a future file transaction must
establish exclusive custody, recompute/revalidate the actual catalogue under that
custody, retain the byte/entry reservation through temporary publication/rename
and preserve a minted original after uncertain failure. A stale snapshot or
this plan alone must never authorize an ID or a write. These controls remain
unfinished; no new reservation-file schema or lock convention is invented here.

This conservative worst-case policy can refuse an input that might fit after
encoding. It never mints first to discover the size and does not relax agreed
caps. An explicit later exact-length-before-ID policy needs a separately reviewed
implementation, not silent arithmetic changes.

Test SOURCE includes exact boundary positives, prepared/observation counts,
class/combined byte refusals, every catalogue hold, invalid encoded lengths,
temporary entry cap and over-limit/overflow defence. Synthetic snapshots isolate
arithmetic and are not actual filesystem receipts or custody facts. The additive
venue-pinned budget target retains ENG-UK-0006/zeobuild. ci-static/diffcheck pass
source hygiene only; compilation/native tests/mutations NOT_RUN. No filesystem,
GUI, installation, owner exchange, provider action or authority grant is added.

Remaining steps: independent source/C4+C5 review; actual exclusive durable file
reservation/publication and explicit deletion controls; real F4 diagnostics and
exact-head native qualification; then UI/history/owner receiving and human review.
The known App504 worker contract absence and fresh-exchange unavailability stay
recorded; source progress does not substitute another actor/route for either.
