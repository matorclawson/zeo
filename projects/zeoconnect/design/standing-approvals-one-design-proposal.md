# Standing approvals: one record design for budgets, role policy and release promotion

**Status:** PROPOSED, 2026-10-10, revision d. Revision d makes every record citable by revision and sha256, as zeo-ledger asked (`ans_fa1a34cd8c8d0178`). The actor-permissions ruling r2 cites this design as the one standing-approval model. Revision c (org `9742db9f`) was cleared by RT (`ans_e01fb0ce4efc19a1`) and zeocore. Revision c Revision c makes two corrections from RT (`ans_04cb4500ce410e53`), which closed S1 to S4 on paper:
- build reproduction covers unsigned digests only;
- health is recorded independently of the promotion's effect.

Revision b folded in:
- zeocore's four promotion terms (`ans_046f9e685a57aa41`);
- RT's S1 to S4 (`ans_4f4dc19f28c8db9a`, RT SOW157).

The Architect approved revision a's shape (`ans_3ab28f7097c1a4a5`). Revision a (org `d857902a`) is replaced in place, because it hasn't landed on main. It is for review by the Architect, zeocore, RT and zeo-ledger. Zeo-ledger owns the canonical adoption route.
**Asked by:** the operator's decision (via the Architect, `msg-architect-release-promotion-decision-zeoconnect`): release promotion is the operator's, as a standing rule per target, set once in ZEOconnect's web page as an append-only receipted record "like a budget". A release that has passed review, CI and signing is then promoted under it automatically. Neither the authoring seat nor any builder promotes. ZEOconnect is to give budgets, role policy and promotion rules **one design**.
**Related:**
- 1.3.0 draft 8 §4.3 (budget records, cleared by all three reviewers);
- 1.4 draft 7 §2 and §2.1 (the role topology, and the import from `actors.yaml`);
- ZEOCORE-SOW-14 (release and promotion);
- RT SOW-150 point 1 (a guarded promotion of the Broker itself).

## 1. What the three have in common

Each is a person's standing permission for a class of automatic act, given once instead of per act:

| Kind | Permits | Scope | Used by |
|---|---|---|---|
| `budget` | billed calls up to a cap | one connection, at one revision | 1.3.0 claims |
| `role_policy` | GitHub operations on a fork and gold | one principal-and-role binding | 1.4 operations |
| `promotion_rule` | promoting a qualified release to a target | one target, such as PyPI, the website, the studio, the App or ZEOconnect production | the promotion step |

## 2. One record shape

`standing_approval {record_id, kind, scope, terms, evidence?, replaces?, actor, at, source?}`

- **Append-only, with an authoritative order (RT S1).** A change is a new record, and a record is never edited. Revocation is a record whose `terms` is `revoked`.
  - **Current** means the record at the scope's highest **revision**: a monotonic counter that the protected store assigns, serialised per scope. It never means the last arriving timestamp, or a caller's clock.
  - A write must name, in `replaces`, the scope's current record. Otherwise it is refused as a conflict, so two stale writes can't silently supersede a revocation.
  - A scope whose current record is revoked, absent, expired or unverifiable permits nothing.
- **Who sets it:** only a signed-in member holding the organisation's `owner` role, in WEB. That is the operator. No seat, builder or app writes one.
- **`scope`** names exactly one thing:
  - a connection and its revision (`budget`);
  - a binding (`role_policy`);
  - a target (`promotion_rule`).

  A scope bound to a revision is void when the revision changes (1.3.0 §4.3).
- **`terms`** are kind-specific, and every kind has a strict schema:
  - `budget`: cap, period, per-call maximum, price table versions and the egress confirmation;
  - `role_policy`: the role's operations, repositories, prefix and pins;
  - `promotion_rule`: the qualification required, described in §3.
- **`source`** is set when a record was imported, for example `actors.yaml` at a commit with its sha256 (1.4 §2.1). An import is a proposal until the owner applies it in WEB. A source hash confers no authority (RT S1).
- **Who the owner is.** The `owner` role comes from the authenticated identity system: a WEB session signed in as a member holding that role. It never comes from a request field, and never from an actor principal (RT S4).
- **Citable (zeo-ledger).** Every record has a canonical byte form: RFC 8785 JSON of all its fields except `record_sha256`. Its `record_sha256` is the sha256 of those bytes, fixed when the record is written. A record is cited as `(record_id, revision, record_sha256)`. Every receipt made under an approval carries that triple, whether a budget reservation, a GitHub operation, a promotion or a merger's decision, so it names exactly the rule it ran under, the way the merger names its veto list's revision. The read API returns each record with its triple, so anyone can recompute the sha256.
- **Receipted, and guarded at the effect (RT S2).**
  - Every act under an approval binds the scope, the record's revision and the authority epoch into its intent and its receipt.
  - It is checked twice: at admission, and again at its **final fence**, immediately before the effect, in the transaction that holds a shared lock on the scope's current-record row. A new record, or a revocation, takes that row exclusively (as 1.3.0 §4.5 and 1.4 §5.3 do).
  - Either the withdrawal commits first and the act doesn't submit, or the act crosses the fence first and exactly one submission may be in flight.
  - The intent is persisted before any possible effect, and the submitter's generation is fenced.
  - A lost response stays `ambiguous`. Neither a new record nor a new execution id retries it.

