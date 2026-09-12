**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Proposed protected-startup fixed org entrypoint

Principal reports actual v7/qualify-v4 qualification passed all27 cases on frozen
product `856fd733d8e0f68b422240d87cccbd0906ffc812`, with every index hash unchanged
and the included-filter canary absent. Request identity is
`5e8b6ed3626a5037b14dc57dbef5392c68512778f3a4d8667539c2dbc4f4825d`, canonical
plan digest `092983d5dc2a01f644ad201a9d44d60535a8724800b00cef77e29128608e3252`.
Principal read and independently reverified the receipt and complete41564-byte
log, SHA-256 `5a8855d2a2ab41256eb23ca27854bdc7ccd24974ee4b28869dc824bad90a3514`.
Linux helper SHA-256 is
`91c029bbb7fc9da740dc5c66f81c50d2b8b9869883b401ca31316872ba6447af`.
The independently received Darwin/arm64 helper is12904098 bytes, SHA-256
`67c32c2f9910e30f28ecaf328efbcd251c7747aebd649a623d5af877293e662c`.
The matching full product gate also passed according to Principal's verified
receipt. These results qualify the admitted isolated invocation, not ambient
fixed-hook shell startup or active host selection.

## Exact proposed delta, currently inactive data

`tools/hooks/pre-push-entrypoint-v1.sh` is the proposed replacement body for
`.githooks/pre-push`. It is stored as mode100644 data and is not selected.
SHA-256 is `e7c7c20d82c91894810b81f47d0c6b9e3c6bb6eb818354bf7362ed17af8536b3`.
The active fixed entrypoint was observed again at org main
`c7bd1d18a044351cf27a55904764b9959385cd67`: SHA-256
`887e563bb5a3ba860b2d957f989c541b7cd981f9f21c12a1650a1409e57b11de`, Git blob
`bb683da8887103810f2fa9b4cc383aae9012e09b`, Git mode100755, filesystem mode0700,
UID501/GID20, device16777229/inode126249525,280 bytes. Local `.git/config` selects
`.githooks`. These are preimages to recheck, not evergreen permission to replace
a changed file. The active body still runs checkout-owned pre-push-batch-v3.

The proposed body has an absolute `#!/bin/bash -p` shebang. Local platform Bash
documentation at `/usr/share/man/man1/bash.1:7725` states that privileged startup
does not process ENV/BASH_ENV, inherit environment functions or import SHELLOPTS.
Its first external command is absolute `/usr/bin/env`, which clears the
environment and invokes absolute `/bin/bash --noprofile --norc -p`. No ambient
PATH lookup happens before this transition. The literal command body then
validates the invoking HOME as absolute/canonical/owned, requires equal real and
effective identity, and uses fixed system tools. HOME is the admitted invoking
identity, not an operator approval key or a candidate-provided role selector.

The entrypoint reads only the privately installed wrapper at
`$HOME/.local/share/zeo/org-governance-hook-v1/wrappers/pre-push-batch-v7.sh`.
Both installation directories must be canonical, owned and mode0700; the
wrapper must be a regular nonsymlink owned mode0700 executable whose hash equals
the literal reviewed v7 hash
`6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2`.
A wrapper located inside the active checkout explicitly refuses. The entrypoint
never executes checkout-owned `tools/hooks` or resolves its wrapper from PATH.
It invokes the installed v7 with another absolute protected-startup Bash, passing
the original Git arguments and stdin. V7 then enforces the already qualified
fixed Go helper pin and actual range/committed-input checks.

## Ordered receiving proposal

1. Complete independent source review and isolated exact-entrypoint startup
   canaries using the supplied real helper artifact.
2. Independently verify the actual Darwin helper receipt, source, digest and
   metadata. Under the existing admitted user-home custody, prepare exclusive
   private helper/wrapper paths and the exact reviewed five-line helper pin.
   Wrapper bytes and their literal hash are separate from the binary pin. No
   candidate or this artifact creates its own approval.
3. Quiesce org publication, observe the actual current source/base/HEAD and
   installed preimages, and qualify the exact proposed entrypoint on the
   receiving platform through a narrowly admitted invocation. Preserve complete
   logs and original index bytes. Prove intended valid range success and
   refusal, with startup canaries absent, before selecting the fixed path.
4. Principal reviews/adopts the source-controlled fixed-hook delta and admits
   its actual receiving installation with preserved prior bytes and metadata.
   Recheck the exact preimage immediately before replacement. No command here
   performs that adoption or installation.
5. Verify actual selected Git hook invocation against the original remote base
   and actual local HEAD, retain its receipt, then consider that consumer
   migrated. Any pin/startup/input failure refuses publication. Recovery uses
   preserved preimages and an explicitly admitted corrective action; there is
   no automatic interpreter fallback or silent reactivation of the old body.

This remains the trusted invoking UID and quiescent owned installation boundary.
It does not claim an atomic two-path install, defend against hostile same-UID
replacement between digest and exec, or create OS-loader trust from shell code.
The accepted venue's trusted system binaries and absence of hostile loader
injection remain prerequisites. Parent-directory custody is part of the actual
receiving installation review, not inferred solely from a private leaf mode.

## Concrete startup qualification instrument

New `qualify-entrypoint-v1.sh` takes exact entrypoint, exact v7 wrapper, actual
Linux helper, helper digest, source revision and a fresh output directory. Its
SHA-256 is `54133c71017c48a3eba6a60c3def1ace545356b914a798be270d275c5dba5d79`.
It is inert until run in the existing approved Linux container. It verifies both
literal source hashes, copies the exact entrypoint to an owned executable file,
and invokes that file directly so the kernel applies its exact shebang.

Eleven cases cover clean success; BASH_ENV; ENV; an imported `exec` function;
hostile PATH; their combination; wrapper drift; wrapper symlink; missing wrapper;
helper drift; and attempted source-checkout wrapper placement. Startup canaries
must remain absent, exact expected exits and diagnostics must hold, HEAD must
remain fixed and actual index bytes must be identical before/after. It retains
all fixtures, input, outputs and index observations. No fixture reads a real
credential, alters the host, publishes, restarts a service or removes evidence.
Linux success will still require separate actual Darwin receiving acceptance.

Only Bash syntax, hashes and static source/diff checks ran during authoring. No
entrypoint, helper, startup canary or active hook was executed on the host.
