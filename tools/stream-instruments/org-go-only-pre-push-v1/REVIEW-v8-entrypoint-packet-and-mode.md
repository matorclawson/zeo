**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Exact entrypoint qualification packet and receiving mode delta

The proposed entrypoint, eleven-case startup instrument and source review are
committed at org `052661d368743224bbf87aa16ef9b953727b39b8`. No active hook was
changed. This records the immutable isolated plan and corrects a receiving
precondition: the privately installed v7 wrapper is currently mode0600, as
explicitly admitted in runtime-go-only SOW29. It is not already mode0700.

| Prepared local artifact | SHA-256 |
| --- | --- |
| `/tmp/zeo-org-entrypoint-source-20260912-v1.tar.gz` | `c27e1d67f1317f6fbacfdc525fc77cdff6a0ce391016fbdc03d782a01bc02732` |
| `/tmp/zeo-org-entrypoint-isolated-20260912-v1.sh` | `bbd0f637cfded5d9fc1416b14fb88fd1306dde68a9bc82ee63053c971ac67bd0` |
| `/tmp/zeo-org-entrypoint-qualification-20260912-v1.json` | `8467d07d9b81ede3721e8e990e2fe496d26601e66b592d49da84c150187e1077` |

The exact committed archive contains only v7, proposed entrypoint v1,
qualify-entrypoint-v1 and REVIEW-v7 plus parent directories. The outer plan
contains literal archive/script payloads and verifies both hashes; the inner
script compares the entire expected archive path list before extraction. Ten
commands, maximum6066 bytes, no workflow interpolation tokens or embedded command
newlines. Local checks were Bash syntax, hashes and static command/payload checks.
No candidate, startup canary or plan was executed by this worker.

The plan binds the same clean frozen product
`856fd733d8e0f68b422240d87cccbd0906ffc812`, worktree
`go-only-retirement-simulation-20260912-v4`, approved ba9 image and unchanged
Colima/worker pins. It uses the previously accepted nonroot isolated route,
without host mounts, candidate Docker socket or selected credentials. It builds
only the actual Linux/arm64 `cmd/zeo-org-governance`, verifies exact source/clean
build metadata, and requires reproduction of the already measured binary hash
`91c029bbb7fc9da740dc5c66f81c50d2b8b9869883b401ca31316872ba6447af` before testing
the entrypoint. It does not repeat the full product gate or build another Darwin
artifact. An artifact mismatch refuses rather than silently accepting new bytes.

All eleven cases invoke an executable copy of the exact proposed entrypoint
directly, exercising the kernel's `#!/bin/bash -p` handling. They retain inputs,
complete outputs, explicit exits, startup-canary state and before/after index
hashes below `build/org-entrypoint-qualification-20260912-v1`. The outer log
enumerates every available complete case log and both index observations, even
when the instrument fails. Success requires exit0, exactly11 PASS lines, the
exact completion line and `ORG_GO_ENTRYPOINT_11_CASES_PASSED`, followed by clean
source status. This is pending Principal admission/run; no success is inferred
from the files or their syntax.

## Actual receiving preimage and finite future adoption

SOW29 admits the existing private
`/Users/rodbot/.local/share/zeo/org-governance-hook-v1` installation, its helper
mode0700, wrapper `wrappers/pre-push-batch-v7.sh` mode0600, and five-line pin
mode0600. It requires owned nonsymlink non-group/world-writable ancestors. The
explicit Bash invocation used for that receiving check can read a mode0600
wrapper. Principal now reports its actual valid org range and non-HEAD refusal
both passed, with the active fixed hook unchanged. This does not imply that the
new entrypoint's distinct startup boundary has already been accepted.

The proposed entrypoint requires an owned regular nonsymlink mode0700 wrapper.
After its source/startup qualification and a separate receiving admission,
Principal must recheck the exact installed wrapper path, owner, current0600 mode
and hash `6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2`;
record that preimage; admit only the0600-to-0700 permission change; and verify
the exact hash is unchanged and final mode is0700. No rewrite or other path's
mode change is part of this delta. Unexpected preimages refuse. That explicit
mode transition is an adoption prerequisite, not a claim it has already run.

The subsequent fixed-hook selection must likewise use the exact current
preimage recorded in REVIEW-v7, reobserved under quiescence, and the reviewed
entrypoint bytes. The private helper/pin, other clients, aliases, running
services and unrelated hooks are separate installed consumers. This artifact
adds no authority to mutate them or to fall back silently to the old runtime.
