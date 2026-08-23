# DuckTyper RunSpec production kernel design

**Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** ACTIVE

**Authority:** RULING-370 · **Contract:** RunSpec v1 / RunRecord v1 · **First adapter:** Episode

## Boundary and cut line

`dt` remains the command catalog and execution authority. A shared package owns
the serializable contract used by `dt`, Studio, and later automation. Studio
selects a catalog command plus typed values and renders that RunSpec; it does not
reproduce defaults, enums, recovery flags, or argv assembly.

P0E supports `mp4` and `ordered-deck` artifact classes so HUD and comic slides do
not require another contract. Only Episode receives a behavioral adapter in this
cut. Durable Development events exist in v1, but its broad UI follows the three
Production adapters.

## Canonical RunSpec

`RunSpecV1` contains:

```text
schemaVersion: 1
intent: production | diagnostic | gate
operation: catalog command name
resolvedArgv: ordered strings with every resolved flag/mode
resolvedModes: sorted string-keyed scalar map
prerequisites: ordered named checks
expectedStages: ordered stage ids
requiredArtifacts: MP4 requirement | ordered-deck requirement
outputClass: episode | hud | comic-slides | diagnostic | gate
workspace: repo identity, branch/detached state, full HEAD, base, merge-base, dirt
selectedInputs: repo-relative path + sha256, sorted by path
provider: absent or ProviderPlanV1
```

Canonical JSON is UTF-8 without insignificant whitespace, recursively sorts
object keys, and preserves array order. It rejects `undefined`, sparse arrays,
non-finite numbers, non-plain objects, duplicate selected paths/artifact ids, and
absolute or traversing paths. SHA-256 covers the exact bytes and is represented
as `sha256:<64 lowercase hex>`. Timestamps, elapsed time, run ids, response ids,
and observed costs belong only in RunRecord.

Catalog resolution accepts the live CLI catalog shape, validates typed values,
applies catalog defaults, emits flags in declaration order, and refuses unknowns
unless passthrough is explicit. CLI/Studio conformance compares canonical bytes.

## Workspace and dirt

Git context comes from Git commands, never `.git/HEAD`, so linked worktrees work.
It includes repo identity, branch or detached state, full HEAD, selected base,
merge-base, and every porcelain-v2 staged, unstaged, deleted, renamed, copied,
conflicted, and untracked entry.

Catalog-owned closure classifies each dirty path as `selected-content`, `engine`,
`cli`, `studio`, `renderer`, `package`, `lockfile`, `build-config`, `catalog`, or
`unclassified`. Production permits only selected-content whose exact current
bytes appear in `selectedInputs`; deleted/conflicted selected inputs refuse.
Diagnostic/Gate may use code dirt but stay tmp-only. Confirmation exposes the
complete dirty set and base/merge-base.

The machine-specific absolute worktree path is a RunRecord observation; portable
Git identity and facts that affect reproducibility remain in RunSpec.

## Append-only RunRecord and state machine

`RunRecordV1` has a header plus ordered events keyed to the RunSpec hash. Its
header names schema, run id, hash, canonical spec path, untrimmed full-log path,
and creation observation. Events have strictly increasing sequence, timestamp,
kind, and typed payload. Append validates the prefix plus new event; no API
updates or deletes an event.

Events cover lifecycle/stages, exact failure locus, cache/provider observations,
artifacts, structural validation, promotion, review package, operator verdict,
and distribution. The Production state machine is:

```text
QUEUED -> RUNNING_IN_TMP
RUNNING_IN_TMP -> MECHANICALLY_VALID | FAILED | CANCELLED
MECHANICALLY_VALID -> ATOMICALLY_PROMOTED_REVIEW_PENDING
ATOMICALLY_PROMOTED_REVIEW_PENDING -> ACCEPTED | REJECTED
ACCEPTED -> DISTRIBUTION_ENABLED
```

Diagnostic/Gate terminate as `MECHANICALLY_VALID_TMP`, `FAILED`, or `CANCELLED`
and cannot promote, accept/reject, or distribute. Verdict events require an
operator actor; system/agent self-acceptance fails validation. Studio may keep a
mutable query projection, but NDJSON and the full log remain canonical.

## Provider envelope

Optional `ProviderPlanV1` records operation/version, source count, unique source
hashes, cache hits, planned successful calls/cost, worst exposure, currency, hard
cap, and retry policy. Provider events retain request/response ids, confirmed
cost, uncertain billing, cache/mechanical dispositions, and semantic review.
Adapters must refuse calls without an approved plan/cap, above projected cap, or
beyond retry policy. The schema authorizes no call and does not block Episode
when absent.

## Staging, structural validation, promotion

Production stages the entire candidate beneath
`SA_Media/tmp/runs/<run-id>/candidate`; logs and review evidence occupy siblings.
Staging and final roots must share a volume; cross-device promotion refuses.

Episode validation requires every declared MP4, nonzero bytes, declared media
facts, manifest, complete argv including recovery modes, RunSpec hash, source
hashes, full HEAD/base/merge-base, and companion artifacts. Unexpected files are
classified into tmp evidence or refuse; nothing is swept into renders.

A complete RunRecord projection is written into the candidate, then one rename
promotes it to the timestamped renders destination without overwrite. Failed,
cancelled, partial, still-only, Diagnostic, and Gate runs create zero renders
entries. Promotion means `REVIEW_PENDING`; only ACCEPT enables distribution.

## Episode progress, failure, and review

The adapter emits declared stage transitions instead of relying only on console
regexes and preserves the untrimmed log. Available failure data records exact
stage, frame, media time, authored moment, invariant, exit/signal, and message;
unavailable fields stay explicit rather than silently reconstructed.

`SA_Media/tmp/runs/<run-id>/review` contains a full-duration contact sheet, named
and added probes, and a machine-readable index linking frames/times to the
promoted playable MP4. It carries no agent-authored verdict. The review surface
shows hash, exact argv/modes, Git context, selected hashes, structural facts,
full log, playable MP4, navigation, and operator ACCEPT/REJECT.

## CLI/Studio boundary and rollout

The shared package is UI-free and owns types, canonicalization, validation,
states, and catalog resolution. CLI adapters own repo/media discovery and
execution. Studio consumes the same adapter or serialized result. A fixture
asserts byte-identical Episode RunSpec JSON/hash from CLI and Studio paths.

Rollout order is shared kernel; context/dirt; Episode staging/validation/events/
review; CLI/Studio Episode conformance and minimal Production screen; HUD/comic
adapters; Development cockpit; provider UI. Legacy render directories remain
non-distributable unless independently represented and accepted.

## Test plan and must-NOTs

Focused tests cover canonical order/rejection/hash deltas, MP4/deck completeness,
provider caps, strict event sequence, legal transitions, agent self-accept
refusal, and Diagnostic promotion refusal. Context tests use temporary repos and
linked worktrees. Episode filesystem tests prove partial/cancelled/diagnostic
runs leave renders absent, complete sets rename once, destination/cross-volume
conditions fail closed, review remains tmp, and ACCEPT gates distribution.
Integration compares CLI/Studio bytes; final gate is `make verify-full`.

The implementation must never create UI-only semantics, silently reconstruct a
branch/flag, whitelist all content dirt, promote partial/diagnostic output,
equate promotion with ACCEPT, distribute before ACCEPT, retain only a trimmed
log, treat a contact sheet/provider success as semantic approval, exceed provider
cap/retry policy, or let Development preempt active Production.
