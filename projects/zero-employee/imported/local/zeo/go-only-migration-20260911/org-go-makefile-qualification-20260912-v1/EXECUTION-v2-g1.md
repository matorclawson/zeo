**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** BLOCKED — isolated guest clone exhausted storage before candidate execution

Principal admitted the exact v2 packet after reviewing the complete script, new
independent fixtures, plan and hashes. The trusted controller was invoked using
its explicit path and verified SHA256
`9217788a82ccc919eca098e20981fbef9b917b499a0a15e040c32fe5f7c78f0f`,
with `/opt/homebrew/bin` included in the transport PATH. Installation and
preparation succeeded. No active org caller, hook, PATH or product source changed.

Request: `6000dc50b050d8fb565fe8873eee1ef1220e0193543f1dae7f205dac2c0eb7f0`.
Generation: `org-go-makefile-20260912-v2-g1`.
Canonical plan digest: `73922dadf461ee65440fa938a571b43c6c10bd60d3ae4f0a6d5b94c8eb3e66d8`.
Input head: `ff28e6feab37626a89e4035e7c4693eb234fedae`.
Source bundle: `2040e45283e38d9bc72f60524046e977c3634256dc7ad73550ce170103bc4354`.
Runtime and org inputs remain the original pinned9801dd4 and cd1d477 snapshots.

The signed controller receipt records UNKNOWN, started2026-09-12T16:33:20.185972Z
and completed2026-09-12T16:33:21.397889Z. The entire173-byte output was read:

```text
fatal: write error: No space left on device
error: index-pack died
fatal: remote transport reported error
time="2026-09-12T17:33:21+01:00" level=fatal msg="exit status 128"
```

The guest clone occurs before the Woodpecker candidate workflow invocation in
the qualified controller's executor. No candidate CLI build, fixture, Makefile
gate, selftest or corpus grading ran. No built artifact or result logs were
produced for receiving. UNKNOWN is preserved; it is neither a test failure nor
success. The original receipt has no established candidate exit code.

The trusted controller's `ci local receipt` subsequently succeeded, validating
the request binding, signature, plan, complete log digest and byte count through
its real receipt reader. The resulting JSON exactly matches the run output.
Private received evidence:

- `receipt-verified-v2-g1.json`: SHA256 `56a16d7bd72b8279cb42c139516b1e993dc7e6e906b9a36005874076ce771907`.
- `execution-v2-g1.log`: SHA256 `8755028c5dfa3454189362c9c66d1d3b5153ffe97e5276d9f3d444aef0a3ec27`.

Principal was notified immediately that CPU work had stopped. No automatic
retry, guest deletion, capacity change, signing-key access or remote mutation
was attempted by this worker. A storage remedy and any recovery or new generation
require the Principal's explicit bounded admission; previous evidence remains
immutable. Source qualification and actual Makefile adoption remain unproved.
