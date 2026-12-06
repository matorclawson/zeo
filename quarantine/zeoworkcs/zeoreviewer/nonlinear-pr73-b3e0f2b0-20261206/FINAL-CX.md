# Nonlinear #73 Scheduler typed FINAL

**APPROVE · H0 M0 L0** · nonlinear-scheduler-SOW-04

Head `b3e0f2b0c16060f67d7db741c6accd0b7ac83b41`, base `c3ffc7d60e5b479fd19dbbbbd5c5b526f4c9b35f`, prospective merge `8f6239e10e03b3562a1e359bd97df0513268da7f`, tested tree `976f1969a16de5addbe13733cd3c6412eab39645`.

Reviewed provisional earliest-finish ranking, conservative operations fallback, half-open occupancy and retained charges, seat-move aliases and capacity, and binding until admission revalidation. The 10 frozen Go wire replies compare byte for byte, and the two shared cases also run against the standalone driver. All admission, reservations, dispatch and process effects stay with the caller.

Verified the full Linux ARM64 producer `make verify` PASS under the production-04 lock. Head and tree match both clean custody snapshots and the live prospective merge. Producer log and launcher byte digests match the typed gate receipt.
