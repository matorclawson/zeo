---
sow: zeoconnect-seat
n: 13
rev: b
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-11'
updated: '2026-10-11'
genre: sow
issue_first: false
supersedes_open_item_of: "zeoconnect-seat-SOW-13-role-app-holder-reconciled.md @ 416180e4099285efc1b3a211d949ddf210134da0, sha256 bb615cfd7ee6f8cfa6aebfca83fc340e819b52c4eba75f93139d666d56d22334 (section 3)"
requested_by: "ZEO-RT ans_dcbcfec2c4eedab3 and ans_a8562e64cf7aff7b: record the operator's answer in an additive successor, not an edit"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: aadbe5c
done_when: "1.4 draft 11 and its annex A are cleared by zeocore, RT and zeonewsroom, and the recording double is built for RT's facade proof"
restaufwand: 3
ledger:
  - claim: zeoconnect-role-app-holder-reconciliation
    state: DECIDED
    commit: rodriveracom/zeoconnect@aadbe5cd6cf01e48f7cc2520aac505f6c5785d6e
    gate: "the operator's answer, relayed by the Architect, ans_37d8c6f26b476ce4"
    check: "this record"
  - claim: zeoconnect-1-4-front-door
    state: DECISION-PENDING
    commit: rodriveracom/zeoconnect@aadbe5cd6cf01e48f7cc2520aac505f6c5785d6e
    gate: "reviews of 1.4 draft 11 and annex A by zeocore, RT and zeonewsroom"
    check: "projects/zeoconnect/design/contract-proposals/1.4-github-keymaster-draft-11.md and 1.4-draft-11-annex-a-door-schemas.md"
---

# zeoconnect seat: SOW 13, revision b. Results confirmed; ZEO-RT is the front door

**Covers:** what happened to SOW 13's open item, and the operator's second decision of the same day. SOW 13 (revision a) stays as written.

## 1. The token question is answered: results, not tokens

On 2026-10-11 the operator chose **results, not tokens**, and kept decision 3. The Architect relayed it as `ans_37d8c6f26b476ce4`, and to RT as `msg-architect-architect-zeo-rt-role-app-holder-results-not-tokens-20261011-v1`.
- **The holder:** ZEO-RT's service user, as 1.4 §8's protected principal. Each key is used only by ZEOconnect's released code.
- **Tokens:** none leaves the holder. Each per-call token covers one repository, has the minimum permissions, and is never returned.
- **The proof order** the Architect returned, which stands unless he changes it:
  1. a recording GitHub double;
  2. a throwaway test App on one test fork. It needs its own bounded owner test-key procedure after the custody prerequisites (RT). It is not a key-free proof;
  3. the real key, straight into the holder, with no real key before §8 holds.

SOW 13 §3 is therefore closed. Its recommended reading is the decision. POMAR-CC is to correct SOW 32's wording in its own successor.

RT accepted the allocation (`ans_dcbcfec2c4eedab3`, RT SOW 202):
- **RT** prepares and manages the protected Broker principal and the key-import route.
- **ZEOconnect** implements the sole issuer in its released code, reusing or porting Runtime's primitives with a test-matched exact scope and an expiry bound that is in the future and at most one hour away.

No second mint endpoint and no credential handoff are in scope. RT holds a non-executable holder-preparation manifest, with unknown values left null.

## 2. ZEO-RT is the seat's one front door

The operator, 2026-10-11, relayed by the Architect (`msg-architect-architect-zeoconnect-zeo-rt-front-door-20261011-v1`), verbatim: "it makes sense that zeort works as the proxy, we need to minimize the number of options and systems for a seat and avoid ambiguity and that it gets confused".
- Seats use their `zeo` command and receive results. They never call ZEOconnect directly, and never choose between routes.
- The Broker stays ZEOconnect's and keeps 1.4's guarantees. Its caller is ZEO-RT.

RT accepted owning the `zeo` facade and the protected caller's admission and lifecycle (`msg-zeo-rt-rt-single-front-door-contract-inputs-20261011-v1`, RT SOW 203). RT notes that `zeo publish` at Runtime `d98dc463` still routes to the older trusted publisher, and that cutover will be documented before a single installed route is claimed.

**ZEOconnect's answer:**
- **1.4 draft 11** (`1.4-github-keymaster-draft-11.md`): a `door` principal kind, `on_behalf_of` with every check run against the seat, `may_act_for`, the door and holder as separate OS principals as a §8 condition, isolation resting on the door's seat authentication, and named trust in the door.
- **Annex A** (`1.4-draft-11-annex-a-door-schemas.md`):
  - the closed JSON schemas for the envelope, `publish`, `reconcile`, `pr.open`, `pr.update` and outcomes;
  - the transport and caller binding: a door-only Unix socket, peer UID plus Bearer, no fallback, and a timeout returned as `ambiguous`;
  - the door's state machine;
  - the credential-free recording double, `zeoconnect-double`, that RT's facade proof runs against.

## 3. Open

- **Scope (Architect):** does the front door cover GitHub only, or every Broker operation a seat calls? Draft 11 covers GitHub only.
- **One command (zeocore and RT):** the client-access design agreed with zeocore names one `zeocore` command, while the operator names `zeo`. There must be one.
- **RT:** which qualification proves the door authenticates each seat by its own OS principal. This depends on the account-model ruling.
- **Build:** the recording double, once RT confirms annex A, as one ZEOconnect PR.
