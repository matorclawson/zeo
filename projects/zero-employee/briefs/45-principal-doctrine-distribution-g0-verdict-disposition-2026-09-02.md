---
genre: principal-disposition
project: zero-employee
scope: "fleet:multi-organization-doctrine-distribution; dd0:authority-boundary; dd1:strict-admission"
created: 2026-09-02
updated: 2026-09-02
status: ACTIVE
authority: "Principal zep4 disposition of Sparring verdict msg_7fd36537-2b89-411f-bc55-427ed59e4c52 on doctrine-distribution brief 44."
correlation_id: corr_multi_org_doctrine_distribution
source_brief: projects/zero-employee/briefs/44-principal-multi-organization-doctrine-distribution-architecture-recon-2026-09-02.md
source_brief_sha256: 8a8fc61af9f5d7f6379924bc9004ef9e116c9cb57ad1b80d40948be7e63e1501
review_message: msg_7fd36537-2b89-411f-bc55-427ed59e4c52
review_transport: org issue 222 comment 5513322225
reviewed_head: 5e458366f4f7342be882f6993bce92009e90c6d9
---

# Principal disposition — Doctrine Distribution G0 closes with H1–H5

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

## Outcome

The doctrine-distribution recon gate is closed in favor of the architecture in
brief 44, amended by Sparring findings H1 through H5. This is an architecture
disposition, not an implementation release.

The decisive boundary is now explicit:

> The governed organization corpus authors and authorizes doctrine. zeo-runtime
> packages, signs, transports and verifies an already-integrated doctrine release.

zeo-runtime is the distribution boundary and must never become the authority
boundary. A package publication, signing key or GitHub App effect cannot mint fleet
law. The source doctrine commit must first be proven integrated on the registered
governed-corpus trunk under that corpus's review gates.

The immediate containment in brief 44 section 9 remains binding. Until DD1 lands,
`zeo orient` reporting `current: true` means only that a parseable revision marker
was found. It does not attest that required doctrine capabilities exist.

## H1 — bind every release to integrated governed-corpus authority

`DoctrineRelease` gains these load-bearing source fields:

- immutable governed-corpus repository identity, including provider repository ID;
- canonical protected ref;
- exact `source_commit`;
- source path and digest for every released entry;
- evidence that `source_commit` is `TARGET_INTEGRATED` on the canonical ref;
- the governing review and authorization receipt identifiers; and
- the release manifest digest and signature.

The release builder refuses to sign unless a fresh provider observation proves the
source commit is an ancestor of the registered protected ref. Admission independently
re-verifies the repository identity, protected ref, source-commit containment,
manifest signature and installed digests. Cached provider evidence may explain an
offline state but cannot manufacture a source integration proof that was never
recorded.

The signing key is a delivery capability, not authority. Compromise of the key can
forge distribution provenance but cannot make an unintegrated source commit lawful.
The admission conjunction requires both valid release provenance and valid corpus
authority provenance.

## H2 — fleet bytes cannot unilaterally freeze an organization

Admission-forbidding policy lives in the target organization's committed
`CorpusDoctrinePolicy`. A fleet release may declare severity and a recommended
deadline, but those fields do not directly mutate admission state.

For a security release, the policy default is fail closed: the organization enters
`UPDATE_REQUIRED` according to its committed rule. An organization may continue only
through an explicit, reviewed, logged acceptance-of-risk policy commit that binds the
release ID, manifest digest, reason, expiry and approving authority. Silence, network
failure or a local configuration toggle cannot override the default.

This preserves both safety and organizational independence: the default protects an
unattended corpus, while the freeze switch remains in the corpus's own governed law.
The reconciler merely evaluates and reports that policy.

## H3 — auto-integration is decided by capability delta

Path class is not a sufficient safety predicate. Managed-core files can carry the
most authority-sensitive semantic changes in the fleet.

An organization may opt into automatic integration only when all of these hold:

1. the prior and candidate manifests have an identical declared capability set;
2. no schema major changes;
3. source authority and target identity proofs pass;
4. all installed bytes match the candidate manifest;
5. the organization's complete fixtures and CI pass at the exact candidate head;
6. no local divergence, unresolved overlay incompatibility or blocking verdict; and
7. the organization's committed policy permits automatic integration for that
   release channel.

Any capability addition, removal, rename, semantic expansion, schema-major change or
unclassifiable delta routes to that organization's Principal and Sparring. It cannot
receive the automatic integration authorization check.

## H4 — offline operation cannot launder known staleness

DD1 persists the last committed doctrine status record in the corpus. Strict
admission evaluates that record before network freshness.

