---
genre: principal-recon
project: zero-employee
scope: "fleet:multi-organization-doctrine-distribution; runtime:doctor-orient; delivery:github-app"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 grounded architecture proposal under Operator direction to keep multiple organizations current without routine Operator intervention."
org_ground: 6c74d054bc187627be5adb5ca6ccfc5bb9e07cd3
work_ground: 78664a4f6f14753dc237246bc7128bd181199595
installed_zeo_version: 0.12.0
correlation_id: corr_multi_org_doctrine_distribution
---

# Principal recon — durable doctrine distribution across multiple organizations

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

ZEO needs a versioned doctrine-distribution control plane. A corpus must no longer
infer currency from a local `Rev 17` string or depend on a seat remembering which
sibling checkout to compare. The durable model is:

```text
signed DoctrineRelease
        ↓
registered CorpusDoctrinePolicy + local overlays
        ↓
modelless Doctrine Reconciler creates or updates one exact-head PR
        ↓
corpus CI proves the candidate and integration controller lands it
        ↓
zeo orient --strict admits a seat only against the integrated lock and bytes
```

Boot performs no worktree mutation. It checks an installed, digest-bound state and
refuses unsafe admission. Downloading or copying doctrine directly into a seat's
checkout at boot would mix discovery, mutation, review and execution under the
arriving actor, create dirty trees and race concurrent seats. Automatic maintenance
belongs to a deterministic reconciler outside actor sessions.

This is not speculative hygiene. The profrod-site Sparring reported that it searched
its corpus and found no written message protocol. The corpus contains the original
30 August protocol evidence, but not the skill or linter path that current seats are
taught to use. The failure has crossed org, role and tool boundaries.

## 1. Hard-byte census

Observed on 2026-09-02 from committed checkouts and current provider heads:

| Corpus | Observed head | Message skill | Local linter | What boot reports |
| --- | --- | --- | --- | --- |
| `rodriveracom/org-zeroemployeeorg` | observed `origin/main` `6c74d054bc187627be5adb5ca6ccfc5bb9e07cd3` | present, SHA-256 `200d5a840fffaffea7a2eef99b57acb56038abdf60b593e647220ac8e9eef590` | present, SHA-256 `866ab5e33b5cee4c9693e537e5fa28d29ea30de04d55af32c394e22a9b9d8bbe` | Rev 17, current |
| `rodriveracom/org-profrodai` | `d262f437be744ab4bbd91b1686689530d0afcfa2` | missing | missing | Rev 17, current |
| `rodriveracom/org-ducktyper-ai` local observed head `5eb0e3ee280c4f614179c04f71aecb70875f75dc` | missing | missing | Rev marker exists |
| `rodriveracom/org-rasahq` local observed head `99ac047f2be63c73c33a222b5147668625c4bf0b` | missing | missing | Rev 17, current |

The profrodai corpus is not devoid of the protocol. It carries
`ruling/SPARRING-EVIDENCE-FLEET-MESSAGE-PROTOCOL-2026-08-30.md`, including the
original message fields and a same-day finding that incorporation had no owning
seat. Its current `roles/BOOT-PRINCIPAL.md` also names the protocol. But
`roles/BOOT-SPARRING.md`, the Claude and Codex Sparring entrypoints, and §5a do not
route the actor to a concrete authoring skill or linter. A long evidence filing is
not a discoverable operating mechanism.

The zeroemployee corpus itself already recorded the intended propagation contract in
`ruling/SPARRING-OWNERSHIP-MESSAGE-ENVELOPE-PROTOCOL-2026-08-31.md`: add one skill,
one generator/linter, one doctrine fold and per-role deltas, then distribute through
the revision/resync machinery. The local zeroemployee implementation shipped; the
fleet propagation did not.

## 2. What exists today

### 2.1 Local path-to-path resync

zeo-runtime 0.12.0 exposes:

```text
zeo --resync-check <upstream-local-path> [target-local-path]
zeo --resync-apply <upstream-local-path> [target-local-path]
```

`src/zero_employee/core.py` walks five hard-coded shared-machinery roots:
`claude-md`, `roles`, `authoring`, `intake`, and `tools`. An inherited target file
with `UPSTREAM-SHA` is compared to the current local upstream byte digest. A target
file without the marker is `SKIP`, meaning locally authored and never overwritten.
Missing upstream and missing target files are reported. Apply refuses a dirty
upstream, performs literal path/layout substitutions and never commits or pushes.

This mechanism has valuable invariants worth retaining:

