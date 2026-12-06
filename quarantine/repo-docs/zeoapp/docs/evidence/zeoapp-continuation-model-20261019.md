# Accepted-parent reconciliation model: source slice

sow: zeoapp-SOW-33

Implements the first source slice of the design Council rated ADEQUATE AS DESIGN at
6c4f5163 (`ans_13f6c12859e95d41`). Newsroom agreed the interface with amendments
(`ans_cc51546c98bfda83`) and owns receiver recovery/serialization
(`ans_656ba197317de7dd`). This is dependent on PR113's current a7 source; that
qualification original, staged executor and queue age remain unchanged.

`OperatorNewsletterContinuation` parses at most 8 MiB/4096 complete index rows,
requires the closed three-field rows, and matches selected issue context,
retained input, five-field response, accepted tail, owner version/digest and known
preceding parent. It retains exact advisory index/response bytes and hashes in a
validated value. It does not claim those files are authentic or fresh.
Rendered and unchanged results retain a typed receipt (ledger sequence and line
digest) alongside those exact response bytes; it remains correlation evidence.
The caller must retain IDs and both evidence objects on holds too, and later UI
wiring must search all retained batches for the exact tail before declaring it
unavailable. That lookup and private persistence are not implemented here.

The model distinguishes accepted/refused disagreement (including an accepted
older input), accepted/response pending, unknown newer tail, ordinary unaccepted
refusal, malformed index, typed over-bound hold and parent mismatch. An unchanged
accepted input becomes a parent without advancing the rendered version. Holds
return no parent. The model allocates no input IDs, changes no history/owner state,
reads no files, exposes no UI and grants no approval/permission. Diagnostics return
fixed codes without producer reason, body, subject, HTML or parser input excerpts.

The new ENG-UK/zeobuild-pinned `newsletter-continuation-test` target is additive
to `verify`; no existing target is weakened or removed. Behavioral source covers
first/follow-on/older accepted-refused conflicts, missing response, unchanged
parent semantics, issue/five-field/version mismatch, preceding-parent mismatch,
4096/4097 row boundary, byte cap, partial line, duplicate IDs/escaped keys, extra
fields, exact evidence retention and content-free diagnostic codes. Council's
d9e6 source AMEND is addressed with a present-response non-tail case plus the
same-parent/version/digest sibling that isolates the tail guard, an independent
index digest mismatch, invalid identifier/version/digest cases, BOM and invalid
UTF-8 rejection. The metadata-mismatch fixture parameter is now exercised.

The diagnostic sentinel case is structural: it checks only fixed model codes.
It does not simulate private storage or capture real application diagnostics.
Likewise, added rejection cases are not a claim that native mutants were run or
killed. Encoding checks overlap Foundation/the lexical parser; their behavioral
refusal remains required even where removing one redundant check is equivalent.
The optional rendered-parent-version/index cross-check remains a receiver-contract
question for the exact repaired head; current input-parent ID checking is unchanged.

Validation: local `make ci-static` and whitespace checks only. Native focused/full
tests are **NOT_RUN** while Scheduler refuses the unadopted App504 worker binding.
Test source is not passing test evidence. Receiver concurrent/failure tests remain
the Newsroom owner's work, not simulated here as evidence that its lock exists.

Remaining implementation: agree the closed v2 envelope and aggregate encoded cap,
wire private 0700/0600 no-follow recovery/response persistence, actual editor save/
history and immutable next-input export, and UI states/routing. Preserve the
existing first-input guards until that distinct flow is implemented and reviewed.
Execute the named privacy/file/restart cases when persistence exists. Current
source does not satisfy those future tests, Council implementation acceptance,
current native/GUI gates, repaired receiver acceptance or iMac delivery.

Council c343 draft recheck follow-up (sow: zeoapp-SOW-33): added rendered-response
owner-version and digest mismatch fixtures, plus leading `-` and `.` index
identifier refusals. These are test-source additions; native compilation, tests
and mutation execution remain NOT_RUN. The source/gate draft verdict does not
establish implementation acceptance; persistence/F4 and exact-head native evidence
remain outstanding.
