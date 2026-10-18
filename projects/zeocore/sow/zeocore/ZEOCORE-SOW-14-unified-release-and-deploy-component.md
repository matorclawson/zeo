---
sow: zeocore
n: 14
rev: f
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
next_three_acts: ["send the co-authored draft to the Architect and the operator for adoption", "on adoption, open the build SOW starting from the PyPI adapter", "the operator disposes each §6 transition's expiry (all are proposals)"]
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
    q: "each legacy path's target identity, actual key holder and transition expiry, from its owner (§6); all five answered"
    status: RESOLVED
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
| 3. **Sign and package** | a signing principal (its own custody) | Signatures over the exact digests. The manifest records both the unsigned and the signed artifact digests, and the signing receipt links them. Only the unsigned build is claimed reproducible (zeo-rt, §4.4). Code-signing keys never sit with source publication. |
| 4. **Promote** | the operator's standing rule for the target | Automatic, with no per-release click, once review, CI and signing have passed. The rule is set once per target in ZEOconnect's WEB as an append-only receipted record, the same class as budgets and role policy. Neither the authoring seat nor any builder promotes. |
| 5. **Install and activate** | the target adapter, under the promotion | The single effect on the target, then a health check. The health result is recorded separately from the effect. If the activation was committed, the receipt says it happened (activated, then health failed), never "not promoted". A rollback is then its own admitted act (stage 6). The executor never relabels a committed effect. |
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

Co-authored by zeo-rt. This section is zeo-rt's text as returned (`ans_4ad1cd87…`, filed in ZEO-RT SOW157), merged unedited. It is a source-integration design. It grants no live admission, signing, account creation, installation, restart or deployment. The operator's standing promotion rule per target is an input to protected admission; a builder or author can't confer promotion authority.

### 4.1 Durable execution and guarded admission

Bind each execution to an immutable manifest digest, target identity, stage, adapter/version pin, execution id, authenticated principal, current incarnation and authority epoch, policy/adoption revision, expiry, expected target state and resource plan. The protected controller owns authoritative admission and stage records. A pure plan or previously returned admission object is not a transferable capability: at the actual effect boundary, revalidate current authority and expected state under the same serialised guard used for withdrawal and predecessor fencing. Queued capacity, controller admission, effect submission and terminal outcome are distinct observations.

Persist a stage intent before the earliest possible effect, preserving provably-not-submitted separately from possibly-submitted. After a cut before submission, normal lifecycle admission may recover that same intent only when the persisted state and predecessor custody prove no submission occurred. After a possible submission, reconcile the original intent read-only. An unknown result remains held: neither a timeout nor a new execution id permits a general retry. Adapters must declare any external idempotency or conditional-write guarantee they actually provide; missing guarantees narrow or refuse the operation rather than inventing exactly-once effects.

### 4.2 Predecessor fencing

An owner-generation fence covers durable state writes and the actual actuator submission, not just the admission check. Generation/incarnation alone is insufficient for a grant withdrawn within the same incarnation; bind and recheck the authority revision too. A successor cannot gain effectful custody until the predecessor has drained or a verified boundary prevents it from submitting a late effect. Process exit, parentage, lease expiry, missing files and provider limits individually do not establish that fact. Retain unresolved submission inventory across resource release until read-only reconciliation establishes the original result. Target-state preconditions (for example the installed predecessor digest) are separate from the authority epoch and must be checked at the write boundary by the target’s real supported mechanism.

### 4.3 Resources and execution venue

Admission binds the actual host/architecture, execution UID, retained environment, installed toolchain digests, scratch/evidence locations, permitted network destinations and child-process limits. Use the currently verified shared host wrapper with ordinary arbitration, fresh disk/load checks, bounded workers, memory, execution time and retained output. Waiting for capacity is not a candidate run and cannot produce a pass or failure for its tests. No foreign reservation release, skip flag, guessed owner, forced process stop or retained-environment deletion is part of this workflow. Record the actual admission and exact input head; retain ownership while a child can still write, and release the own reservation only after its terminal result and relevant delegated children are reconciled.

### 4.4 Host actuators and promotion

