**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Independent release producer and workflow adoption review

Reviewed product producer commits `7298d97f0718934d41bf7058ec5a6faa4a249656`
and `2ab1c3b4eca6d8bbfcfedc443a06cda2d75eab6a`, workflow generators at
`149c616809f50b6a62104950acab4a8ea122d521`, and the review-driven download
correction `ce62f5bca2240bea0c17462e04c702c6a61e10c4`. This supplements the
caller review chain and `hosted-bootstrap-instrument-review-20260912-v1.md`.
All production changes, accompanying tests and source documents were read.
Actual org workflow preimages and the Go governance consumers were also traced.
No candidate build, test, executable, credential, signing or provider mutation
occurred. One anonymous read of pinned official action source supplied the
concrete download-layout evidence below.

Verdict: one functional producer/consumer wiring defect was found and corrected
in source. No additional blocking defect was found in this bounded revision.
Actual complete gates, release/receiving runs, org artifact transfer and workflow
adoption remain separately required. Rendering and repacking provide no installed
authority or approval to publish source.

## R6 — artifact-ID extraction did not match the consumer path

Both RenderReusable and RenderInnerReusable specified artifact-ids, then expected
executables directly beneath the configured download directory. The pinned
[download action source](https://github.com/actions/download-artifact/blob/d3f86a106a0bac45b974a628896c90dbdf5c8093/src/download-artifact.ts#L158)
sets its single-artifact condition only for a name selection; ID selection uses
an artifact-name subdirectory unless merge-multiple is enabled, even for one ID.
Thus the following direct-file checks would fail. The release receiving job
already used the correct explicit option.

`ce62f5b` adds merge-multiple true to both generated download steps, preserving
exact ID and executable digest selection. Added generator assertions prevent
omitting that option again. These are source/structural checks; an actual action
download remains part of hosted qualification. The independent root bootstrap
instrument prepopulates direct files and cannot prove the external action's
extraction behavior.

## Release producer and recipient data flow

The producer workflow uses a reviewed-source push namespace or manual trigger,
read-only contents permission, fixed action commits, hosted Linux jobs, no
protected environment or explicit secrets, and checkout without persisted
credentials. Its script checks exact clean source, Linux amd64 host, locked
module mode and the complete make verify gate before building zeo,
zeo-org-governance and the build-only repacker outside the checkout. Failed Git
status stops instead of masquerading as an empty clean result. Candidate work
still requires the independently admitted isolated execution venue.

Repack accepts bounded regular input bytes, requires amd64 ELF and matching clean
Go command/source/platform/CGO metadata for both runtime tools, then verifies the
fixed compressed vendor archive digest before reading tar members in memory.
It rejects noncanonical or duplicate names, links, oversized entries, missing or
empty executable and invalid gzip completion. No archive path is extracted.
The selected vendor bytes must also be amd64 ELF. These checks identify the
reviewed upstream archive; they do not reproduce or independently attest its build.

All input checks precede a new output directory. CopyBinary rechecks the actual
copied runtime bytes against their recorded digests and retains failure evidence
on mismatch. The payload has three direct regular executables plus provenance
and SHA256SUMS. The upstream and runtime notices are retained in hashed
provenance; a source test checks the embedded runtime notice against root LICENSE.
The repacker has no network, signing, approval, activation or credential interface.

The script runs sanitized version/help smoke commands. The real governance CLI
handles flag.ErrHelp as success, so its receiving help probe is a valid executable
control. A separate workflow job downloads the actual payload ID with flat
extraction, checks the five-file inventory and manifest digest, validates source
metadata, then executes all three received tools without checkout or inherited
command credentials. Producer and receiving logs are separate artifacts. The
passed manifest digest proves transport consistency with the reviewed producer;
it is not an independent verdict that the candidate implementation is safe.

Source tests cover bad archive identity/layout, symlinks, missing executable,
damaged gzip trailer, incorrect/duplicate build settings, no output on invalid
input, notice retention and failed Git status before work creation. No passing
receipt is claimed for those tests by this review. The author's separate anonymous
vendor-byte observation remains distinct from actual producer/recipient execution.

## Workflow replacement and mandatory floors

RenderWorkflowAdoption returns full proposed contents, before SHA256, after
SHA256 and Git blob OID. Empty before hashes mean required absence. Duplicate or
wrong hashes, aliases/duplicate YAML keys and unknown job sets refuse. The actual
trusted publisher must compare these against current repository preimages and
independently admit resulting workflow identities. Caller-provided matching hashes
alone are not source-publication authority.

Runtime adoption replaces the generic Go alias with an immutable push-only inner
wrapper. That reusable checks exact candidate checkout and integration ancestry,
uses a pinned Go toolchain and invokes make verify. The existing macos-unit1 job
steps remain independent, its selector is removed, and signed proof branches are
added to its push triggers. Existing changed-governance execution is renamed
zeo-governance; the manual deep job node is preserved. The tests compare the deep
node against frozen prior data and check the native command/proof-ref trigger.

Org adoption replaces actual legacy Python/uv workflow calls with an immutable
push inner and retains the explicit manual deep entry. The org reusable obtains
hash-pinned zeo and zeo-org-governance outside the corpus checkout. The real helper
invokes committed-input preflight before and after exact base/head range grading,
including append-only changed paths and brief-number checks. Deep mode adds real
corpus-wide collision checking and a strict changed-file batch, followed by
preflight again. ChangedGovernance refuses governed deletion/rename and unsafe
newline/tab paths; it does not silently filter missing files. Commit-check treats
claim command text as metadata, not an instruction to execute it.

Candidate inner workflows receive only repository read permissions, no coordinator
reader/proof/publisher secrets, and checkout does not persist credentials. Org
artifact selection explicitly requires the same repository. Reusable workflow
contexts and executed source/job identity must be recorded from actual runs; the
renderer does not infer accepted contexts from display names.

## Remaining concrete bootstrap obligations

The org still needs an independently reviewed same-repository producer or exact
payload mirror with its own observed run/artifact IDs. The runtime producer does
not implement that transfer, and candidate inner code must not receive the
coordinator's cross-repository reader credential to bypass it. Real artifact IDs,
raw executable digests, successful complete producer/receiving receipts, hosted
action behavior and protected bootstrap credentials remain required. Artifacts
expire; missing/expired evidence cannot become latest-artifact fallback or new
genesis. Actual source publication must preserve exact preimages and admission
bindings. No active workflow replacement or installed authority change is claimed.
