**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DRAFT

# Org support Python retirement callers after Go Makefile adoption

This is a proposed retirement sequence, not permission to delete files or activate
hosted workflows. The active org Makefile became Go at
`689539bbdd1e4866e1834672b44079693363e2a0`. Fifteen of the 29 archived support
Python files now have no selected runtime caller; five retain current documentation
callers; nine remain dependencies of actual hosted workflows. All 29 files remain
present and their current SHA256 values match the admitted archive specification.

The adjacent JSON ledger records every path, its archive object and byte hash,
the proposed stage, and every exact full-path literal reference found in tracked
files. The scan read 8,405 regular files, 446,110,356 bytes, from 8,409 tracked
entries at the adoption commit; it did not follow four tracked compatibility
symlinks. Literal presence does not prove execution, and this scan does not claim
to discover arbitrary dynamically assembled filenames. The dependency findings
below additionally trace actual workflow calls and sibling imports in the Python
source. Historical reports, rulings, archive manifests and frozen instruments are
references to preserved history, not a reason to rewrite that history.

## Existing proof and its limits

The admitted source archive selection is
`tools/stream-instruments/go-only-org-support-archive-v1/specification-admitted-v1.json`.
Its 29 `retirement_candidate: true` records are the complete scope here. This is
not a proposal to remove every unrelated historical Python instrument in org.
Principal verified archive custody before admitting the Makefile adoption.

The actual Makefile qualification used runtime source
`9801dd4d5ba17e9632d1b5ad9eb33c41b3d417c1` and Linux arm64 Go binary SHA256
`864f3aad9ab8aa183608859e6a1ba5af3f5d1003068098564b7aebebfdeff758`.
Request `7ab7adf0ed4300a34d7383f7e29e976b98c71b0a5e578c3ce4d92bcaa8304fe5`
passed all 12 runtime-owned package groups under the race detector, all four
actual CLI selftests, environment refusal controls and working-tree controls.
Its overall result remained FAILED for a duplicate active ruling attachment.
After the exact-byte attachment disposition at
`b0877508a728b17a3311bf71cb6dfadd783a6963`, the narrower request
`4a347ef143295e8ed7b34de0a0b27a0e34b3eebbb93541b952f2dac473b235b0` PASSED
the actual Makefile environment, identity, doctrine and changed-file targets.
It reused the same binary without rebuilding or repeating the 12 package tests.
The adoption and activation notes retain complete receipt and full-log identities.

The current source implements these Go routes, but neither this review nor the
Makefile's Linux qualification grants new host execution or installed-path
authority. The selected fixed v7 org hook retains its earlier 27-case private
qualification; it was not executed again for this inventory. Hosted Go workflow
activation and its real qualified artifact/bootstrap inputs remain separate.

## Stage A — propose retiring these 15 files together

None is invoked by the current Makefile, selected fixed hook or current hosted
workflow. Dependencies within this set must be retired together. This means
no selected runtime caller, not no historical reference anywhere in the corpus.

| Python path | Actual replacement or explicit obsoletion |
|---|---|
| `tools/brief-registry/install_hooks.py` | Obsolete installer requires legacy v3 wrapper and mutates `core.hooksPath`. Preserve the already selected fixed Go v7 hook and its independent admission; do not port a second installer. |
| `tools/brief-registry/test_check_brief_numbers.py` | Brief behavior is covered by `internal/orgbriefcheck/command_test.go` and `internal/orggovernance/gate_test.go`; legacy installer assertions are obsolete with the installer. |
| `tools/corpus-verify/check_doctrine.py` | Actual Makefile invokes `zeo org-tools doctrine-check .`; shared physical path resolution is in `internal/physicalpath`. |
| `tools/corpus-verify/ci_changed_governance_v1.py` | Superseded source; only its historical test imports it. Go `internal/orggovernance` owns the committed-range contract. Hosted currently calls v2, retained separately. |
| `tools/corpus-verify/test_check_doctrine.py` | Go doctrine tests and independently exercised dirty working-tree mismatch controls. |
| `tools/corpus-verify/test_ci_changed_governance.py` | Go range parsing, deletion/rename refusal, original-base debt, ancestry, real corpus and unconditional brief checks in `internal/orggovernance/gate_test.go`. |
| `tools/hooks/test_ci_governance_batch_v2.py` | Obsolete legacy Python CLI batching adapter assertions; Go range tests retain substantive governance invariants. |
| `tools/hooks/test_ci_governance_batch_v3.py` | Same disposition; imports historical `test_pre_push_batch.py` support. |
| `tools/hooks/test_ci_governance_batch_v4.py` | Same disposition; imports historical `test_pre_push_batch.py` support. |
| `tools/hooks/test_ci_governance_batch_v5.py` | Released Python CLI fallback coverage is obsolete; Go range and previously qualified selected v7 hook remain. Its reference to still-live v2 does not make this test a hosted caller. |
| `tools/hooks/test_pre_push_batch.py` | Historical v3 hook fixture support; selected hook has its independent v7 qualification. |
| `tools/seat-registry/test_presence.py` | Go registry presence, clock independence, authority refusal and view tests; no hosted invocation. Imports registry modules and watchdog, which stay until their own later stages. |
| `tools/seat-registry/test_resolve_membership.py` | Go independent membership fixtures and injected provider/refusal tests. Watchdog workflow mentions it only as a comment describing test style. |
| `tools/seat-watchdog/rotation.py` | Runtime-owned `internal/orgwatchdog/rotation.go`; not imported by the active watchdog workflow's test graph. |
| `tools/seat-watchdog/test_rotation.py` | `TestRotationFourteenProbeContract` and post-cancellation absence controls in runtime-owned `internal/orgwatchdog/watchdog_test.go`. |

