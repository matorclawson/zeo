# Broker contract 1.4.1, draft 5: PRs on gold through `mator-pr`, a PR-only App in the holder

**Status:** PROPOSED, 2026-10-12. Draft 5 is a mechanical successor to draft 4 (org `be6e01ae`, sha256 `73267ca9…`), changing only F1 to F5.

**Who reviewed draft 4:**
- **The Architect approved it** (`ans_9bf8faebd199f8fd`).
- **zeocore cleared it** (`ans_7266b0c6724179c2`).
- **zeonewsroom confirmed** it (`msg-zeonewsroom-20261012T021544Z-581610`).
- **RT** found R1 to R3 and L1 addressed and P2 still closed. It asked for one narrow correction, R4, and three lows (`ans_754874e5772ff434`, RT SOW 231).

**`mator-pr`:** App ID **5280408**, read back from public metadata. Its installation ids are owner-reported and still owed.

## Changes since draft 4

| # | From | Change |
|---|---|---|
| F1 | RT R4 | **The projection is scoped.** It removes `receipt.provider_app` from every projected receipt. It removes `result.state` **only** from a response whose `receipt.operation_id` is `github.pr.update`. It traverses `resolve`'s `result.stored` as a response of its own, and keeps `resolve`'s outer `result.state` (`claim_found` or `no_claim`). `pr.read` and `pr.list` keep their `state`. Feed items have no `result` and gain none (§6). |
| F2 | RT low | **`$ref` closure is explicit:** every 1.4.1 schema refers only to `zeoconnect:1.4.1:…` ids, across the response, the feed and `resolve` (§6). |
| F3 | RT low | **§9's build proof** lists fixtures 30 to 40, including 37a and 37b. |
| F4 | RT low | **§10's question 2** is updated: two client-visible changes, both behind `github-pr-provider`. |
| F5 | RT low | **Adoption substitutes for a confirmed `pr.open`:** a verified `pr_adoption` satisfies 1.4.0 §5.4's "the Broker's own record shows a confirmed `pr.open`" prerequisite. Every current-role, fresh-head and uniqueness check stays, and no original dispatch is fabricated (§5.2). |

## Changes since draft 3

| # | From | Change |
|---|---|---|
| E1 | RT R1 | **Closing is a 1.4.1 feature, gated and projected like `provider_app`.** `pr.update` with `state` is admitted only from a client declaring `github-pr-provider`. Without it, `state` is an unknown field (422), as in 1.4.0. One projection rule strips **every** 1.4.1-only field (`receipt.provider_app` and `result.state`) from fresh answers, replays, `resolve`'s nested `stored` and feed items for a client without the capability. Storage stays immutable (§6). |
| E2 | RT R2 | **The `provider_app` rule moves into the receipt definition itself,** keyed on the receipt's own `operation_id`, so every wrapper that references the receipt (the response, `resolve.stored`, feed items) gets the same rule. The 1.4.1 schemas live in their own namespace, `zeoconnect:1.4.1:…`, bound to the capability (§6). |
| E3 | RT R3 | **A close is proven by state, not just by marker.** The claim binds the intended `state: closed`, which is dispatched with the marker in the single original update. Reconciliation confirms a close only when it observes the marker, the title and body hashes, `state: closed` and `merged: false`. A matching marker with the PR still open stays `ambiguous` and held, with no retry (§5.3). |
| E4 | RT L1 | **A PR opened before 1.4.1 isn't left to a manual close by the seat.** Its disposition is the owner's or operator's: adopt it, after which the Broker can update or close it, or close it by hand. The adoption record has its own history fields and never invents an original dispatch (§5.2). |
| E5 | The App | **App ID 5280408** is the pinned `pr_app.app_id` for every role (§3). |

## Changes since draft 2

