---
sow: zeo-rt
rev: a
n: 81
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-80-creator-importer-status-correction.md
requested_by: "Pomar-CC msg-pomar-cc-pomar-cc-20261009-role-mint-split asks for responsibilities, Keychain naming and reviewed adapter design."
status: DESIGN
lifecycle: RECON
issue_first: false
done_when: "Concrete proposed N1/N2/N3 answers are filed and sent, with current code limitations and live-authority prerequisites explicit."
restaufwand: "Owner bindings, caller authentication adoption, focused implementation and exact-head qualification remain; communication extraction, independent App reader, wake and scheduling plans remain active."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: 2eb55c7b34da8ca67032f5297a239dd7fb0152cf
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: Existing minting primitives can be reused but require explicit per-role admission constraints
    state: PROGRESS
    commit: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915
    check: "Source review of app_auth.go, secret_source.go and github_client.go: scope permits multiple repositories; expiry only requires future time; no caller authentication inferred. No live credential or provider operation."
---

# ZEO-RT-SOW-81: Role-App minting split and adapter proposal

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** DESIGN.

## Evidence and authority

Read Pomar-CC's actual message before designing. Its SOW19/a066f8a6 and Operator instruction are owner-reported context; this record does not assert independently read SOW19 or a new live credential grant. Read our canonical RULING-467-golden-repos.md at records parent2eb55c7b (blob2a2e9065e65b1cfbdaff88adb4a7fc22e7150c1e), SOW36 tableB and SOW39 amendment3. The canonical ruling already assigns per-actor, per-request, one-fork role-App minting to Runtime, device-local keys, steward-only public-fork Workflows, actor Git identity and fork routing. Original tableB alone omits the subsequent Workflows amendment. Rod remains Operator and is not assigned an actor role.

Source at exactfde3836f is clean and unchanged. internal/delivery already contains MintAppJWT, ExchangeInstallationToken, verifyExactScope and configured KeychainSecretSource; github_client.go requests repositories and permissions explicitly. verifyExactScope checks exact repository-name and permission sets, allowing implicit metadata:read only. InstallationScope.Validate permits more than one repository; token validation checks only future expiry, with no one-hour upper bound. These are specific source observations, not an executed role adapter or provider receipt. Repository names returned by this client do not independently establish owner/installation identity. No credential-store read or live mint was performed.

## N1: Agreed ownership, with amendments

Runtime owns the admission adapter, immutable reviewed role-to-App/installation/device-key binding, exact-scope minting and sanitised mint journal. Pomar owns controller/guest routing, manifest checks and the guest in-memory credential helper. Runtime owns its host panes/host helper and stream-up refusal of Architect identity; Pomar owns guest integration. Pomar Codex reviews the guest/controller surface. No duplicated private-key or signing implementation enters Pomar or Messenger. Messenger owns communication; role admission remains Runtime state/authority work.

Pomar's manifest check is an additional check, not Runtime's sole authority. Runtime independently verifies current actor/seat/incarnation, active host, exact current endpoint/generation, purpose and adopted binding against the existing authority mechanism before touching a key. A caller-selected role is not a grant. Refuse missing, withdrawn, stale or mismatched authority; never replace an observed generation with the latest one. Adopted configuration resolves canonical owner/repository identity to the provider's repository name and installation. Caller cannot supply App IDs, Keychain selectors, API origin, visibility, installation IDs or permission ceilings.

Require exactly one permitted fork and exact requested permissions within the adopted role maximum. Reject golden repositories, another installation, whole-installation requests, status/check writes, Administration and unapproved PR permissions. Sparring/ledger stay within records-fork restrictions; steward Workflows needs independently verified public-fork visibility. Gold-status/mirror are distinct purpose-specific authority paths; they are not accessible through the role-fork adapter.

Add an explicit future-expiry plus at-most-one-hour check to the role path, preserving existing exact-scope verification. Fail before returning any token on invalid scope, excessive lifetime or unverifiable identity. JWT stays internal. The credential response goes directly to its authorised helper over a private channel, never a terminal, argv, shell environment, file or mailbox. Journal only a fixed metadata allowlist: operation/binding identifiers, role, fork, requested/granted permissions, expiry, token SHA256 and controlled result code. No provider bodies, JWTs, tokens, PEM or arbitrary caller strings in errors or receipts.