After Principal admission, the minimal edit is removal of those exact archived
paths plus a dated disposition recording the archive locator. Keep neutral JSON
fixtures, collision dispositions and all historical reports/manifests. No active
Go gate or selected hook needs modification to remove this stage.

## Stage B — five files require current instruction updates

| Python path | Current reader and Go command |
|---|---|
| `tools/message-envelope/lint_envelope.py` | `authoring/message-envelope-SKILL.md:19,26`, `roles/PRINCIPAL-SEATING-KIT.md:23`; replace operational examples with qualified `zeo envelope new` / `lint`, and actual `--self-test`. |
| `tools/seat-registry/render_orgchart.py` | `roles/ORG-CHART.md:16,17` and `roles/RUNBOOK-SESSION-LIVENESS.md:145`; Go `zeo org-tools registry orgchart [--write PATH]`. |
| `tools/seat-registry/resolve_membership.py` | Runbook §6 prescribes strict membership lookup; Go `zeo org-tools registry status --seat S --project P [--from-file PATH]`. |
| `tools/seat-registry/presence.py` | Org chart liveness pointer and runbook §§5–6; Go `zeo org-tools registry render --seat S --project P`, preserving explicit fixture clocks and disposable views. |
| `tools/stream-instruments/zeo-mirror-sync.py` | `authoring/sow-authoring-SKILL.md:208,226`; Go `zeo org-tools sow-mirror sync SOW_FILE WORK_REPO_ROOT`, `resolve [START_DIR]`, `--selftest`. |

Update the fixed current instructions coherently with dated history, then retire
this group. Do not simply replace the interpreter token: the mirror skill also
says no CLI verb exists and names the old Python resolver; both claims must be
corrected. The envelope example must explain that a generated unfinished skeleton
can refuse until it has a substantive outcome; its generated-draft exit contract
is not the lint finding exit contract. Registry without `--from-file` still reads
the existing remote journal; no new network or authority grant follows from a doc
example. All registry outputs remain diagnostic and grant no occupancy authority.

Existing historical ruling/handover references to these paths stay as history,
with the new disposition providing the archive and replacement route. No blanket
replacement across historical SOWs or ruling text is proposed.

## Stage C — nine files remain required by actual hosted callers

| Python path | Current executable dependency |
|---|---|
| `tools/corpus-verify/ci_changed_governance_v2.py` | `.github/workflows/zeo.yml:65` invokes it after installing the pinned Python wheel. |
| `tools/brief-registry/check_brief_numbers.py` | v2 line 56 invokes it unconditionally; retain until the actual hosted Go governance route is adopted. Dormant v1–v3 shell wrappers also cite it. |
| `tools/seat-watchdog/test_watchdog.py` | `.github/workflows/seat-watchdog-fixtures.yml:47` invokes the actual fixture suite. |
| `tools/seat-watchdog/cli.py` | Same workflow line 58 invokes live-sweep refusal; the fixture suite also invokes the CLI. |
| `tools/seat-watchdog/watchdog.py` | Imported by actual fixture suite and CLI; also by inbox/parser/plist modules. |
| `tools/seat-watchdog/service_doctor.py` | Imported by actual fixture suite and CLI. |
| `tools/seat-watchdog/inbox_scan.py` | Imported by actual fixture suite. |
| `tools/seat-watchdog/ollama_parse.py` | Imported by actual fixture suite. |
| `tools/seat-watchdog/plist_template.py` | Imported by actual fixture suite and CLI plist command. |

Replace the hosted callers using the reviewed exact-preimage workflow adoption
routes only after their actual qualified artifact, mirror and protected bootstrap
inputs are available. Preserve the `zeo` and `seat-watchdog-fixtures` contexts,
existing provider guard, 35 named Go watchdog cases and exact live-sweep refusal
proof. The separate `.github/workflows/zeo-sow-ruling-gate.yml:31` still installs
the Python package for `zeo-deep-governance`; its Go replacement must preserve
that deeper check as well. Do not remove the wheel or claim all hosted Python
retired while either install remains.

There is an additional dormant historical instrument caller:
`tools/stream-instruments/org-ci-pinned-toolchain-20260911-v1/verify-v1.py:37`
invokes v2. Its source belongs to the historical instrument record, not this
29-file selection. Record its retirement as an executable recipe when v2 is
removed; do not rerun or silently rewrite the frozen instrument. Likewise old
`tools/hooks/pre-push-batch-v1.sh`, `-v2.sh`, `-v3.sh` remain historical recipes,
not the selected hook. Removing their prerequisite after hosted cutover must
leave an explicit supersession record, never silently imply they still work.

## Next bounded decision

Principal can admit Stage A as an exact 15-path retirement with fresh preimage
hash checks and archive disposition, while current instruction edits for Stage B
are prepared independently. Stage C stays held until real hosted adoption. No
delete, caller edit, provider action, candidate execution or new qualification was
performed by this inventory. The record does not count source presence or file
counts as exhaustive parity evidence.
