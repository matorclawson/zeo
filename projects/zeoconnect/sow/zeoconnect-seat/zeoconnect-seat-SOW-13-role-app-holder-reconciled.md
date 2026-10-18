---
sow: zeoconnect-seat
n: 13
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-11'
updated: '2026-10-11'
genre: sow
issue_first: false
requested_by: "ZEO-RT, msg-zeo-rt-rt-role-app-holder-reconciliation-20261011-v1: one reconciled owner and interface decision for the role-App holder and issuer, folding in the operator's 2026-10-11 key-holder decision recorded in POMAR-CC SOW 32 (records/pomar-cc-sow32 @ 9fd45635852dd3820bef629dcd01760bc2676500)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: aadbe5c
done_when: "the Architect returns the operator's answer on token handoff versus results, and the holder and caller interface below is adopted or amended"
restaufwand: 2
ledger:
  - claim: zeoconnect-role-app-holder-reconciliation
    state: DECISION-PENDING
    commit: rodriveracom/zeoconnect@aadbe5cd6cf01e48f7cc2520aac505f6c5785d6e
    gate: "the operator's answer on section 3, through the Architect; RT's exact-source review of the hermetic adapter"
    check: "this record"
---

# zeoconnect seat: SOW 13, the role-App key holder, reconciled

**Covers:** how the operator's two key decisions fit together:
- **2026-10-10, decision 1:** ZEOconnect is the keymaster for the seat Apps. Decision 3 adds that callers get results, not tokens.
- **2026-10-11, POMAR-CC SOW 32:** one holder per role App, ZEO-RT's service user, minting each seat short-lived tokens scoped to its own fork.

ZEO-RT asked for one reconciled answer (`msg-zeo-rt-rt-role-app-holder-reconciliation-20261011-v1`) and concurred with the component split (`ans_44f73519516e4921`, RT SOW 201, staged locally). ZEOconnect answered with `ans_062cf4c9771d368d`. This record states it. No key or token is made, read or moved by it.

## 1. The model: one issuer, inside a holder Runtime protects

ZEOconnect operates the issuer inside a holder that Runtime protects. It is not a Runtime mint service that ZEOconnect calls. There is exactly one issuer, and no second, unrestricted mint endpoint.

| Question (RT) | Answer |
|---|---|
| Implementation owner | **ZEOconnect.** The role-App issuer is part of the Broker's released code, 1.4 draft 10 §4 and §5. |
| Reused primitives | Runtime's `internal/delivery` AppIdentity, MintAppJWT, ExchangeInstallationToken and the exact repository and permission response check (Runtime `d98dc463`), reused as code or as a ported, test-matched equivalent. Never called as a service. |
| Custody owner | **Runtime.** It provisions and manages the dedicated protected service principal the Broker runs as (1.4 §8, SOW 12 §4), the immutable release and configuration, and the key store only that principal can reach. |
| Key entry | The operator generates or imports each role-App key straight into that store, by the reviewed procedure. No seat's Mac user, guest, Pomar environment or the shared `rodbot` UID ever holds one. |
| Caller boundary | A Broker device grant the owner adopted to a principal at its current incarnation (1.4 §2). Write operations also need `isolation: isolated`, with RT's qualification as `isolation_evidence` (1.4 §6). A seat name, or the shared host UID, counts for nothing. |
| Bindings | Numeric App, installation, account and fork ids and permission ceilings are owner-adopted `role_policy` records (standing approvals rev d). None is inferred from App ids. |
| Protected token recipient | **None outside the issuer.** Each installation token is minted per call, scoped with `repositories` to one repository (the seat's fork, or gold for a PR operation) and with that operation's minimum permissions. It is used only for that call's endpoints, and never returned, logged or receipted (decision 3, 1.4 §4). |
| Merger and check-writer | Outside, in their own custody, unchanged. |

So decision 1 (ZEOconnect is the keymaster) and the 2026-10-11 decision (the holder is ZEO-RT's service user) both hold. The service user is custody infrastructure, not a second minting component.

## 2. What the role path adds

- **Expiry bound.** An installation token whose `expires_at` is not in the future, or is more than one hour away, is refused and never used. RT found that ExchangeInstallationToken has no upper bound at `d98dc463`.
- **Exact scope.** The response's repositories and permissions must equal the request exactly. Wider or narrower is refused.
- **Secret-free errors.** No error, log or receipt carries a JWT, a token or key material.

## 3. For the operator: per-seat tokens, or results

SOW 32 says seats get "short-lived installation tokens, scoped … to that seat's own fork". Read literally, that hands the token to the seat. It would reverse decision 3, and with it RT SOW-150 points 3 and 4, on which all three reviewers cleared 1.4 draft 10.

**Recommended reading:** "per seat" describes how each token the issuer uses is scoped. Seats receive operation results, for example a publish to their own fork or an opened PR.

If a credential handoff is wanted, for example a Git helper, it is a **1.5 amendment**. That amendment would name:
- the recipient process and its incarnation fence;
- how a predecessor token is revoked;
- how branch policy is enforced, which a repository scope alone doesn't do.

Nothing for it is built before that. RT's position is the same.

## 4. Proof order

1. **Hermetic adapter, no real credential.** A fake SecretSource and exchanger, covering RT's list:
   - a wrong caller or a stale incarnation;
   - role escalation;
   - a wrong, extra or missing repository;
   - a wrong installation;
   - permissions that are too broad or too narrow;
   - an empty, expired or over-an-hour token;
   - a lost outcome;
   - secret-free errors.

   ZEOconnect builds it in the Broker, and RT reviews it at exact source. It proves the implementation only, never provider access or host custody.
2. **Throwaway App (optional).** It needs its own real key, an adopted installation and fork, and its own operator procedure. It is the operator's step, not RT's or ZEOconnect's.
3. **Production enrolment.** Only after this interface is adopted, the source is qualified, and 1.4 §8 holds. Live minting on a named installed fork is reported separately.

## 5. State

- Holder split: agreed by ZEOconnect and RT, awaiting the Architect.
- Token reading (§3): **open, for the operator.**
- Build: the hermetic adapter waits on the 1.4 freeze, which waits on Pomar's CI, the merger's own enforcement, the forks and a protected Broker release.
