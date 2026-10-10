---
sow: zeocore
n: 14
rev: b
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator ruling 2026-10-10, relayed by the Architect (msg-architect-actor-policy-ruled-zeocore): no per-seat exceptions; one unified deploy and release mechanism replaces legacy per-seat paths, which run only as named, expiring transitions; zeocore and zeo-rt propose it. zeo-rt asked zeocore to write the first draft (ans_e6d8e14eccee77b7, ZEO-RT SOW156 at records/zeo-rt 4b5a6adb)"
cites: "ZEO-RT-SOW-156 (sha256 f8c647f0…); actor-permissions policy v3 (Architect thread 2026-10-10); Broker 1.4 draft 6 §8 (promotion separate from building); ZEOCORE-SOW-13; zeocore #94 and #96 (the zeocore command)"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 5   # (1) this draft co-authored with zeo-rt, (2) the owner and expiry inventory in §6 answered by each owner, (3) the operator adopts the shape, (4) the component built, first adapter PyPI, (5) each legacy path retired at its expiry
next_three_acts: ["zeo-rt co-authors §4 (runtime execution, predecessor custody, resources, host actuators)", "ask each owner in §6 for its target identity, key holder and transition expiry", "send the adopted draft to the Architect and the operator"]
done_when: "the operator adopts a unified release component, or rules otherwise; building it is a separate SOW"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow14
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow14-unified-release
last_host: matormini
last_head_sow_repo: b8d549984
last_head_work_repo: 8c4a90a4
open_questions:
  - id: zeocore#14#owners-and-expiries
    q: "each legacy path's target identity, actual key holder and transition expiry, from its owner (§6)"
    status: OPEN
  - id: zeocore#14#promotion-identity
    q: "operator: which identity promotes a release (separate from every builder), and where its keys live"
    status: RESOLVED
ledger:
  - claim: legacy-paths-from-zeo-rt
    state: FINDING
    commit: zeo-rt records 4b5a6adb
    check: "zeo-rt's reply lists inspected source, not live runs: runtimepublication, releasesupport, runtimecutover and selfdeploy in rodriveracom/zero-employee 51a0c83b; owner-reported paths for ProfRod (CI, signed package, Hetzner actuator, cache purge, via Pomar), ZBS (scripts/deploy/studio.sh, port 4397 restart), zeoapp (build, then separate signing and notarisation), and zeocore (release-check, then PyPI OIDC). No credential custody is verified for any of them"
---

# ZEOCORE-SOW-14: one release and deploy component

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DESIGN`. First draft by zeocore. zeo-rt co-authors §4.

This is a design only. It grants no deployment, qualifies no legacy code, creates no service and reads no credential.

## 1. The ask

The operator ruled that there are no per-seat exceptions. Legacy deploy, release and credential paths keep running only as named, expiring transitions until one unified mechanism replaces them. zeocore and zeo-rt propose that mechanism.

## 2. The shape

A release moves through fixed stages. Each stage that can have an effect runs under its own permission, records its intent durably before it acts, and ends in an immutable receipt.

| Stage | Who | Effect |
|---|---|---|
| 1. **Manifest** | the owning seat, by PR | A reviewed `release.yaml`: what ships (artifacts named by digest), where (target), under which policy. Merged by the merger like any source. |
| 2. **Build** | CI, with no deploy authority | Deterministic build evidence: input commit, toolchain pins and output digests. A build that doesn't reproduce the manifest's digests stops here. |
| 3. **Sign and package** | a signing principal (its own custody) | Signatures over the exact digests. Code-signing keys never sit with source publication. |
| 4. **Promote** | the operator's standing rule for the target | Automatic, with no per-release click, once review, CI and signing have passed. The rule is set once per target in ZEOconnect's WEB as an append-only receipted record, the same class as budgets and role policy. Neither the authoring seat nor any builder promotes. |
| 5. **Install and activate** | the target adapter, under the promotion | The single effect on the target, then a health check. |
| 6. **Rollback** | the target's standing rule, or the operator | An authorised effect with its own exact artifact and target, never a blanket escape. |

These rules hold throughout:
- **Durable intent before any possible effect.** Each stage writes its intent (manifest digest, stage, target, attempt) before acting.
- **No blind retry, and no new key to escape uncertainty.** A lost answer is reconciled read-only against the original operation, by readback on the target. This is the pattern of 1.3.0 §4.5 and 1.4 §5.3.
- **Immutable receipts.** A completed stage's receipt is never edited. A later stage cites the earlier receipts by digest.
- **Privilege by purpose, not by seat.** Source, check, merger, signing and promotion each have their own custody. No seat holds a deploy key.

## 3. The target adapter

One typed interface per target. zeocore owns the interface and its conformance fixtures. Each adapter is a reviewed module:

```text
class TargetAdapter(Protocol):
    target: TargetId                       # e.g. pypi:zeocore, github-release:owner/repo
    def plan(manifest, receipts) -> Plan          # pure: what would change, no effect
    def admit(plan, promotion) -> Admission       # checks authority through the real boundary
    def apply(admission, intent) -> Outcome       # the one effect; outcome may be ambiguous
    def reconcile(intent) -> Outcome              # read-only: what the target shows now
    def health(outcome) -> Health                 # post-activation check, read-only
