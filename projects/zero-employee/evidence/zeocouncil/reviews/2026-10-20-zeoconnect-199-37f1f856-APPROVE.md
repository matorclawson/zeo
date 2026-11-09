Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
zeoconnect #199 at EXACT head 37f1f8569bec887c4c7ed1a942f63c32309403ee (base d94c18a2, main after #198; 3 files, +129/-15). Live re-read 10:45Z: OPEN, not draft; lane-precheck RESULT PASS. Verdict: APPROVE. It closes #198's condition template-read-bounded-time-and-bytes once it merges.
Council read the delta itself.
- (a) Deadline: one 45 s whole-read deadline from a monotonic clock, checked before EVERY request (both the published and draft attempts) and on EVERY streamed chunk. Each request has httpx timeout=10 s. Once the deadline passes, the remaining modules answer 'deadline' and the structure read still succeeds. Worst case is about 55 s, not 30 min.
- (b) Bytes: httpx.stream plus iter_bytes, accumulated and abandoned with too_large as soon as the body passes the cap, so the reader never holds more than the cap plus one chunk. The TemplateReadFailed raised inside the stream is not swallowed by the httpx.HTTPError clause.
- P3s from #198 done:
  - a scoped _Mute filter, added at construction and removed in close(), instead of changing log levels;
  - the docstring states that template text comes back verbatim.
- Tests: a 10 MB offer against the byte cap, a fake-clock deadline, and the filter lifecycle.
GATE: gate-199-37f1f856... (head first and last, dirty 0, exit 0, 2839 passed). Council's own run: NOT RUN (python; static, Ruling C).
P3:
- A logger FILTER is not inherited by child loggers. httpcore logs through httpcore.connection and httpcore.http11, and filters on the parent 'httpcore' logger do not apply to records that propagate from children, so the mute covers less than it says. No token is at risk: httpx's INFO line logs the URL and status, and httpcore's debug events do not print header values. For a real mute, add the filter to the handlers, or set propagate on the specific child loggers. Or keep it and correct the comment.
- Two concurrent readers each add and remove their own filter instance. That is correct, but note it.
#198 sidecar: re-issued (2026-10-20-zeoconnect-198-85a9835d-conditions-v1.json; the old bytes are kept as -superseded-1045). The condition records this PR as PARTLY MET and is marked satisfied when #199 merges.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-199-37f1f856-verdict-v1.json sha256 17098d08f0e9f2d82b884b5db4d7bf0297287e9812a891d7d0d397ffabf15329. No sidecar.
