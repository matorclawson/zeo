# Measurement report — USB comparison not yet run: ENG-UK and matormini productivity

sow: endpoint-security-benchmark-SOW-01

Generated 2026-10-23T22:48:09.713420+00:00. This report informs a workstation decision; it does not identify a causal endpoint-security penalty or predict an unspecified Mac Studio.

**Primary follow-up:** After campaign completion, the internal blocking-wait loop took median 22.615 s on ENG-UK and 5.628 s on matormini for 2,000 starts: an observed 4.02× time ratio. Residual background load is recorded; campaign completion does not imply an idle host.

**Application outcome:** The four complete application pairs are mixed: ENG-UK is faster on npm and Go, slightly slower on clone and Python. This sample does not demonstrate a general application slowdown or quantify a security-caused productivity loss.

**Initial observation:** the under-campaign internal-disk Python-managed 2,000-start loop took median 21.427 s on ENG-UK and 3.973 s on matormini (5.39×). The first matormini series also overlapped an unexpectedly model-backed SOW-draft command, so it is an uncontrolled observation. A separate blocking-wait control after that client was stopped took 24.462 s versus 3.858 s (6.34×). The gap was not removed by eliminating timeout polling, but these are different timed phases, not pooled replicates. Post-campaign results are required before describing a comparison without the campaign.

![Matched workload times](workload-times.svg)

| Workload / phase | matormini median s | ENG-UK median s | Ratio |
|---|---:|---:|---:|
| 10,000 files: create/write/close/delete | 1.144 | 1.314 | 1.15× |
| 2,000 starts: timeout-aware wait | 3.973 | 21.427 | 5.39× |
| 2,000 starts: blocking-wait control | 3.858 | 24.462 | 6.34× |
| 2,000 starts: post-campaign | 5.628 | 22.615 | 4.02× |
| Shallow public Git clone | 0.577 | 0.658 | 1.14× |
| Bootstrap npm ci | 7.821 | 5.120 | 0.65× |
| Cobra Go tests | 4.245 | 3.184 | 0.75× |
| CPython JSON test suite | 3.749 | 4.193 | 1.12× |

N/A means unavailable or not a complete three-PASS-run series, never zero. Ratios divide medians and are descriptive; n=3 is not a confidence interval or independent sample of working days. [Individual observations](measurements.csv) and the [artifact manifest](../manifest.json) accompany raw per-run loads, mount UUIDs, UTC, versions, setup, cache policy, failures and bounds.

For context, the one-time cache-warming npm ci took 20.205 s on ENG-UK and 15.883 s on matormini (one setup observation each, including live package downloads). These setup runs are separate from the repeated warm-cache medians and model; this is not a cold-install speed forecast. Both hosts report 1,171 added packages and an allowScripts warning for three dependencies. No ignore/approval/bypass flag was passed; treat this as default-policy npm ci, not independently verified execution of every dependency hook.

![Observed ratios](time-ratios.svg)

## Process-start normalization

These are whole Python spawn-and-wait loops with a measured-volume working directory, not isolated kernel exec latency. Multiply a 2,000-start median in seconds by 500 to obtain milliseconds per 1,000 starts. Divide that figure by 1,000 for milliseconds per start (equivalently, divide the original seconds by two).

| Phase | matormini ms / 1,000 starts | ENG-UK ms / 1,000 starts |
|---|---:|---:|
| 2,000 starts: timeout-aware wait | 1986.6 | 10713.5 |
| 2,000 starts: blocking-wait control | 1929.0 | 12230.8 |
| 2,000 starts: post-campaign | 2813.9 | 11307.4 |

## Same physical drive, before and after transfer

ZeoWork02 VolumeUUID `FCD8BE0B-D6E7-4C45-8D5B-33BE16BCCCDF` must match on both hosts. Initial ENG-UK data are under campaign load; after-transfer data are taken later and have separate load/order/cache conditions. This controls drive identity, not CPU, OS, agent treatment or temporal load.

| Workload | ZeoWork02 on ENG-UK s | Same drive on matormini s | Ratio |
|---|---:|---:|---:|
| files | 1.485 | N/A | N/A× |
| spawn_true | 23.399 | N/A | N/A× |

Move record: `Operator move confirmation not yet received; no same-drive result claimed.`

## Productivity estimates and today's context

![Illustrative extra time](estimated-time.svg)

The planning mix is **assumed and fixed before heavy measurements**, not an observed daily job ledger: 2 clones, 2 warm-cache installs, 2 cold-build Go test runs and 12 Python suites per developer-day; low/base/high scale it by 0.5/1/2. Twenty working days/month and a 25% serialized critical-path share are illustrative. The model sums signed matched application-workload differences, preserving ENG-UK speedups. It does not add primitive spawn/file penalties to application deltas that already contain them. Aggregate job-wall time is not employee waiting time; overlapping jobs and interruption costs are unknown. Inputs are small fixed public examples, not calibrated replicas of every daily project.

| Scenario | Extra aggregate job h/day | Extra aggregate job h/month | Assumed 25% critical-path h/day |
|---|---:|---:|---:|
| Low | -0.000283 | -0.005656 | -0.000071 |
| Base | -0.000566 | -0.011311 | -0.000141 |
| High | -0.001131 | -0.022622 | -0.000283 |

The base scenario is -2.04 seconds of net aggregate job time/day (-0.000566 h/day). Negative values mean a net time saving on ENG-UK for this assumed mix. These small-workload estimates should not be generalized to large project installs or the reported timeouts.

Architect's 20:13 assignment reports two dt-hud npm timeouts at 615 s each and a Messenger campaign of roughly 3.3 h. The two timeouts represent 1,230 s (20.5 min) spent on failed attempts, **not** established security-caused delay. The campaign is an elapsed job duration with no matched clean-host baseline, not 3.3 h of proven lost productivity. Its internal work may overlap other jobs, so these events are not added to employee-hours or the model above. Source: `msg-architect-architect-mac-studio-io-benchmark-20261023`; raw event receipts were requested. No unsupported security-attributable daily/monthly figure is inferred from them.

The owner subsequently confirmed an 18:23Z start and 22:10:42Z end (about 3 h 48 min; start precision is one minute), six parallel jobs, and 138/140 counted kills with two weak test mappings. This is the completed campaign duration, not a security penalty. [Published campaign log](https://github.com/matorclawson/org-zeroemployeeorg/blob/ac4ef596160d3d6917dd176ad0ad1b1835ea4d69/projects/zeomessenger/evidence-20261023/mutants-3bf7527-eng-uk-0006.log); owner message `msg-zeomessenger-zm-pr82-campaign-end-rasa-bench-20261023`.

Today's earlier PR133 ENG-UK gates also completed: 22 focused controls in 0.254 s, 39 factory controls in 1.377 s, root tooling 204 tests in 16.559 s. These involve another source head/environment/workload and are context only, not paired speed measurements. Raw source: zeo-evidence/rasa-bench/pr133-cd4d74e-eng-uk-20261023; pinned copies accompany this packet under context-pr133/.


## Cleanup and provenance

Supported cleanup completed on both hosts: 2.013 GB of owned regenerable scratch removed, including 0.528 GB of temporary Node archives/runtime. These are successful du-sized removals, not measured APFS physical-space gains; raw evidence and the original incomplete setup scratch remain preserved.

These are observed host/workload differences, not security-attributable loss or a Mac Studio ROI forecast. [Method, host facts, public pins, incidents and delivery limits](methodology.md) accompany the raw records. Records-branch filing and independent review are separate; no org-main carry is assumed.