- content hashes, not timestamps, detect drift;
- locally authored overlays are not silently overwritten;
- a dirty upstream is refused;
- new shared paths can appear as `MISSING-TARGET`;
- apply and check are separate; and
- the current tests cover stale, missing, local-overlay and transform behavior.

### 2.2 Repo scaffolding and equip

The package carries scaffold templates for Claude, Codex, Cursor and generic agent
bridges. `zeo equip` resolves repo-local, environment, per-user and packaged template
precedence and stamps generated files with source hashes. This is already the correct
shape for a generated bridge layer.

It is not a doctrine release system. At work head
`78664a4f6f14753dc237246bc7128bd181199595`, the packaged `_ZEO_SKILLS` set does
not include a message-envelope skill and the Master/Sparring templates do not load
one. `zeo equip` also preserves an existing file by default, so a stale installed
bridge can survive indefinitely unless a caller deliberately asks for diff/force.

### 2.3 Envelope enforcement

The installed package already supplies `zeo envelope new` and `zeo envelope lint`.
Its commit hook lints staged files that look like envelope messages. That gate cannot
help an actor who was never told to generate or lint a GitHub issue comment, and it
does not inspect provider comments before send. Mechanism exists below a missing
distribution and invocation layer.

### 2.4 Provisioning bundles

RULING-378 and `src/zero_employee/provisioning.py` establish useful adjacent law:
closed data-only bundles, bootstrap identity outside the bundle it authorizes,
secret-free receipts, target containment, pre-existing-target refusal, ownership-
safe teardown and recovery. Doctrine distribution should reuse its closed-manifest,
preflight and receipt principles. It must not reuse secret provisioning itself or
let a doctrine bundle manufacture the identity that trusts the bundle.

## 3. The measured failures

### F1 — `orient` currently asserts currency without measuring it

At work `origin/main`, `src/zero_employee/orient.py::_governance` sets
`current=True` whenever it can parse any canonical revision. It does not compare a
release, manifest, upstream digest or required capability.

Behavioral reproduction:

- `zeo orient --json` in profrodai says `canonical_rev: 17, current: true`;
- `zeo orient --json` in org-rasahq says the same;
- both corpora lack `authoring/message-envelope-SKILL.md`; and
- profrodai's explicit resync check against its declared upstream exits 1 with six
  stale items.

This is an ornamental-current defect: a field named `current` is always affirmative
when the corpus is merely parseable.

### F2 — there is no globally identified upstream

The checker accepts an arbitrary local directory. Profrodai's inherited banners name
the former `sovereignagents/org`; the live checkout lineage now spans ducktyper and
zeroemployee corpora. Against ducktyper, profrodai reports six stale items. Against
zeroemployee, it reports 106 stale or missing items because zeroemployee's local
watchdog fixtures, historical doctrine revisions and other project-specific tools are
mistaken for fleet doctrine.

A path is not a release identity. “Use the current org checkout” cannot work once
there are multiple orgs with legitimate local machinery.

### F3 — revision integers do not identify content

All sampled corpora call themselves Rev 17 while their hashes and capabilities differ.
The same integer therefore identifies multiple byte sets. A comparison of integers
alone cannot answer whether a required skill, agent bridge or refusal gate exists.

### F4 — `SKIP` preserves overlays but also hides mandatory evolution

The local-file rule correctly protected profrodai's purpose-authored Sparring boot doc
from destructive re-derivation. It also means a new mandatory protocol paragraph can
never arrive there through file replacement. The current machinery has no typed patch
point or required-capability assertion for local overlays, so “do not overwrite” and
“must receive new fleet law” cannot both be satisfied mechanically.

### F5 — checks are operator- and topology-dependent

The upstream checkout must exist locally, be clean and be named correctly by the
caller. No boot entrypoint invokes the check. `zeo doctor` without a file is not a
corpus doctor; it exits 2 with usage. The prior RULING-097 tests explicitly describe
the trigger as the missing piece, but currency is still not part of orientation.

### F6 — new organizations inherit package lag

org-rasahq was scaffolded after the message protocol shipped locally yet lacks its
skill and linter. The package supplies the envelope command but its scaffold/equip
templates omit the skill and invocation. The defect therefore reproduces in newly
created organizations; this is not only old-corpus drift.

### F7 — actor boot is too late for safe self-update

By the time Claude or Codex reads its seat instructions, its process and provider
identity already exist and its worktree may hold other work. Letting that actor fetch
and overwrite instructions creates:

