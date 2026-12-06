**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** ACTIVE

# Org registry and watchdog Go migration

The legacy org issue-journal projections and fixture-driven watchdog model now have Go implementations in `internal/orgseatregistry` and `internal/orgwatchdog`. They expose `Run(context.Context, []string, io.Writer, io.Writer) error` for the existing `zeo org-tools` command. Principal owns that command wiring and the org caller changes. No additional executable or dependency is introduced.

This is an implementation report, not a qualification receipt. No candidate build or test ran on the authoring host. Only source review, `gofmt`, explicit-path commits and whitespace checks ran here. Principal must qualify the final integrated source in the isolated venue. Publication is additionally held for the independent fixture privacy review; the initial copied private fixture history must not be published.

The source descent covered the three legacy registry implementation modules and seven watchdog implementation modules, including rotation, at private org source `b9c19fb738a0cafb9237b424dd151e52a084805d`. These issue-journal semantics differ from the runtime's canonical authority store: the new package identifies every observed occupancy as `LEGACY_UNLEASED`; it cannot grant or replace a lease.

| Retained source responsibility | Go implementation |
| --- | --- |
| Registry journal folding, authorship annotation, exclusive-seat resolution | `orgseatregistry/registry.go` |
| Org chart, presence derivation, eight separate clocks, historical source digest | `orgseatregistry/presence.go` |
| Registry status, render and org chart entrypoints | `orgseatregistry/command.go` |
| Watchdog probe/receipt types, clocks, timing, coalescing and incident decisions | `orgwatchdog/watchdog.go` |
| Configured/loaded/running observations and proposed repair decisions | `orgwatchdog/doctor.go` |
| Inbox observation, explicitly injected prose parser, disposable paths and plist rendering | `orgwatchdog/support.go` |
| Provider cleanup preconditions, binding/epoch fences and rotation reproduction | `orgwatchdog/rotation.go` |
| Watchdog fixture CLI and typed input admission | `orgwatchdog/command.go` |

Registry commands are `status`, `render`, `orgchart` and `selftest`. Status and rendering preserve vacancy, ambiguity, unleased occupancy, released-predecessor history and separate provider/auth failures. Rendering requires explicit clocks alongside an explicit comments fixture; an empty option value refuses before any provider call. `--no-write` suppresses both disposable view writes. Ordinary observation without a fixture retains the existing read-only GitHub CLI fetch contract. Fixture selftests never use that path.

Watchdog commands are `ensure`, `status`, `doctor`, `retire`, `sweep`, `plist` and `selftest`. `sweep` and `plist` require `--dry-run`, with refusal before reading state or selecting a runtime path. `doctor` requires an observation fixture. `ensure` and `retire` return the old modeled receipts; they do not install or stop a service. A repair result describes a proposed operation and does not change its observed running/loaded fields. The rendered plist points to the Go executable and `org-tools watchdog sweep`; it remains an inactive template whose live invocation refuses. Producing it does not authorize loading it.

Both command packages return errors implementing `ExitCode() int`: 1 for internal/input failures and 2 for governed refusals or degraded observations. Complete typed degraded output may accompany exit 2; malformed input emits no partial successful output. Principal's dispatcher must preserve these codes.

The bounded `watchdog selftest` executes 35 deterministic cases: the concerns covered by the original 34 watchdog test functions, plus an additional timing boundary. It exercises literal expected outcomes, injected fake observation/model values, and two healthy-day loops. It does not start a process, call a provider, write a view, or use a real model. `registry selftest` exercises six independent membership/presence fixture scenarios without a provider or view writer. The isolated Go tests additionally cover the 14 rotation probes, explicit known-bad versus repaired rotation, post-cancellation absence, PID/birth mismatch, provider failure, repeated cleanup, filesystem writes and refusal behavior. Go test assertions replace the old process-global assertion counter; no success is inferred from the old harness merely completing.

The source review corrections include:

- Valid JSON with an invalid snapshot shape refuses; malformed JSON retains the historical ignore behavior. Snapshot keys are case-sensitive, conflicting uppercase aliases cannot manufacture occupancy, and arbitrary-size integer metadata survives the fold and both presence payloads.
- Unicode field names/whitespace, adjacent quoted fields and vertical-tab snapshot whitespace retain the journal grammar. Historical digest serialization handles finite numeric normalization and ASCII escaping; nonfinite numeric values refuse.
- Registry evidence uses exact keys. Uppercase availability or clock aliases cannot fabricate active work or liveness.
- Watchdog fixture admission requires the original non-default constructor fields and exact field names at every nested object. Missing/null object data cannot silently create epoch zero or a probe. Explicit epoch zero and actual legacy defaults remain admitted.
- Empty final fallback contact is invalid time evidence, distinct from absent clock evidence. ISO minute precision is accepted alongside the full-second fixture timestamps.
- Mailbox body text never becomes a schedule, receipt or authority field. Only numeric comment identities become opaque references. Error strings are redacted before truncation.

The inherited watchdog model has concrete limits. Its ten-minute receipt SLA constant is declared but the retained reducer does not implement expiry against it. A stored pending probe is replayed without a new busy check. Receipt reconciliation validates the current epoch and matching occurrence, but is not an independent instance/probe identity authority transaction. `ReleaseBinding` observes an injected provider's cleanup result; its `RELEASED` result is a precondition and does not mutate registry occupancy. There is no live provider cleanup adapter, service observer or model implementation in this port. These facts must remain explicit when interpreting fixture results; successful selftests do not establish live supervision.

Principal's isolated acceptance should run the full repository gate, both package test suites and both selftest commands through the integrated `zeo` dispatcher, then verify the actual workflow's live-sweep refusal exits 2. Fixture sanitization and the final privacy-reviewed source must be included in the same frozen source before publication. No initial source commit or copied fixture ancestor is approved for upload by this report.
