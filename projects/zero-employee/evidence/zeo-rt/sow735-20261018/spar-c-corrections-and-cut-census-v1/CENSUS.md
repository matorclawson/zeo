# Required-check census after spar-C correction

sow: zeo-rt-SOW-735

READ ONLY. Each row has its own actual observation time in JSON. Re-read again immediately before a protected apply/batch; this is not the Architect queue-v2 snapshot. Missing/denied data stays UNKNOWN. No protection was changed.

| Repository | Visibility | Actual required checks | Removed-context risk / action |
|---|---|---|---|
| zeroemployeeorg/zeocore | public | zeo@15368, verify-all@15368, council/approve@5289508 | zeo/verify-all removed by142: READY+verdict/v1 exact3a521169, then operator ruleset apply/readback FIRST, then merge in same paste |
| zeroemployeeorg/zeocreator | public | council/approve@5289508 | Preserve protections; no removed heavy required context observed; actual head/context and lane readiness remain separate |
| zeroemployeeorg/dt-ffmpeg | public | council/approve@5289508 | NO admin bypass/protection edit: admit Council config, secondvoice, operator install, actual council/approve, ordinary merge |
| zeroemployeeorg/dt-video | public | council/approve@5289508 | NO admin bypass/protection edit: admit Council config, secondvoice, operator install, actual council/approve, ordinary merge |
| profrodai/profrodai-resources | public | council/approve@5289508 | Preserve protections; no removed heavy required context observed; actual head/context and lane readiness remain separate |
| profrodai/sovereign-agent-resources | public | council/approve@5289508 | Preserve protections; no removed heavy required context observed; actual head/context and lane readiness remain separate |
| profrodai/sovereign-agent | public | council/approve@5289508 | Preserve protections; no removed heavy required context observed; actual head/context and lane readiness remain separate |
| RasaHQ/rasa-community-resources | public | none | No status requirement inferred. Public resource smoke action_required/zerojobs must be approved/run; internal repos no Actions CI |
| RasaHQ/rasa-community | internal | none | No status requirement inferred. Public resource smoke action_required/zerojobs must be approved/run; internal repos no Actions CI |
| RasaHQ/rasa-community-benchmarks | internal | none | No status requirement inferred. Public resource smoke action_required/zerojobs must be approved/run; internal repos no Actions CI |
| rodriveracom/zeoarchitect | private | council/approve@5289508 | Private23 deletes gate.yml; no Actions context required, preserve Council; ordinary merger only after actual verdict/eligibility |
| rodriveracom/org-ducktyper-ai | private | council/approve@5289508 | Preserve protections; no removed heavy required context observed; actual head/context and lane readiness remain separate |
| rodriveracom/dt-animationstudio-assets | private | council/approve@5289508 | NO admin bypass/protection edit: admit Council config, secondvoice, operator install, actual council/approve, ordinary merge |
| zeroemployeeorg/zeointegrations | public | council/approve@5289508 | Preserve protections; no removed heavy required context observed; actual head/context and lane readiness remain separate |