- self-modification by the governed subject;
- dirty-tree and shared-checkout collisions;
- partial updates if the process dies;
- unreviewed transforms;
- network-dependent boot; and
- divergent doctrine across simultaneously starting seats.

Boot may verify and refuse. It must not silently repair its own authority source.

## 4. Required architecture

### 4.1 `DoctrineRelease` — immutable fleet input

zeo-runtime publishes one immutable release manifest with every doctrine-capable
release. Minimum fields:

```yaml
schema_version: 1
release_id: doctrine_2026_09_02_01
channel: stable
source_repository_id: <immutable numeric repository identity>
source_commit: <40-hex>
manifest_sha256: <digest>
minimum_zeo_version: 0.13.0
capabilities:
  - message-envelope-v1
  - exact-head-delivery-state-v1
entries:
  - logical_id: authoring.message-envelope
    source_path: doctrine/authoring/message-envelope-SKILL.md
    target_class: managed-core
    sha256: <digest>
    mode: file
    applicability: [corpus]
```

The release contains only fleet doctrine and generated bridge templates. Org rulings,
project SOWs, local evidence, credentials and zeroemployee-only watchdog state are
excluded by manifest rather than inferred from top-level directory names.

The release is digest-bound and signed by the delivery capability. The signing key,
trusted repository identity and installed zeo version are bootstrap roots and cannot
be supplied by the release they validate.

### 4.2 `CorpusDoctrinePolicy` — committed per organization

Each org corpus carries a small stable policy, for example
`governance/doctrine-policy.toml`:

```toml
schema_version = 1
organization_id = "profrodai"
repository_id = 123456789
channel = "stable"
release_constraint = ">=2026.09.02"
required_capabilities = ["message-envelope-v1"]
auto_update = "safe-managed-only"
layout_adapter = "projects-v1"
local_overlay_roots = ["governance/local", "roles/local"]
```

Policy selects a release and layout adapter; it never points at an operator's local
checkout. Repository identity uses the provider's immutable numeric ID, not a mutable
owner/name string. Projects inside one corpus share the core release but retain
project-qualified overlays, seat occupancy and work clocks.

### 4.3 Managed core, generated bridges and overlays are separate classes

Every target path has exactly one class:

1. `managed-core` — byte-derived from the release; local edits refuse reconciliation;
2. `generated-bridge` — Claude/Codex/Cursor entrypoints generated from logical
   capabilities and org policy;
3. `org-overlay` — locally authored additive policy with stable extension points;
4. `project-overlay` — project-qualified additions; and
5. `evidence` — rulings, SOWs, messages and receipts, never redistributed.

Local boot files are not patched by string substitution. Generated bridges load a
stable core instruction plus declared overlays. A mandatory new capability enters the
core/bridge manifest; an overlay cannot shadow or delete it. This resolves F4 without
overwriting the org-specific content that `SKIP` was designed to protect.

### 4.4 `DoctrineLock` and receipt

Successful reconciliation commits `governance/doctrine.lock.json`, binding:

- release and manifest digest;
- runtime compatibility;
- policy digest;
- layout adapter and transform version;
- every installed managed/generated path and digest;
- every loaded overlay path and digest;
- prior lock identity; and
- reconciliation receipt and exact candidate commit.

The lock describes what is integrated, not what is merely available. It is the input
to boot admission and can be rebuilt and independently compared with the tree.

### 4.5 Read-only boot admission

`zeo orient --strict` and guarded `zeo seat launch` evaluate:

```text
policy present
→ lock valid
→ signature and manifest valid
→ installed zeo compatible
→ managed/generated bytes equal lock
→ required capabilities present
→ overlays parse and do not shadow core
→ seat identity and corpus registration valid
```

Possible states are explicit:

- `CURRENT` — exact integrated lock and bytes satisfy policy;
- `UPDATE_AVAILABLE` — newer observed release, current installed state still allowed;
- `UPDATE_REQUIRED` — policy or security release forbids new seat admission;
- `LOCAL_DIVERGENCE` — managed bytes differ from lock;
- `RUNTIME_TOO_OLD` — installed zeo cannot interpret the selected release;
- `UNMANAGED` — no policy/lock;
- `LATEST_UNKNOWN` — offline or registry unavailable; last integrated state is named,
  never falsely called globally latest; and
- `RECONCILIATION_PENDING` — exact update candidate exists but is not integrated.

`current` is never derived from a revision marker alone. Human output and JSON use the
same typed result. Non-strict `orient` may render warnings for exploration; a governed
seat claim, new mutation clock or authoritative filing requires strict admission.

### 4.6 Modelless reconciliation and integration

