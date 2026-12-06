**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent retirement helper binding review v1

Reviewed full five-file change
`ea1bf2a36f88bdb34730aaf5aaad754629c0a2b6` against exact base `c1c1ec1`
in the commissioned retirement-binding worktree. Descended the unchanged
receipt verification, artifact writer, VM transport, guest-helper invocation,
and guest cleanup retry path. No host candidate build/test/execution, guest
action, worker-file edit or push occurred.

**Verdict: no blocking source finding for the Principal's scoped retirement
migration.** The historical unfinished unbound-intent edge below is an explicit
refusal accepted by the Principal after target inventory, not a silently
supported migration state. This is a source verdict; isolated proof and actual
retirement are still separate steps. Principal reports SOW33 implementation
admission committed at org `4aa465f5`.

## Plan and receipt authority

`RetirementHelper` is a separate path/digest value, not a Plan amendment
(`internal/localci/retirement_binding.go:11`). Its validation reuses the existing
absolute clean helper path, exact basename and SHA256 rules, including refusal
of a zeo-ci-jobs path component.

`resolveRetirementHelper` at line24 makes existing plan pins authoritative.
A supplied different helper refuses; a matching helper uses the plan authority
and preserves the old intent/completion shape. Only a plan with both original
helper fields absent can use a separate explicit helper. No assignment writes
a helper into the original Plan.

`retirement.go:40` first requires a verified terminal receipt, acquires the
existing request run.lock exclusively and nonblocking, then rereads the receipt
under that lock. This uses the same exclusion file as run and recovery. It reads
the corresponding original plan again and requires its digest to equal the
signed receipt's PlanDigest before recording intent or reaching guest effects.

`Store.Receipt` (`store.go:211`) validates the saved request, original plan,
receipt signature/bindings and original log digest/length. Recovery receipts
additionally verify their original evidence chain (`recovery.go:102`).
The new helper reference bypasses none of those checks and does not sign or
reissue an execution receipt. Unknown/nonterminal or altered evidence refuses.

The new preservation test captures actual plan, request, receipt, source bundle
and output-log bytes before binding; checks them unchanged after failed attempt,
successful retry and replay; and re-verifies the signed receipt. Its callback
also requires the original Plan and Receipt digests. Historical Retirement JSON
without a separate helper remains byte-identical because the new pointer field
is omitted when nil.

## Durable intent, retry and replay

Before cleanup, `retirement.go:102` serializes the request/receipt digest and,
only for a separate authority, the exact helper into retirement-intent.json.
The common artifact writer (`terminalactivation/restoration.go:97`) writes and
syncs a private temporary file, publishes by exclusive hard link, admits an
existing destination only with identical bytes, and syncs the parent directory.
It does not overwrite an existing different pin.

A cleanup error leaves that intent and no completion. An explicitly repeated
same helper can retry; a changed helper conflicts before guest invocation.
An unfinished separately bound attempt requires the same explicit pair again;
omitting the helper on an unpinned plan refuses rather than inferring a new
authority. Once cleanup succeeds, completion records the helper and receipt
digest. The existing completion path validates identity, timestamp, current
verified receipt digest and matching intent before returning without execution.

A completion with a separate helper can replay with no supplied helper or the
same helper. A different helper refuses. A historical completion without helper
cannot attest a newly supplied different pin. Historical completed records that
predate an intent still replay without guest execution when no new authority is
claimed. The paired intent/completion checks detect the single-record alteration
and missing-intent cases covered by the new tests. These private records are not
new cryptographic signatures against coordinated hostile-UID rewriting.

The original guest helper treats an already absent job as complete after guest
confinement and parent checks; otherwise its durable request/source/outcome
marker supports repeating interrupted cleanup. The host binding does not change
that existing guest protocol.

## Explicit legacy edge and Principal disposition

An unfinished historical retirement-intent.json containing only request_id and
receipt_digest under an originally unpinned plan cannot accept a separate helper
through this API. Adding retirement_helper would change immutable intent bytes,
so publication returns an artifact conflict before guest effects. The patch
preserves authority by refusing; it does not create an alternate binding artifact
or silently rewrite the old intent.

I raised this exact path during review. The Principal reports a fresh inventory
of the migration root's44 jobs found one retirement intent, request prefix
`1cedb949`, with completion present and an originally pinned helper prefix
`7fa296ce`; no unfinished historical unbound intent exists in the target set.
The Principal explicitly accepted refusal for that legacy edge. Encountering
such an intent elsewhere requires separately authorized recovery that preserves
the original evidence; deleting or rewriting the old intent is not an admitted
caller remedy. Completed historical replay remains supported.

## Guest executable and CLI trace

`retireGuestWithHelper` (`retirement.go:137`) validates the unchanged original
plan/Colima reference and the resolved helper, then validates request ID, source
digest and exit-code range. The original 180-second guest-operation bound remains.
The helper fields are separate VM command arguments; the original plan is passed
unchanged, including its executor/profile. Receipt values are positional data,
not text interpolated into the shell program.

The unchanged literal `retireGuestScript` opens helper FD3, hashes
/proc/self/fd/3, and executes that same descriptor with retire/request/source/code
arguments. An ordinary atomic installer rename cannot change the held inode.
This is not a claim against an unrestricted writer modifying that inode in place.
The transport fixture really invokes this script and helper executable through
/proc, while replacing VM transport with an inert local stand-in.

New helper-invocation cases verify success and no effects for missing, changed,
symlinked, nonexecutable or digest-mismatched helpers, invalid receipt arguments
and conflicting plan pins. They also require the original Plan digest unchanged.
No new free-form command, guest installation or fallback interpreter is introduced.

`cmd/zeo/ci_local.go:28` adds the binary/SHA flags. Flag presence is detected
even for explicit empty values; either supplied flag requires both nonempty
values and the retire verb. Invalid combinations refuse before creating a Store
or performing another subcommand. Valid retire pairs dispatch to RetireWithHelper;
the old no-flag path remains Retire. CLI tests assert both the refusal identity
and absence of newly created runtime state.

## Proof boundary and next action

The new tests cover frozen retries, byte preservation, evidence corruption,
run-lock refusal, altered completion/intent pins, historical JSON, matching plan
authority, failed terminal outcomes, actual helper arguments and CLI routing.
They have been read as authored tests, not claimed as executed by this reviewer.

An optional stronger same-descriptor witness could atomically replace the helper
pathname after hashing and require execution of the original held bytes. The
existing test executes the actual descriptor path but does not force that race.
I reported this as a qualification improvement, not a source blocker: the
same-FD implementation itself is unchanged and correctly wired.

Next steps are the Principal's exact-source isolated gate and finite receiving
admission, followed by actual targeted retirement and preserved host evidence.
Neither source review nor test presence alone marks any guest job retired.