| # | From | Change |
|---|---|---|
| D3-1 | RT P1 | **`provider_app` behind its own capability.** It is a new token, `github-pr-provider`, declared together with `github-keymaster`. Without it, no receipt ever carries `provider_app`, so a strict 1.4.0 consumer gets exactly 1.4.0's shapes. With it, every `pr.open` and `pr.update` receipt **requires** `provider_app`, and every other receipt **must not** carry it. A stored outcome keeps `provider_app` unchanged, and each answer is a projection for the caller's declared capabilities (§6). |
| D3-2 | RT P2 | **Reconciliation of a PR claim reads with `mator-pr`, read-only, for that claim only.** The read uses the claim's own pinned `provider_app` (App and gold installation) and its gold repository, with `pull_requests: read` and nothing else. It is admitted only for the claim's owner under current authority. There is no general read, no update and no new write. `resolve` stays store-only (§5.1). |
| D3-3 | The Architect | **Private forks:** an explicit check in the throwaway test-App stage, with the fallback written down (§2.1). |
| D3-4 | The Architect | **PRs opened before 1.4.1** have no `pr_owner`. The owner may adopt one by a receipted adoption record. Otherwise the seat re-opens it through the Broker (§5.2). |
| D3-5 | The Architect | **Closing your own PR:** `pr.update` may set `state: "closed"` on the owner's own open PR. It can't reopen, and it can't close another seat's PR (§5.3). |
| D3-6 | The Architect, rows | The App's description no longer claims GitHub stops it reviewing or approving: `pull_requests: write` would allow a review. **The Broker offers none.** The rodriveracom installation adds `zeocouncil` (9 repositories) (§2). |

## Changes since draft 1

Draft 2's §1 to §10 apply, as amended below.

**Base:** 1.4.0, pinned at `rodriveracom/zeoconnect@c134661ec99ee14b0e1d1f00b006028c4cf697f5`:
- `contract/broker-contract-v1-github-keymaster.md`, sha256 `36d2f7617b0283dbabce060123f4ed4ac70c8f84a23ed310d66e180b1052e0bd`;
- `contract/broker-contract-v1.md`, sha256 `15f7b4db31327bbed4d710026cdba3a1ebd16238cbfee9de344775e17724c344`.

Section numbers below are the companion file's, the "keymaster part".

## 1. What changes, in one paragraph

1.4.0's `github.pr.open` and `github.pr.update` minted, for gold, from each seat App's installation on gold's account (§2.3). Under the operator's identity ruling, no seat App reaches gold. 1.4.1 mints those two operations, and only those two, from a fourth gold-reaching identity: **`mator-pr`**, a PR-only App whose key is in the holder. Everything else in 1.4.0 is unchanged: operations, claims, fences, holds, reconciliation, the door, two subjects and results, not tokens.

## 2. The App

- **`mator-pr`:** owned by `rodriveracom`, with repository permissions **exactly** `pull_requests: write` and `metadata: read`, and no Organization or Account permission.
  - It can open, edit and close PRs. `pull_requests: write` would also let it review, but **the Broker offers no review operation** (see the reserved uses below).
  - It can't merge, because merging needs `contents: write`. It can't push, write checks or statuses, or administer.
- **Installations:** on each golden repository's account, with selected repositories only. The parents of matorclawson's forks, read on 2026-10-12, give three installations:
  - **rodriveracom:** 9 repositories, including `zeocouncil` (draft 3);
  - **zeroemployeeorg:** pomar, zeocreator and zeocore;
  - **profrodai:** sovereign-agent.

  The click and install rows are `projects/zeoconnect/design/mator-pr-click-list-rows.md` (org `f6df940c`), with the Architect's two corrections, which POMAR-CC has applied in its list.
