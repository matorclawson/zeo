**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — inactive candidate, qualification and adoption pending

This is the Principal-commissioned Makefile continuation of runtime-go-only SOW50.
The candidate is `tools/corpus-verify/org-go-makefile-v1.mk`. It is a replacement
proposal, not an include file; do not load it together with the active Makefile.
No active Makefile, selected hook, installed PATH, workflow or historical file is
changed by this preparation. No Go implementation is copied into org.

The original org observation is clean source
`cec8c698cd23860d76aa1d0b7af3d56671192191`. The exact active Makefile preimage is
SHA256 `5375fda6bc6a406ef27ee5887accdc17237e50efe8e193dff53ac73ddbed4422`,
Git blob `c179a8010b8a8228bf349bb4c48dc73b0b8a306a`. The companion
`org-go-makefile-v1.patch` records the complete proposed replacement diff against
those bytes. Any mismatch at adoption is a refusal requiring new review, not a
reason to apply the patch with offsets or force.

The runtime source consulted for command wiring is
`220c9d899d431b7dc2c34c379020d46b15ac945e`, in the runtime-owned integration tree.
This is a source observation, not a qualification claim. The Go version contract
is `cmd/zeo/migrated.go` plus `internal/buildidentity/buildidentity.go`: one JSON
object with `language: go` and `source.runtime_release_sha`,
`source.build_identity_available`, and `source.build_identity_modified`.
The dispatcher calls the actual brief, doctrine, SOW mirror, registry and watchdog
packages. It also preserves their already-emitted typed errors without duplicating
diagnostics at the top-level main route.

Three environment inputs are mandatory and checked before candidate execution:

- `ZEO`: absolute, executable regular binary, not a symlink leaf. There is no
  `zeo` PATH default and no interpreter or package-runner fallback.
- `ZEO_EXPECTED_SHA256`: exact independently qualified binary digest, 64 lowercase
  hex characters. The candidate checks it and an ELF/Mach-O magic before execution.
- `ZEO_RUNTIME_SOURCE`: explicit canonical absolute runtime Git root, with clean
  status including untracked files, full HEAD SHA and Go/module/Makefile inputs.

Git reads replace the inherited Git configuration environment, disable replace
objects, lazy fetch, optional locks, hooks and fsmonitor. After source checks, the
binary's actual `--version --json` result must be exactly one JSON object with Go
language, available and unmodified build identity, and the same source HEAD.
Existing bootstrap tools include `jq`, Git and a SHA256 reader; no dependency is
installed by this Makefile. The Go toolchain and formatter must already be present,
and `GOTOOLCHAIN=local` prevents automatic toolchain selection/download.

These checks bind the selected qualified artifact to the selected source. They
are not a new host execution admission, a substitute for source qualification,
or a defense against an unrestricted concurrent writer of those trusted inputs.
The outer admitted worker owns isolation and quiescent artifact/source custody.
Format, lint, compilation and tests remain isolated-worker actions. There is no
environment variable whose mere presence claims that isolation was proved.

Each executable target depends on `verify-environment`. The umbrella is serial,
including under `make -j`, and repeats the identity check before reporting green.
The separate targets remain useful for diagnostics but do not bypass admission.
The retained and retired obligations are explicit:

| Original gate | Candidate obligation |
| --- | --- |
| Environment requires interpreter, test runner and ambient zeo | Explicit qualified Go binary/source contract above |
| Format/lint/typecheck print NOT CONFIGURED | Delegate to the runtime's existing `format-check`, `lint`, `typecheck` targets |
| `syntax-check` compiles every file under tools | Compatibility target depends on actual runtime Go `typecheck`; blanket historical-instrument compilation is retired by Principal disposition |
| Brief fixture file and working-tree brief checker | `internal/orgbriefcheck` and `internal/orggovernance` tests; actual `zeo org-tools brief-check .` |
| Doctrine fixtures and working-tree doctrine checker | `internal/doctrinecheck` and `internal/physicalpath` tests; actual `zeo org-tools doctrine-check .` |
| Changed-governance parser, batching and history cases | `internal/orggovernance`, `internal/corpus`, `internal/cipolicygate`, `cmd/zeo-cutover` tests |
| Registry membership/presence fixtures | `internal/orgseatregistry` tests plus actual `zeo org-tools registry selftest` |
| Watchdog and rotation fixtures | `internal/orgwatchdog` tests plus actual `zeo org-tools watchdog selftest` |
| Envelope and SOW mirror selftests | `internal/tooling`, `internal/sowmirror` tests plus actual `zeo envelope --self-test` and `zeo org-tools sow-mirror --selftest` |
| Real public command integration | `cmd/zeo` and `cmd/zeo-cutover` tests |
| Full corpus check | Actual `zeo --commit-check-corpus --root <current physical org root>` |
| Changed document doctor | Actual `zeo doctor --changed` from the org working tree |