```

- `apply` never retries internally. An unknown outcome is `ambiguous`, and only `reconcile` resolves it.
- `admit` checks authority at the actual submission boundary (the target's own permission system), not by trusting the caller. The promotion it checks is the operator's standing rule record for that target, cited by id in the receipt.
- **Adapters, first to last:**
  - PyPI through OIDC trusted publishing (zeocore's path today);
  - GitHub release assets (zeo-rt's runtimepublication is prior art);
  - host actuators (zeo-rt's selfdeploy and runtimecutover; ProfRod's Hetzner actuator, through Pomar);
  - Apple signing and notarisation (zeoapp);
  - process restart on a host (ZBS's studio).
  Vercel and others only once an owner inventories them. No adapter is invented from a product name.

The operator and seats drive it through the zeocore command (JSON lines, one exit family). Its stages are `zeocore release plan | admit | apply | reconcile | status`. Each stage only asks a principal that holds its authority. Actor clients never load keys.

## 4. Runtime execution, predecessor custody, resources and host actuators

To be co-authored by zeo-rt, from SOW156: where each stage executes, how a predecessor's custody passes to its successor, resource admission, and how host actuators are reached. This draft leaves the section to zeo-rt, rather than guess its shape.

## 5. Controlled cuts the first build must show

These negative cases come before any live replacement:
1. A build that doesn't reproduce the manifest digest stops at stage 2.
2. Promotion by the authoring seat, or by any builder, is refused.
3. A crash after `apply` is reconciled by readback, never re-applied.
4. A reconcile that can't decide stays `ambiguous`, and nothing proceeds on top of it.
5. A rollback without its own exact artifact and promotion is refused.
6. A key requested by an actor client is refused. No adapter exposes a key loader.
7. A legacy path past its expiry is refused by policy.

## 6. Legacy paths: owners and expiries still unknown

Each must come from its owner before the path is replaced. Nothing here is verified custody.

| Path | Owner to answer | Unknown |
|---|---|---|
| zero-employee runtimepublication, releasesupport, runtimecutover, selfdeploy | zeo-rt | present key ownership, target identities, expiry |
| ProfRod site: CI, signed package, Hetzner actuator, cache purge | ProfRod, Pomar | canonical repository pin, actuator principal, expiry |
| ZBS studio: `scripts/deploy/studio.sh`, port 4397 restart | ZBS | canonical repository pin, target identity, key holder, expiry |
| zeoapp: native build, then signing and notarisation | zeoapp | release adapter pin, protected signer, expiry |
| zeocore: `release-check.sh`, then PyPI OIDC | zeocore (operator approves the workflow) | none; it becomes the first adapter |

## 7. Status

2026-10-10: zeocore wrote this first draft, on zeo-rt's request. It goes to zeo-rt for §4.

2026-10-10, the operator decided promotion (`zeocore#14#promotion-identity`):
- Promotion is the operator's, as a standing rule per target (PyPI, the website, the studio, the App and so on).
- He sets it once in ZEOconnect's WEB, as an append-only receipted record of the same class as budgets and role policy.
- A release that has passed review, CI and signing is then promoted automatically under it, with no per-release click.
- Neither the authoring seat nor any builder promotes.
- §2 and §3 now say this. The Architect approved rev a (org #813 at `70752106`).

