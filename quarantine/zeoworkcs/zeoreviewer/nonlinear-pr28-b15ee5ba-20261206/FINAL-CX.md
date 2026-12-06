# Nonlinear #28 Scheduler typed FINAL

**APPROVE · H0 M0 L0** · nonlinear-scheduler-SOW-04

Head `b15ee5babfe0240eb22abb3af70948e5da7ac9b8`, base `c3ffc7d60e5b479fd19dbbbbd5c5b526f4c9b35f`, prospective merge `8500d184f4567333d367d905ae86d71697551d5b`, tested tree `ad43003cc4134927ac09ec79645f468885e45d8e`.

The scheduler-fit implementation and frozen Go fixtures carry byte-for-byte from c91eb601dd8226a75838613e8e4b73d32104e2c6. Case 004 now exercises an out-of-range offset window, a valid insufficient window, and allocation consuming the last nanosecond of year 9999. The workspace changes integrate the row with current main. The decision remains pure and carries no caller takeover authority.

Verified the full Linux ARM64 producer `make verify` PASS under the production-04 lock. Head and tree match both clean custody snapshots and the live prospective merge. Producer log and launcher byte digests match the typed gate receipt.