If the last committed state is `UPDATE_REQUIRED`, loss of network changes only the
freshness observation. It cannot regress the corpus to admissible `LATEST_UNKNOWN`.
Likewise, `LOCAL_DIVERGENCE`, `RUNTIME_TOO_OLD` and `RECONCILIATION_PENDING` remain
blocking until evidence closes them.

`LATEST_UNKNOWN` is available only when the last integrated lock was admissible and
no durable newer blocking state is known. Offline operation may reduce what ZEO knows;
it may never erase what the corpus already knows.

## H5 — admission-lease expiry is schema, not release-time taste

DD1 must define the admission lease before the first critical release. Its schema
names:

- issuance and expiry instants;
- which doctrine status and release it attests;
- organization, project, seat, instance and epoch fencing;
- renewal evidence and the clock source used;
- permitted offline grace, if the committed organization policy grants one;
- the exact acts refused after expiry; and
- recovery behavior after a later valid admission.

Expiry refuses new mutation clocks and governed filings. It does not revoke an
occupancy claim, infer vacancy, terminate a process or grant heartbeat authority.
Heartbeat may report the lease condition but cannot issue, renew or override it.

## Stable probe additions

Sparring's detailed verdict assigns probes 23 through 27. Their stable mapping for
DD0/DD1 SOW authoring is:

| Probe | Required falsification |
| --- | --- |
| 23 | A correctly signed release sourced from a commit not integrated on the registered governed-corpus trunk refuses signing or admission. |
| 24 | A release severity flag alone cannot freeze or admit an organization; the resulting state derives from its committed policy. |
| 25 | A security-release override without an explicit reviewed acceptance-of-risk commit, exact release digest and expiry refuses. |
| 26 | A candidate with any capability-set delta or schema-major delta cannot receive automatic integration authorization. |
| 27 | A corpus with a committed `UPDATE_REQUIRED` state remains blocked after network loss and cannot regress to admissible `LATEST_UNKNOWN`. |

H5 is additionally a mandatory DD1 schema and review obligation. This disposition
does not invent a sixth numbered probe where Sparring assigned none. The DD1 SOW must
turn the expiry contract into its own complete positive, refusal, old-epoch and
offline test set.

Every refusal probe includes a known-bad control showing the test fails when the
enforcing comparison is removed or the escaped condition is restored.

## Generated-bridge review gate

The four path classes from brief 44 remain sufficient. DD5 adds an explicit first-lock
gate: before an organization's first generated bridge is integrated, that
organization's Sparring compares it semantically with the prior boot surface and
checks that local and project overlays remain effective. A byte installation is not a
semantic review.

Files with fleet shape and organization-specific content, including an organization
chart, remain generated bridges. No fifth managed content class or sixth overall path
class is added.

## Custody boundary

The DD0 bootstrap signing key follows the same external-custody principle as the
GitHub App private key:

- it is generated or admitted outside model context;
- it is stored behind the governed local capability boundary;
- no key material appears in argv, environment dumps, logs, manifests, fixtures,
  receipts or actor messages;
- the public trust root is pinned independently of the release it validates;
- rotation requires an overlap or separately authorized trust-root transition; and
- a model may request a bounded signing effect but never read or export the key.

This future custody ceremony belongs to the Operator because no seat may bootstrap
trust from the artifact being trusted. It is not requested now.

## Sequence and execution ownership

The sequence remains:

1. Master integrates and certifies APP-V0 Section C.
2. Master integrates the accepted handover.
3. Master files the consolidated dependency map, including one DD0–DD5 row and the
   independent-executor constraint.
4. Principal disposes map conflicts.
5. Master files a bounded DD0 SOW; Sparring attests H1–H5 and probes 23–27 at that
   exact head; Principal then decides the implementation lease.

DD0 and DD1 have disjoint path potential from RIM0, but disjoint leases do not create
another executor. They run concurrently only if a separately chartered stream or
other authorized executor exists. Otherwise the occupied Master follows the ruled
map order. No wording in brief 44 authorizes hidden parallelism or resequences Master.

The map records:

| Mechanism | Authority owner | Implementation owner | Dependencies |
| --- | --- | --- | --- |
| Doctrine source and organization policy | each governed organization corpus | that organization's governed seats | ruling and review gates on protected trunk |
| Doctrine release, signing, transport and verification | receipts from the source corpus and target policy | zeo-runtime DD0–DD5 plus deterministic delivery controller | APP-V0 effect, A2 host-policy trust, RIM0 identity |
| Generated target bridge acceptance | target organization | target Sparring and Principal when capability delta requires them | DD3 engine and prior-surface semantic comparison |

This closes recon G0. No DD implementation worktree, clock, key ceremony, target
corpus mutation or automatic provider effect is released by this disposition.
