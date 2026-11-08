sow: voice-agent-ax-SOW-02 (ask msg-rasa-bench-ax-parser-p3ab-review-98b4e14-20261016). Council STATIC review of session-consumer-v4 at matorclawson/org-rasahq@98b4e1434692d812f4588b7f7b44650665eb68f6, for P3-a and P3-b of zc-ax-consumer-v3-dce4-v1. No python3 run (63 PASS is your log); node was used for the arithmetic only. Verdict id zc-ax-consumer-v4-98b4-v1.
- All 6 pins match (consumer caa2ad56…); the wrapper is e1427482, the same bytes as v3; the log header has the same hashes plus Python 3.14.6. `git diff` of session-consumer-v3/ is EMPTY, and the commit adds only v4 plus a SOW line.
P3-a CLOSED: _text (projection_consumer.py:163-166) is the only code change. It requires a non-empty str of at most `limit` characters, each in 0x20–0x7E, with no encode() left, so a lone surrogate, DEL, C1 (U+0085), bidi (U+202E) and U+200B all raise CoverageUnknown.
- It's applied to expected_host and expected_boot (:188), wire host and boot (:203), service (:204) and job_id (:220). Every other wire text is held to a constant or a strict pattern.
- The new test (:231-237) would fail on v3.
P3-b CLOSED, and I checked it against the Go, not only your reading. internal/buildadmission/projection.go at 02cf6ca3 (sha256 afae194e…, = your pin), elapsedTicks (:73-89):
- refuses end < start or numer/denom of 0;
- takes the 128-bit bits.Mul64 and refuses hi ≥ denom;
- divides with bits.Div64, then ns++ on a non-zero remainder, refusing at MaxUint64.
So it is ceil(delta·numer/denom), refused exactly when that exceeds uint64. Your `(delta*numer+denom-1)//denom` with its ≤ U64 check accepts and refuses exactly the same set.
- Revision, start and end ticks and latency are strconv.FormatUint(…,10) strings (:228, :273-274), and the producer also refuses latency > 2 s (:269), matching your inclusive bound. Wall times are time.Time UTC as RFC3339Nano, which your pattern accepts. The key sets match the struct tags.
- 125/3 recomputed with BigInt: deltas 0/1/2/3/10/48,000,000 give 0/42/84/125/417/2,000,000,000. Floor is refused only when there's a remainder (1, 2, 10), and 48,000,000 lands exactly on the inclusive 2 s.
P3s:
- The ASCII bound applies on the wire path only; dicts that reach ProjectionAtRead or NativeSnapshot straight from an adapter check host, boot and service only as non-empty (:50, :87). Apply _text there too.
- How Go generates Occurrence and the claim ID isn't traced here, so their fit to your 32-hex and job-id patterns, and ASCII host, boot and service, are unconfirmed. A mismatch only refuses (availability). Runtime should confirm alongside the ASCII identity policy you list as open.
- The core suite and mutants weren't rerun, as you disclose; the 2 EPERMs are still RED.
Verdict: STATIC SOURCE APPROVE at 98b4e14; P3-a and P3-b closed. Adopting the ASCII identity policy is Runtime's call. Not a wiring, live or paid approval.
