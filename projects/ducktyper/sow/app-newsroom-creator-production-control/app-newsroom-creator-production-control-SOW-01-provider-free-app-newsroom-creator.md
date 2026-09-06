---
sow: app-newsroom-creator-production-control
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: A durable receipt chain proves one provider-free App to Runtime to Newsroom
  to Creator to released DuckTyper to App occurrence across restart.; The ordinary
  successful transition predicate contains no Operator approval action, while exact
  effect authority remains Runtime-governed.; All four participating repository gates
  and the cross-repo conformance fixture pass at recorded immutable heads.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: same-as-sow_repo
requested_by: intake:2026-09-06-ducktyper-zeo-app-creator-prop-pipeline
---

# SOW-01: Provider-free App Newsroom Creator DuckTyper control vertical

_Promoted from intake `intake/2026-09-06-ducktyper-zeo-app-creator-prop-pipeline.md` (grounded proposal)._

## Problem

The intended autonomous content loop exists as disconnected components: App has no adapter, Runtime has no production occurrence contract, Newsroom exposes only collection, and DuckTyper can only be invoked manually.

## Desired invariant

One exact App-authored goal can be resumed through Runtime, Newsroom, Creator, and a released DuckTyper producer attempt with digest-bound receipts, while the ordinary successful path requires no Operator action and performs no unbounded effect.

## Approach

- Define a Runtime-owned ProductionOccurrence with exact contract, policy, attempt, and receipt identities.
- Expose a queued Newsroom production capability that persists Creator portfolio and ContentBrief outputs.
- Invoke DuckTyper through its existing ContentBrief and ArtifactManifest contract at immutable engine, asset, font, wheel, and schema pins.
- Project the reconstructed final result into ZEO App after restart.
- Exercise provider-free success, empty, duplicate, stale, timeout, changed-digest, wrong-publication, failure, and replay cases.

## Files expected to change

- `zero-employee runtime production domain and service API`
- `zeonewsroom capability registry, queue, bridge, and API`
- `ZEO App runtime adapter and result projection`
- `cross-repo conformance fixtures`

## Non-goals

- Live provider publication
- Credentials or connector implementation
- A monolithic ZEO Creator workflow capability
- Direct App to DuckTyper invocation

## Grounded observations

- ZEO App is not connected to Runtime, Newsroom, Creator, or DuckTyper today. (`projects/ducktyper/briefs/ducktyper-principal-app-newsroom-creator-control-contract-2026-09-06.md:37-51`)
- Creator and DuckTyper already expose the correct producer-neutral ContentBrief to ArtifactManifest boundary. (`projects/ducktyper/briefs/ducktyper-principal-app-newsroom-creator-control-contract-2026-09-06.md:52-63`)
- The Operator is not part of the ordinary production transition predicate under the new directive. (`projects/ducktyper/briefs/ducktyper-principal-app-newsroom-creator-control-contract-2026-09-06.md:96-114`)

## Interpretations

- The smallest robust integration is a provider-free vertical over existing public contracts, not a new monolithic content API.
- Approval and attention policy must be explicit Runtime data because removing routine Operator involvement is an authority-model change.

## Done when

- inspection: A durable receipt chain proves one provider-free App to Runtime to Newsroom to Creator to released DuckTyper to App occurrence across restart.
- inspection: The ordinary successful transition predicate contains no Operator approval action, while exact effect authority remains Runtime-governed.
- inspection: All four participating repository gates and the cross-repo conformance fixture pass at recorded immutable heads.
