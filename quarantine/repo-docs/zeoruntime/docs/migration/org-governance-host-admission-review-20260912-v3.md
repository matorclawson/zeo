**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent org governance caller admission review v3

This follows [v2 product preflight review](org-governance-host-admission-review-20260912-v2.md)
and [v1 original findings](org-governance-host-admission-review-20260912-v1.md).
Reviewed private org source:
`4a3f3d601a4b4d92d116f0c3e87be6c18b6911cb`, comprising
`tools/hooks/pre-push-batch-v7.sh`,
`tools/stream-instruments/org-go-only-pre-push-v1/qualify-v3.sh`, and its
`REVIEW-v5-go-preflight.md`.
Reviewed product follow-ups `ad916b2` and `c79ae2a` are tests only.
A static diff confirms the helper and corpus production sources at the parent
freeze `856fd733d8e0f68b422240d87cccbd0906ffc812` are unchanged from the
v2-reviewed `291d2c8`; only the preflight test file differs in these packages.

**Verdict: no blocking source finding for the exact sanitized caller invocation
below, within the owned quiescent worktree boundary.** This does not approve
ambient shell startup or the future fixed-hook selection change. No host candidate
execution, build, test, installation, configuration change or push occurred in
this review. The parent reported its new frozen full gate about to run; this
document does not claim its result or a Darwin artifact digest.

## Startup, pin and ordering

The reviewed caller contract starts an absolute trusted /bin/bash through
/usr/bin/env with an empty environment plus explicit HOME, a fixed system PATH
and LC_ALL=C. This is the contract the isolated instrument actually invokes.
Use the reviewed immutable wrapper bytes and preserve Git's two remote arguments
and complete standard input. Do not infer this same boundary from a bare
shebang invocation in an arbitrary environment.

That distinction is concrete: v7 still has an env-based Bash shebang and invokes
uname and id before its helper-child environment is constructed. Sanitizing
only the Go child's Git variables cannot neutralize inherited shell startup
variables or interpreter-tool configuration. The bounded initial invocation
must provide sanitization from process start.

V7's only initial Git operations identify the actual repository root and plain
HEAD ref. Both use absolute /usr/bin/git with global/system config, prompts,
hooks/fsmonitor, replacements, lazy fetching and optional locks disabled.
No status or content comparison precedes pin verification and Go preflight.

The caller then validates canonical owned private pin root, bin directory and
fixed record; exact record schema and five newline-terminated fields; lowercase
digest/revision/base shapes; fixed helper path outside the source checkout;
owned private regular nonsymlink executable; and actual SHA256. It refuses
missing, extra or unterminated record content. It rechecks executable identity
before each semantic grade. The helper sees an explicit sanitized environment
and /dev/null stdin.

The revision field remains metadata validated by the trusted installer, not a
self-proving build attestation. The Principal must bind the independently received
artifact's actual digest, platform, source freeze and observed receipt before pin
creation. Stable trusted-UID ownership remains necessary between verification
and execution. No hostile same-UID atomicity is claimed.

After the first verified pin, `--preflight-only --root ROOT --head HEAD`
admits inputs. Normal range calls use the same fixed helper; public Check
performs preflight before and after semantic grading. The wrapper itself no
longer owns status admission. A final HEAD comparison follows each normal call.

## Standard-input and range binding

The loop consumes every complete newline-terminated ref record and refuses an
unterminated final record, extra fields and malformed full SHA1 values.
Only branch updates are admitted. Remote deletion, a non-HEAD local object,
tags and nonancestor ranges refuse. These are deliberate bounded caller
restrictions, not a claim of supporting every possible Git push operation.

The remote object from each record is the integration base. For a new branch,
the independently pinned initial base substitutes for the all-zero remote
object. The base must exist locally as a commit and be an ancestor of the
observed HEAD. No updated tracking ref or guessed upstream replaces the
receiver's supplied base. All rows must refer to the same observed checked-out
HEAD, while their remote branch names/bases may differ. The helper receives
the actual root/base/head as separate arguments, not a command string.

The two remote arguments are required but are not an authentication assertion
about a destination. Admission assumes actual Git-provided input or an explicitly
reviewed owned fixture. The wrapper does not contact, authenticate, fetch from,
or publish to that destination. Zero update rows produce zero semantic range
checks after input admission, consistent with no updates being requested.

## What the 27-case instrument proves when executed

The instrument requires Linux inside the isolated venue, refuses exposed forge/
SSH credentials, verifies the supplied executable digest, creates a fresh output
directory, and gives each case its own real repository, commits, HOME and private
helper installation. Fixture Git and the wrapper invocation use explicit
environments. The helper is copied from the received artifact, not rebuilt or
replaced with a mock by the instrument.

The expected exit and a concrete diagnostic must match in every case. Inputs,
full wrapper output and exit codes remain in case directories. The cases are:

| Group | Actual cases |
| --- | --- |
| Retained range and pin behavior | valid; existing-remote-range; base-debt; candidate-debt; git-replace-base; brief-collision; deletion; rename; dirty; missing-pin; wrong-pin; new-branch; multi-ref; non-head; malformed; unterminated |
| Added committed-input behavior | root-links; assume-unchanged; skip-worktree; governed-symlink; ignored-markdown; ignored-brief-directory; ignored-b2-directory; ignored-disposition; included-filter; nested-corpus; sparse-config |

The misleading tracking-ref case genuinely leaves the receiver's original base
in stdin. The replacement-base case creates an actual replacement commit whose
tree/debt equals the candidate. Hidden-index cases commit an invalid ruling then
supply valid-looking working bytes behind the index flag. The governed-symlink
case points at a real external canonical corpus. Ignored inputs are created
after the commit. The filter case adds a real included filter command after
fixture commits and requires its canary to remain absent. Multi-ref requires
the completed two-update output. These are actual process-level assertions,
not package-only calls or expectations generated by the helper itself.

The instrument currently checks HEAD unchanged after each case, but does not
compare index bytes. I requested a new immutable instrument revision or separate
isolated probe that records index SHA256 before and after the actual wrapper.
The source correctly disables optional index writes; observing the promised
no-write behavior closes the remaining evidence gap from v1 F1. This is a
qualification improvement, not a production-source blocker.

The two additional product tests are also substantive: one modifies an admitted
document from the output writer after semantic PASS output and requires public
Check's final preflight to fail; the other changes LF working bytes to CRLF under
a normalizing .gitattributes rule and requires raw-object mismatch. Neither test
changes production behavior. Neither is marked executed by this review.

## Receiving and activation remain distinct

Source approval supports the next bounded admission proposal after exact isolated
results and a received Darwin artifact are recorded. The immutable plan must bind
the parent freeze `856fd733d8e0f68b422240d87cccbd0906ffc812`, final wrapper and
instrument hashes, rather than silently claiming the worker's test-branch SHA is
the receiving build identity.

The fixed `.githooks/pre-push` at this org revision still selects v3 and starts
with ambient Git/Bash. A future activation must review its exact replacement,
including sanitized startup and preserved argument/stdin flow, before claiming
the selected hook has this caller boundary. This review approves no such live
delta and records no actual private-org transfer or remote push.

