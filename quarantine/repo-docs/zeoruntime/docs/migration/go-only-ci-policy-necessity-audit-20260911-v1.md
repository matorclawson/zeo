> 2026-09-19: Historical design/evidence below. Its runtime Actions gate and automatic hosted-trigger instructions are superseded by [the Woodpecker CI policy](../ci-gate.md). Historical results and unrelated repository policies are unchanged.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# CI policy changes and Go migration necessity

The inspected migration consumers can replace their implementations while preserving the recorded required check names and publishers. None of those replacements inherently requires changing remote branch protection or the CI-provider variable. This finding does **not** close the retained administrative CI-cutover operation: its required-write path remains unresolved under Principal's SOW11 decision A. Migration execution and that retained capability need separate acceptance entries.

This is a read-only source and recorded-evidence audit. No remote request, authentication probe, policy write, candidate execution, or new provider mechanism was performed. Product source was read in the integration checkout at `100a0463c5508cb349bbe43bfc21b9216d423b65`; org source was read at `8c46bddd32d389488f97132c4a8d6744f0d3368a`. The finding alone is committed in the worker checkout. Historical observations below require current readback before operational reliance.

## Binding scope

The accepted [proposal Rev2](https://github.com/rodriveracom/org-zeroemployeeorg/blob/78304f94c145db5e1297635e191c30ee4c216283/projects/zero-employee/briefs/ZEO-RUNTIME-FULL-GO-MIGRATION-PROPOSAL-2026-09-11-REV-2.md) requires migration of retained behavior and required external product consumers (§2, stages 0–5, G01/G06/G07). It does not require a new CI publisher identity, a new check context, or org-wide replacement of hosted CI. It expressly preserves the predecessor's separate staffing obligations.

However, the source inventory explicitly assigns `scripts/ci-cutover-v1.py` to retained Go cutover behavior. That script prepares, applies and rolls back a hosted/local publisher transition; it can perform ruleset PUT and variable POST/PATCH/DELETE. Its recorded origin is product `691572d096d809b8131e7e1c43276a78c7c118c9`, “Complete App Git transport and observable recoverable local CI operations.” Its original operational contract asked for one administrator at a time; it did not provide remote atomic comparison.

[SOW11](https://github.com/rodriveracom/org-zeroemployeeorg/blob/c9b7b56a7fbd2e80d83de4f39226b23b9d183f75/projects/zero-employee/sow/runtime-go-only/runtime-go-only-SOW-11-record-passing-go-gate-and.md) and the [conditional-mutation decision](go-only-ci-conditional-mutation-decision-20260911-rev1.md) explicitly preserve the stricter signed-preimage/no-overwrite contract and hold writes without a qualified conditional or fenced provider. That decision is not reversed here. The historical administrative transition is distinct from replacing its worker implementation, but its retained command cannot be relabelled obsolete or complete merely because this particular migration may need no policy write.

## Recorded protection and consumer map

The complete recorded recovery packet is [org commit 2902d011](https://github.com/rodriveracom/org-zeroemployeeorg/tree/2902d011705180b941661e19bc4fa78cf2cdf95b/projects/zero-employee/recon/runtime-org-ci-recovery-20260909-v1). Its local bytes match the private evidence directory. The packet reports recovery at 2026-09-09T19:58:53Z:

| Consumer | Recorded policy | Necessary migration act | Remote policy change inherent? |
| --- | --- | --- | --- |
| Runtime Linux verification | Ruleset 21196807 requires `ci/zeo/runtime`, App 4796237; provider variable is `local` | Qualify Go-only image, full-gate plan, controller/helper and installed consumers; publish the verified exact-head result through the existing trusted App boundary | No, while context and publisher remain unchanged |
| Runtime native verification | Same ruleset additionally requires `macos-unit1`, Actions 15368 | Run the preserved native workflow job with Go/Swift support | No |
| Runtime hosted Linux/governance fallback | Jobs are disabled when provider is `local` | Replace Python setup and commands in workflow source, retain their intended fallback behavior | No change to the recorded active required checks |
| Org required governance | Ruleset 21196718 requires `zeo`, Actions 15368; provider variable is absent | Where this is a required product-verification consumer, deploy the Go equivalent behind the hosted `zeo` job, replacing the wheel/uv/interpreter caller | No; retain hosted selection and Actions identity |
| Release construction and extra native qualification | Build-artifact workflow and `operator-native` qualification | Replace packaging helpers and qualify their real Go/Swift execution | No new required-check selection is specified by the migration proposal |
| Optional future org-wide local CI | Would select `ci/zeo/org`, App 4796237, and provider `local` | Requires whole-org discovery/publication coverage and protected transition proof | Yes if current state still matches the hosted recovery; this is a separate predecessor control-plane transition |

The two inspected local plan specimens, `runtime-go-only-go-gate-20260911-v2.json` and `runtime-go-only-new-image-20260911-v2.json` under the private migration `local-ci/plans` directory, both use `ci/zeo/runtime`. Their image/commands/source worktree differ. `internal/localci/model.go` separately binds these plan fields; changing them does not itself issue a ruleset or provider-variable write. New plan qualification and installed plan activation remain required and are not equivalent to remote policy mutation.

The current runtime `.github/workflows/ci.yml` retains `macos-unit1` and its Actions job. `.github/workflows/zeo.yml` retains `zeo`; Linux jobs still test `ZEO_CI_PROVIDER != 'local'`. The inspected org workflow still installs its pinned wheel and invokes `ci_changed_governance_v2.py`. Thus org consumer migration is an actual outstanding implementation/qualification concern where required by the product, not proof that org policy must switch providers. The proposal does not commission unrelated org-wide Python removal.

The predecessor's org transition was deliberately rolled back after ready foreign-stream PR669 lacked the local App check: delivery branch/author/worktree filters did not cover every org PR. The recovery packet restores hosted `zeo` and removes the variable. The earlier activation packet showing org `local` is superseded by recovery and must not be used as the latest recorded state. This coverage gap cannot be solved by renaming a check or assuming a successful runtime-owned local job covers all org branches.

## Exact meaning of an already-desired no-op

In `internal/runtimecutover/ci.go`, `Execute` omits the ruleset PUT when the observed payload equals its wanted payload (line 406), and `setVariable` returns before mutation when values match (line 250). The unsupported-provider error is reached only for a required API mutation. Therefore an already-desired **runtime local** postimage can take a zero-remote-write path, subject to all its existing authority and readback checks. This is source-level reachability, not a claimed live execution or completed qualification.

Evidence needed before qualifying that case:

1. Current complete administrator-readable ruleset payload, including `bypass_actors`, all unrelated rules, branch scope and exact ordered context/publisher entries; complete variable inventory proving `local`. The historical snapshots omit the bypass list and therefore cannot themselves satisfy `RulesetPayload` or serve as an invented complete preimage.
2. An actual immutable prepared plan bound to the repository/ruleset, current desired checks and exact proof head; a valid separately issued signed approval if using `Execute`. No approval is manufactured by this finding. A new plan with before=after must be described as present-state reconciliation, not as historical rollback custody.
3. Fresh successful latest check runs from each required publisher on that exact head, tied to the qualified Go/Swift execution and trusted publication receipts. A check name alone proves none of the gate's contents.
4. Isolated tests with no conditional-provider seam, an already-applied ruleset/variable pair and an API trace containing GETs only. Include drift, failed latest proof and invalid/expired approval refusals. Existing tests cover preparation and required-write refusal; the inspected conditional test file does not independently establish this already-applied no-op case.
5. Current readbacks and the resulting reconciliation receipt, explicitly labelled “already desired, zero remote writes.” This proves state observed at reconciliation, not exclusion of future administrator changes or qualification of mutating apply/rollback.

**Do not use `CI.Execute` apply to qualify preservation of hosted org CI.** Apply always chooses provider `local`. Even if requested checks remain `zeo` and the ruleset needs no PUT, absent→local requires a variable write and would disable the hosted job that produces the required check. The current API is a local-provider transition, not a generic preserve-current-provider reconciler. Hosted org policy can instead be assessed by read-only policy and actual hosted execution evidence; this audit neither creates a new API nor invents rollback history to force a pass.

## Acceptance disposition

G06's full Go/Swift gate, image/controller activation, hook enforcement and release construction can proceed while preserving existing protection identities. Their success must not be blocked merely by the existence of an unused administrative transition, nor used to declare that transition implemented. G01/G07 retain a named unresolved CI-mutation capability under decision A until a qualified mechanism or a separately reviewed architectural disposition closes it. No provider CAS support is inferred, no safety contract is relaxed, and no scope item is cancelled by this finding.

Recheck the conclusion if current protection differs from the historical packet, a required publisher identity/context actually changes, a retained consumer needs the hosted/local transition, or the proposed Go org gate cannot preserve the existing required workflow contract. Those observations would establish a concrete policy-change dependency.

## Snapshot identities

These SHA256 values bind the files in the recovery packet, not current remote state:

| File | SHA256 |
| --- | --- |
| `runtime-ruleset.json` | `6d88c2df981af6bf856ab869c66efbd32eedea70ba08592bc38f06cf034a9927` |
| `runtime-variables.json` | `610b75ce6543b49ad1a993bb29f4b68ce34fd807132fded75972e70382d8950c` |
| `org-ruleset.json` | `30248ddf8a0904c5452117e349aca999d995d6e4150f44e98946f5a030cf586d` |
| `org-variables.json` | `714c9ba61fe2dc960fbc0d1a4f22213bf4c167e4b89cb180f15a7e07e068e403` |
| `recovery-evidence-v1.md` | `2a2453de3a859e2dda4a10a7fe293fa8e2c78757f9d116f85436973b5ccf9b14` |
