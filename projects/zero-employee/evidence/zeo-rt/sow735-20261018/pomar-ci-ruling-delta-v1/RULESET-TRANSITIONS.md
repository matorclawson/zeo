# Required-check transition proposal

sow: zeo-rt-SOW-735

Read-only effective-main observations; no ruleset write, runner execution, signing, CI status, source implementation or adoption has occurred. All other rules, bypass actors and integration bindings must survive any later exact reviewed update. Snapshot is dated, not a perpetual live-state claim.

| Repository | Visibility | Ruleset IDs | Current required contexts | Workflow-cut transition | Future Pomar transition |
|---|---|---|---|---|---|
| zeroemployeeorg/zeocore | public | 21196828 | zeo [App 15368], verify-all [App 15368], council/approve [App 5289508] | Replace zeo and verify-all only when their cut ships and exact smoke is proven; preserve council/approve; leave PR141 unchanged; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| zeroemployeeorg/zeocreator | public | 22476181 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| zeroemployeeorg/dt-ffmpeg | public | 21196817 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| zeroemployeeorg/dt-video | public | 25317775 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| profrodai/profrodai-resources | public | 21512205 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| profrodai/sovereign-agent-resources | public | 22240760 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| profrodai/sovereign-agent | public | 21235449 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| RasaHQ/rasa-community-resources | public | 21439897 | none | No removed requirement; resolve Council approval enforcement gap with Council/owner; bind exact final smoke context at cut | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| RasaHQ/rasa-community | internal | 21566237 | none | No removed requirement; resolve Council approval enforcement gap with Council/owner; no Actions PR requirement | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| RasaHQ/rasa-community-benchmarks | internal | 24766868 | none | No removed requirement; resolve Council approval enforcement gap with Council/owner; no Actions PR requirement | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| rodriveracom/zeoarchitect | private | 24822043 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; no Actions PR requirement | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| rodriveracom/org-ducktyper-ai | private | 21196770 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; no Actions PR requirement | Add zeo-ci/gate only after approved CI identity posts an exact-head status |
| rodriveracom/dt-animationstudio-assets | private | 22306042 | council/approve [App 5289508] | No removed heavy requirement; preserve council/approve; no Actions PR requirement | Add zeo-ci/gate only after approved CI identity posts an exact-head status |

Public smoke names and frozen workflow-cut heads remain owner inputs. No guessed smoke context, unbound App ID, unsupported ruleset endpoint, or gate that has not posted will be required. Current Council status App is 5289508 where present. Rasa approval is a review obligation today but has no observed required-status rule; no enforcement is claimed.

Before a protected apply: re-read complete ruleset and effective main rules, compare expected before-state, patch only the reviewed required contexts, preserve every unrelated field, coordinate the exact cut and verify effective checks and mergeability afterward. Drift or missing permissions returns HOLD, not a blind replacement. The new status must be pinned to the approved non-seat CI identity; its App ID is still pending.

Full gates stay mandatory under interim Ruling C as amended. Runtime does not interpret local CI to authorize candidate execution in this ordinary authoring session.
