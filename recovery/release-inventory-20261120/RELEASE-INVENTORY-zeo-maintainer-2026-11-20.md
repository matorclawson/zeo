# Release inventory — maintained ZEO repositories

Created 20 November 2026 after mailbox/network restoration. Draft inventory for the maintainer SOW chain; canonical filing is requested, not claimed. This is step 1 of the approved release strategy. No release is cut by this report.

Evidence: live GitHub default-branch, visibility, releases, tags and open-PR API reads; fetched gold refs in isolated work copies; complete available non-shallow Git histories; candidate source/gate receipts; current owner reports. Installed state is unknown unless a receipt is named. Code presence is not adoption. Sizes below are planning categories, not estimates of completion or test coverage.

## zeroemployeeorg/zeo

| Required field | Observed inventory | Gap / size |
|---|---|---|
| 1. Release class | Candidate CLI/binary tooling plus a planned integrated platform distribution and host release manifest. It is a different repository from Runtime's existing `zeo` CLI. | Define the complete distribution artifact/profile and supported platforms; L. |
| 2. Visibility and target | PUBLIC, already in zeroemployeeorg. Visibility read live. Public readiness is incomplete despite existing visibility. | License, readable onboarding, publication review and first qualified release; M/L. |
| 3. Existing tags and versions | Live tags and GitHub releases both empty. First commit 17 November 2026. Current gold a235c0af21a893ace9ce9b90354125d0a1401d29 remains the initial scaffold. PR1 candidate head 49056872 is open; other spec/application-packaging branches are not repository releases. | First candidate only after the approved roll-up/order and qualification; L. |
| 4. Artifact and publication/deployment | No release artifact or installed distribution held. Candidate Go preflight, local staging, unit renderer, target enrollment and check composer exist on PR1; separate candidate memory guard/service units on their work branch. | Compatible prebuilt component set, runtime-owned trust/manifest, transactional installer, installed doctor, native acceptance; L. |
| 5. Consumers and running-org dependency | Intended adopters and organization operators; internal install/release composition. No receipt establishes the running organization consumes a released artifact from this repository. | Do not substitute Runtime's version 0.13.0 gate binary for this repository. Record actual component consumers and host manifests; M/L. |
| 6. Development-only surfaces | Fork/review branches, the maintainer working tree, isolated local legal branches, Linux gate inputs/receipts and private evidence. They are not production runtime roots. | Active orchestration still lives in versioned Python/shell evidence programs rather than one maintained distribution package; L. |
| 7. Open-source checklist | Gold has only README/scaffold and no root LICENSE; no independently usable install/readme yet. Two separate legal/history changes are locally committed and bundled; fresh gold confirmed. New-file static sanitization reviewed. The supplied pubscan operates on PRs and has not yet run on these new branches. Complete history secret audit not established. | MIT/metadata PR, newcomer documentation, PR publication scan, reviewed secret/history disposition, complete install; S/M/L respectively. |
| 8. CHANGELOG | Not on gold. Local history-based changelog has 10 grouped change entries, monthly history and explicitly unreleased candidate changes, plus dated experimental status. | Separate PR, supplied scan, gate, readers/signature/merger; S. |
| 9. Candidate/release targets | Not on gold. Local Makefile has help/doctor/hooks/verify/build and explicit refusal targets for release-candidate/release. These do not package or publish. | Land the tested entry-point PR, then implement qualified candidate packaging and byte-identical promotion through merger; M/L. |
| 10. Gaps and sizes | S: legal/history/entry-point documentation. M: portable doctor/profile contract and artifact closure. L: complete installer, host manifest/adoption, real one-host/one-agent acceptance and recovery. | No installable-version or usable-date claim. |

Recorded source gate evidence applies to exact candidate source: 42ac5d1 passed vet/race checks across seven packages ; 49056872 changes two README files only and still needs its existing exact-head review reconciliation. Separate 19066e2 application unit/guard source passed eight packages and was cross-built for ARM64, without native deployment. No source result establishes a complete release.

The live 0.13.0 staging request has a provenance mismatch: neither this repository's tag nor release API has 0.13.0. A retained Runtime artifact is separately verified by digest; its adoption/source correction has been requested from the Architect, not relabeled here.

## rodriveracom/zeocontracts

