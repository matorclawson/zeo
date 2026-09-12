**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Inactive Go-only org pre-push companion

The active org entry point remains `.githooks/pre-push`, which executes
`tools/hooks/pre-push-batch-v3.sh`. No installed hook, client configuration,
service or tool pin was changed. The selected new companion is
`tools/hooks/pre-push-batch-v5.sh`; v4 is an unexecuted draft superseded by v5's
explicit incomplete-input rejection and home-owner check. Neither is activated.

The prior active v3 directly invokes
`python3 tools/brief-registry/check_brief_numbers.py`, then chooses `zeo` or an
uv-tool fallback. Its diff selection guesses upstream or origin/main, which can
miss an earlier invalid commit when the receiver's actual old commit differs
from the local tracking ref. The selected v5 removes both execution dependencies
and consumes Git's actual pre-push input rows.

## Existing Go owner and data flow

Product `cmd/zeo-org-governance/main.go` invokes `orggovernance.Run`, which parses
`--root`, `--base` and `--head` and calls `Check` in
`internal/orggovernance/gate.go`. That function verifies full commit IDs, base
ancestry and checked-out HEAD; selects all changed governed paths through the
NUL-delimited rename-aware diff; refuses governed deletions/renames; reads debt
exemptions from the base commit; calls `BriefFindings`; then invokes the shared
`corpus.Run` validator in one complete changed-path batch. `briefs.go` owns the
actual brief-number collision, exact reconciliation and stale-registry checks.
Implementation originated in product `a02ec9b`, with fixture correction
`a636b1e`. The shell companion duplicates none of those governance algorithms.

The helper reads working files after checking HEAD. Therefore this companion
requires a clean checkout before and after invocation and verifies HEAD again
afterward. It does not claim immutable snapshot semantics against hostile
same-UID concurrent mutation. Quiescent owned repositories and the trusted
installer/UID boundary are required for receiving acceptance. Git observations
and the helper's child Git commands receive a sanitized environment with
system/global Git configuration disabled and explicit `core.hooksPath=/dev/null`
and `core.fsmonitor=false`; these read-only observations must not execute a
candidate's configured filesystem monitor or Git hook.

## Independently received helper pin

The companion reads only
`$HOME/.local/share/zeo/org-governance-hook-v1/pin-v1.txt`. The parent directory
must be canonical, owned by the invoking user and mode0700; the regular nonsymlink
record must be owned mode0600. It has exactly five newline-terminated lines:

```text
zeo.org-governance-hook/v1
/ABSOLUTE/ACTUAL/HOME/.local/share/zeo/org-governance-hook-v1/bin/zeo-org-governance
FULL_HELPER_SHA256
FULL_CLEAN_HELPER_SOURCE_REVISION
FULL_REVIEWED_INITIAL_INTEGRATION_BASE_COMMIT
```

The executable path must equal the actual HOME-derived fixed path, outside the
checked-out org, under an owned private `bin` directory. It must be a regular
nonsymlink owned mode0700 executable with the independently reviewed SHA-256.
The companion checks the digest initially and before each invocation. There is
no PATH-based helper lookup, package installation, network download, source build
or interpreter fallback. This private pin is an installation precondition, not
an automatically generated approval. The source field records provenance;
Principal must independently verify the received Go command/platform/build
metadata before constructing this record. A matching hash alone does not prove
the recorded source field, code-signing status or receiving qualification.

An existing branch uses the remote OID provided by Git as its base. A new branch
has an all-zero remote OID, so it uses the separately reviewed integration-base
commit from this immutable record. That commit must exist locally and be an
ancestor of the pushed HEAD. The companion does not silently fetch or substitute
an arbitrary newer tracking ref. Replacing the reviewed base requires a new
installation/preimage review; it is not candidate-owned debt policy.

## Explicit supported range and refusal boundaries

Every accepted row must be an explicit branch update whose local OID equals the
checked-out full HEAD. Multiple branch destinations pointing to that same HEAD
are independently checked against their actual remote bases. Remote ref deletion,
tag updates, non-HEAD local refs, missing bases, non-ancestor updates, malformed
or unterminated input, dirty worktrees and changed helper pins refuse.

The original hook could produce an unrelated HEAD-based green for non-HEAD or
mixed-ref pushes; this replacement does not claim that as coverage. Acceptance
of those additional push classes would require a separately reviewed immutable
snapshot adapter in the existing helper or an explicit Principal disposition.
No temporary clone/controller or duplicate governance implementation was added
unilaterally. This boundary must be accepted before activation. A refusal is not
permission to bypass the gate or to use the old interpreter path.

No new publisher identity, remote repository policy, signature exception or
direct-push authority is created here. Receiving adoption must preserve the
org's actual authorized publication contract. The runtime main checkout's old
hooks and the migration candidate's Go-only hooks are separate files and are
not modified by this org companion.

## Concrete isolated qualification

`qualify-v1.sh` takes exactly five arguments: absolute selected companion,
independently received Linux helper artifact, its exact SHA-256, complete source
revision, and a fresh absolute output directory with an existing canonical parent.
It requires Linux inside the existing approved container, no forge/agent
environment, and existing system Git/coreutils/Bash. It installs nothing outside
its exclusively created fixture roots and makes no network request. The fixture
HOME is scoped to child processes; production home/identity is not impersonated.

It copies the real supplied artifact into each fixture's private pin, creates
actual Git commits, and invokes the actual selected companion using exact
pre-push stdin. It preserves every input, log, exit status and fixture; no cleanup
removes evidence. Expected documents and failure diagnostics follow the frozen
ruling and brief contracts rather than a test-generated validator oracle.

| Case | Required result |
| --- | --- |
| Valid committed ruling | Real brief/governance helper returns success. |
| Receiver behind misleading tracking ref | Earlier invalid pushed ruling fails despite tracking-ref alignment with an intermediate commit. |
| Base-owned known debt | Base exemption permits the historical invalid path; zero newly graded paths. |
| Candidate-added debt | Candidate cannot exempt its new invalid ruling. |
| Brief collision | Duplicate numeric brief IDs fail the actual Go brief gate. |
| Governed deletion and rename | Both fail the shared append-only check. |
| Dirty checkout | Refuses before grading working bytes. |
| Missing or wrong helper pin | Refuses without selecting another implementation. |
| New branch | Uses the explicitly pinned integration base. |
| Multiple destinations at same HEAD | Both actual input rows are graded. |
| Non-HEAD ref | Refuses an unqualified range. |
| Malformed and unterminated input | Both refuse rather than report an empty successful push. |

This is fifteen cases. Only `/bin/bash -n` and whitespace checks were run during
authoring; no script, helper, candidate or hook was executed on the host. Principal
must run this exact instrument in the approved isolated venue with the qualified
helper, read the complete log and retain the artifact/source/request bindings.
The instrument header correctly says `proven-at: PENDING`; it is not an accepted
proof until a versioned result record supplies that evidence.

## Receiving adoption remains separate

After source and actual-range proof pass, independently inspect the received
Darwin helper and its signatures/metadata, choose the approved base and create
the private pin through the bounded trusted installation route. Prepare the
fixed-hook delta from the exact observed `.githooks/pre-push` preimage to select
v5, preserving original argv/stdin and existing required guards. Review its
before/after bytes, qualify actual receiving hook invocation and failure cases,
then activate only that admitted change. The active v3 and its interpreter
closure remain unchanged until that point. Archive/retirement follows actual
selected-path replacement acceptance; source presence alone closes no gate.
