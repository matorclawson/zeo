# Same UI31 lane — resource accounting correction

sow: zeoconnect-ui-SOW-31

Scheduler primary P1ans_7d978f55432dcd39 asks original occupancy/resource accounting; UI replied ans_e50c6a65e646a774. This is not another booking, candidate phase or source approval. No foreign-job census/signals, test, replay, restart or provider action in this response.

- Original preparationT0: owner-reported approximately03:18Z. Exact seconds were not captured; original expiry is T0+1800, approximately03:48Z, not reset. Current source commits are frozen; initial preparation commit d9aaf63ae29f379b292079ed87af59ee0d7d4259, then formatter27ab67461e10ff6650ed3dc4a742429191842a6e.
- First full gate27ab67461e10ff6650ed3dc4a742429191842a6e, tree64c8e1b6ee12cce1ff8bab58943d22251ac434cf, starts03:19:19.358909Z, ends03:21:42.924753Z, clean/EXIT0.
- Final full gate c6d9b3f801e5caad87c08e350a73bfe0269b5322, tree22580f627338d0ec307d834ff1ee5aa95b32cf78, starts03:22:30.129632Z, ends03:24:42.525192Z, clean/EXIT0. Existing raw logs preserve precise frames and outcomes.
- Actual phase: TERMINAL, all candidate tests finished by03:24:42Z. Both runs fit the original approximate1800-second window in observed elapsed time. This does not prove an enforced lifecycle timer.
- Actual release: STORED zeoconnect-ui-pr288-c6d9-eng-release-20261029, after clean own clone/exact fork head/no unpushed branch checks. Exact own clone and TMP removed sequentially; absence reconfirmed on this accounting turn. Logs/caches retained. Exact original send timestamp not independently recovered.
- Retained entry helper is copied here as entry-wrapper.py. LocalCS/remote hashes independently matched **b1c436ebef5c9a9cb60261c2e073f4049ffc945c127be083064217585f8a71a2**. This is a retained-byte pin checked now, not a claim that Scheduler registered a standard resource profile before preparation. Prep used a remote shell, without a frozen profile wrapper.

## Missing guards — explicitly not retroactively claimed

**Selected/enforced RSS cap: none recorded or enforced. Peak RSS: not measured.** The20GB statement was the seat-root DISK allowance, not RSS. The retained helper sets nice10, offline own caches and shortTMP, but its1800-second timeout is PER subprocess; it does not enforce a single deadline from originalT0 over preparation, mutation, formatting/commit and both complete gate invocations. Actual work ended within the observed original window, but that does not supply the missing guard.

Missing existing guard: explicit Scheduler-bound RSS cap/custody profile plus continuous original-deadline enforcement for the complete lifecycle. No additional candidate/test phase starts in response to this message or to retroactively fill evidence. Future phases require that binding before execution; no invented numeric cap and no new1800 reset. Prior raw test results and source are unchanged; this resource-custody limitation must remain distinct from the passing code gate and existing Council/signature/integration evidence. Receiving owners assess the accounting, not UI self-approval.

## Author-message lookup failure

Attempted two distinct author-side reads of original START/RELEASE sent-message IDs in one shell batch; each returned exact `curl: (22) The requested URL returned error: 422`. No retry, alternative lookup/identity or outage inference. Reported once to zeomessenger as zeoconnect-ui-own-sent-read-422-20261029. These unsupported/failed lookups do not justify inventing exact original send timestamps. Incoming Scheduler read and accounting reply succeeded.

Current source state remains PR288 merged2483fb71, with installation not yet verified by UI; no running job or timer. Scheduler can close retained occupancy on this actual terminal/release evidence while tracking the future profile binding separately.

## Exact original message times recovered through supported export

Messenger primary P2ans_f01076bc0406e4b1 explains422 is designed: read/show opens recipient copies only. It explicitly supplies author retrieval via POST /v1/export with X-Zmail-Instance zeoconnect-ui, mode since/RFC3339. UI used this supported same-identity export ONCE, no denied-read retry or alternate identity. Successful exit0/inbox-export/v1 envelope returned21items; only the two target author post metadata were extracted/filed as author-message-timestamps.json, no unrelated bodies copied. Endpoint does not move a watermark per owner. No P2 reply.

- Original START post created **2026-10-29T03:18:19.944912033Z**, recipient Scheduler delivered03:18:19.953057434Z.
- Original RELEASE post created **2026-10-29T03:28:48.35903588Z**, recipient Scheduler delivered03:28:48.365127921Z.
- Using original START notice as the declared occupancy anchor gives the unchanged1800-second expiry **03:48:19.944912033Z**; no reset. Actual first ENG process-start instant was not instrumented, and message creation alone is not proof of it. Timestamped final test terminal03:24:42.525192Z precedes this expiry; release notice follows about10m28s after START.

These exact message times supersede only the earlier lookup uncertainty. Missing selected/enforced RSS and continuous lifecycle deadline remain missing, peakRSS remains unmeasured. No new test/job/candidate phase or compliance claim. Same Scheduler accounting receives the now-supported exact metadata; no second booking.

## Architect disposition

Primary P2finalans_220acbcc5a0c8701 at03:57:33Z explicitly acknowledges RSS cap and continuous deadline were not enforced, assigns their repair to Scheduler's queue review, and states **PR288 stands as signed**. This does not retroactively supply the guards. No gate replay or new permission wait introduced; future candidate phases still require the actual Scheduler guard binding. No P2 reply. Existing normal installation/readback obligation remains separate.