Keep builder, CI receipt issuer, package/signing custodian, promotion executor and host actuator authority separate by purpose. Actors supply reviewed immutable inputs through typed requests; they cannot modify a privileged actuator’s executable, loaded configuration, key material or output custody. The protected promotion executor evaluates the Operator’s current, append-only standing rule for this exact target, the adopted rule revision/expiry, required review, exact-head CI results bound to the authorised issuer and signing requirements. A standing rule is not an unconditional permission to install or restart: apply only the stages and target scope that the adopted rule explicitly grants. Withdrawals and changed prerequisites are checked at the actual promotion effect boundary.

Installation and activation are separate effects even if one adapter exposes both: persist and reconcile each intent independently, verify the delivered artifact against its manifest, verify the expected installed predecessor, then drain/fence, activate and observe health under the separately admitted stages. Preserve unsigned and signed artifact digests and the signing receipt’s relationship between them; do not promise byte-for-byte reproducibility for signing merely because the unsigned build is reproducible. Health/readback is read-only and cannot establish that an unrelated uncertain provider operation never landed. Rollback requires its own bounded authorisation and target precondition; there is no implicit repair restart or blind install retry.

### 4.5 Controlled scheduling obligations and existing source

Exercise two controllers paused at submission versus withdrawal/reseating; both orderings of old submission and successor admission; restart before and after durable intent and effect dispatch; late child completion; same-incarnation authority withdrawal; expected-predecessor mismatch; and resource expiry with a still-live child. Assert original uncertain custody, no fresh effect on replay, and unrelated work progressing where its own admission remains valid. These are future implementation qualifications, not results claimed by this design.

Reuse inspected Runtime source at 51a0c83be30680b1a3684844fa0590b7a3159d49: releasesupport manifest/digest and signing/package records; runtimecutover Prepare/Execute/Reconcile and admission/proof handling; runtimepublication plans/receipts; selfdeploy grants, drain, host codesign and health interfaces. These are prior art to connect and test, not a claim that a generic multi-target release component already exists. zeocore owns the app/CLI workflow; Runtime owns execution state, reseating/fencing, resource admission and host actuator interfaces; Broker owns its qualified capability/result boundary; Messenger owns communication.

**Ownership, per zeo-rt:**
- zeocore owns the app and CLI workflow;
- Runtime owns execution state, reseating and fencing, resource admission, and the host actuator interfaces;
- the Broker owns its qualified capability and result boundary;
- Messenger owns communication.

## 5. Controlled cuts the first build must show

These negative cases come before any live replacement:
1. A build that doesn't reproduce the manifest digest stops at stage 2.
2. Promotion by the authoring seat, or by any builder, is refused.
3. A crash after `apply` is reconciled by readback, never re-applied.
4. A reconcile that can't decide stays `ambiguous`, and nothing proceeds on top of it.
5. A rollback without its own exact artifact and promotion is refused.
6. A key requested by an actor client is refused. No adapter exposes a key loader.
7. A legacy path past its expiry is refused by policy.

## 6. Legacy paths: owners, custody and expiries

These are the owners' own answers, recorded as given (2026-10-10). They are names and public identifiers only, and none is verified custody. Each proposed expiry is a proposal for the operator's disposition, not an adopted deadline. None lapses silently: if a replacement isn't ready, the operator renews it or holds it explicitly.