- **The key:** the owner generates it straight into the holder, enrolling it like the seat Apps' keys (§2.3, §8). It is never downloaded, returned or logged.
- **Reserved uses (the Architect).** The Broker uses `mator-pr` **only** for `github.pr.open`, `github.pr.update` and §5.1's read-only reconciliation of a PR claim, and only after the checks below. It offers no operation that reviews, approves, requests changes, merges, closes, reopens, labels, assigns, comments on, or otherwise acts on a PR other than through §5.4's two operations. A role naming `mator-pr` as its `github_app` is refused when written: `mator-pr` is never a role's App, only the gold-side minting identity.

### 2.1 Private forks (the Architect, draft 3)

`mator-pr` is installed on the golden repositories' accounts only. Several forks are private, and GitHub may refuse to open a PR whose head is a private fork the token can't read. **The throwaway test-App stage (1.4.0 §8) checks this explicitly, with a private fork as the head.**

If GitHub refuses, the fallback is a second `mator-pr` installation on `matorclawson`, the forks' account:
- on the role forks only (selected repositories), with `metadata: read`, the installation's effective permission there;
- still never `contents` at any level, and never write;
- used only to let the gold-side `pr.open` see the private head, and pinned per role as `pr_app.fork_installation_id`.

The fallback is written into the freeze text only if the test shows it is needed. Without it, the field doesn't exist.

## 3. Pins per role (the Architect)

1.4.0's role record (§2) gains, for each write role whose `operations` include a PR operation:
- `pr_app`: `{app_id, installation_id, account_id}`. This is `mator-pr`'s numeric App id, and its installation on the account that owns `gold_repository`, with that account's numeric id.
- `gold_repository`'s numeric id, already pinned in 1.4.0.

**At every mint for a PR operation,** the Broker reads the installation by id and requires all of:
- its `app_id` equals the pinned `mator-pr` id;
- its account id equals the pinned account;
- the pinned gold repository is among its selected repositories;
- **its permissions are exactly `{pull_requests: write, metadata: read}`** (§4).

Any mismatch, an uninstall, or a reinstall under a new id is refused with `ruleset_unverified`, and nothing is sent. 1.4.0's report of unknown installations (§2.3) covers `mator-pr` as well.

## 4. Verifying the App (§7, the Architect)

1.4.0 §7 already refuses a role App whose installation permissions include `checks` or `statuses` write. 1.4.1 adds a separate requirement:
- `mator-pr`'s installation permissions must equal `{pull_requests: write, metadata: read}` exactly.
- Any additional permission makes it unusable (`ruleset_unverified`). That includes `contents` at any level, `checks`, `statuses`, `issues`, `actions` and `administration`.
- `mator-pr` must not be a bypass actor in any ruleset on gold or on any fork. Its presence there is `ruleset_unverified`.

Gold's ruleset 2 ("no seat writes on gold") stays as written. `mator-pr` has no `contents` permission, so it can't create or update refs in any case.

## 5. Per-seat PR ownership (PR3, the Architect)

One shared `mator-pr` identity opens every seat's PRs. GitHub therefore can't tell seats apart, and the Broker must.

- **The owner record.** When a `pr.open` is confirmed, by its answer or by reconciliation, the Broker writes one durable, append-only record:

  `pr_owner {gold_repository_id, number, owner_principal_id, owner_incarnation_at_open, role_id, head_repository_id, head_ref, opened_execution_id}`

  It is written in the same transaction that settles the claim. It is never edited. A PR has at most one owner record, and a second one for the same `(gold_repository_id, number)` is refused by a uniqueness constraint.
- **`pr.update` is admitted only when** all of these hold, in addition to 1.4.0 §5.4's rules:
  1. a `pr_owner` record exists for `(gold_repository_id, number)`;
  2. its `owner_principal_id` equals the effective principal in `on_behalf_of`, at that principal's current incarnation (admission, §2.2);
  3. its `role_id` is a role currently bound to that principal, and that role's current scope still covers the PR's head repository, branch and gold repository (the fences, §5.3);
  4. the PR's head repository id and head ref, read fresh at the final fence, still equal the record's.
