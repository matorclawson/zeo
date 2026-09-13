---
sow: runtime-local-inference
n: 21
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: elders issue693 comment5655246509
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

Continuation of SOW20 under the consolidated routine evidence-mapping commission. No new elders handoff or production qualification claim.

Runtime PR123 now publishes12633f73c94b490ef04093bd42836fbb17251e6a. Resource grants optionally bind memory bytes,8192 context tokens and a Metal device to the exact execution profile. The existing atomic evidence transaction reserves these together with effects and slots; any shared memory/context/device refusal leaves the whole journal unchanged. Independent recovery releases logical reservations only after launch fencing and kernel absence and never refunds effects. The worker checks its actual profile budget against the grant and refuses legacy or smaller grants; the capacity stop budget must equal the profile memory budget. Legacy grants retain their existing serialized form and are not promoted into resource-qualified grants.

Qualification4fb0db41fe7a49e1e6460619890043d156a7fa9e827fa42660e0ea5b8c929979 PASSED for12633f73c94b490ef04093bd42836fbb17251e6a at19:24:24.17869Z. Full251221-byte log SHA2567bcfcadd51b0e93d6208a91984a00c7a91bbcf660fc9a0b828834840a55d69bb. Full make verify,20 repeated race cases and cross-builds passed in the no-Python image. All novel normalized log lines were inspected against the previously inspected scheduling log, including expected startup-failure evidence and the test-owned child signal advisory. Publisher receipt sha256:f98138602084766aeddd790dbe87320ee83a7db1e5b34fa6622e0d01cafaea4c. Darwin binary hash156f775523434691243d54cf55f95e7fa4b2aec4817be915ffc733e489d08abe, not deployed by this record.

Retained failed/unknown attempts: f222ac598e04b915ecf8dfb0eb2c1f986664346b28f1e446dec678ff40074773 failed the new restart test because it passed Store.Root back to NewStore, adding an unintended nested lifecycle directory. The corrected test uses the original Runtime root; all memory/context/device cases then passed. Failure log205734 bytes SHA39c08731d33243f8bb458070d12946568e260f033b73ab2cbbbadf84a0f40535. Attempt3980aa8266ed6c5ac06bb2fc366a1e0b6df1afc6fe065f0a2f323bc19a3b9575 is UNKNOWN, not a test result: the guest checkout failed because its19GiB disk was full. Log1283 bytes SHAf03ccdcccff988391c000ea517c14f691ffaded5fb9fd0d79503f327ec91734d.

Sixteen completed inference CI work directories were streamed into the private root's finished-ci-work-20260913-v1.tar.gz,1274511914 bytes SHAd09aa97370152ad5408099a62b19fd9fdf34ebff4741172ed4306b78debe5478. The complete archive listing was checked against the exact selected paths before removing only those guest work copies. Selection and archive receipt are retained alongside the archive. Host receipts/source bundles/full logs and guest job logs remain intact. Guest space recovered to2.3GiB. No other containers, production services, branch history or worktrees were removed.

The qualified a95be927 Darwin binary was exported with hash verification into private-root pins/a95be9273e88260da4383275315ec8449b372d65/zeo. Its observation query against the stopped prior real canary returned one consumed result, one unique assignment, one UTC date2026-09-13, one unknown family and no promotion. Exact report is prior-real-consumption-observation-v1.json. The old actor was not restarted, and historical dates/family data were not manufactured.

Forty development cases are materialized under private-root development-v1 at source snapshot12633f73c94b490ef04093bd42836fbb17251e6a:20 adequate-support/conflict,10 uncertainty and10 adversarial. Exact input hashes and pinned full-source artifacts accompany candidate labels and source-backed rationale. Oracle SHA32441340dc611ffe432f07a3fc73c2d7df43fe8a3a06268653d7def11b8aea56. Manifest-v2 supersedes manifest-v1: v1 wrongly said no model generated the labels, but Principal is an AI agent. v2 correctly states these are Principal-authored candidate labels, not independently accepted ground truth; the local inference model under evaluation has not generated or seen them. Independent source-backed review remains pending. Exclude the evidence-parser/ownership/resource source families from held-out data. No model runs or held-out cases exist yet. Do not expose the oracles as inference inputs.

Next candidate fea27a2a0895a68ccba6898ded4874f9efbc9138 adds host-memory accounting in bytes through pinned sysctl/vm_stat, preserves raw measurements, requires an exact physical-memory profile and admits only with other-consumer budget plus remaining engine budget and OS headroom. Engine footprint is checked separately and is not added to total system non-free bytes. No inactive/file-backed pages are silently treated as immediately free. Optional host policy is bound by the profile's capacity reference; inference host-memory provides a read-only preflight while actual admission reobserves capacity. Qualification b250b57d9681e77fc0e90d4d1a674ceb890c1ac24836bff6886928def512b9be is running. Plan/tmp/runtime-inference-routine-host-memory-20260913-v1.json digestcb4ce9c33adc41a38f7ae080ccae29c3d9f3f8ead89b2a5a47c10403d8ca5a92. These remain sampled observations, not hard OS reservations or proof of complete cross-root coordination. Cross-root capacity ownership through worker interruption still needs explicit treatment before routine venue qualification.

Continue: inspect/publish only the exact passed host-memory candidate, qualify actual Mac memory behavior and CPU/Metal separately, account for shared venue ownership/recovery, independently review development labels and freeze160 held-out cases without source-family leakage, implement and execute all three baselines with effort accounting, and start actual supported representative assignment operation. Existing coordinator ownership renewal was traced to RenewEndpointOwnership and validates current binding/controller; it may support the five-day period but does not renew grant or binding authority implicitly. New private root remains PREPARING_NO_MODEL_ADMITTED. No new routine actor or model has been admitted and the five-day observation period has not begun. The full milestone remains open.
