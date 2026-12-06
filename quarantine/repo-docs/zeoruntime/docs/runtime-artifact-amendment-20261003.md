# Runtime artifact and upgrade preparation, 2026-10-03

Council review in org-zeroemployeeorg #763, comment 5971768266, requests a
qualified build amendment and correction of the r3 upgrade procedure. POMAR's
comment 5971825506 on #764 confirms that its installed service has no adopted
end-to-end runtime artifact production, export, transfer or self-deploy route.
CI-1 and CI-4 are complete; this does not reopen them.

This tooling change does not adopt a build policy, use the code signer, install
a binary, change a host account, restart production or grant runtime admission.
Council follow-up on 2026-10-04 (#763, comment 5975836557) withdraws the
older 9b2b9a4e target, which lacks the four-check readback implementation.
The runtime target is now e7ef3dd0e3c2a351c658d019afb456e1d0516fb3, with first
parent 56e97040636737d5631cde2979dac382f91546cd. The tooling revision is separate.
Earlier runtime and admission receipts remain historical evidence.

## Separate artifact policy

`bridge-RT-artifact-20261003` is independent of the R-41 verification exception.
Only corrected plan `rt-artifact-e7ef3dd0-20261004-v2` can select it. Shape validation binds
the exact source, first parent, command, Mac-mini/rodbot UID501, CGO-disabled
Darwin arm64 output (64 MiB), and expiry 2026-10-04 17:00 UTC. There is no
automatic renewal. The command first checks Go formatting, propagating formatter
execution failures, then runs the full `make verify` release check
against origin/main, established from the verified first parent. It then builds
and logs the artifact's digest, Go metadata and version, and checks clean source.
`make` resolves to the pinned GNU Make, including recursive recipes.

The plan digest binds tool realpaths and SHA-256 pins (Go, Git, GNU Make, Node, gofmt),
both external volume identities and ownership, the shared host-lock path and
SHA-256, load admission 0.67/core, private caches and temporary directories,
existing receipt-authority location and public-key digest, and explicit
acceptance of the existing same-UID exposure. Removing credential environment
variables does not prevent candidate code from reading files available to
rodbot. Policy adoption must accept that limitation; this is not sandboxing.

Source and retained evidence use AIPEMedia1/code. Scratch, module/build caches
and execution temporary files use ZeoWork/tmp. The dedicated staging root is
limited to 2 GiB total logical file bytes, scratch to 8 GiB, with 16 GiB free
required on each volume. The 500 ms abort guard covers source setup and build,
including caches; it reports observed peaks, rejects unknown measurements and
cancels only its owned command on excess. This is a sampled guard: overshoot
between samples is possible, and these are not filesystem quotas. It measures
all bytes in the dedicated roots, including pre-existing attempts. No automatic
eviction makes space. Adoption must accept those enforcement semantics.

The existing receipt key stays at its existing authority root. Missing or
substituted keys fail; this route does not generate or copy a key. Retained
receipts are bound to that public identity, source/base, plan and log. The
controller verifies artifact size, regular-file identity, clean Go metadata
and stable bytes, then retains the artifact privately. Extraction verifies the
signed log and retained byte digest again, refuses overwrite and stays inside
the adopted staging root. Unknown command outcomes retain scratch and are
never automatically rerun. Colima is not started or retired by this route.

The artifact-only configuration schema is `zeo.ci-artifact-build/v1`, accepted
only by `zeo ci deploy build`; it has no watcher/deployment jobs or slots. Its
default operation stages unsigned bytes. `--sign-staged` is a distinct operation
that requires an existing stage and rechecks its signed-log binding before
using the existing macOS signer. Missing stages never trigger a build. Actual
use of that operation requires Rod's separate signing authorization. It grants
no installation, repin, restart or admission authority.

## Read-only upgrade boundary and r4

The superseded four-tool packet omitted `gofmt`. Its execution exposed a
Makefile defect: testing command-substitution output for emptiness ignored the
formatter's exit status. A green receipt from that attempt does not establish
that formatting ran. Preserve that policy, request, log and any output as
historical evidence; do not replace their installed plan or reuse their verdict
for the corrected build. V2 adds the pinned formatter and an explicit check
before the older runtime's Makefile. Current Makefile recipes also propagate
formatter failures. The corrected policy needs its own Operator adoption and
fresh execution; implementation alone grants neither.

`zeo host upgrade-inspect --phase loaded --head FULL_SHA` validates root-owned
launch configuration and binary chains, exact account/arguments/environment,
the launchd PID, kernel birth/executable/UID/parent, both socket peers and the
serving source identity over the same authenticated connection. It inspects
existing lifecycle journals and every recorded actor process incarnation.
It then re-observes the launchd PID and kernel incarnation before returning;
a replacement or unknown final observation cannot produce a loaded report.
Active/provisional endpoints, unreleased runs, any production admission or
reservation entry, living descendants and unreadable evidence hold the upgrade.
No store constructor, custody release, account change or service action runs.

For `--phase stopped`, the prior loaded report arrives on stdin. Launch absence
alone is insufficient: the exact recorded incarnation must have departed, its
process group and the runtime UID inventory must be empty, and custody and
admissions must be inspected again. Unknown observations fail closed. The helper
does not claim to prove the absence of arbitrary unrecorded other-UID detached
processes; any such known writer needs separate resolution.

The review-only shell procedure in `scripts/zrt-upgrade-r4-review.sh` requires
unfilled signed-artifact and independently qualified inspector bindings. The
inspector needs Operator-reviewed root-owned staging; it is not the runtime
installation input. The procedure captures predecessor identity before stop,
rechecks departure/custody before preservation and replacement, verifies old
and new bytes/signatures, and checks the serving identity across readbacks.
An already-installed new build is verification-only. After a new runtime has
started, failed health checks can stop it only with an established identity;
both the predecessor stop and failed-new stop require a fresh loaded report
matching the captured report immediately before bootout. Changed or unknown
identity holds without signalling. These are point-in-time observations:
launchd has no conditional bootout bound to a process incarnation, so the
Operator's window must exclude other writers to this job through the stop.
there is no automatic downgrade. Current store-write compatibility and fencing
assessment is required even when zeo.prev is preserved. Pre-install failures
say the old runtime restarted only after verified restart. Interruptions retain
staging and emit a reconciliation-required stage; they do not blindly restart.

Focused tests exercise changed control pins, substituted receipt authority,
fresh signatures at the wrong source/base, budget breach including cache growth,
unsafe artifact bytes, missing/changed signing stages, unbound socket responders,
old serving builds, unknown departure, retained descendants and admissions.
Controlled r4 fixtures use synthetic accounts, launchd and files only; they are
failure-path qualification, not production readback or provider messaging proof.
The exact committed tooling head still needs the full release gate before use.
The separately qualified inspector may retain its 422cd1ed identity; rebinding
the runtime does not qualify or replace an inspector. The authority fingerprint
and Operator adoption remain required. This change does not read the receipt
key or execute artifact preparation.
