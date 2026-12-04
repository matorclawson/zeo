# Current App feed profiles

sow: zeoapp-SOW-34 rev15. Exact source a778bb98148d84b2600f9b0111a8fc1ba4681179. ExactR15 wholePASS118unit43browser/native/Python/build on admittedDarwinarm64; no installedproductionruntime/invocation-qualified claim. No enable/install authority. Supersedes cc77 module pins and R2 freshness addendum. All profiles use their existing strict schema AND semantic boundary; TS semantic modules are not portable JSON Schema substitutes.

| Profile | Target | Validator path | SHA256 | Max bytes | Row caps | Observed field | UI stale seconds | Current Python |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| tasks | tasks.json | contracts/zeoapp-web-v1/tasks.schema.json | 795f715d235b3aa26855510c85231376766f1e92a942de6cac2c7a66c86ed71a | 1048576 | items≤500 | observed_at_utc | 21600 | Yes |
| alerts | alerts.json | contracts/zeoapp-web-v1/alerts.schema.json | 20397511be2289d32452cafd127b7f622d2d98591163f31ac643b0f1c4ae083b | 131072 | alerts≤100 | updated_at | 21600 | Yes |
| organisation | organisation.json | contracts/organisation-candidate/organisation.schema.json | cc75aa33cef3a4377209b45924a01a32286acbade6e9b7dcc69659c2f5e40e49 | 2097152 | projects≤1000; repositories≤2000; seats≤1024 | generated_at | 21600 | No; TypeScript |
| commitments | commitments.json | app/TodosWeb/src/recorded-commitments.ts | e643c5b842e31974dee53ff2718bd0b101c52ac21bff84cc0d0e889e69b01de2 | 2097152 | rows≤1024 | observed_at | 21600 | No; TypeScript |
| messages | messages.json | app/TodosWeb/src/provisional-messages.ts | 9d0e4f9183af96c85c8236c173ed46102cbf7500e0123819ab637858b4efadf8 | 2097152 | messages + withheld≤256 | source_updated_at_utc | 21600 | No; TypeScript |
| controlling | controlling.json | app/TodosWeb/src/shared/section-contracts.ts | e0135d5f7a4e2f5375fd1c488e6147e27deaf55bc97d96f5a2ba5cf950854c76 | 2097152 | seats≤1024; sources exactly4; notes≤1000 | generated_at | 14400 | No; TypeScript |
| seat-observations | seat-observations.json | app/TodosWeb/src/owner-contracts/seat-observations-v1.schema.json | 87a3511014636dd3e1c606e9e77166c6db49f83b506c577c832783a62126400a | 2097152 | seats≤1024 | source_generated_at_utc | 21600 | No; TypeScript |
| repositories | repositories.json | app/TodosWeb/src/repository-model.ts | d2f08acb15a0a56a2011acec4f64871ad805a07ea9c2d95b9eb656ebd51a758b | 2097152 | repositories≤2000; working_seats≤128 per repository | generated_at | 21600 | No; TypeScript |

Raw source observation age only changes display: initial valid old observations may publish as stale; publisher refuses time regression against an existing newer target, never stamps copy time. Future time is refused by the exact validator. Current publisher uses .publish-lock directory; Ops common host generation/fence lock must enclose the separately reviewed Tier2 invocation. One transport caller, no Python rewrite of semantic validators. FutureHOME outbox remains conditional on current Ops design ADEQUATE. Six Tier2 rows stay DISABLED. Actual Linux runtime/invocation/identity/target closure are NOT_HELD; Decide498 still blocks production assembly.

Exact supporting module/runtime-lock pins are in the JSON sibling. Changing section-contracts to add connection freshness/capacity fields changes its whole-file hash even though Controlling semantics are retained; do not use the historical cc77 file digest as a current pin.
