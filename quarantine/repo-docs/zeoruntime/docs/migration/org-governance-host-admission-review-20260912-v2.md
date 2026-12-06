**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent org governance host admission review v2

This is the product preflight follow-up to
[review v1](org-governance-host-admission-review-20260912-v1.md), preserving that
record. Reviewed product:
`291d2c8464ae665eeaeda8f1e8a188f91cfdbdec`, based on `12caaf64`.
Read the complete new preflight and tests, the gate delta, and the original
shared corpus and brief consumers. No candidate was executed, built or tested
on the host.

**Product source verdict: no blocking finding at this revision within the
Principal-owned, quiescent-worktree boundary.** The five v1 findings are closed
in the public helper's source path as detailed below. This is not an observed
behavioral receipt, installation approval or approval of the still-unfrozen v7
caller. The original v5 activation hold remains applicable to that old caller.

## Actual admission path

`Check` now calls `Preflight`, performs the original range/brief/corpus grade,
and calls `Preflight` again (`internal/orggovernance/gate.go:89`). Errors
propagate through the CLI. The private injectable `check` function remains
available to unit tests; exported Check and normal CLI execution do not bypass
admission. CLI `--preflight-only` accepts root/head, refuses a base, and reports
input admission without claiming a semantic governance grade.

`preflight.go:38` validates canonical checkout/root and full HEAD identity;
rejects external corpus environment overrides; reads effective included Git
configuration before object and status operations; inventories the original
HEAD tree; checks stage-zero index agreement and hidden flags; admits working
inputs; then checks status and HEAD. Unsupported tree types, including gitlinks,
are refused before a status operation can recurse into a submodule.

## Closure against the original findings

| Finding | Concrete source mechanism | Source judgment and test scope |
| --- | --- | --- |
| F1 object substitutions, network, index refresh | `preflight.go:423` uses absolute /usr/bin/git, an explicit environment, no replacements/lazy fetch/optional locks, disabled global/system config and hooks/fsmonitor; gate diff adds no-ext-diff/no-textconv. Promisor configuration refuses before tree reads. | Closed in the helper. Replace-ref and partial-clone fixtures are authored; no observed result asserted here. Caller bootstrap still needs independent review. |
| F2 hidden or noncommitted working bytes | `preflight.go:144` compares every original tree entry to stage-zero index data and rejects non-H flags. `:285` hashes regular file bytes using Git's blob header, without clean filters, and checks original object identity. Sparse configuration refuses. | Closed. Raw replacement, assume-unchanged, skip-worktree, staged-index and sparse fixtures cover independent counterexamples. Hash use is Git object equality, not a claim of signing authority. |
| F3 selected symlink or canonical-root redirection | `preflight.go:188` refuses symlinks except four explicit unconsumed root compatibility links; their link bytes must match HEAD. Every governed path must choose the committed root canonical marker rather than a nearer nested one. `:267` and `:285` refuse consumed symlink components/nonregular files. | Closed. Root-link acceptance, governed symlink, ignored directory symlink and nested-corpus cases are authored. The four links cannot serve as registry dispositions. |
| F4 ignored corpus, brief and policy inputs | Census traverses actual disk entries, checks every regular lowercase .md against original HEAD and proves expected committed Markdown is present. `:346` separately checks brief directory predicates and numeric brief entries, optional registry and each disposition, optional B2 TOML manifest and each target/sow directory predicate. | Closed for the traced consumers. Ignored Markdown, non-Markdown disposition, external/symlink disposition, brief directory entry, absent/present B2 target, ignored empty B2 target and ignored manifest cases are authored. |
| F5 executable local Git filters | Effective configuration query includes configuration includes and refuses clean/process/smudge definitions before status. The safe Git child drops ambient executable/configuration/trace injection. | Closed. Included-filter canary fixture checks refusal without marker creation. This review has not executed it. |

The corpus input census deliberately follows the actual consumer shape:
all lowercase .md documents except symlink entries and .git directories; canonical
revision Markdown; explicit authoring/BOOT Markdown globs; brief directory names;
registry/disposition inputs; and the B2 TOML/predicate inputs. Explicit globs cannot
silently follow a non-root symlink because census rejects it before grading.
Missing optional registry/manifest files are admitted only when absent from both
disk and the committed tree.

Directory checks compare disk predicates against directories derived from the
original tree. An ignored empty B2 target/sow directory cannot change a warning to
an error unnoticed. Invalid manifest bytes retain the grader's historical
malformed-manifest behavior after their committed identity is established.
No manifest instruction or ledger check text is executed.

The code is intentionally more restrictive than unrestricted legacy filesystem
reading: it refuses consumed external paths, hidden/sparse index states, gitlinks,
non-root symlinks and locally configured filters. An ignored non-input text file
is allowed. These are bounded input-admission restrictions, not deletion of those
features from the underlying generic corpus library.

## Remaining proof and caller boundary

The authored suite contains 23 scenario cases plus included-filter,
original-replacement-object and CLI admission-only tests. Existing gate tests
exercise shared corpus grading and brief/range behavior. Presence of these tests
is SOURCE_IMPLEMENTED; an exact isolated receipt is still required to claim
ISOLATED_PROVED. No earlier frozen binary inherits this new implementation.

I suggested an additional integration witness: an output writer changes an
admitted input after grading begins, and public Check must fail its final
preflight even when earlier output includes a PASS line. This would exercise the
already-visible post-grade wiring; it is not an additional source blocker.
The authoritative result is the completed invocation's exit, not a marker found
earlier in its output.

The preflight and later reads are observations under sole-writer custody, not an
atomic snapshot against a hostile process with the same UID. Source bytes,
configuration and admitted directories must remain stable through the call.
Internal hardening does not by itself qualify the shell that starts the binary,
the private pin installation, remote ref input, or future fixed-hook activation.

The next review must bind the final wrapper/instrument commits and exact received
Darwin helper digest to observed isolated receipts. It must confirm that pin
verification and safe startup precede the first helper invocation, that no
filter-capable status call precedes preflight, and that every actual range uses
the same admitted source and HEAD. No live hook or host configuration was changed
by this review.