- **A refusal discloses nothing.** Any other effective principal, including another seat whose role names the same gold repository, gets `operation_not_in_role`. The answer is the same whether the PR exists, is owned by someone else, or isn't the Broker's at all.
- **The identity doesn't authorise.** That `mator-pr` opened the PR authorises nothing on its own. Only the `pr_owner` record and the current role do.
- **Incarnations.** Ownership follows the `principal_id`. After a principal's incarnation changes, it updates its PRs under its current incarnation, as admission requires. `owner_incarnation_at_open` stays in the record as history.
- **A revoked or narrowed role** stops updates to that principal's PRs through the fences, exactly as 1.4.0 §5.3 stops other writes. Restoring the role restores updates. A withdrawn permission is never silently brought back by an old snapshot (PR6).

### 5.1 Reconciling a PR claim (RT P2, draft 3)

A `pr.open` or `pr.update` whose answer was lost is reconciled by `github.git.reconcile`, as 1.4.0 §5.4 requires: it searches for the head and marker, or reads the PR. That read is on gold, and the seat App has no gold installation. So:
- **The credential:** the claim's own `provider_app`, the pinned `mator-pr` App and its gold installation, recorded in the claim at dispatch. The Broker mints a token for **that claim's gold repository only**, with **`pull_requests: read` only**.
- **Admission:** only a `reconcile` naming that claim's `execution_id`, from the claim's owner (the effective principal recorded in the claim, at its current incarnation, under a currently bound role), under current authority. A wrong owner gets `not_found`, disclosing nothing.
- **What it may do:** the reads 1.4.0 §5.4 names for that claim (the head search and marker, or the PR read), and nothing else. There is no write, no update, no read of another PR or repository, and no retry of the original effect.
- **`github.intent.resolve`** stays store-only. It mints nothing and calls nothing.

### 5.2 PRs opened before 1.4.1 (the Architect, draft 3; RT L1, draft 4)

A PR opened before 1.4.1, by hand or by any other identity, has no `pr_owner` record, so no seat can update or close it through the Broker. Its disposition is the owner's or the operator's, never left as a permanent manual chore for a seat:
- **Adopt it.** The organisation's owner writes, in WEB, a receipted adoption record:

  `pr_adoption {adoption_id, gold_repository_id, number, owner_principal_id, role_id, head_repository_id, head_ref, observed_head_sha, adopted_by, adopted_at, record_sha256}`

  - The Broker checks the head repository, ref and sha against GitHub when the record is written, and refuses a mismatch.
  - Adoption then writes the `pr_owner` record with **`opened_execution_id: null`** and `adoption_id` set. It never invents an original dispatch, and `owner_incarnation_at_open` is the principal's incarnation at adoption.
  - After that, the adopted principal may update or close it (§5.3) under every rule of §5.
  - **The adoption substitutes for 1.4.0 §5.4's prerequisite** that "the Broker's own record shows a confirmed `pr.open` for this PR under the same binding" (RT low). A verified `pr_adoption` for the same principal and role satisfies it. Every other check stays: the current role, the fresh head read at the fence, the head repository and ref matching the record, and the one-owner uniqueness.
- **Or close it by hand.** That is the owner's or the operator's act on GitHub, outside the Broker, and it is their decision.

### 5.3 Closing your own PR (the Architect, draft 3; RT R1 and R3, draft 4)

**Who may close.** `pr.update` may carry `state: "closed"` only from a client declaring `github-pr-provider` (§6). It closes only the owner's own open PR, under every rule above: ownership, the current role, fences and holds.
- It can't reopen a PR (`state: "open"` is refused).
- It can't close a PR another principal owns, and that answer is identical to the one for a missing PR.
- Closing replaces today's manual closing of superseded PRs. It is never a merge.

**What the claim binds (RT R3).** A closing `pr.update`'s claim binds the intended title, body **and `state: closed`**, with their sha256. The single original update sends the body with its update marker **and** `state: closed` together, in one request. Nothing is ever sent twice.