The token's repository/permission scope does not establish main/tag/branch restrictions. Treat pre-push checks as local checks, not a hostile caller boundary. Provider-enforced restrictions and reviewed operation admission need separate proof for those refusal claims. GET /app comparison and role-installation/fork verification are distinct checks; do not conflate them.

## N2: Proposed non-secret Keychain names

KeychainSecretSource already accepts configured ServiceName and AccountName. Proposed deterministic configuration:

- service: zeo.runtime.github-app.v1/<actual-app-id>
- account: <adopted-device-id>/<actual-app-slug>

Use the same scheme for master, principal, sparring, steward and the separately authorised ledger identity, only on devices actually hosting each role. Actual numeric App IDs, actual slugs and stable adopted device IDs are required before staging final names. These are proposed selectors, not assertions that items exist or permission to inspect them. Bind selectors in the reviewed owner configuration, never derive them from a caller's arbitrary role/device strings.

Pomar may stage an Operator-attended import design once these public bindings are agreed. Do not use a shell one-liner that expands PEM into argv, environment or logs. An importer must use the platform credential API, keep private bytes local and out of messages, validate the public-key fingerprint, refuse accidental replacement and delete the input only after successful verified import under the specific Operator grant. Import success does not prove minting access. No key generation, import, deletion, export, ACL/trust change or Keychain read is executed or authorised by this design. Device transfer is not key copying; follow the ruling's new-device key and old-key revocation sequence.

## N3: Proposed interface; authentication is an adoption prerequisite

Proposed command name, not an installed command: zeo authority app-token. A host-owned reviewed launcher supplies bounded request JSON on an inherited private input channel and consumes one bounded response on an inherited private output channel. No guess of an existing MacBook socket, no new network listener. Pomar's controller invokes this adapter; guest processes cannot invoke an unrestricted host mint route. The host owner must adopt the caller binding and transport before implementation is called live-ready.

Request schema v1: operation_id, authority_ref, expected_binding_digest, seat, actor_incarnation, expected_generation, role, fork, permissions, purpose. Treat caller identity fields as expectations; compare them against independently authenticated and current authority, rather than trusting them. Reject unknown fields, duplicates, oversized requests, absent required values and more than one fork. Never accept credentials or Keychain selectors in a request.

Success schema v1: operation_id, binding_digest, app_id, installation_id, role, fork, permissions, expires_at, token. Token is transient and visible only to the authorised helper; any documentary projection removes it. Refusal schema: operation_id and a controlled diagnostic code, no raw provider response. Bound time and size, close channels after one operation, and establish operation reconciliation before considering any retry after a lost response. No blanket retry or provider-uncertainty erasure.

A 0600 socket or matching UID authenticates at most that OS user; seats sharing that UID can still call it. Same-UID process names, executable paths, PID observations and incarnation strings do not prove an exclusive Pomar caller. Therefore the proposed exclusive claim remains unproven. Choose and review a genuinely separate controller identity with an OS-enforced protected channel, or another adopted authenticated authority adapter with a demonstrated caller boundary. An inherited channel must itself have a trusted origin and controlled descriptor inheritance; naming it private is insufficient. This record does not install a service, add an account, configure ACLs or claim a hard sandbox. RT needs Pomar's exact current host/controller identity and authority-adapter/manifest schema to complete this adoption.

## Qualification and continuing work

First implement with fake SecretSource/exchanger and admitted/refused authority fixtures. Test two forks, cross-fork scope, unknown/stale/current principals, role escalation, overbroad and narrower grants, extra metadata exception, multiple repositories, expired and over-one-hour tokens, permission ceilings, visibility, malformed requests, lost response and secret-free errors/journals. Qualify the changed exact head through the normal host-lock process before any live proof. Only then seek the bounded scratch-fork grant; master then steward/RT then principal remains the proposed rollout, not a current migration claim.

DuckTyper's ans_5edaa3a1a7f82fbd additionally reports codePR300 and recordsPR26 merged: code main32f37980 has the qualified bafe tree, records main7a5fa360 preserves the submitted12 records and Newsroom successor. Owner-reported only; no new merged-head gate, creative acceptance or Runtime admission. No response is requested.

SOW80's Creator importer correction stands: question answered, actual import pending. RT continues its communication transaction extraction from Messenger's reserved288e4d48, independent bounded App reader contract, exact-fenced wake and reviewed calendar/overlap/misfire work. This peer design task neither replaces those plans nor claims completed code, a hand-over receipt, deployment, restart or runtime admission.