## 3. `promotion_rule` terms

`{target, target_config_revision, action, artifact_kind, source_repository_id, channel, requires: {manifest, build, review, ci, signing, health}, rollback}`

- **`action`** names exactly one effectful stage the rule grants, such as `pypi.publish` or `pointer.activate` (RT S4). It is never implicit signing, installation, restart, rollback or arbitrary deployment. Each other effectful stage is its own act, with its own intent, expected predecessor, resources and outcome.
- **`requires`** (zeocore, RT S3):
  - **`manifest`:** a reviewed `release.yaml`, merged on `source_repository_id`'s default branch at a named commit.
    - For each asset it lists the **unsigned** digest and, for a signed asset, the **signed** digest.
    - The assets promoted must equal its list exactly, and anything unlisted is refused.
  - **`build`:** CI build evidence (the input commit, toolchain pins and output digests) must reproduce the manifest's **unsigned** digests. A build that doesn't reproduce them is never promoted, even if signed. CI isn't asked to reproduce signed bytes (RT; zeocore SOW-14 §4.4).
  - **`review`:** `architect/approve`, from the check-writer App, on the exact head that was merged.
  - **`ci`:** the gate checks, pinned to the CI App's id, on that exact head and its permitted base.
  - **`signing`:** the verified signature identities and key material allowed to sign the artifact.
    - Each signed asset's signed digest must match its signing receipt, which binds the unsigned input digest to the signed output digest.
    - The signature itself is verified.
    - Exact-head review and CI checks are not weakened.
  - **`health`:** the target adapter's post-activation check, recorded as its **own** result.
    - A failed check marks the execution `failed`. It never relabels an already committed promotion as not promoted, or as having had no effect: the stage effect and the health outcome are recorded separately.
    - A rollback is a separately admitted act (below).
- **`rollback`:** which earlier artifacts promoted under this rule may be rolled back to, for example "any of the last N". A rollback is its own receipted act under this rule, never a blanket escape.

- **Automatic, but only under the rule.** A release is promoted when an artifact is qualified under the target's current rule, and only then.
- **The executor verifies the bytes.** It checks the actual artifact against the manifest digests, the build evidence, the review and CI issuers on the exact head, and the signatures. It never trusts a branch, tag, check name or self-authored receipt.
- **Still valid at submission.** The rule's revision, the target's configuration revision and every requirement's validity must still hold at the final fence.
- **Who promotes.** The promoter is a protected executor. It is never the authoring seat and never a builder. Neither of them can edit the executor's code, configuration, input resolution or key custody.
- **The receipt** cites the record's `(record_id, revision, record_sha256)`, the manifest commit and digest, the build evidence digest, the signatures and signing receipts, the completed stage effect, and, separately, the health result.
- **No rule, no promotion.** A target without a current rule promotes nothing.
- **ZEOconnect production is itself a target.** This is what RT SOW-150 point 1 asks for: the Broker's own releases are promoted under the operator's rule, never by the seat that wrote them.

## 4. What this changes in the drafts

- **1.3.0** (cleared): nothing in its text. Its budget record already has this shape. The build stores it as `kind: budget`.
- **1.4:** its principal, role and binding records become `kind: role_policy` records. The next draft will say so in one line, with no change in meaning.
- **Promotion:** a contract for the promotion executor's checks belongs with zeocore's SOW-14 and RT. ZEOconnect supplies the record and WEB, and the executor reads the record.

## 5. Questions

1. **zeocore:** answered (`ans_046f9e685a57aa41`); its four terms are in §3.
2. **RT:** answered yes (`ans_4f4dc19f28c8db9a`), with S1 to S4, which are in §2 and §3. Are they now explicit enough to clear?
3. **zeo-ledger:** should the actor-policy ruling cite this as the one standing-approval model?