**Reconciliation of a close.** It reads the PR with §5.1's read-only `mator-pr` token. The close is **confirmed** only if all of these hold:
- the body carries this execution's update marker;
- the title's and body's sha256 equal the bound values;
- `state` is `closed`;
- `merged` is `false`.

A matching marker and hashes with the PR **still open** stays `ambiguous`, and the PR stays held for this principal. There is no retry and no new write. A PR found merged is recorded as observed, never as this close. Reconciliation can't guarantee a provider never changes the state after the observation, and claims no more than the observation.

**The result.** A confirmed close answers `{number, title_sha256, body_sha256, state: "closed"}`. `state` appears only for a client with the capability (§6).

**Annex A (the 1.4.1 schemas only):**
- `pr_update.arguments.properties` gains `"state": {"const": "closed"}`, and `anyOf` becomes title, body or state.
- The `pr_update` result gains an optional `"state": {"const": "closed"}`.

The 1.4.0 schemas are unchanged.

## 6. The `github-pr-provider` capability, projection and the 1.4.1 schemas (PR2; RT P1, R1, R2)

**The capability.** A client declaring `ZEOconnect-Capabilities: github-pr-provider` together with `github-keymaster` speaks 1.4.1. Declaring `github-keymaster` alone means 1.4.0. 1.4.1 adds exactly two client-visible things:
- `receipt.provider_app {app_id, installation_id}`;
- `pr.update`'s `state: "closed"`, in its request and its result.

**Admission.** A request using a 1.4.1-only field (`state` in `pr.update`) from a 1.4.0 client is refused with 422, as an unknown field, exactly as 1.4.0 does.

**One projection rule (RT R1, R4).** The Broker stores every outcome once, immutably, with its original receipt and result, including any 1.4.1 fields. Every answer is a projection of that stored record for the **caller's** declared capabilities. That covers a fresh answer, an exact replay, `github.intent.resolve`'s answer, a feed item and a `reconcile` result. For a **1.4.0 client**, the projection, applied to a response `R`, is exactly:

1. if `R.receipt` exists, remove `R.receipt.provider_app`;
2. if `R.receipt.operation_id` is `github.pr.update`, remove `R.result.state`;
3. if `R.receipt.operation_id` is `github.intent.resolve` and `R.result.stored` exists, apply steps 1 to 3 to `R.result.stored` as a response of its own. `R.result.state` (`claim_found` or `no_claim`) is **kept**;
4. nothing else is touched. In particular, `pr.read`'s `result.state` (`open`, `closed` or `merged`), each `pr.list` item's `state`, and `resolve`'s outer `state` are 1.4.0 fields and always survive.

For a feed item, step 1 applies to its `receipt`. A feed item has no `result` and gains none. For a **1.4.1 client**, nothing is removed. What a 1.4.0 client receives validates against the frozen 1.4.0 schemas. Projection never rewrites storage or attribution.

**The 1.4.1 schemas.** They live in the namespace `zeoconnect:1.4.1:…`. Each is the 1.4.0 schema with only these changes:
- **The receipt definition carries the `provider_app` rule itself (RT R2),** so the response, `resolve.stored` and feed `claim_item` all inherit it, because each references the receipt:

```json
"receipt": {
  "type": "object", "additionalProperties": false,
  "properties": { "...": "1.4.0's receipt properties, unchanged",
    "provider_app": {"type": "object", "additionalProperties": false, "required": ["app_id", "installation_id"],
                     "properties": {"app_id": {"type": "integer", "minimum": 1}, "installation_id": {"type": "integer", "minimum": 1}}}},
  "allOf": [{"if": {"properties": {"operation_id": {"enum": ["github.pr.open", "github.pr.update"]}}, "required": ["operation_id"]},
             "then": {"required": ["provider_app"]},
             "else": {"not": {"required": ["provider_app"]}}}]
}
```

