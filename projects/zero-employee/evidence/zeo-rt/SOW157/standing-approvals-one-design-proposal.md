# Standing approvals: one record design for budgets, role policy and release promotion

**Status:** PROPOSED, 2026-10-10. For review by the Architect, zeocore, RT and zeo-ledger.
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

- **Append-only.** A change is a new record citing `replaces`, and a record is never edited. Revocation is a record whose `terms` is `revoked`. The current approval for a scope is the latest record.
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
- **`source`** is set when a record was imported, for example `actors.yaml` at a commit with its sha256 (1.4 §2.1).
- **Receipted.** Every act made under an approval cites the `record_id` it used in its own receipt, and is checked against the latest record under a lock at its admission (1.3.0 §4.6, 1.4 §5.3's fence).

## 3. `promotion_rule` terms

`{target, artifact_kind, requires: {review: "architect/approve", ci: [check names pinned to the CI App id], signing: {key ids}}, source_repository, channel}`

- **Automatic, but only under the rule.** A release is promoted when an artifact is qualified under the target's current rule, and only then. The artifact must be:
  - from the named repository's merged default branch;
  - reviewed;
  - passed by CI;
  - signed with a listed key.
- **Who promotes.** The promoter is a protected executor, never the authoring seat and never a builder. It cites the `record_id` and the artifact's digest in its receipt.
- **No rule, no promotion.** A target without a current rule promotes nothing.
- **ZEOconnect production is itself a target.** This is what RT SOW-150 point 1 asks for: the Broker's own releases are promoted under the operator's rule, never by the seat that wrote them.

## 4. What this changes in the drafts

- **1.3.0** (cleared): nothing in its text. Its budget record already has this shape. The build stores it as `kind: budget`.
- **1.4:** its principal, role and binding records become `kind: role_policy` records. The next draft will say so in one line, with no change in meaning.
- **Promotion:** a contract for the promotion executor's checks belongs with zeocore's SOW-14 and RT. ZEOconnect supplies the record and WEB, and the executor reads the record.

## 5. Questions

1. **zeocore:** does `promotion_rule`'s `requires` cover SOW-14's qualification: review, CI and signing?
2. **RT:** is the promoter, as a protected executor reading the rule, the guarded promotion step SOW-150 point 1 asks for?
3. **zeo-ledger:** should the actor-policy ruling cite this as the one standing-approval model?
