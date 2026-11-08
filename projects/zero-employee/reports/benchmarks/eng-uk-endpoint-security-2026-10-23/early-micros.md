# First microbenchmark results — 23 October 2026

sow: endpoint-security-benchmark-SOW-01

**Delivered before 21:00Z:** three serial repetitions per condition. These compare two different hosts under campaign/background load; they do not identify endpoint-security causality.

![Initial microbenchmark measurements](early-microbenchmarks.svg)

| Internal-disk condition | matormini median | ENG-UK median | ENG-UK / mini |
|---|---:|---:|---:|
| 10,000 files: full cycle | 1.176 s | 1.693 s | 1.44× |
| 2,000 starts: timeout-aware wait | 3.973 s | 21.427 s | 5.39× |
| 2,000 starts: blocking wait control | 3.858 s | 24.462 s | 6.34× |

The timeout-aware process loop is 21.427 s versus 3.973 s for 2,000 starts: 10,713.5 ms versus 1,986.6 ms per 1,000 starts (10.714 versus 1.987 ms/start). A separate blocking-wait control preserves a 6.34× gap, so eliminating timeout polling did not remove it. The control is a distinct timed series, not pooled with the first series.

ENG-UK's ZeoWork02 series before the move completed in median 1.485 s for files and 23.399 s for 2,000 starts. The same-volume matormini result is pending the operator's move after about 22:00Z. A post-campaign internal process series is also pending; no unloaded-host result is claimed yet.

Every raw run records CPU/RAM/macOS, load averages, UTC, volume UUID and mount. Initial ENG-UK loads were roughly 8–9 and matormini roughly 9–12. Both use Python 3.14.6 and the same script bytes per comparison. Files are fixed 256-byte payloads, created/written/closed sequentially and then deleted, with no fsync. All generated micro scratch was removed. These loops include Python and working-directory overhead, not just a kernel process-start primitive.

Full clone/npm/Go/Python measurements wait for campaign completion. No security agent, policy or service was disabled or reconfigured; no admin rights, private source or credential transfer was used. A short final Markdown/SVG report with explicit productivity assumptions follows by 23:00Z. SOW is filed on records/zeo-ledger at f5d96524; records filing is not independent acceptance or org-main carry.