- **`pr_update`'s arguments and result** gain `state`, as in §5.3.

**Which schemas apply, with closed references (RT low).** A 1.4.1 client validates against the `zeoconnect:1.4.1:…` schemas, and a 1.4.0 client against the frozen `zeoconnect:1.4:…` schemas. Every `$ref` inside a 1.4.1 schema names a `zeoconnect:1.4.1:…` id, never a 1.4.0 one:
- the response refers to `zeoconnect:1.4.1:response#/$defs/receipt` and `zeoconnect:1.4.1:results`;
- the `resolve` result's `stored` refers to `zeoconnect:1.4.1:response`;
- the feed's `claim_item.receipt` refers to `zeoconnect:1.4.1:response#/$defs/receipt`.

So the receipt-level `provider_app` rule reaches every wrapper. The Broker never sends a 1.4.0 client anything outside the 1.4.0 schemas.

## 7. RT's criteria, by id

| Id | 1.4.1's answer |
|---|---|
| PR1 | The seat command stays `zeo`, through the door (§2.2). No App key, token or provider route reaches any actor (decision 3, §1, §8). |
| PR2 | `mator-pr` is a provider identity, never a principal or a role's App (§2). Receipts keep `door`, `effective` and `provider_app` separate. The original attribution is immutable. Every answer, including replays, `resolve.stored` and the feed, is one projection for the caller's capability (§2.2.2, §6). |
| PR3 | The durable `pr_owner` record and its admission rule (§5). A shared App identity authorises nothing. A cross-seat `pr.update` gets `operation_not_in_role`, disclosing nothing. |
| PR4 | Exact numeric App, installation, account and gold repository pins per role, checked at every mint (§3). The fork owner, repository and head sha remain bound to gold's default branch (1.4.0 §5.4). The CI gate is unchanged (§5.5). |
| PR5 | Per-call tokens are minted in the holder: the gold repository only, `pull_requests: write` only, for `pr.open` and `pr.update` only (§2, §3). Nothing gets `contents: write`, and no merge, check-writer or verification authority is inferred (§4). |
| PR6 | Current authority is checked at admission and at both fences, including the role's current scope and revision (1.4.0 §5.3, as built in the recording double). A withdrawn or replaced policy can't be silently restored (§5). |
| PR7 | The persisted intent, the unique claim, `resolve` (store-only) and reconciliation by marker are unchanged (§2.2.3, §5.4). Reconciliation's gold read is scoped to the claim's own `provider_app`, read-only, for the owner (§5.1). There is no new-key fallback and no duplicate PR. |
| PR8 | Fixtures 30 to 36 (§8), in the double first. |
| PR9 | Proof order: the recording double (zeoconnect #72, extended), then the bounded test App procedure, then the real key straight into the holder (§8). `mator-pr`'s key comes only after that. |
| PR10 | Strict fixed-shape outcomes (annex A.4). No credential appears in any answer, receipt, error, argument, environment or log (annex A.4.3). |

## 8. Fixtures (new, numbered after 1.4.0's)

30. **Two seats, one App (PR3, PR8):** seat A opens a PR on gold. A's `pr.update` is confirmed. Seat B, whose role names the same gold repository, gets `operation_not_in_role` updating A's PR, and the answer is byte-identical to the one for a PR number that doesn't exist.
31. **Ownership across incarnations:** after A's incarnation changes, A updates its PR under its current incarnation. An update naming the old incarnation gets `stale_incarnation`.
32. **Wrong targets:** a `pr.update` whose PR head repository or ref no longer matches the owner record, or whose gold repository isn't the role's, is refused.
33. **The App's permissions (§4):** a `mator-pr` installation with any extra permission (for example `contents: read`), as reported by the recording GitHub double, gives `ruleset_unverified`, and nothing is sent. So does a missing or uninstalled installation, a reinstall under a new id, or `mator-pr` as a bypass actor.
34. **Reserved App:** a role record naming `mator-pr` as its `github_app` is refused when written.
35. **A revoked role:** after A's role is revoked, A's `pr.update` is refused at admission. A withdrawal between admission and the fence is refused at the fence (`not_dispatched` or `not_published`).
36. **A lost answer:** a `pr.open` whose answer is lost resolves by `resolve`, then by reconciliation through the marker. It is dispatched exactly once, and it writes exactly one `pr_owner` record.
37. **Strict 1.4.0 consumer (RT P1):** a client declaring only `github-keymaster` gets a `pr.open` receipt without `provider_app`, valid against the frozen 1.4.0 annex. A client also declaring `github-pr-provider` gets it. A `publish` receipt never carries it. A replay and a `resolve` follow the same projection.
37a. **Strict 1.4.0 feed and nested answers (RT R2):** for a 1.4.0 client, a feed `claim_item` and a `resolve.stored` for a PR claim carry no `provider_app` and validate against the frozen 1.4.0 schemas. For a 1.4.1 client, a PR feed item without `provider_app` and a non-PR feed item with it are each invalid against the 1.4.1 schemas.
37b. **Strict 1.4.0 close result (RT R1):** a 1.4.0 client's `pr.update` with `state` gets 422. A close made by a 1.4.1 client, replayed or resolved by the same principal through a 1.4.0 client, answers without `result.state` and validates against the frozen 1.4.0 `pr_update` result.
37c. **Scoped projection (RT R4), all for a 1.4.0 client:**
   - `resolve` answering `no_claim` keeps `result.state: no_claim`;
   - `resolve` answering `claim_found` keeps `result.state: claim_found`, while its nested `stored` close response loses `result.state` and `receipt.provider_app`;
   - a `pr.read` keeps `result.state` (`open`, `closed` or `merged`);
   - a `pr.list` keeps every item's `state`;
   - each answer validates against the frozen 1.4.0 schemas.
38. **Reconciliation read (RT P2):** a lost `pr.open` answer is reconciled with one `pull_requests: read` mint on the claim's own gold installation, as seen by the recording GitHub double. A wrong-owner `reconcile` gets `not_found`, with zero provider calls. No write is ever made during reconciliation.
39. **Closing (D3-5, RT R3):**
   - the owner closes its own PR in one update carrying the marker and `state: closed`;
   - another seat's close is refused identically to a missing PR;
   - `state: "open"` is refused;
   - a lost close reconciles as confirmed only if the marker, the hashes, `state: closed` and `merged: false` are all observed;
   - a matching marker with the PR still open stays `ambiguous` and held, with zero new writes, as counted by the recording GitHub double.
40. **Adoption (D3-4, RT L1):**
   - an owner-adopted pre-1.4.1 PR becomes updatable and closable by the adopted principal only;
   - its `pr_owner` has `opened_execution_id: null` and its `adoption_id`;
   - an adoption whose head repository, ref or sha doesn't match GitHub is refused when written.

## 9. The build

- **The recording double:** `pr_owner` and `pr_adoption`, the `mator-pr` installation model (app id, account, repositories, permissions), the `github-pr-provider` projection, and fixtures **30 to 40, including 37a, 37b and 37c**. This is one zeoconnect PR after the freeze.
- **The Broker:** the same, in the 1.4 build, behind §8.

## 10. Questions

1. **RT:** do §5's owner record and rule, and §3 and §4's pins and permission check, meet PR1 to PR10?
2. **zeocore:** answered (`ans_494fae591da47634`, `ans_7266b0c6724179c2`). 1.4.1's client-visible changes are two, both behind `github-pr-provider`: `receipt.provider_app`, and `pr.update`'s `state: closed`.
3. **zeonewsroom:** nothing changes for read roles. Please confirm.