| Required field | Observed inventory | Gap / size |
|---|---|---|
| 1. Release class | Versioned schema/fixture packages and source-interface catalog: a data/library-style release, not a daemon or installed application. | Formalize reproducible package bundle, compatibility manifest and consumer pin/update policy; M. |
| 2. Visibility and target | PRIVATE by live API. ZEO-family target is public in zeroemployeeorg after readiness, not an automatic visibility/organization transfer. | Public-safe catalog/history review, license and readiness proof before transfer/publication; M. |
| 3. Existing tags and versions | Live tag/release APIs empty. First commit 5 November 2026. Fetched gold 44ea15dd9193e852eb2b29c766c90581eab26c3a includes merged catalog and Messenger/App schemas. Messaging package 1.0.1 is a package version at a merged commit, not a GitHub repository release. | Adopt repository candidate versioning without inventing historical tags; S/M. |
| 4. Artifact and publication/deployment | Current publication is Git main at exact commit/file hashes. Catalog 23 services / 463 interfaces; package schemas/behavior/fixtures. Open PR12 proposes 31 services / 481 interfaces with a native generated-output receipt, but remains paired CHANGES. No deployed service or binary from this repository. | Reproducible contract bundle/manifest and independent validation; M. |
| 5. Consumers and running-org dependency | Intended service implementers and pinned contract consumers; Runtime/Messenger history and App snapshot contracts have documented provider/consumer evidence. Current installed consumer tuples not established by this report. | Explicit consumer lock versions, conformance receipts and adopted lifecycle status; M. |
| 6. Development-only surfaces | Fork/contributor branches, pending PR10 organization schema, PR11 project accounting, PR12 survey changes, native generator inputs/evidence, local legal/history branches. | Separate proposed packages from published main and installed adoption; S/M. |
| 7. Open-source checklist | No existing root LICENSE or package license metadata on fetched gold. Copied Core schema has MIT provenance; original notice is preserved in proposed THIRD-PARTY-NOTICES. README gives catalog usage but has internal operational context requiring publication review. Complete history secret/publication audit not established. | MIT/README metadata PR; preserve copied notices; public-safe docs/catalog and history review; S/M. |
| 8. CHANGELOG | Not on gold. Locally committed sanitized 11-entry history/status draft, grouping merged monthly history separately from proposed review branches. | Separate PR. Scanner will report PRIVATE, not PUBLIC-CLEAN; human review still required; S. |
| 9. Candidate/release targets | No Makefile on fetched gold. Python/PyYAML catalog generator exists, but generation is not a repository gate or contract conformance test. | Documented help/doctor/verify/hooks and explicit release surfaces; maintained fixture/validator tests; M. |
| 10. Gaps and sizes | S: legal/history, published/proposed labels. M: entry points, reproducible bundle, conformance/consumer registry. M: inherited PR12 placement/citation repair and one native regeneration followed by same-pair delta read. L: broader service survey freshness across all owners. | No service-bus implementation or installed-integration promise implied by a catalog. |

The local main checkout is stale at its first commit; that does not erase the later merged gold history. The full fetched history was read for the legal/changelog task: 37 available commits, 14 in cached/fetched main, no tags. Inherited PR10/11 need current owner/provider/readiness reconciliation rather than silent adoption under the new maintenance assignment. PR12 is not merge-ready just because generated output copied correctly.

## Execution sequence and controls

1. File this inventory in the maintained SOW chain and return the record locator. Canonical carry remains pending until its owner returns a pushed reference.
2. Finish independent license/history PRs and Makefile entry points through the required publication scan, admitted Linux checks, two-vendor readers, signature and merger. No main push by this seat.
3. Follow the Architect's roll-up and execution order. Candidates use semantic `-rc.N` versions, are built once on admitted Linux gate hosts, and the merger promotes the exact same bytes. No GitHub publishing automation or release is introduced here.
4. Build the adopted component/host manifest and install/doctor path. Development checkouts are not a deployment mechanism; no current installed host manifest is invented when the owner has no receipt.

## Owner requests still open

- Architect: exact dt-fetch reference placement for PR12; gate-tool provenance correction; supported next publication/release ordering.
- Runtime/components: adopted compatible release/trust/lifecycle inputs and installed tuples, including any legacy publish-on-push mechanism's actual activation receipt.
- Ledger: canonical filing of this inventory and the latest maintainer evidence/SOW updates; not a claim of completed filing.
- Existing readers: whole-current-head reconciliation for PR1 and same-pair delta read after PR12 successor. No new broad review round or gate rerun merely for this inventory.

## Restored-access publication update

The earlier local-only/scan-pending fields above describe the first inventory cutoff. They are superseded for the legal/history work by these observed results: ZEO draft PR #2 license and PR #3 changelog are now open, PUBLIC-CLEAN at exact heads 22c5d8bc and 1a556d14; contracts draft PR #13 license and PR #14 changelog are open, scanner result PRIVATE at heads 6aa699e3 and bca67c34. PRIVATE is accepted but is not a content-clean assertion. Required Linux documentation checks are requested and pending; no ready/review/signature/merge or full-product PASS is claimed. Root copyright uses single year 2026 per the operator clarification. Existing copied-schema notice remains intact.

The Architect corrected its gate-tool provenance reference and adopted the exact retained Runtime 0.13.0 candidate; staging is requested from the owning actor with its full hash and manifest receipt, not represented as a release from the distribution repository. The repository itself still has no tag or release.
