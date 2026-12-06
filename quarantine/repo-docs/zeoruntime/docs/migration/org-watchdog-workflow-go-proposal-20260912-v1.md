**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD

Source implementation is ready for independent review and isolated qualification.
No workflow was activated and no candidate code was executed on the host.

The Principal commissioned this bounded continuation of SOW50. It adds a pure
watchdog workflow proposal and separate single-file adoption surface to the
existing `zeo-cutover` executable. The implementation base is product
`6bf7096bf4d596708907b656ba8b852e5e877c79`. The existing two-file adoption and
protected publisher contracts remain intact. Root owns integration, qualification,
the actual mirror/bootstrap inputs, and any subsequent publication.

The commands are:

```text
zeo-cutover ci render-watchdog --spec FILE --spec-sha256 DIGEST
zeo-cutover ci adopt-watchdog --spec FILE --spec-sha256 DIGEST
```

The first consumes an existing `InnerDeployment` JSON object and emits YAML.
It requires schema `zeo.ci-policy-inner/v1`, role `org`, exact checkout/download
action commits, a positive artifact and producer run ID in the same repository,
and the two qualified executable SHA256 values. It invokes `RenderInnerReusable`
and takes that renderer's actual checkout, artifact download and binary validation
steps from the parsed result. It does not create a second qualification algorithm.
No artifact/run ID, mirror credential, or deployed admission is invented here.

The second consumes this shape:

```text
{
  "schema": "zeo.ci-policy-watchdog-adoption/v1",
  "deployment": <the reviewed InnerDeployment object>,
  "preimage": {
    "path": ".github/workflows/seat-watchdog-fixtures.yml",
    "sha256": <exact reviewed original digest>,
    "content": <complete original workflow text>
  }
}
```

It emits a one-element `WorkflowReplacement` array, with original SHA256, new
SHA256, new Git blob OID and complete replacement bytes. The sole recognized
preimage is SHA256
`b0ee66acfcef47830fa1e24fe0187d3ffa08018e97cb2ca80f4e6bae67144dfe`, Git blob
`0df8b627466801403fcb4eaba7c12b2f2d8b9037`.
The neutral YAML fixture is an exact byte copy of the reviewed private org
workflow, retained as test data under `internal/cipolicygate/testdata/watchdog/`.
It contains historical invocation text, not an executable language implementation.
Changed jobs, steps, selectors, events or even otherwise unreviewed byte changes
cannot obtain adoption by merely recomputing a caller-supplied hash. There is no
force switch. A future preimage requires another reviewed implementation revision.

The new workflow retains the original workflow/job name `seat-watchdog-fixtures`,
PR event types, path filters, main-push trigger, concurrency, draft guard,
`vars.ZEO_CI_PROVIDER != 'local'` selector, `ubuntu-slim` runner and ten-minute
timeout. This is the third check context; it is not silently folded into the other
two governance workflows. Added token permissions are read-only Actions and
Contents, used by the existing artifact download action. Checkout persists no
credential and binds `github.sha`. Source repository/HEAD/cleanliness are checked
before the downloaded executables run and HEAD/cleanliness are checked again in
an always-running final step. Downloaded tools and fixture logs live in runner
temporary storage, outside the source tree.

The actual qualified `zeo org-tools watchdog selftest` must exit zero, produce no
stderr, produce exactly 35 distinct `PASS` labels, then exactly one summary:
`35 fixture cases, 0 failures; no live observers, providers or models`.
Unknown, failed, duplicated, missing or trailing lines refuse. This count and
summary are grounded in the actual `internal/orgwatchdog/selftest.go` at the
implementation base, not in help text. The Principal approved the numeric contract;
the renderer does not dictate future individual case names.

The separate actual `zeo org-tools watchdog sweep --state-file <absent-path>`
intentionally omits `--dry-run`. Passing requires exit 2, byte-empty stdout and
the exact diagnostic `watchdog: refused: sweep requires --dry-run; no live runtime
injection or service load` followed by one newline. A generic failure, absent-file
failure, missing executable, success exit, extra diagnostic or output is red.
Both steps print captured stdout/stderr before evaluating their proof predicates.

The CLI loads at most one MiB through the opened regular file descriptor, checks
its identity against the inspected leaf and requires the exact input digest.
It rejects symlink leaves, malformed/unknown/trailing JSON and duplicate keys,
including escaped equivalents. No live admission is loaded on this pure route;
there are no signing, provider, credential-selection, output-file or force flags.
Output is proposal data on stdout. Protected publication must still independently
authorize the exact source, original bytes and resulting workflow blob.

Eight new top-level tests are authored, not yet executed:

- Workflow controls compare against the independent original YAML and all three
  artifact steps compare against the existing renderer's parsed result.
- Qualification negatives cover role/schema, cross-repository artifact identity,
  missing run/artifact/digests/action commits and injected repository text.
- Adoption negatives cover other paths/hashes/schema and changed guards/jobs/steps
  or duplicated YAML keys; replacement Git blob framing is computed independently.
- Actual rendered YAML scripts execute against inert executable fixtures. Independent
  positive output and 14 refusal variants test the shell acceptance predicates.
- Actual Go watchdog `Run` output and typed refusal feed those same rendered scripts,
  checking the implemented consumer's count, summary and diagnostic contract.
- Actual CLI dispatcher renders without live admission; malformed/pin/symlink/flag
  controls refuse and adoption emits only data, including output-error propagation.

The intended isolated qualification is the full `internal/cipolicygate`,
`cmd/zeo-cutover` and `internal/orgwatchdog` test packages, followed by the root's
integration gate. Locally only source inspection, gofmt, exact fixture hashing
and `git diff --check` were performed. A future green isolated receipt will prove
those cases at its named source; it will not establish an actual same-repository
artifact mirror, a hosted run, protected publication, or retirement of the active
legacy workflow. Those remain separate admission and receiving steps.
