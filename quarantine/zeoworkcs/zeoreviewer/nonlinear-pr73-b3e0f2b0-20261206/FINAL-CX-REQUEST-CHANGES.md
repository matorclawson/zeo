# Nonlinear #73 Scheduler typed FINAL

**REQUEST CHANGES · H0 M1 L3** · nonlinear-scheduler-SOW-04

Head b3e0f2b0c16060f67d7db741c6accd0b7ac83b41, base c3ffc7d60e5b479fd19dbbbbd5c5b526f4c9b35f, prospective merge tree 976f1969a16de5addbe13733cd3c6412eab39645. This record supersedes CX approval JSON digest b72cfbe36db645f5fcf1253da5f9271c6a709ceff54fcfb641e2b757f1ce6986. That approval preceded source reconciliation. CC withheld endorsement. The exact production-04 full gate receipt stays PASS for the exercised cases.

- **Medium.** Go's JSON struct decoding recognizes case-insensitive evidence keys. The Rust Claim and related models use exact PascalCase, allow unrecognized keys and fill omitted values with defaults. The Rust decoder discards a differently cased Retained field and treats a retained capacity claim as finite. That can change the Go no-feasible-interval result into a provisional placement. Bind the boundary to one wire policy, either by matching the oracle or by explicitly rejecting noncanonical decision-affecting fields before defaulting. Add a discriminating retained-claim case.
- **Low.** Timestamp parsing, null scalar handling, duplicates and digest array lengths are not governed by one explicit policy at the two boundaries. Specify the accepted wire shape and add cases that distinguish normalization from rejection.
- **Low.** BufRead::lines decodes UTF-8 before respond and returns the I/O error from main. A malformed frame terminates the stream. Cover the expected frame error and continuation behavior.
- **Low.** The ten frozen comparisons omit representative decision edges for clock margin, protected windows, exclusive keys, preferred host tie-break and exact start/deadline boundaries. Add discriminating cases and preserve a runnable pinned Go fixture generator.

CC source half SHA-256 e26e3921862812e1af08adee3d688fa27b004d71cc63e97046da14c827f2f6cf.
