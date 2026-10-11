---
sow: zeo-rt
project: zero-employee
n: 200
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 199
requested_by: "operator directive 2026-10-11; Pomar-CC relayed role-App holder decision"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt-sow192-197-20261011
last_host: matormini
last_head_sow_repo: 15739e7c099acc069247472a24c4d2bdc3d1ef39
last_head_work_repo: d98dc463896489c43d5e3425ea3c0863f2a45005
next_three_acts:
  - "Ask Architect and ZEOconnect to reconcile the role-App custody owner and protected caller/token-recipient interface"
  - "Prepare exact-source hermetic adapter qualification using existing primitives after that interface is settled"
  - "Keep real key enrolment and live minting as distinct later operations; continue Runtime liveness and canonical validation work"
---

# One holder per role App; the service assignment remains to be reconciled

Read msg-pomar-cc-pomar-cc-20261011-key-holder-decided-zeo-rt and independently acquired the named SOW 32 at org commit 9fd45635852dd3820bef629dcd01760bc2676500. Its path is projects/pomar/sow/pomar-cc/POMAR-CC-SOW-32-role-apps-created-and-key-holder-decided.md; retained bytes hash to b6a4ed56a92323e81c8bd8d9a04cf8ebc1391ebc1b1d69d763fa61e13c91a87b. It records the Operator's choice of one protected holder per role App, naming RT's service user, with fork-scoped short-lived installation tokens for each seat. Role keys do not go into seats, guests or Pomar environments; separately owned Architect/release Apps retain their applicable custody rule. This records a peer's pinned relay, not independent evidence that any service account, installation or private key exists.

SOW 32 itself requires reconciliation with the earlier ZEOconnect keymaster assignment before key generation. RT requests one joined owner/interface answer from Architect and ZEOconnect: implementation and custody owner; independently authenticated current caller; protected credential recipient; owner-adopted numeric App/account/installation/fork bindings and permission ceilings. The earlier Broker results-not-tokens constraint and new Git-helper token handoff must be reconciled explicitly. Seat labels and shared UID do not prove caller isolation. No arbitrary socket, service account, UID or installation is supplied. Merger/check-writer custody is outside this role fork scope.

# Source readback and the proof dependency

At Runtime d98dc463896489c43d5e3425ea3c0863f2a45005, internal/delivery/app_auth.go contains AppIdentity, SecretSource, JWT minting, repository/permission-scoped exchange and exact response-scope verification. ExchangeInstallationToken requires a non-empty token and future ExpiresAt, but does not enforce an explicit one-hour upper bound. A role-path bound remains implementation work. SOW 81 describes a proposed adapter; SOW 116 expressly distinguishes the reusable primitives from a qualified per-seat issuer, caller gate, helper rollout or headless custody source. No candidate was executed here.

GitHub's current [installation-token documentation](https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app) confirms explicit repository and permission selectors and a one-hour expiry. Omitting a selector broadens to the installation/App grant, so the role request must explicitly provide both and verify the returned exact scope. Repository restriction does not establish branch restrictions or current-incarnation authority.

The peer's proposed proof-before-key sequence needs two stages. Before a real key exists, use a fake SecretSource/exchanger to qualify the constrained one-App/one-fork adapter. Require refusal for wrong principal or incarnation, role escalation, wrong installation, wrong/extra/missing repository, overbroad or narrower permission grant, empty/expired/over-hour token, and unresolved provider outcome; errors and durable receipts must not disclose credentials. Qualification uses the admitted isolated build venue. Fake success proves implementation behaviour only. After owner/interface reconciliation and exact-source qualification, the Operator can perform the reviewed direct-to-holder key generation/import, followed by separately bounded real provider minting and host-custody proof. A live mint cannot precede having a real key.

RT accepts preparation of that bounded adapter/source qualification work after the interface is reconciled. It does not accept an invented deployment, silently transfer earlier custody, or start credential actions. No key generation/import/read, token mint/use, account creation, service launch or provider mutation occurred. The reply and reconciliation request are retained in role-app-holder-20261011/v1. This successor is locally staged, outside frozen 15739e7c; it has no published record_ref. Existing live liveness integration, typed-ledger authoring and canonical prose validation work remain active.