A Doctrine Reconciler, not a seat, watches released manifests and the registered
corpus list. For each corpus it:

1. fetches the exact release and verifies signature/digest;
2. fetches protected target and policy by immutable repository identity;
3. computes a complete plan without mutation;
4. refuses local divergence, overlay shadowing or incompatible runtime;
5. writes into an isolated ephemeral checkout;
6. regenerates bridges and lock atomically;
7. runs corpus CI plus release-provided compatibility fixtures;
8. opens or updates one doctrine-update PR per corpus;
9. emits exact-head review and integration conditions; and
10. after integration, re-fetches target bytes and records certification.

This should reuse the least-privileged GitHub App and delivery controller rather than
create a `Doctrine Integrator` seat. Safe, byte-derived managed-only changes may be
conditionally auto-integrated under corpus policy. Overlay conflicts, capability
removal, major schema changes or failed fixtures route to that org's Principal and
Sparring. The Operator is not a merge button.

### 4.7 Running-session transition

An already-running actor cannot be made current by changing files underneath its
context. On a critical doctrine release, the coordination controller injects a typed
`DoctrineUpdateNotice` naming the old and new release IDs. The actor may checkpoint
and stop, but cannot begin a new mutation clock or issue new authority after its
admission lease expires. A fresh guarded launch consumes the new lock.

No heartbeat grants doctrine authority. Heartbeat only makes the stale running
instance observable.

## 5. Why not copy at boot

The Operator's proposed doctor check is the right admission point and the wrong
mutation point. The safe split is:

| At boot | Outside boot |
| --- | --- |
| read policy, lock and actual bytes | fetch releases |
| report exact state | compute transforms |
| refuse critical drift | create isolated candidate checkout |
| point to existing update receipt | run gates and publish PR |
| never dirty the actor's tree | integrate under exact authorization |

The experience remains one command: `zeo seat launch ...` either starts a current
seat or reports the exact pending update/incident. The absence of Operator interaction
comes from the reconciler and conditional integration, not from making boot unsafe.

## 6. Minimum acceptance probes

1. The current profrodai fixture, with Rev 17 but no message skill, returns
   `UPDATE_REQUIRED`, never `current: true`.
2. A corpus at an older release with all bytes internally consistent reports
   `UPDATE_AVAILABLE` or `UPDATE_REQUIRED` according to policy.
3. A missing newly managed file is detected even when no target marker exists.
4. A modified managed file returns `LOCAL_DIVERGENCE`; reconciliation never
   overwrites it or opens an auto-mergeable candidate.
5. An org overlay survives upgrade byte-identically and remains referenced by lock.
6. An overlay attempting to shadow a required core capability refuses.
7. A zeroemployee-local watchdog path is absent from a profrodai plan unless an
   explicit applicability selector includes it.
8. Wrong repository numeric identity refuses before any checkout mutation.
9. Tampered manifest, entry or signature refuses with stdout free of untrusted prose.
10. Installed runtime below `minimum_zeo_version` returns `RUNTIME_TOO_OLD` before
    interpreting new entries.
11. Offline boot validates the integrated lock and reports `LATEST_UNKNOWN`; it does
    not claim global currency or fail solely because the network is absent.
12. Boot produces no tracked or untracked worktree change.
13. Interrupted reconciliation leaves no partial authoritative lock; retry converges.
14. Two reconcilers for one corpus produce one candidate or one explicit loser.
15. The candidate PR is bound to exact base, release, policy and generated tree digest.
16. Post-merge certification proves every lock path at protected target.
17. Claude and Codex Master, Sparring and Stream bridges all expose the same required
    capability set after generation.
18. `message-envelope-v1` makes `zeo envelope new` and lint-before-send discoverable
    from a fresh profrod-site Sparring boot without cross-corpus search.
19. Removing that skill reference or disabling the admission comparison makes the
    corresponding test fail before restoration.
20. A running pre-update actor receives a notice and is refused a new mutation clock
    after its doctrine admission lease expires.
21. Rollback installs the prior complete release and lock; it never mixes generations.
22. Migration over zeroemployee, profrodai, ducktyper and org-rasahq produces four
    independently certified locks with preserved overlays.

Every refusal probe must be observed failing against the escaped condition before its
enforcement is restored. Shared implementation tests do not replace source-to-
implementation review.

## 7. Implementation packets

### DD0 — release boundary and registry

Define `DoctrineRelease`, `CorpusDoctrinePolicy`, `DoctrineLock`, repository identity,
path classes, overlay rules, signing boundary and the registered corpus projection.
Produce manifests for the four observed corpora without applying them.