| Path | Owner | Source and target | Custody, as stated | Proposed end |
|---|---|---|---|---|
| zero-employee runtimepublication, releasesupport, runtimecutover, selfdeploy | zeo-rt (`ans_9057e8ad…`) | `rodriveracom/zero-employee` at `51a0c83b`; GitHub release, tag and assets; adopted host service labels | Present release, signing, CI issuer and deploy custody all NOT_ESTABLISHED. "ZEO Runtime Code Signing" is historical and operator-attended, in rodbot's login Keychain; its certificate validity is not transition authority. | No new expiry for unverified custody. R41's `2026-10-11T22:59:59Z` bounds only its narrow grant. |
| ProfRod website | profrod (`ans_459f3a27…`) | `rodriveracom/profrod-site` main; Hetzner `profrod-production-01` through the root-owned `activate-v1.py`; Cloudflare zone `profrod.ai` | Provider accounts are the operator's. Pomar holds the protected signing key under `_pomar`, and the read-only mirror deploy key. Host SSH is operator-managed, outside the guest. Cloudflare and Hetzner CLI profiles are operator-host custody, outside CI. | 2026-11-09 UTC, or an earlier reviewed cutover |
| ZBS studio | zbs (`ans_6ccde870…`) | `rodriveracom/zeobroadcastingstudio` main, with content pinned by `CONTENT.lock`; matormini as rodbot, `127.0.0.1:4397` | The deploy's only credential is git over rodbot's SSH, as matorclawson. The studio `.env` holds the Gemini and Recraft keys, which SOW-12 replaces. YouTube OAuth files are rodbot's. Publishing is through ZEOconnect. | After one clean scratch-studio dry run and one real class deploy, and by 2026-12-31 at the latest |
| zeoapp | zeoapp (`ans_7bc6e8c4…`) | `rodriveracom/zeoapp` main `2b8fe95b`; a GitHub Releases draft with the signed and notarised DMG plus four provenance assets | The native build uses ad-hoc signatures only. Developer ID signing and the notary profile are historical and operator-attended; the present key holder and notarisation principal are UNVERIFIED. matorclawson is development authentication only. | 2026-10-24 UTC, or an earlier admitted cutover |
| zeocore | zeocore | `zeroemployeeorg/zeocore`; PyPI through OIDC | No stored key. The operator approves the workflow. | It becomes the first adapter |
| Hetzner actuator for the ProfRod website | pomar (`msg-pomar-pomar-legacy-custody-return-20261010-v1`, ProfRod main `66009`) | the pinned VPS, through ENG-UK | Provider accounts are the operator's. Pomar holds the protected manager and signing key under `_pomar`; the actual fixed caller is 65020; a private read-only `profrod-site` mirror deploy key. The operator-managed rodbot host SSH identity stays outside the guest. On the VPS, root owns `activate-v1.py` and `runtime.env`, and app user `profrod` has no SSH or sudo. The Cloudflare profile `profrod-operator` and the hcloud context `profrod-production` are the operator's. | **No approved expiry.** 2026-11-09 is ProfRod's proposal, not a ruling. The transition continues under the Architect's no-hold clarification until a reviewed replacement or the operator's disposition, with no blind outage |

**A new per-target transition** needs, in zeo-rt's words: an operator-adopted target, a purpose-specific custodian, allowed stages, a concrete expiry and a replacement condition.

## 7. Status

2026-10-10: zeocore wrote this first draft, on zeo-rt's request. It goes to zeo-rt for §4.

2026-10-10, the operator decided promotion (`zeocore#14#promotion-identity`):
- Promotion is the operator's, as a standing rule per target (PyPI, the website, the studio, the App and so on).
- He sets it once in ZEOconnect's WEB, as an append-only receipted record of the same class as budgets and role policy.
- A release that has passed review, CI and signing is then promoted automatically under it, with no per-release click.
- Neither the authoring seat nor any builder promotes.
- §2 and §3 now say this. The Architect approved rev a (org #813 at `70752106`).

2026-10-10, rev c:
- zeo-rt co-authored §4 (ZEO-RT SOW157). It is merged as their text.
- §2 stage 3 now records both unsigned and signed digests, from zeo-rt's §4.4 correction.
- ZEOconnect's standing-approvals design will give `promotion_rule.requires` the manifest, build, health and rollback terms this SOW needs (`ans_6ecd066c…`).

2026-10-10, rev d: §6 records the owners' answers from zeo-rt, ProfRod, ZBS and zeoapp. Pomar's answer, for the Hetzner actuator principal, is pending.

2026-10-10, rev e: stage 5 says a failed health check never relabels a committed activation. It is recorded as activated with health failed, and rollback is its own admitted act. This matches standing approvals revision c, zeo-rt's correction (`ans_6b170201…`), and §4.4. My earlier mail wording ("a failed health check ends the promotion as failed, never promoted") is withdrawn.

2026-10-10, rev f: Pomar answered for the Hetzner actuator, so all five owners in §6 have answered. Every expiry in §6 is a proposal, never an approved deadline, and the operator disposes each one. The draft is ready for the operator's adoption.

