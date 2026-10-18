# Broker design review package and current invocation seam

sow: zeoconnect-tools-SOW-01

Prepared 2026-10-17 for maintainer/council review. This index assembles the current design across the loader, component result and MCP slices. It incorporates the now-merged invocation recorder as a prerequisite update. It is a records-only proposal; it grants no implementation, deployment, dependency pin, operation admission or credential access.

## Review contents and precedence

| Record | Exact source or scope |
| --- | --- |
| Initial VeyraX/Broker map | `veyrax-broker-map.md` remains pinned to Broker `88e8311a` and VeyraX `1cdddde9`; it is historical source evidence, not a map silently relabeled to current main. |
| Three-slice design | `loader-components-mcp-design-v3.md`, first filed at own records commit `a1bf73fe468b360490cfd3c732aac26c66017702`, incorporates maintainer seam acceptance `ans_8de93568daa08595`. Loader supplies candidates only; composition/admission remain explicit. |
| Canonical component target | zeocore-SOW-38 rev8 at `e1371cc84ec27b219422a1ef6d5eff4522eb68bd`, SHA256 `00d62145c766b2f2f1eb38ed23f285b0a341b90bf703d289f20b5b12f579e9e1`. Exact source is `zeocore38-rev8-source.md`. Architect still rules the actual pilot pin. |
| Updated producer design fit | `producer-fit-rev8-v1.md` and `producer-rev8-examples-v1.json`, first filed at `9f95992bf8f0ff9abfb6daa559afcdf314336a4c`; independently requested council review in `ans_b172f089e0dd0329`. |
| Reviewed earlier producer report | Council `zc-zctools-fit-9b3f-v1` is ADEQUATE only for the named rev6 fit report/checks at `9b3fa60b407fbf8514fe979e4f9636f58d5bc5af`, not this index or the whole branch. |
| Current source seam and cases | `current-source-and-remote-audit-v1.json` pins four files at Broker `e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c`; `shared-service-parity-cases-v1.json` supplies eight descriptive cases, not test results. |

For component requirements, the exact reviewed rev8 target and producer confirmation supersede the earlier v3 document's **proposed** depth/node-count/per-kind budgets. Use the rev8 required complete key, 262,144-byte response, 65,536-byte component, depth 9, 16 components, bounded per-kind counts and no node-count cap. Preserve immutable earlier proposals as history; do not implement both budgets. Rev6 and rev8 are mutually incompatible under closed envelope keys despite sharing a schema marker, so source/fixture pins and stored-byte replay remain exact. The member capability token/envelope extension is still a contract-owner decision, not assigned by this index.

## Loader trust and execution boundary

Discover only explicitly selected, pinned installed distributions through the unchanged zeo_core.integrations entry-point group. No import at Broker module import time, no legacy local credential initialization, no request-time installation and no caller module/URL selection. Fail a selected entry at composition/startup rather than silently skip it. The canonical machine manifest and Broker executor ABI still require owner definition; the existing create_integration/IntegrationProtocol factory is not a governed generic operation executor.

The maintainer hand-composes reviewed revisions and dispatchers; package installation/discovery never adds an owner-allowable operation or grants admission. Existing Gmail/newsletter adapters and custody/resource checks stay with their owners. Tokens enter a reviewed adapter only inside the existing call-local custody boundary; no extra credential store, file/environment fallback or retry around provider 401. Installed Python remains trusted Broker code governed by reviewed artifacts; manifest checks do not sandbox malicious packages.

## What invocation recording changes in the shared-service prerequisite

PR #156 merged at `50be2d39476a277749b7614225c3a80c2d43741a` at 19:11:07Z. Source head inspected for this index is later main `e172fcf9b8fa96ee8ec1c3bd6e8de578eae9612c`. `compose_broker` wires SqlInvocationLog. Inside create_api, the device dependency resolves before the audited handler; audited invoke writes an attempt before the inner operation-grant check and appends an outcome afterward. Failure to write the attempt refuses with fixed 503 before entering the handler. Failure to append the outcome preserves the handler answer; the uncompleted attempt follows the existing Activity in-progress/unknown aging policy.

This gives **two different records with different purposes**: per-request attempt/outcome audit and the existing kernel observation/execution/idempotency journal. An exact kernel replay must make no provider call or new kernel effect, but the new HTTP request still goes through per-call audit. Do not deduplicate away that request audit, use its integer attempt ID as the execution ID, or add a third trail. Older map statements about no invocation record before an unadmitted operation describe the older source, not the newly wrapped route.

The required separate, behaviour-preserving shared application-service refactor remains maintainer-owned or approved. It must preserve current device/auth dependencies, operation admission, capability binding, record ordering, fixed refusals, uncertainty classification and actual kernel outcomes. The eight descriptive parity cases cover operation-grant refusal, unrecordable attempts, outcome-append failure after actual confirmation, exact replay, approval resumption, uncertainty and the initial stdio path. Source inspection is not a runtime parity test or proof the migration is applied in production.

## Components and MCP

Begin with bounded read projections and recorded draft outcomes. Provider label names occupy class D values/cells; controlled class S chrome stays static. A partial table, next-page table, omitted property or unrepresentable cursor sets complete false and disables every effectful action. Do not rewrite cursors, omit a full expected binding to invoke unfenced, shorten an actionable preview or turn component rendering into owner approval. Retain original outcome/data independently and replay stored bytes/version/pin using the reviewed fallback for incompatible clients.

The first MCP boundary remains a credential-free stdio facade over the established hosted member client. Discovery filters to the current device/application/connection's admitted operations; every call rechecks access. Shared canonical request/key, exact owner browser approval, custody, per-call audit and kernel records survive transport changes. JSON-RPC correlation IDs are not invocation keys. No remote endpoint or new auth ceremony ships in this slice. SDK/protocol adoption, any later remote authorization binding and code scope require their own rulings before implementation.

## Decisions and completion still owed

The review needs an explicit verdict on the complete Broker design at its exact record head; schema DESIGN ADEQUATE and the earlier producer-fit record verdict do not supply it. The maintainer should confirm the current shared-service cases before implementation work. Architect rules the pilot pin, missing tools D2 lane and queue/next scope. Ledger's consolidated records route remains default; standalone records PR only on Architect ruling. The whole records head must qualify through that lane before being carried for integration.

After those prerequisites, request a separate runtime-minted implementation SOW with one concrete repo/slice. Code qualification will need make verify at the committed head, security mutations, installed-package/provider-double proof, and PostgreSQL venue evidence for any new database behaviour. This records-only package claims none of those runtime results and changes no production setting.