### DD1 — status and strict admission

Replace ornamental `current=True` with the typed status evaluator. Wire the same
result into `zeo doctrine status --json`, `zeo doctor --doctrine`, `zeo orient
--strict`, guarded seat launch and relay registration. Preserve non-strict read-only
orientation for diagnosis.

### DD2 — deterministic plan/apply engine

Generalize the useful hash/transform pieces of `resync_check` and `resync_apply` around
the release manifest. Plan first, stage a complete generation, write a receipt, then
atomically materialize the candidate tree. No commit, provider call or actor launch is
inside the core engine.

### DD3 — generated seat bridges

Move required capabilities into packaged logical templates. Generate Claude/Codex
bridges from core plus org/project overlays. Include `message-envelope-v1` as the first
cross-org proof and retain the locally authored profrod property instructions as an
overlay fixture.

### DD4 — unattended fleet reconciler

Extend the delivery GitHub App/controller to observe doctrine releases, reconcile all
registered corpora, maintain one PR per corpus, publish exact-head checks and integrate
safe candidates conditionally. This is a service effect executor, not a seat.

### DD5 — migration and retirement

Migrate zeroemployee, profrodai, ducktyper and org-rasahq; certify fresh Claude and
Codex boots; then retire arbitrary local-upstream resync as the fleet path. Keep a
read-only import adapter for historical marked files until every corpus has a lock.

## 8. Sequencing and ownership

This program satisfies the raised meta-work bar twice: one concrete paid failure is
the profrod-site Sparring's inability to locate the protocol, and the corpus census
shows the same missing skill in three organizations. It is therefore admissible, but
admission is not permission to interrupt the current APP-V0 Section C integration.

The consolidated dependency map must add one row:

| Mechanism | Owner | Prerequisites and consumers |
| --- | --- | --- |
| Doctrine release, strict admission and reconciliation | zeo-runtime Doctrine Distribution DD0–DD5 | consumes APP-V0 delivery effect, A2 managed host-policy trust and RIM0 organization/project identity; supplies current boot bridges to every org and MG-A protocol discovery |

Recommended order:

1. finish APP-V0 Section C integration and certification;
2. land the consolidated dependency map;
3. execute DD0 and DD1 as a bounded read-only/status kernel in parallel only where
   leases and executor instances are genuinely independent;
4. do not let DD2–DD5 displace the already-ruled RIM0 mutation sequence without a
   fresh Principal decision; and
5. make `message-envelope-v1` the first end-to-end migration fixture.

The zeroemployee Runtime Master owns implementation sequencing. Each affected org's
Principal owns its overlay policy; each affected Sparring reviews the candidate for
that corpus. One fleet release does not collapse independent org authority.

## 9. Immediate containment pending implementation

Until DD5 lands:

- profrodai seats treat
  `ruling/SPARRING-EVIDENCE-FLEET-MESSAGE-PROTOCOL-2026-08-30.md` as the local
  protocol source and use installed `zeo envelope new` plus `zeo envelope lint`;
- every sender re-fetches and lints the posted body;
- `zeo orient` currency output is treated as `PRESENCE_OF_REVISION_ONLY`, not proof
  of fleet currency;
- no org runs `--resync-apply` against zeroemployee's whole corpus as a substitute
  for a release manifest; and
- any manual containment change is one reviewed PR per corpus and is explicitly
  transitional, not the fleet distribution mechanism.

## 10. Decision requested from Sparring

Attack these load-bearing claims at exact bytes:

1. Is a zeo-runtime-published doctrine release the correct fleet authority boundary,
   or must release bytes live in a separately governed corpus?
2. Does strict boot admission preserve org independence, or can a compromised fleet
   release wrongly freeze every organization at once?
3. Are core/bridge/overlay/evidence classes sufficient to preserve purpose-authored
   profrod boot docs without hiding mandatory law?
4. Which release changes may auto-integrate without an org-specific verdict?
5. Does the offline state avoid both unsafe admission and needless fleet-wide outage?
6. Is the running-session expiry rule authority-safe without turning heartbeat into
   authority?
7. Does DD0/DD1 fit before RIM0 without repeating the governance-work displacement the
   meta bar was written to stop?

No implementation, target-corpus copy, target-provider mutation or automatic update
is authorized by this recon. Filing and reviewing this brief in the private org corpus
is the only present mutation. The next act is one Sparring verdict, then a Principal
disposition and one bounded DD0 SOW.