The exact test target invokes all twelve runtime packages named above with
`go test -count=1 -race`; it does not replace them with help or selftest smoke.
It then invokes all four real selftests through the selected binary. Brief and
doctrine checks keep working-tree semantics: uncommitted org changes are not
rejected merely because they are uncommitted. Runtime source cleanliness is a
different check. The corpus and doctor commands remain separate from brief and
doctrine; success in one does not silently substitute for the others. Actual
doctor source at this observation lint-checks changed documents and authoring
schema; it does not execute document check text.

Principal's finite coverage disposition is recorded here without expansion:
SOW50's blanket compileall participation of the other 138 unrelated/historical
stream instruments is retired from the active runtime gate. Their presence did
not establish that they were active runtime implementations. No other project's
language or validation program is converted by this candidate. The legacy
`test_pre_push_batch.py` v3 and `test_ci_governance_batch_v5.py` tests exercise
retired fallback selection and are archived as obsolete callers, rather than
ported to preserve the fallback. Retained batching, history and debt-boundary
behavior is covered by Go org-governance tests and the separately qualified
selected private v7 wrapper proof.

That existing private wrapper evidence is request
`5e8b6ed3626a5037b14dc57dbef5392c68512778f3a4d8667539c2dbc4f4825d`,
source `856fd733d8e0f68b422240d87cccbd0906ffc812`, documented in SOW29. It recorded
27 actual wrapper/helper cases, unchanged index bytes and an absent filter canary.
The received v7 wrapper digest is
`6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2`.
This candidate neither reruns that shell instrument nor claims a fresh receipt.
Any selected-wrapper byte change invalidates reliance on the unchanged proof and
needs separate qualification. The current Makefile does not choose the hook.

An admitted isolated qualification uses independently supplied values, not an
ambient tool installation. The following is the concrete invocation recipe; the
three runtime inputs must come from the named receipt and its received artifact,
and the org checkout must carry this exact candidate and its original preimage:

```sh
: "${ZEO:?absolute received binary from the admitted receipt}"
: "${ZEO_EXPECTED_SHA256:?exact received artifact digest}"
: "${ZEO_RUNTIME_SOURCE:?canonical clean source matching the receipt}"
: "${ORG_QUALIFIED_CHECKOUT:?owned absolute org fixture checkout}"
export ZEO ZEO_EXPECTED_SHA256 ZEO_RUNTIME_SOURCE
cd -- "$ORG_QUALIFIED_CHECKOUT" || exit 1
make --no-print-directory -f tools/corpus-verify/org-go-makefile-v1.mk verify
```

Retain the whole log, all exits, exact binary version JSON, source HEAD before and
after, org HEAD/index before and after, candidate digest and original Makefile
digest. Existing corpus findings must remain failures with their actual evidence;
do not treat a runtime package pass as a full real-corpus green. Separate calls
to each target with the same admitted environment are useful for failure descent.

Required independent receiving controls, executed only inside that venue, are:

1. Remove each mandatory variable in turn. Invoke `verify-environment` and an
   executable target such as `verify-identity`; both must refuse before binary use.
2. Supply a wrong digest, a relative binary path, a symlink leaf and a script with
   its *correct* digest. The script can contain a fixture marker write; that marker
   must remain absent because the format check precedes execution.
3. Supply a clean but different runtime source HEAD, then tracked and untracked
   dirty versions of the correct source. Refuse each; do not repair the fixtures
   by relaxing source identity or ignoring untracked state.
4. Build a version fixture with `-buildvcs=false` in the isolated worker and supply
   its correct binary digest. Require the unavailable build identity refusal.
5. With actual qualified inputs, run all delegated runtime targets, all twelve
   named packages and all four actual selftests. Record distinct expected fixture
   counts: envelope seven, SOW mirror eight, registry six and watchdog thirty-five.
6. In disposable org cases, introduce a working-tree brief collision and doctrine
   mirror mismatch separately. Their actual targets must fail. Exercise changed
   invalid governed markdown through doctor and the full corpus gate as separate
   checks; clean positive fixtures must pass to establish negative causality.

Before any later adoption, Principal must verify the exact original Makefile,
the new candidate/diff bytes, all retained behavior receipts and the finite archive
custody record for the retired implementations/tests. The qualified Go artifact
must contain the commissioned ports and actual main diagnostic correction. A
received artifact from an older source is not sufficient because its version
command happens to work. The subsequent active-file replacement, deletion from
the source tree and archival transfer each stay within their separately authorized
scope. No credential or mirror ID is needed or fabricated for this preparation.

Only source inspection, content hashing and whitespace checks were performed
here. No candidate Makefile recipe, Go package, selftest, interpreter or provider
command was executed on the host. Isolated proof and active adoption remain HELD.
