# Broker contract 1.4, draft 18: ZEOconnect as GitHub keymaster for source publication, with a role topology, behind ZEO-RT's front door

**Status:** PROPOSED, 2026-10-11. Draft 18 is a small successor to draft 17 (`1.4-github-keymaster-draft-17.md`, org `5e45a001`, sha256 `bcb241b5…`). Its governing text is draft 17's, with II1 to II3 below.
- **The operator ruled on §9.14,** relayed by the Architect (`ans_b77391ed6700361b`), verbatim: **"Cut it now".** The Architect approves draft 17 with that applied.
- **Draft 17 is cleared by zeocore** (`ans_2ed856fbf01f7f93`) **and zeonewsroom** (`ans_5fe16014ca6a78bc`).
- **RT cleared draft 16** (`ans_3cf23cb3d9deb594`, RT SOW 210 at `f42eada2`), and was sent the exact 16-to-17 delta. Its review of 17 and 18 is pending.

The annex is unchanged from draft 17's: `1.4-draft-17-annex-a-door-schemas.md`, org `5e45a001`, sha256 `2042f449…`. Its refusal enum already holds `app_identity_unverified` and `no_principal`. Drafts 11 to 17 carry the earlier history. Draft 18 freezes only when zeocore, RT and zeonewsroom clear it.

**Base:** 1.2.2, pinned at `rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20`.
**Decisions:**
- **Decision 3** (2026-10-10): §9.1 is answered: results, not tokens. The Broker pushes through Git-data itself, after checking the role and prefix, and no GitHub token ever leaves it, because installation tokens can't be limited to a branch. This refines decision 1: the Broker uses keys on the seats' behalf.
- **Decision 4** (2026-10-10, verbatim): local pre-push gates move to CI as required checks, "ideally at CI, CI is handled by Pomar and that is a part that we still have it weak, so we must improve it and be ready, coordinate with Pomar". Until a repository's CI carries its gate as a required check, the repository stays out of write roles.
- **Forks** (the actor-policy ruling, 2026-10-10): each seat works on its own fork and opens fork-to-gold PRs. The Architect reviews, and the merger, a zeocore app with its own custody, is the only identity that merges into gold.
- **Decision 1** (2026-10-10, verbatim): "i agree that zeoconnect should be the keymaster and have no decision or purview over merging, zeoconnect only hands out keys to allowed seats, in zeoconnect we will need some topology with roles such that it knows who has access to what".
- **Decision 2:** the mator-merger App key lives in the merger's own protected custody, so no single keeper can both push and merge.
- **Holder** (2026-10-11): one holder per role App. ZEO-RT's service user is the protected service principal of §8, and the key is used only by ZEOconnect's released code. Decision 3 is confirmed: no token leaves the holder.
- **Front door** (2026-10-11): a seat reaches GitHub only through ZEO-RT, with one verb and one answer. Seats never call the Broker directly, never see a token and never choose between routes.

## Changes since draft 17

| # | From | Change |
|---|---|---|
| II1 | Operator, §9.14 | **Products lose the direct route now, for every class.** A `kind: app` grant is accepted only from an observed OS identity that is that app's own `os_binding`, through the door or the host-local socket. A grant over the network carries no OS identity, so it is refused with `app_identity_unverified`. While everything runs as `rodbot`, no app has a unique `os_binding`, so every product call is refused. There is no transition (§2.5). |
| II2 | This seat | **No unadopted grant as a way around.** From 1.4, every device grant must be adopted as a principal. A grant adopted as no principal (for example a 1.2 pairing) is refused for every operation with `no_principal`, in the same two client forms. Without this, a product could keep calling on an old unadopted grant (§2.5). |
| II3 | zeocore correction | **Where a grant lives.** zeocore keeps a device grant in the running user's macOS Keychain, never in a file, and fails closed without one (`msg-zeocore-20261011T222159Z-baeee7`). While products and seats share `rodbot`, the shared login Keychain is the exposure. Once a product runs as its own service user, its grant sits in that user's Keychain, out of seats' reach (§2.5). |

## Changes since draft 16

| # | From | Change |
|---|---|---|
| HH1 | Architect 1 | **The test-App stage is in the proof order.** First a recording double, then a throwaway test App on one test fork, then the real key. §8 gates the real key on the first two stages (§8). |
| HH2 | Architect 2 | **`github.fork.sync` in the annex:** its `operation_id`, arguments, closed result (`no_op`, `converged`, `attributed`, `policy_violation`, `observed_head`), and `fork_diverged` as a 409 refusal code. Without them every `fork.sync` would have been refused (annex A.2 to A.4). |
| HH3 | Architect 3 | **One principal per OS identity.** Each `os_binding` tuple belongs to exactly one principal, and a duplicate is refused when written. A mapping that still resolves to more than one principal is refused with `seat_host_unqualified`. A `kind: app` grant presented with an observed OS identity that belongs to a seat is refused with `app_identity_unverified` (§2, §2.5). |
| HH4 | Architect 3 | **Products' direct route while everyone is `rodbot`, named plainly (superseded by draft 18 II1).** A direct grant over the network carries no OS identity, so a seat that reads a product's grant file can present as that product. §2.5 states this as a named, expiring transition, and gives the operator a choice (§9.14). |
| HH5 | Architect low | **The not-enrolled answer is closed:** 503 `{"code": "unavailable", "reason": "not_enrolled"}` (§8). |
| HH6 | Architect low | **The status lists agree:** §4 lists 409, 413, 426 and 429, and annex A.4.5 matches. `GET /v1/github/receipts` is in A.1. `result` is bound per operation with if/then on `receipt.operation_id`. `not_dispatched` is carried by `failed_safe`, as draft 16 says. |
| HH7 | Architect low | **Quotas are per principal,** set in the principal's `role_policy` terms. Over-quota refusals are recorded in the principal's receipt feed as `quota_refusal` items, so the operator can see a door probing the quota (§2.2.4). |
| HH8 | Architect low | **Key entropy, stated truthfully.** `idempotency_key` is now 32 to 128 characters, and the door draws at least 128 random bits for each one. The schema can check the length only. The entropy rule is the door's obligation, and its own test checks it (annex A.2). |
| HH9 | RT, draft 15 | **Provenance of a predecessor door.** When the door has no local snapshot of a predecessor's send, it labels `receipt.door` `broker_reported`, never `locally_matched`. Neither label rewrites an intent or authorises an effect (annex A.4.3). |
| HH10 | this seat | A.2.1's fixture key is lengthened to meet HH8. The digest is unchanged, because the key isn't digested. |

## Changes since draft 15

| # | From | Change |
|---|---|---|
| GG1 | RT N1 | **`not_dispatched` is a code, not a status.** Base §6's statuses stay the five zeocore parses. A claim closed before dispatch is `status: failed_safe` with `normalized_error.code: not_dispatched`. That is honest, because no provider call was made and none can be, which is what `failed_safe` means. The prose (§5.3), the feed schema, the response schema, the door's terminal handling (A.5) and the fixtures all use this one representation (annex A.4.1, A.4.6, A.5). |
| GG2 | zeocore | **`door_required` to a client without the door capability,** modelled on base §9's stop. A seat grant calling any operation **without** `ZEOconnect-Capabilities: github-keymaster` gets, always before custody and before any claim: for `:invoke`, 200 `failed_safe` with `normalized_error` `{code: "REQUEST_REFUSED", message: "door_required"}`; for every other endpoint, 403 `{"code": "door_required"}`. A client declaring the capability gets 403 `github_scope_refused`, reason `door_required`, as before (§2.5, fixture 23). |

## Changes since draft 14

| # | From | Change |
|---|---|---|
| FF1 | RT V1 | **Full subject comparison.** The door checks a fresh answer's whole effective subject (principal, incarnation and `os_binding`) and its whole door subject (principal, incarnation and grant) against what it retained. It checks a stored answer against the original intent's subject snapshot, and checks `resolve`'s outer and nested answers each against their own request (annex A.4.3). |
| FF2 | RT V2 | **No free-text diagnostics.** `normalized_error.detail` is removed, and every diagnostic is a closed enum. No provider body, exception text, header or caller text ever enters a diagnostic. Closed schemas aren't claimed to stop secret values. The Broker's suite tests a fake credential marker in a provider error, which must never reach an answer (annex A.4.3). |

## Changes since draft 13

| # | From | Change |
|---|---|---|
| EE1 | RT F1 | **The host is current at the fence.** The fences also lock shared, and re-check, the adopted host record (its key and incarnation) and the seat authenticator's qualification record named by the effective principal's `os_binding`. Withdrawing or re-keying a host, or withdrawing its authenticator's qualification, takes those rows exclusively. Equality with an unchanged `os_binding` row is never enough (§5.3, fixture 19). |
| EE2 | RT R3 | **Per-principal key namespaces, stated plainly.** The same key string used by two different effective principals is two different identities, not a conflict. B can never reach A's outcome or cause A's effect. Only a reused `door_request_id`, or the same identity with another digest, is 409. Fixture 15 and §2.2.2 are corrected. |
| EE3 | Architect, blocker 1 | **The door rule covers every operation now.** From 1.4, a grant adopted as a `seat` principal is refused with `door_required` for **every** Broker operation, GitHub or not. A seat reaches any operation only through the door. GitHub is the first class whose operations the door carries. Each other class gets its door draft in order, and until then seats reach it neither directly nor through the door. Products (`kind: app`) keep their direct route for non-GitHub classes until their class's door draft (§2.5). §9.2 and §9.8 were already closed in drafts 12 and 13. |
| EE4 | Architect, blocker 2 | Already fixed in draft 12 (CC6): the digest excludes `door_request_id`. |
| EE5 | Architect, lows | **Already done:** if/then schema binding and closed refusal bodies (draft 13's annex); both subjects in the claim, receipt and fence (draft 12); `--door-uid` and incarnation flags (draft 13's annex). **New here:** `not_dispatched` is defined (§5.3); refusal `reason` is a closed enum (annex A.4.5); identities and outcomes are kept for at least 400 days, and never while referenced (§2.2.2); cross-host door-to-Broker transport is out of scope; the door has no sudo, ptrace or launchctl path to the holder (§8); the double ships no GitHub client and is tested with the network denied (annex A.6); the verification App is owned by `rodriveracom`, and its tokens cover one repository (§1, §7). |
| EE6 | Architect, trust | **Bounds on a compromised door.** Per-principal write and byte quotas, refused as 429 `rate_limited` (§2.2.4). |
| EE7 | Architect, trust | **An append-only receipt feed per principal,** readable by the operator in WEB and by each principal through the door. A seat can spot writes it never asked for (§2.2.4). |
| EE8 | Architect, trust | **The kill switch.** The stop with scope `github` is named as the operator's switch for the door. It refuses every new GitHub operation, while lookups, replays and reconciliation stay readable (§2.2.4). |
| EE9 | zeonewsroom, zeocore | **Discovery reads,** `github.pr.list` and `github.ref.read`, for read roles and seat roles. For an app, `on_behalf_of` names the app itself (§2.4). §9.2 now says `zeocore invoke` is for products, not seats. |

## Changes since draft 12

| # | From | Change |
|---|---|---|
| DD1 | RT A1 | **Resolving by intent, without a write.** A new read operation, `github.intent.resolve`, takes the original `idempotency_key` and `request_sha256`. It reports whether a claim exists for that intent, and its stored outcome, under current authority. It never creates a claim, mints, or dispatches. The door persists each seat intent (key, exact bytes, digest) before its first send, and reuses it after a restart (§2.2.3). |
| DD2 | RT A1 | **At most one dispatch, by construction.** The claim is created by one atomic insert on the operation identity `(organisation, effective principal_id, idempotency_key)`. A re-send of the same intent and a delayed original can't both create a claim: whichever arrives second is an exact replay, a read, or a 409 if its digest differs. "No claim" from `resolve` is reported as unresolved, never as non-delivery (§2.2.3). |
| DD3 | RT A3 | **Original ownership and current authority, both.** A stored outcome records its original door, effective principal and policy revisions, and these never change. A lookup through any door (a replay, `resolve` or `reconcile`) needs current authority **and** the same effective `principal_id` as the stored outcome. A replacement door doesn't see a predecessor's outcomes by default: only those of principals currently in its `may_act_for` (§2.2.2). |
| DD4 | RT A4 | **Byte bounds that fit.** A PR body is at most 49,152 bytes of UTF-8, and a title at most 1,024 bytes and 256 characters. The whole invoke body must fit base §3's 64 KiB **as sent**. A body within its own bound whose serialised request exceeds 64 KiB, for example through escapes, gets 413. The door checks its serialised size before sending. Schema `maxLength` counts characters and is advisory. The byte bounds are binding (§5.4). |
| DD5 | RT A2, zeonewsroom | **Closed per-operation outcomes, and read schemas.** Annex A gives closed result schemas per operation, conditional `status` rules, the response size bound, a distinct door-local ambiguous outcome for when no `execution_id` exists, and the read and topology schemas. |

## Changes since draft 11

| # | From | Change |
|---|---|---|
| CC1 | RT R1 | **Seat authentication across hosts.** A seat is authenticated by a protected **seat authenticator** on its own host. That host is adopted by the owner with its own key, and the authenticator talks to the door over an authenticated channel bound to that host. The seat's identity is the tuple of adopted host, host incarnation, kernel-observed OS account and account incarnation, mapped by the owner to the seat principal. A forwarded UID, seat name or caller-supplied host counts for nothing. Where that isn't qualified, the answer is `seat_host_unqualified` (§2.2.1). |
| CC2 | RT R1 | **The Broker checks the tuple too.** `on_behalf_of` carries the authenticated tuple, and the Broker requires it to match one of the seat principal's owner-adopted `os_bindings` at their current incarnations. The same UID on two hosts is two identities, and a reused UID never inherits an old incarnation (§2, §2.2). |
| CC3 | RT R2 | **Both actors at every fence.** The `claimed`-to-`dispatched` transition and the final fence each revalidate, in one transaction, the door principal, its incarnation and grant, the `may_act_for` revision, the seat principal, its incarnation, `os_bindings` and isolation evidence, the binding, the role and the stops. Every one of those rows is locked shared there and exclusively by its withdrawal, as role revocation already is. This covers every write operation (§5.3). |
| CC4 | RT R2 | **Withdrawal never renames a dispatched request.** Before dispatch: `not_dispatched`. After objects are created and before the ref submission: `failed_safe` `not_published`. After a provider submission: `ambiguous`, then reconciliation. Fixture 12 is corrected (§5.3, §10). |
| CC5 | RT R3 | **The dual-subject identity is concrete.** The claim and the receipt bind the door and the effective seat separately, each with its principal and incarnation, plus the `may_act_for` revision, the seat's `os_binding` and `door_request_id`. The operation identity is scoped to the effective seat, so a replaced door can still read the original outcome under current authority, and can never remap it to a new effect (§2.2.2, §5.3, §5.7). |
| CC6 | RT R3, zeocore | **`door_request_id` is bound, not hashed.** It is excluded from the canonical digest and bound once to one digest. Its reuse with a different digest, or a different seat, is 409 `idempotency_conflict`. This corrects draft 11's sentence that the digest covered it. Annex A carries a shared RFC 8785 fixture for the door and zeocore (§2.2.2). |
| CC7 | RT R3 | **Reads and topology are scoped to the effective seat.** A door holds no binding of its own. `GET /v1/github/topology` and every read answer for the seat in `on_behalf_of` under `may_act_for`. A malformed or missing `on_behalf_of` or `door_request_id` gets a named 422 (§2.2, §4). |
| CC8 | zeonewsroom | **Read-only roles for services.** A launchd service, such as the Newsroom intake, is its own principal (`kind: app`), behind the same door, never `on_behalf_of` a seat. A **read role** names an explicit list of repositories with only read operations, under a read-only App installation (§2.4). |

## Changes since draft 10

| # | From | Change |
|---|---|---|
| BB1 | Front door | **One caller, the door.** A GitHub operation is admitted only from a principal of the new kind `door`, ZEO-RT's front door, acting **for** a named seat principal (§2.2). A seat principal calling a GitHub operation directly is refused with `door_required`, so there is exactly one route. |
| BB2 | Front door, RT 3 | **Acting for, not acting as.** Every check of drafts 1 to 10 runs against the **seat** principal named in `on_behalf_of`: its incarnation, its isolation, its role and binding, its fork and prefix. The door's own grant authorises nothing in GitHub terms. It can only act for seats the owner listed for it, and never beyond any seat's role (§2.2). |
| BB3 | Holder, §8 | **The door and the holder are separate principals.** ZEO-RT runs both, but the front door's code never runs as the holder's OS principal, and can't read the key store. The door calls the Broker over a local socket with its own device grant. If the door ran inside the holder, any door code could reach the keys, and §8 would fail (§2.2, §8). |
| BB4 | RT 3, account model | **Isolation moves to the door's seat authentication.** A seat principal is `isolated` only when RT's qualification shows the door authenticates that seat by its own OS principal (for example, peer credentials on the door's socket) and no other seat can present as it. While every seat is `rodbot`, the door can't tell seats apart, so every seat stays `shared`, and writes stay refused (§6). |
| BB5 | Decision 3 | **Receipts name both.** Every claim and receipt binds the door principal and incarnation, the seat principal and incarnation, and the door's `door_request_id`. A door can't replay one seat's operation as another's, because the canonical request digest covers `on_behalf_of` (§5.3). |
| BB6 | Front door | **A named trust in the door.** A compromised door can act as any seat listed for it, within those seats' roles. It can't get a token, touch the merger, check-writer or verification App, write gold except through PRs, or exceed a role. This is stated as an accepted dependency, not hidden (§2.2). |

## Changes since draft 9

| # | From | Change |
|---|---|---|
| AA1 | Decision 5 | **Public Apps, pinned installations.** The seat Apps (mator-master, mator-steward, mator-principal) are public and owned by `rodriveracom`, so anyone could install them. Each role pins its exact installation ids and their accounts, and the Broker mints only for those. Any other installation is refused and reported, and never used (§2.3). |
| AA2 | Decision 5 | **Keys only in the Broker.** `matorclawson` can't generate the keys. The owner enrols each App's key directly into the Broker's custody (§2.3, §8). |
| AA3 | This seat | **Two installations per role, stated plainly.** A role publishes with the installation on the fork's account, and opens and updates PRs with the installation on gold's account, limited to `pull_requests: write`. Whether the seat Apps will be installed on gold's account is for the operator to confirm (§2.3, §9). |

## Changes since draft 8

| # | From | Change |
|---|---|---|
| Y1 | RT | **An unexpected merge from `fork.sync` is a durable policy violation, not a compliant sync.** Convergence doesn't guarantee a fast-forward under concurrent divergence: neither the endpoint nor a pre-read enforces it, and `non_fast_forward` doesn't either. After such a merge, `fork.sync` is refused for that fork until the owner records a disposition. A lost reply whose `merge_type` can't be known is treated the same way when the read-back head isn't a commit of gold's line (§5.6). |
| Y2 | RT | **Freeze pins the standing-approval design.** The `role_policy` record shape is the standing-approval design's. 1.4 freezes citing that design's exact adopted version, and every act checks the record's current revision and epoch at the final fence (§2). |

## Changes since draft 7

| # | From | Change |
|---|---|---|
| X1 | RT F1 | **`fork.sync` is narrowed to convergence.** GitHub's merge-upstream takes a branch only, with no expected old sha or target sha, so `sync` doesn't inherit `publish`'s exact-old-ref guarantee. It promises that afterwards the fork's default branch contains an adopted gold snapshot. It says nothing about which operation moved it. A pre-read no-op isn't submitted, divergence is refused, and an uncertain sync holds the branch with no retry (§5.6). |
| X2 | RT F2 | **The update restriction and no-rewind are separate rulesets.** A bypass covers every rule in its ruleset, so "only this App may update" and "nobody forces or deletes" are two rulesets, on gold's default branch and on the fork's. Both are verified fresh, and the default branch can't be deleted or recreated (§7). |
| X3 | RT F3 | **`pr.update` checks exact repositories and ownership.** The PR's base must be gold's numeric id, its head repository the role's fork id, and its head branch the role's. It must have been opened by a Broker `pr.open` under the same binding. All of this is bound in the claim and in reconciliation (§5.4). |
| X4 | RT F4 | **The merger's bypass also bypasses required checks.** "Failing or missing checks block merge" therefore depends on the merger's own qualified enforcement, which the merger's owner must establish. Rulesets alone don't prove it, and that is named as a dependency (§7). |
| X5 | zeonewsroom | `fork.sync` moves only the fork's default branch. The Broker never rebases or merges a seat's branches (§5.6). |
| X6 | RT editorial | §6 counts four write operations, the fixtures count §7's shapes as listed, and draft 3's pending-review request is marked as historical. |
| X7 | Standing approvals | Principal, role and binding records are standing-approval records of kind `role_policy` (§2). |

## Changes since draft 6

| # | From | Change |
|---|---|---|
| W1 | Forks | **A role names a fork and a gold repository.** `github.git.publish` writes only the seat's fork. `github.pr.open` opens a cross-repository PR from `fork_owner:branch` to gold's default branch, using a gold token with `pull_requests: write` only. No seat role ever gets `contents: write` on gold (§2, §4, §5.4). |
| W2 | Forks | **A new `github.fork.sync`** fast-forwards the fork's default branch from gold's, through GitHub's merge-upstream, so seats can bring gold into their branches with existing commits (§5.6). |
| W3 | Forks | **Rulesets per side.** On gold: the default-branch ruleset, and no seat App may create, update or delete any other ref. On a fork: its prefix rulesets, no force and no deletion on the seat's branches, and the default branch fast-forward-only for the seat's App (§7). |
| W4 | Forks | The inventory, holds, PR head fence and reconciliation apply to the **fork's** head branch. Each PR binds the cross-repository head (`fork_repository_id`, branch, `head_sha`). Numeric pins cover the fork, gold, both installations and the App (§5.3, §5.4). |
| W5 | Decision 3 | §9.1 is closed: results, not tokens. Nothing changes in the mechanism; zeocore's token commands are dropped (§9). |
| W6 | Decision 4 | **Gates are CI required checks.** `publication_gate_unadopted` becomes `ci_gate_missing`. A gold repository is admitted to write roles only when gold's default-branch ruleset requires its gate checks, pinned to the CI issuer's App id, as run by Pomar's CI on the exact PR head. The CI's handling of fork PRs is a precondition (§5.5, §7). |
| W7 | RT, SOW156 | §5.3's release bullet takes RT's sentence verbatim, so a release leaves the operation `ambiguous`, and only reconciliation or the verified superseded-not-landed proof may make it terminal (§5.3). |

## Changes since draft 5

| # | From | Change |
|---|---|---|
| V1 | RT K3 | **A durable inventory of unresolved submissions.** Every ref submission that could still land stays in the inventory, even after a hold is released. A PR operation's fence refuses while any inventoried submission could still move its head. A submission leaves the inventory only when reconciliation confirms it, or when its `expected_old_sha` no longer equals the ref. Under the no-rewind rulesets, it can then never land (§5.3, §5.4). |
| V2 | zeonewsroom | **The trailer follows `git interpret-trailers`.** If the message ends in a trailer block, such as the operator's required `Co-Authored-By`, the operation line joins that block with no blank line. Otherwise a blank line comes first. GitHub keeps reading the co-author (§5.3). |

## Changes since draft 4 (RT K1 to K3)

| # | RT | Change |
|---|---|---|
| K1 | K1 | **Operation identity is in the commit bytes.** The Broker appends a declared trailer, `ZEOconnect-Operation: <execution_id>`, to the commit message. Two operations with identical content therefore have different OIDs. The precomputation follows Git's exact commit serialisation, and a mismatch fails closed (§5.3). |
| K2 | K2 | **The final fence is the serialised admission boundary.** `objects_created` to `ref_submitting` takes a shared lock on the binding and principal rows, which revocation locks exclusively, and checks stops and `owner_generation` in the same transaction. Past it, exactly one ref request may already be in flight; there is never a second. Releasing a hold is a receipted acceptance of the late-write risk, never a relabelling of the old operation (§5.3). |
| K3 | K3 | **The PR head can't move under a PR operation.** A `pr.open` or `pr.update` holds its head ref from its fence until it is confirmed or reconciled, so a publish to that head gets `ref_held`. Each `pr.update` carries its own update marker, and is confirmed against its exact final title and body digests (§5.4). |
| K4 | zeonewsroom | §5.5's example is corrected: a local pre-push gate exists per checkout, not per repository (§5.5). |

## Changes since draft 3 (RT G1 to G6)

| # | RT | Change |
|---|---|---|
| P1 | G1 | **The exact-old-ref guarantee is enforced by construction, and narrowed.** The new commit's first parent is `expected_old_sha`, prefix refs can only move forward, and nobody can delete them. So a `force: false` update lands only if the ref still equals `expected_old_sha`. A merge commit is refused if `expected_old_sha` is an ancestor of the second parent. New refs are create-only (§5.2). |
| P2 | G2 | **The Broker's own commit is identified exactly.** It fixes the author and committer, with their dates, so it computes the commit OID before any write and stores it in the claim. Reconciliation confirms only that exact OID, or a ref descending from it. A ref still at `expected_old_sha` stays `ambiguous`, and the ref is held, so no new key can publish over it (§5.3). |
| P3 | G3 | **Durable substeps,** each persisted before its irreversible stage: blobs, tree, commit, then a **final fence** that re-checks the binding, incarnation and rulesets immediately before the ref update. PR operations carry a Broker operation marker and reconcile by exact repository, head OID, base and marker, with a bounded search that includes closed PRs (§5.3, §5.4). |
| P4 | G4 | **Fresh policy at the fence.** Rulesets are read again, uncached, at the final fence, with numeric repository, installation, App and ruleset ids pinned. The remaining staleness is stated: the interval between that read and the ref update. Canonical paths, no traversal, no duplicates, no case-fold collisions. Role Apps must hold no `checks` or `statuses` write (§5.1, §7). |
| P5 | G5 | **Publication policy is named and left to adoption.** Publish-then-gate-at-merge differs from a local pre-push gate. Until the operator adopts it, a repository with a local pre-push gate is excluded from write roles. The larger-change route through normal Git isn't authorised by this contract (§5.5). |
| P6 | G6 | **Bounded schemas** for every read and for the PR operations: refs or shas, pagination with cursors, response caps, no silent truncation, and disclosure only within the caller's roles. Publish receipts bind the exact objects and ref (§4.1, §5.4, §5.6). |

## Changes since draft 2

| # | From | Change |
|---|---|---|
| N1 | zeonewsroom | **Prefix boundary.** A prefix matches the exact ref `refs/heads/<prefix>` and refs under `refs/heads/<prefix>/`, never a longer name. A principal needing two prefixes takes two roles. The rulesets in §7 use the same boundary (§2, §5.1, §7). |
| N2 | zeocore E | **Merge commits.** `parents` takes one or two existing commits, so a seat can publish the two-parent merge that brings main into its branch. Changes are relative to the first parent's tree (§5.1, §5.2). |
| N3 | zeocore F | `github.pr.open` lists its arguments. A new `github.pr.update` changes a PR's title and body, under the same claim pattern (§4, §5.4). |
| N4 | zeocore G | File modes: `100644`, `100755` and `120000` (a symlink). `160000` (a submodule) is refused (§5.1). |
| N5 | zeocore B (draft 1) | The ruleset check uses a dedicated **verification App** with only `metadata: read` and `administration: read`. It is never a role App, and it is reserved like the merger and check-writer Apps (§1, §7). |
| N6 | zeocore C (draft 1) | §7 states the exact ruleset shapes the Broker verifies, so RT and zeocore can check them against a live repository. |
| N7 | The Architect | **The topology comes from the actor policy.** The owner imports a reviewed `actors.yaml` commit in WEB, and each import writes receipted records citing that commit and the file's sha256. A drift check reports any difference from the file at main (§2.1). |

## Changes since draft 1

| # | From | Change |
|---|---|---|
| 1 | Decision 2, the Architect | mator-merger is out of custody and out of the topology. There is no `merger` kind, no `merger_role` and no merger minting. A request naming the merger App is refused (§2, §6). |
| 2 | RT 2 | The check-writer App, the source of `architect/approve`, is also outside the Broker. If one keeper could both publish source and write the approving check, it could approve its own push (§2). |
| 3 | RT 3, 4 | **Callers receive results, never a token.** Draft 1 returned installation tokens. Draft 2 performs named operations and keeps every token inside the Broker, so a caller can't call arbitrary GitHub endpoints with it (§4). **This reads decision 1's "hands out keys" as access through the keymaster, not raw tokens. The operator should confirm that reading (§9.1).** |
| 4 | RT 7 | Source publication is its own contract, `github.git.publish` over the Git-data API, with bounded refs and sizes. It is not a smart-HTTP or SSH proxy, and it doesn't claim to reproduce local hooks (§5). |
| 5 | RT 6 | Each write is a durable claim before dispatch. A lost answer is reconciled by reading the ref, never by a blind retry (§5.3). |
| 6 | RT 1 | No App key is enrolled until the Broker's own promotion is guarded: a protected service principal and an immutable reviewed release (§8). |

## 1. What ZEOconnect holds, and what it never holds

- **Holds:**
  - the private keys of the source-publication Apps (mator-master, mator-steward, mator-principal, and later role Apps for publication);
  - the key of one **verification App**, which has only `metadata: read` and `administration: read` and is used only for §7. It is owned by the operator's `rodriveracom` account, like the seat Apps, and each of its tokens covers one repository (draft 14).

  In custody, the keys are used only to sign the App JWT inside the Broker.
- **Never holds:**
  - the **merger App** key, which lives in the merger's own custody (decision 2);
  - the **check-writer App** key, the source of the required `architect/approve` status, which stays with the Architect's own custody;
  - any personal access token.
- **No merge purview.** There is no merge operation, no merge policy, and no reading of ready receipts.

## 2. The role topology

Three kinds of append-only, receipted records, set in WEB only by a member holding the organisation's `owner` role. Each change is a new record, and a record is never edited. Each carries its id, the actor, the time and the record it replaces. They are standing approvals of kind `role_policy`, in the one record design shared with budgets and promotion rules (`standing-approvals-one-design-proposal.md`).
- **Freeze.** 1.4 freezes citing that design's exact adopted version.
- **Every act** checks the record's current revision and authority epoch at its final fence (§5.3).

**Principal:** `{principal_id, kind: seat | app | door, name, device_grants[], os_bindings[], incarnation, isolation: shared | isolated, isolation_evidence?}`
- **Adopted, not claimed (RT 3).** The caller's identity is the principal the owner adopted for the presenting device grant, at its current `incarnation`. A seat name in a request counts for nothing.
- **Incarnation.** It changes when the owner re-registers the principal, for example after a host or account change. Every grant from an older incarnation is refused.
- **`os_bindings`** (seats and apps, draft 12): the owner-adopted `{host_id, host_incarnation, os_account, account_incarnation}` tuples that authenticate as this principal (§2.2.1). Device grants belong to the door, not to seats. **Each tuple belongs to exactly one principal** (draft 17). A record giving a tuple to a second principal is refused when written, and a mapping that still resolves to more than one principal is refused at admission with `seat_host_unqualified`.
- **Isolation, two kinds of evidence (RT R3).**
  - **For a seat or app:** `isolated` needs RT's qualification that its seat authenticator observes this principal's OS account by kernel peer credentials on an adopted host, and that no other actor on that host can present as it (cross-seat denial, theft and replay, revocation, and replacement, as RT 3 lists).
  - **For the door:** `isolated` needs RT's qualification that the door runs as its own OS principal, distinct from the holder and every seat, and that its device grant is unreadable by any of them.

**Role:** `{role_id, name, github_app, fork_repository, gold_repository, operations[], branch_prefix?}`
- `github_app` must be an enrolled **source-publication** App. Naming the merger App, the check-writer App or the verification App is refused when the record is written.
- **`fork_repository`** is the seat's own fork (`owner/name`), the only repository a write role publishes to.
- **`gold_repository`** is the repository the fork was made from. It is the base of PRs and the source of `fork.sync`. A seat role holds no write permission on gold except opening and updating its own PRs (`pull_requests: write`).
- **Pins.** The role records both repositories' numeric ids, both installations' ids and the App's id. Each is reconciled at use, and the fork must be GitHub's fork of gold (`parent.id` equal to gold's id) (RT 4).
- `operations` is a subset of §4.
- **`branch_prefix` is required only when a fork is shared by several roles.** On a single-seat fork, a write role may omit it, and every branch except the default is the seat's. When present, it follows the boundary rule below.
- **Prefix boundary.** `branch_prefix` matches the exact ref `refs/heads/<prefix>` and any ref under `refs/heads/<prefix>/`, and never a longer name: `records/zeonewsroom` doesn't match `records/zeonewsroom2`. A prefix can't be empty, can't end in `/`, and can't contain `*`. A principal needing two prefixes takes two roles.

**Binding:** `{binding_id, principal_id, role_id}`

**Revocation** writes a new record. Calls already claimed are reconciled (§5.3); no new call is admitted.

The topology is readable at `GET /v1/github/topology` for the caller's own principal, without secrets.

### 2.1 Imported from the actor policy

The source of roles is the reviewed `actors.yaml` (the Architect's actor-permissions policy, once the operator rules on it).
- The owner imports a specific `actors.yaml` commit in WEB. The import writes the principal, role and binding records, each citing the commit sha and the file's sha256.
- Device grants and incarnations aren't in the file. The owner binds them in WEB when a principal pairs.
- A drift check compares the Broker's current topology with `actors.yaml` at main, and reports every difference to the owner and the Architect.
- The Broker never edits the file, and the file never changes the topology without the owner's import.
- Capabilities that the policy gives outside the Broker stay outside: the Architect's approve, the merger's merge, and the operator's administration and deployment.

### 2.2 The front door (2026-10-11)

ZEO-RT is the one front door a seat uses. A seat asks its `zeo` command to publish to its fork or open its PR, and gets the result back (`zeo` is the only seat command, ZEOCORE-SOW-27). The Architect ruled that the door will cover every Broker operation a seat calls. This draft covers GitHub, and other operations move behind the door in their own drafts. Behind the door, the Broker keeps every guarantee of this contract.

**The door principal:** `{principal_id, kind: door, name, device_grants[], incarnation, isolation: isolated, isolation_evidence, may_act_for}`
- **Adopted by the owner,** like any principal, with the door's isolation evidence (§2).
- **`may_act_for`** is an owner-adopted `role_policy` record listing the seat and app `principal_id`s the door may act for. It has its own monotonic revision, cited as `(record_id, revision, record_sha256)`.
- **One current door.** There is at most one current door per organisation, so a seat never chooses between routes. One logical door can serve several hosts (§2.2.1). It is never a second direct route to the Broker.
- **No bindings of its own.** A door principal can't be bound to a role. It acts only for a principal in `may_act_for`.

### 2.2.1 Authenticating the seat, on any host (RT R1)

The door can trust a seat only as far as something protected observed it. So:
- **Hosts are adopted.** The owner adopts each seat host in WEB: `{host_id, host_key_fingerprint, host_incarnation}`. The host key lives in the host's protected store, readable only by that host's seat authenticator. Re-imaging a host, or replacing its key, is a new `host_incarnation`.
- **A seat authenticator on each host.** It is ZEO-RT's protected, host-local component, running as its own OS principal. Seats reach it over a host-local socket. It reads the caller's OS account from the **kernel's** peer credentials, never from the caller. It forwards each request to the door over a channel authenticated with the host key (mutual TLS or an equivalently qualified transport, as RT names), and attaches the observed `os_account`.
- **The door checks the host, then the mapping.** The door accepts the authenticator's claim only over a channel whose key is the adopted host's current key, so the `host_id` comes from the channel, never from a field. It then maps `{host_id, host_incarnation, os_account, account_incarnation}` to a principal through the principal's `os_bindings`. An account deleted and re-created on a host, even with the same UID, is a new `account_incarnation`, and the owner adopts it afresh.
- **On the door's own host,** the authenticator may be part of the door, using local peer credentials directly. The tuple and the checks are the same.
- **Fail closed.** If a request comes from a host that isn't adopted, or its authenticator can't be reached or isn't qualified, the door refuses with `seat_host_unqualified`. It never forwards it as if cross-host writes worked. While seats share one OS account (`rodbot`), no tuple identifies one seat, so every seat stays `shared`, and writes stay refused (§6).

**The request.** Every operation carries:
- `on_behalf_of {principal_id, incarnation, authenticated_as {host_id, host_incarnation, os_account, account_incarnation}}`;
- `door_request_id`.

**Admission,** in this order, after the 401 and stop checks of §4:
1. `on_behalf_of` or `door_request_id` is missing or malformed: 422 `invalid_request`, with reason `on_behalf_of_invalid` or `door_request_id_invalid`.
2. The caller's grant doesn't belong to the current door principal at its current incarnation: `door_required`.
3. `on_behalf_of.principal_id` isn't in the current `may_act_for`: `not_door_listed`.
4. `on_behalf_of.incarnation` isn't that principal's current incarnation: `stale_incarnation`.
5. `authenticated_as` doesn't equal one of that principal's current `os_bindings`: `seat_host_unqualified`.
6. From here on, every check of §4 to §7 runs against the **effective** principal (the one in `on_behalf_of`): binding, role, repository, operation, prefix, isolation, holds, CI gate and rulesets. The door's checks aren't dropped: §5.3 repeats them at every fence.

### 2.2.2 Two subjects, one operation identity (RT R3)

- **Both are bound.** Every claim and receipt binds:
  - the **door**: principal, incarnation and grant id;
  - the **effective principal**: principal, incarnation and the matched `os_binding`;
  - the `may_act_for` record's `(record_id, revision, record_sha256)`;
  - the role's standing-approval triple;
  - `door_request_id`.
- **The operation identity is the effective principal's.** It is scoped to `(organisation, effective principal_id, idempotency_key)`, not to the door. So a replaced door can look up an outcome it didn't submit.
- **The canonical request digest** is RFC 8785 over `connection_id`, `operation_id`, `arguments` and `on_behalf_of`, the whole object including `authenticated_as`.
  - It **excludes** `door_request_id`, so a lookup through a replacement door is still exact.
  - Each `door_request_id` is bound, at the claim, to exactly one digest and one effective principal. Its reuse with another digest or another principal is 409 `idempotency_conflict`. The same `idempotency_key` with another digest is too.
- **Lookups need current authority and original ownership (RT A3).** An exact replay, a `github.intent.resolve` or a `github.git.reconcile` must pass admission steps 1 to 5 **now**: the current door, a principal currently listed in its `may_act_for`, that principal's current incarnation and binding.
  - **Namespaces are per principal (RT, draft 14).** Identity is `(organisation, effective principal_id, idempotency_key)`, so the same key string sent for two principals is two separate identities. Neither is a conflict, and neither reaches the other's claim. A `reconcile` naming an execution id whose stored effective principal differs from the lookup's gets `not_found`, with nothing disclosed. There is no global key uniqueness.
  - **Retention (draft 14).** Identities, outcomes and receipts are kept for at least 400 days, and never purged while a hold, an inventory entry or an unresolved intent references them. Door keys carry at least 128 random bits, so a key is never reused by accident.
  - The stored outcome keeps its original door, effective principal and incarnation, `os_binding`, and the `may_act_for` and role triples, which never change. A lookup never rewrites them, and a log-correlation field never changes attribution.
  - A replacement door sees a predecessor's outcome only for a principal currently in its own `may_act_for`. It never sees all old outcomes by default.
  - A lookup through a replaced door returns the stored outcome read-only, and never makes a new effect. A predecessor door whose grant is revoked gets 401.
  - After a principal's incarnation changes, its old outcomes are found by `resolve` on `principal_id` and key. An exact replay can't match them, because the digest includes the incarnation.

- **Reads and topology answer for the effective principal.** `GET /v1/github/topology` (with the same `on_behalf_of` header object, as annex A says) and every read operation are scoped to that principal's roles, never to anything the door holds.

**What the door is trusted with, and what it isn't.**
- The seat authenticator observes the seat, the door maps it, and the Broker checks the mapping against adopted records. The authenticator and the door are still trusted to report what they observed. That is the seat's isolation evidence (§2).
- A door that is compromised, or wrong, can act as any principal in `may_act_for`, within those principals' roles. That is the trust this design accepts, by the operator's choice of one front door.
- It can never: receive a token, a JWT or key material; name the merger, check-writer or verification App; write gold except through a PR; exceed a role; or act for a principal not listed.

**Separation from the holder (§8).** The door and the holder are two OS principals, even though ZEO-RT operates both. The door calls the Broker over a local socket with its own device grant. Its code, configuration and dependencies can't reach the holder's execution or key store. A door running as the holder fails §8, and no key is enrolled.

**Answers.** The Broker returns its normal answers and receipts to the door, and the door returns them to the seat unchanged. A refusal says which subject it concerns: the door (`door_required`, `not_door_listed`, `invalid_request`), the host (`seat_host_unqualified`), or the effective principal (every other reason).

### 2.2.3 Lost responses: resolve by intent, never invoke anew blind (RT A1)

- **The door persists the intent first.** Before its first send, the door durably stores the seat intent: the effective principal, `idempotency_key`, the exact request bytes and `request_sha256`. After a restart it reuses that record, and never chooses another key for the same intent.
- **The claim is unique.** The Broker creates a claim by one atomic insert keyed on `(organisation, effective principal_id, idempotency_key)`. Any second arrival with the same identity, whether a re-send or a delayed original, finds that claim. With an equal digest it is an exact replay, a read. With another digest it is 409. So one intent can never cause more than one initial dispatch, whatever the arrival order.
- **`github.intent.resolve`** (read): arguments `{idempotency_key, request_sha256}`. Under current authority and original ownership (above), it answers one of:
  - `claim_found` with the stored outcome. If `request_sha256` differs from the stored digest, it answers `digest_mismatch` and discloses nothing more;
  - `no_claim`, meaning no claim exists **yet**. That is unresolved, not proof the original won't arrive.

  It never creates a claim, mints a token, calls GitHub or dispatches anything.
- **What the door does with `no_claim`.** It may re-send **the identical persisted request**, with the same key and bytes. If the original arrives later, it finds the claim and is a replay. The door never sends the intent under a new key, and never treats `no_claim` as permission to change the request.
- **What a lost response is.** A response lost after the claim is resolved by `resolve` or an exact replay, which returns the stored outcome. A response lost after a provider dispatch is `ambiguous` until `github.git.reconcile` settles it (§5.3).

### 2.2.4 Bounding a compromised door (the Architect, draft 14)

A door that is compromised can act for every principal in `may_act_for`, within their roles. Three bounds limit and expose that:
- **Quotas, per principal (draft 17).** Each principal's `role_policy` terms carry `quota {writes_per_hour, bytes_per_day}`, owner-set, with defaults of 60 writes an hour and 256 MiB a day, counted across all its roles. A write over either quota is refused before its claim with 429 `{"code": "rate_limited", "retry_after_s"}`. No claim is made, but the refusal is appended to the principal's receipt feed as a `quota_refusal` item, so the operator sees a door probing the quota. Reads aren't counted.
- **A receipt feed per principal.** Every claim's receipt is appended to that effective principal's feed, which is append-only.
  - The operator reads every feed in WEB.
  - Each principal reads its own through the door with `GET /v1/github/receipts?cursor=` (annex A.4.6).
  - `zeo` can show a seat its recent writes, so a seat can spot one it never asked for.
- **The kill switch.** The stop with scope `github` (base §9, §4 here) is the operator's switch for the door. It refuses every new GitHub operation for every principal. Exact replays, `resolve`, `reconcile` and the receipt feed stay readable, as base §6 requires.

### 2.3 Apps and installations (decision 5)

**Ownership.** The seat Apps (mator-master, mator-steward, mator-principal) are owned by the operator's `rodriveracom` account as **public** Apps, installable on any account. `matorclawson` can't generate their keys.

**Enrolment.** The owner generates each App's private key and enrols it in WEB straight into the Broker's custody, with the App's numeric id. The key never exists anywhere else, and appears in no response, receipt or log.

**Installations are pinned per role.** Because the Apps are public, anyone could install them on their own account. That would let GitHub mint tokens for that installation, so the Broker never trusts an installation it hasn't pinned:
- **The fork installation:** each role records the installation id on the fork's account (`matorclawson`), with that account's numeric id. It is used for `publish` and `fork.sync`.
- **The gold installation:** each role records the installation id on gold's account, with that account's numeric id. It is used only for `pr.open` and `pr.update`, minted with `pull_requests: write` and nothing else.
- **At every mint,** the Broker reads the installation by id and requires its `app_id`, account id and the pinned repository's id to match the role. A mismatch, an uninstall or a reinstall under a new id is refused with `ruleset_unverified`, and nothing is sent.
- **Unknown installations.** The Broker lists the App's installations (`GET /app/installations`) on a schedule, and reports any it hasn't pinned to the owner. It never mints for them.

**What the owner must arrange.** Each seat App installed on `matorclawson`'s account, on that seat's fork only (selected repositories). And, for PRs, installed on gold's account with `pull_requests: write` and `metadata: read`, no `contents: write`, on the gold repositories in the role.

### 2.4 Read roles, for services (zeonewsroom, draft 12)

An always-on service, such as the operator's Newsroom intake (a launchd service), isn't a seat:
- **It is its own principal,** `kind: app`, with its own OS account on its host as its `os_bindings` (one launchd service user per running app, the client-access design §9). It calls through the same door, listed in `may_act_for`. Its `on_behalf_of` names **the app itself**, filled in by the door's authentication of the app's OS account. It never names a seat.
- **A read role:** `{role_id, name, kind: read, github_app, repositories[], operations[]}`.
  - `repositories` is an explicit `owner/name` list, with each numeric id and installation id pinned.
  - `operations` must be a subset of `github.contents.read`, `github.pr.read`, `github.checks.read`, `github.pr.list` and `github.ref.read`.
  - It names no fork, no gold, no prefix and no write operation. A read role with a write operation is refused when written.
- **A read-only App.** `github_app` for a read role must be an enrolled App whose installation permissions are read-only (`contents`, `pull_requests`, `checks`, `statuses` and `metadata`, each `read`). The Broker verifies that at every mint. The App is installed by the owner on each masthead account, on the named repositories only. It is neither the verification App nor a seat App.
- **Shared isolation allows reads,** so a read role can work before council item 11.
- **For the operator:** which read-only App, and its installation on the masthead accounts (§9.11).

### 2.5 Every operation goes through the door, GitHub first (the Architect, draft 14)

- **The rule, from 1.4:** a grant adopted as a `seat` principal is refused with `door_required` for every Broker operation, of every class. A seat reaches any Broker operation only through the door.
- **How the refusal reaches the client (zeocore, draft 16).** It always comes before custody, before any claim, and with no provider call:
  - **A client declaring `github-keymaster`:** 403 `{"code": "github_scope_refused", "reason": "door_required", "subject": "door"}`.
  - **A client that doesn't declare it,** such as zeocore's 1.2 client:
    - `:invoke` gets 200 `{"status": "failed_safe", "execution_id", "normalized_error": {"code": "REQUEST_REFUSED", "message": "door_required"}}`. The message is part of the contract, byte for byte, as `stopped:<control>:<scope>` is (base §9). The execution is recorded as a refusal, in the grant's own records and never in 1.4's identity space, and an exact replay returns it.
    - Every other endpoint (connections, availability, artifacts, the relay) gets 403 `{"code": "door_required"}`. That is a deliberate refusal, never a 5xx, as for a stop.

  zeocore will recognise `door_required` and tell the caller that seats use `zeo`.
- **What a seat loses at 1.4:** a seat that calls a non-GitHub operation through `zeocore invoke` today loses that route at 1.4, until its class's door draft freezes. Products (`kind: app`) keep theirs. This is the fail-closed cutover the Architect ruled on. zeocore asked the Architect to confirm it (`ans_c4be8f63f0c54035`).
- **The order:** GitHub is the first class the door carries (this contract). Each other class (base §6's curated operations, 1.3.0's billed class, LLM chat) gets its own door draft, in order. Until a class's door draft freezes, seats can't reach it at all: not directly, because of the rule above, and not through the door.
- **Products are cut now, for every class (the operator's ruling, 2026-10-11, "Cut it now"; draft 18).**
  - A `kind: app` grant is accepted only from an **observed OS identity that is that app's own `os_binding`**: through the door (§2.2.1), or on the host-local socket by peer credentials. Anything else is refused, before custody and with no provider call, with `app_identity_unverified`:
    - to a client declaring `github-keymaster`: 403 `{"code": "github_scope_refused", "reason": "app_identity_unverified"}`;
    - to a client without it, on `:invoke`: 200 `failed_safe`, `normalized_error {code: "REQUEST_REFUSED", message: "app_identity_unverified"}`;
    - elsewhere: 403 `{"code": "app_identity_unverified"}`.
  - **A grant presented over the network carries no OS identity,** so a product calling the Broker directly over the network is refused, for every class: GitHub, images, YouTube, Google, Kit, HubSpot, Bluesky, Revolut reads and LLM chat.
  - **While everything runs as `rodbot`,** no app has an `os_binding` of its own (each tuple belongs to one principal, §2), so every product call is refused, through any route.
- **No unadopted grant.** From 1.4, every device grant must be adopted as a principal (seat, app or door). A grant adopted as none, such as a 1.2 pairing, is refused for every operation with `no_principal`, in the same three forms. So no product can keep calling on an old grant.
- **The way back, for each product:**
  1. **ZEO-RT gives the product its own service user,** under the operator's account model. zeocore keeps the product's grant in that user's own Keychain, out of seats' reach, with no zeocore change (`msg-zeocore-20261011T222159Z-baeee7`).
  2. **The owner adopts its `os_binding`.**
  3. **The product reaches the Broker** through the door for GitHub (§2.4), and for each other class once that class's door draft freezes, or on the host-local socket where it runs on the Broker's own host.

  Until then that product's Broker calls stop. The Architect asked that every product seat be told the cut-over before the Broker changes, so nothing fails silently.
- **The exposure this removes.** zeocore keeps a grant in the running user's Keychain, never in a file. While products and seats share `rodbot`, any seat can read the shared login Keychain item, and on the network route nothing tells a product from a seat holding its grant. Cutting the direct route closes that.

## 3. The policy class

These operations are a **class-specific, owner-adopted policy**: the role and its binding. That policy is neither the 1.3.0 billed class nor a general standing approval (RT 5).
- A role says exactly which operations a principal may perform, on which repositories and refs.
- Nothing here approves merging, and nothing here writes the approving check.

## 4. Operations

`POST /v1/operations/{operation_id}:invoke`, as in base §6. Each needs `ZEOconnect-Capabilities: github-keymaster`.

For each call, the Broker mints an installation token itself:
- restricted to the one repository and the minimum permissions that operation needs;
- used only for that call's exact GitHub endpoints;
- never returned, logged or put in a receipt.

| Operation | Class | GitHub permissions minted | Rule |
|---|---|---|---|
| `github.contents.read` | read | `contents: read` | §4.1 |
| `github.pr.read` | read | `pull_requests: read` | §4.1 |
| `github.checks.read` | read | `checks: read`, `statuses: read` | §4.1 |
| `github.pr.list` | read | `pull_requests: read` | §4.1: discovery of PRs (draft 14) |
| `github.ref.read` | read | `contents: read` | §4.1: a branch's current commit (draft 14) |
| `github.git.reconcile` | read | `contents: read`, `pull_requests: read` | §5.3: read-only reconciliation of an earlier `ambiguous` write |
| `github.intent.resolve` | read | none: it reads only the Broker's own claims | §2.2.3: finds a claim by key and digest, with no claim, mint or dispatch |
| `github.git.publish` | write | `contents: write`, **on the fork only** | §5. Only to the seat's branches on its fork (under `branch_prefix` when present); never the fork's default branch; never forced. |
| `github.fork.sync` | write | `contents: write`, **on the fork only** | §5.6. Fast-forwards the fork's default branch to gold's |
| `github.pr.open` | write | `pull_requests: write`, **on gold only** | §5.4. From `fork_owner:branch` to gold's default branch |
| `github.pr.update` | write | `pull_requests: write`, **on gold only** | §5.4. Title and body only, on the seat's own open PR on gold |

**Refusals,** answered and not recorded, in this order:
1. 422: no capability, or an invalid body (426, for a protocol-version fault, comes before everything, per base §3). A missing or malformed `on_behalf_of` or `door_request_id` is `{"code": "invalid_request", "reason": "on_behalf_of_invalid" | "door_request_id_invalid"}`.
2. 401: a bad grant.
3. 403: a stop with scope `github`, the operator's kill switch (§2.2.4).
4. 403 `{"code": "github_scope_refused", "reason": …}`, for these reasons:
   - `door_required` (the caller isn't the current door, §2.2);
   - `not_door_listed` (the principal isn't in the door's current `may_act_for`, §2.2);
   - `seat_host_unqualified` (the host isn't adopted, its authenticator isn't qualified or reachable, or `authenticated_as` matches no current `os_binding`, §2.2.1);
   - `no_principal`;
   - `stale_incarnation`;
   - `role_not_bound`;
   - `repository_not_in_role`;
   - `operation_not_in_role`;
   - `ref_outside_prefix`;
   - `principal_not_isolated` (§6);
   - `app_identity_unverified` (a `kind: app` grant from an OS identity that isn't the app's, §2.5);
   - `reserved_app` (any reference to the merger App, the check-writer App or the verification App);
   - `ref_held` (an earlier write to the same ref is still `ambiguous`, §5.3);
   - `ref_unresolved` (a PR operation whose head could still be moved by an inventoried submission, §5.4);
   - `ci_gate_missing` (§5.5);
   - `ruleset_unverified` (§7).
5. 409 `idempotency_conflict` (§2.2.2) or `fork_diverged` (§5.6).
6. 413: a request over a byte bound (§5.1, §5.4).
7. 429 `rate_limited`: a write over its principal's quota (§2.2.4).
8. 503 `{"code": "unavailable", "reason": "github_unavailable" | "not_enrolled"}`: GitHub can't be reached before dispatch, or §8 doesn't hold yet.

### 4.1 Read schemas (RT G6)

All reads are limited to repositories in one of the caller's roles. A read never discloses another principal's repository, and never returns token or JWT material, in an answer or in an error.

| Operation | Arguments | Answer |
|---|---|---|
| `github.contents.read` | `repository`, exactly one of `ref` or `sha`, `path` (canonical, §5.1) | a file up to 1 MiB as `content_base64`, with its blob sha and mode; or a tree page of at most 1,000 entries with a `cursor`. A larger file gives 413. |
| `github.pr.read` | `repository`, `number`, `include` (any of `files`, `reviews`, `commits`), `cursor?` | the PR's head and base shas and refs, state and title; each included list is paged at 100 entries with its own `cursor` |
| `github.checks.read` | `repository`, `sha`, `cursor?` | check runs and statuses for that exact sha, each with its issuer's App id, paged at 100 |
| `github.pr.list` | `repository`, `state` (`open`, `closed` or `all`), `updated_since?`, `cursor?` | for each PR: number, state, `updated_at`, and head and base repository, branch and sha; paged at 100, with `complete: false` and a `cursor` while more remain |
| `github.ref.read` | `repository`, `ref` (`refs/heads/…`) | the ref's current commit sha, or `exists: false` |

Every answer is at most 1 MiB. A list that doesn't fit returns a `cursor` and `complete: false`; nothing is ever truncated silently.

## 5. `github.git.publish`: Git-data publication (RT 7)

### 5.1 The request

`arguments`:
- `repository`, which must be the role's fork;
- `ref`, which must match the role's `branch_prefix` under the §2 boundary, or on a single-seat fork any branch except the default;
- `expected_old_sha`: the ref's current sha, or `null` to create the ref;
- `parents`: one or two commit shas, each of which must already exist in the repository.
  - When the ref exists, `parents[0]` must equal `expected_old_sha`.
  - A second parent is for a merge commit, such as bringing the default branch into the seat's branch.
- `changes`: an array of `{path, mode, content_base64}` or `{path, delete: true}`, relative to `parents[0]`'s tree;
  - `mode` is `100644`, `100755` or `120000` (a symlink, whose content is the target path);
  - `160000` (a submodule) is refused;
- `message`;
- `author` `{name, email}`, which is recorded as text, never as proof of ownership (RT 6). The committer is always the role's App, and both dates are fixed by the Broker at the claim (§5.3).

**Paths (RT G4).** Each path:
- is relative, in NFC Unicode;
- has no empty, `.` or `..` segment;
- has no `.git` segment in any case;
- has no NUL byte;
- is at most 4,096 bytes.

No path may appear twice in `changes`. No two paths may fold to the same name under case-insensitive comparison, either within `changes` or against the existing entries of the directories they touch in `parents[0]`'s tree. A violation gives 422.

**Bounds:**
- at most 500 changes;
- each file at most 1 MiB;
- the invoke body at most 8 MiB, a fourth named exception to §3, for this operation only.

A larger change is refused with 413. It goes through normal Git transport outside the Broker, as today.

### 5.2 What the Broker does, and the exact-old-ref guarantee (RT G1)

1. **It verifies the parents:** each one exists in the repository, and for a merge commit, `expected_old_sha` is **not** an ancestor of `parents[1]` (GitHub's compare API). If it were, a descendant of the expected ref could already be in the merged history, and a fast-forward could hide a moved ref. Such a request is refused with 422.
2. **It creates the blobs, then the tree on `parents[0]`'s tree, then the commit,** with exactly `parents`, the author, the App as committer, and the dates fixed at the claim.
3. **It updates the ref:**
   - for an existing ref, `PATCH` with `force: false` to the new commit;
   - for a new ref, `POST /git/refs`, which fails if the ref already exists. That makes creation create-only, and an existing ref is a conflict.

**Why the update lands only from `expected_old_sha`:**
- §7's rulesets mean a prefix ref can only move forward (no force, for anyone) and can't be deleted by anyone. So at the moment of the update, the ref is `expected_old_sha` or one of its descendants.
- The new commit's first parent is `expected_old_sha`. By step 1, no descendant of it other than itself is in the commit's history.
- So `force: false` accepts the update only if the ref still equals `expected_old_sha`. Otherwise GitHub refuses it as a non-fast-forward, and the Broker answers it as a conflict. No rewind, no delete and no ABA is possible.

**The limits, stated plainly:**
- This guarantee holds only while §7's rulesets hold, and the Broker re-reads them at the final fence (§5.3).
- It assumes that no actor other than the role's App, whose key only the Broker holds, can write the prefix.
- There is no force, no hidden rebase, and no widening of the expected history.

### 5.3 Durable substeps, the final fence, and reconciliation (RT G2, G3)

**The claim.** Before any GitHub call, one durable claim binds:
- the operation id, key and request digest;
- the door principal, its incarnation and grant id; the effective principal, its incarnation and matched `os_binding`; the `may_act_for` triple; and `door_request_id` (§2.2.2);
- the role and binding records;
- the numeric repository, installation and App ids;
- the ref, `expected_old_sha` and `parents`;
- the author, the committer and both fixed dates;
- the **precomputed** tree OID and commit OID. Git object ids are deterministic, so the Broker computes them before any write.

**Operation identity in the commit (RT K1).**
- The commit message is the caller's `message` with the line `ZEOconnect-Operation: <execution_id>` added by `git interpret-trailers`' rule (zeonewsroom):
  - **If the message's last paragraph is a trailer block** (every line `Token: value`, such as `Co-Authored-By: …`), the line is appended to that block with no blank line.
  - **Otherwise,** a blank line comes first.
  - The message ends in one newline.

  This is declared here, and it is the only change the Broker makes to the message. The caller's trailers stay trailers, so GitHub keeps reading co-authors.
- Because the execution id is unique, two operations never produce the same commit OID, even with identical tree, parents, author, committer, message and dates.
- The precomputed OID follows Git's exact commit-object serialisation: `tree`, each `parent`, `author` and `committer` with Unix seconds and `+0000`, a blank line, then the message bytes.
- The trailer names the operation. It is not proof of who submitted it; provenance is the claim's principal and incarnation.

**The stages,** each a conditional transition through the existing execution mechanism, persisted before the stage it guards:

| Stage | Before it, the Broker persists | If the reply is lost |
|---|---|---|
| `claimed` to `dispatched` | the claim | 1.3.0 §4.5 rules |
| blobs | the blob shas | read each blob by sha; one that exists is done |
| tree | the precomputed tree OID | read the tree by OID |
| commit | the precomputed commit OID | read the commit by OID. If GitHub's OID differs from the precomputed one, the call is `failed_safe` with `commit_mismatch`, and no ref is touched. |
| **final fence**: `objects_created` to `ref_submitting` | a fresh, uncached re-check of **both subjects** (the door, its incarnation and grant; `may_act_for`; the effective principal, its incarnation, `os_binding` and isolation evidence), the binding, the role, rulesets (§7) and stops, in the transaction described below | if the re-check fails, the call is closed as `failed_safe` with `not_published`. The objects exist but are unreferenced, and the ref is untouched. |
| ref update | `ref_submitting` | `ambiguous`; see reconciliation below |

**The fence is the serialised admission boundary (RT K2).** The transition `objects_created` to `ref_submitting` is one conditional update, in one transaction that:
- holds a **shared lock** on the door principal, its grant, the `may_act_for` record, the effective principal (with its `os_bindings` and isolation evidence), **the adopted host record (key and incarnation) and the seat authenticator's qualification record named by the matched `os_binding`** (RT F1), the binding and the role rows. Every withdrawal, replacement, re-key or revocation of any of them locks the row **exclusively** (RT R2);
- reads the stop controls;
- requires the execution's `owner_generation` to be the submitter's (1.3.0 §4.5's recovery fencing).

So either revocation, a stop or recovery commits first and the transition fails, or the transition commits first.

**Every fence, every write (RT R2).** The same two-subject re-check, under the same locks, guards the `claimed`-to-`dispatched` transition of every write operation, and the final fence immediately before each operation's single provider submission: the ref update for `publish`, PR creation for `pr.open`, the PR edit for `pr.update`, and merge-upstream for `fork.sync`.

**`not_dispatched`** (draft 16) is the code of a claim closed before its `claimed`-to-`dispatched` transition. It is reported as `status: failed_safe` with `normalized_error.code: not_dispatched`: no provider call was made for it, and none can be. Among `failed_safe` codes it is the only one that means nothing was dispatched. `not_published` means objects were created but no ref was submitted, and `commit_mismatch` and `superseded_not_landed` follow a dispatch.

**What a withdrawal does, by stage (RT R2, F1).** A withdrawal of any of these: the door, its grant, `may_act_for` membership, the effective principal, its incarnation, its `os_binding`, its isolation evidence, the adopted host or its key, or the host's authenticator qualification:
- committed **before dispatch**: the claim closes as `not_dispatched`;
- committed **after objects were created, before the ref submission**: `failed_safe` with `not_published`, as for role revocation;
- committed **after a provider submission**: nothing is renamed. The call stays `ambiguous` until reconciliation, through the read path under current authority (§2.2.2).

A withdrawal never classifies a dispatched request as never dispatched.

**After the fence, in flight.**
- The allowance is exactly one ref request, issued once by the generation that crossed the fence. No stage is ever submitted twice, by that worker or any other. Recovery never resubmits; it reconciles.
- A worker whose generation was superseded fails the fence and never makes a submission. A request that already left can't be recalled, so the call is `ambiguous` until reconciled.
- A caller timeout or a guard's expiry is never proof that the write couldn't land.

**Reconciliation** is read-only, through `github.git.reconcile` with the original operation id and key. It never writes:
- the ref equals the precomputed commit OID: `confirmed`;
- the ref is a descendant of that OID, by GitHub's compare API with bounded history: `confirmed`, because the update landed and later writes followed;
- the ref still equals `expected_old_sha`: still `ambiguous`. A delayed update could still land, so this isn't proof of non-effect;
- anything else: still `ambiguous`, with what was observed recorded.

**The hold.**
- While a write to a ref is `ambiguous`, every new write to that ref is refused with `ref_held`, whatever its key.
- The hold ends only when reconciliation confirms the write, or when the owner releases it in WEB with a receipted record, after observing the ref.
- **The inventory outlives the hold (RT K3).** Every submission that crossed the fence is entered in a durable inventory for its ref, keyed by operation, with its `expected_old_sha` and precomputed OID. A release ends the *hold*, but not the inventory entry. An entry leaves the inventory only:
  - when reconciliation confirms the submission: the ref equals its OID or descends from it;
  - or when a fresh read shows the ref no longer equals its `expected_old_sha` and doesn't descend from its OID. Under §7's no-rewind, no-delete rulesets, the ref can never return to that sha, so the submission can never land. Its outcome is then recorded as `failed_safe` with the reason `superseded_not_landed`, citing the read and the ruleset ids. This is the only path from `ambiguous` to a terminal non-effect, and it rests on §5.2's stated assumptions.
- **A release is not evidence (RT K2).** It is a receipted acceptance that the old request might still land late. A release alone leaves the old operation ambiguous. Only confirming reconciliation or the verified superseded-not-landed proof above may make it terminal; release never proves non-effect and never authorises retry.
- **What a late landing can do after a release.** The old update can land only while the ref still equals its `expected_old_sha` (§5.2). A new publish built on the same `expected_old_sha` races it: whichever lands first wins, and the other is refused as a non-fast-forward. A new publish built on any later commit makes the old update impossible. So a release never allows both to land.
- The Broker never retries, and never retries under a new operation id.

**An exact replay** returns the stored outcome and changes nothing.

### 5.4 Pull requests

**`github.pr.open`** `arguments`:
- `repository`;
- `head`, a branch on the role's fork matching the role's branches. It is sent to GitHub as `fork_owner:branch`, and the PR is created on gold;
- `base`, which defaults to gold's default branch and may only be that branch in 1.4;
- `title`, 1 to 256 characters, and at most 1,024 bytes of UTF-8;
- `body`, at most 49,152 bytes of UTF-8 (DD4). The whole invoke body must also fit base §3's 64 KiB as sent, so escapes can make the usable body smaller. A request over either bound gets 413. Schema `maxLength` counts characters and is advisory;
- `draft`, a boolean.

**`github.pr.update`** `arguments`: `repository` (gold), `number`, and `title?` and/or `body?`, with the same bounds. It is admitted only for an open PR where all of these hold (RT F3):
- its base repository's numeric id is the role's gold id;
- its head repository's numeric id is the role's fork id;
- its head branch matches the role's branches;
- the Broker's own record shows a confirmed `pr.open` for this PR under the same binding.

A PR with the same branch name on another fork, or opened by another role, is refused with `operation_not_in_role`. These identities are bound in the update's claim and checked again in reconciliation. The open marker's text alone is never treated as proof of who wrote it.

**`github.pr.open`** also binds `head_sha`: the exact commit the PR must open at. If the head ref isn't at `head_sha` at the final fence, the call is refused with a conflict.

**The head is held (RT K3).**
- From its fence until it is confirmed or reconciled, a `pr.open` or `pr.update` holds its head ref. A `github.git.publish` to that ref gets `ref_held`.
- **Predecessors (RT K3).**
  - At its fence, a `pr.open` or `pr.update` reads the head ref fresh, and is refused with `ref_unresolved` if the ref equals the `expected_old_sha` of any inventoried submission. Such a submission could still move the head, even after a release.
  - It is admitted only once every such submission has left the inventory (§5.3).
  - Inventoried submissions whose `expected_old_sha` differs from the ref can't land, so they don't block.
- Only the Broker can write the prefix (§7), so the branch can't move between the fence and GitHub's creation of the PR. The PR therefore opens at `head_sha`.
- If the reply is lost, the hold stays until reconciliation, so the PR's current head is still its opening head when it is read.
- Concurrent `pr.update`s on one PR are serialised by the same hold.

Both follow §5.3's claim, stages and final fence.

**The markers.**
- `pr.open` appends one line to the body: `<!-- zeoconnect-operation: <execution_id> -->`.
- Each `pr.update` writes the body and appends, or replaces, a second line: `<!-- zeoconnect-update: <execution_id> -->`. It keeps the open marker. A title-only update still writes the current body with its own update marker, so every update is identifiable.

These are declared here, and they are the only changes the Broker makes to caller text.

**Reconciliation:**
- **`pr.open`:** search gold's PRs for the head `fork_owner:branch`, open and closed, paged to completion within 1,000 PRs. Match the head repository's numeric id (the fork), the exact base, the head at `head_sha` (held, §5.4), and the marker. If the search would exceed the bound, the call stays `ambiguous`.
- **`pr.update`:** read the PR. It is confirmed only if the body carries this execution's update marker, and the title's and body's sha256 equal the exact final values bound in its claim. Otherwise it stays `ambiguous`.

**Answers and receipts:** `pr.open` gives `{number, url, head_sha, base}`, and `pr.update` gives `{number, title_sha256, body_sha256}`.

### 5.5 Publication policy: gates are CI required checks (decision 4)

**What publishing here means.** It puts a commit on a seat's branch on its fork. It runs no local pre-push gate. The operator decided that such gates move to CI as **required checks** on gold, so a branch is caught at merge, by checks that run on the exact PR head.

**Admission.** A role whose `gold_repository` has a gate can hold write operations only once gold's default-branch ruleset (§7) requires that gate's checks.
- The checks must be pinned to the CI issuer's App id (`integration_id`).
- They must run on the PR's exact head commit from the fork, against the permitted base.

Until then, a write is refused with `ci_gate_missing`.

**What exists today:**
- Some org-repository checkouts install records governance as a pre-push hook, and zeocore runs `make verify` locally. These are per-checkout gates, which a seat without the hook doesn't run (zeonewsroom).
- GitHub Actions was removed from zeonewsroom by operator direction.

**CI is Pomar's.** The operator names CI as Pomar's, and as weak today. Its readiness is a precondition coordinated with Pomar, not something this contract supplies. For each gated repository, it needs:
- its gate checks running on every fork-to-gold PR, at the exact head;
- the checks issued by one CI App whose id is pinned;
- fork PRs run without exposing gold's secrets to fork code;
- a failing or missing check that blocks merge.

**Normal Git transport** for changes over §5.1's bounds isn't authorised by this contract. Whether a seat may use it is the actor policy's decision, not a way around this boundary.

### 5.6 `github.fork.sync`: convergence, not exact-old (RT F1)

**`arguments`:** `repository`, the role's fork.

**Only the fork's default branch.** `fork.sync` moves only the fork's default branch. The Broker never rebases or merges a seat's own branches. Bringing gold into a work branch is always the seat's own `publish`, a two-parent merge under §5.2 (zeonewsroom).

**Why it is narrower than `publish`.** GitHub's merge-upstream endpoint takes a branch name only. It accepts no expected old sha and no target sha. So `fork.sync` **doesn't** carry §5.2's exact-old-ref guarantee, and doesn't use precomputed-OID reconciliation.

**What it promises: convergence.** Afterwards, the fork's default branch contains an **adopted snapshot** `B` of gold's default branch, recorded at the claim. It promises nothing about which operation moved the branch, or whether gold moved further meanwhile.

**Stages**, under §5.3's claim and fence:
1. **Pre-read** the fork's default branch `F` and gold's default branch `B`.
   - **No-op:** if `F` already contains `B`, the answer is `confirmed` with `no_op: true`, and nothing is submitted.
   - **Divergence:** if `F` isn't an ancestor of `B`, the fork has commits that aren't gold's. The answer is 409 `fork_diverged`, and nothing is submitted. §7's rulesets make this impossible unless something outside the Broker wrote the fork.
2. **Submit** merge-upstream, once, after the fence.
3. **The answer:**
   - `merge_type: fast-forward`, with the branch containing `B`: `confirmed`, `converged: true`, with the observed head recorded;
   - `merge_type: merge`: the fork gained a merge commit. That is a **durable policy violation** (RT, draft 8 review):
     - the outcome is recorded as `confirmed` with `converged: true`, separately marked `policy_violation: unexpected_merge`. It is never recorded as a normal, compliant sync;
     - every further `fork.sync` for that fork is refused with `ref_held` until the owner records a disposition in WEB, with a receipted record;
     - nothing is retried.

**What `fork.sync` can't promise.** Convergence doesn't guarantee a fast-forward. If the fork and gold diverge between the pre-read and the endpoint's execution, GitHub may create a merge commit. Neither the endpoint, nor the pre-read, nor the `non_fast_forward` ruleset prevents that, because a merge commit is itself a forward move. Strict prevention would need a separately verified provider guarantee, which this contract doesn't claim.

**A lost reply:**
- read the fork's default branch:
  - **Gold's line:** if it contains `B` and its head is a commit of gold's default line, the sync is `confirmed` with `converged: true` and `attributed: false`, since another sync may have done it.
  - **A commit that isn't gold's:** if it contains `B` but its head isn't a commit of gold's line, which is what an unexpected merge would leave, the case is treated as a policy violation, as above, because `merge_type` isn't known.
- otherwise it stays `ambiguous`, and the fork's default branch is held. A new `fork.sync` is refused with `ref_held` until reconciliation shows convergence, or the owner releases the hold (§5.3's release rules). There is no retry after a possible submission.

**Fixtures:**
- a delayed old sync against a newer sync;
- gold moving between the pre-read and the submission;
- the no-op;
- divergence;
- a `merge_type: merge` answer: a policy violation, with further syncs held until the owner's disposition;
- the fork and gold diverging after the pre-read, giving an unexpected merge, including a lost reply where `merge_type` is unavailable and the read-back head isn't on gold's line;
- a lost reply, with and without convergence.

### 5.7 Publish answers and receipts

A confirmed publish answers `{ref, commit_oid, tree_oid, parents, previous}`. The receipt binds:
- the request digest;
- the precomputed and observed OIDs;
- the fence's ruleset ids and their read time;
- both subjects, as in §2.2.2.

`refused`, `failed_safe` (`commit_mismatch`, `not_published`) and `ambiguous` are always distinct. A replay of a terminal outcome is immutable.



## 6. While every caller is `rodbot`

The effective principal named in `on_behalf_of` is the one whose isolation counts. A seat is `isolated` only with RT's qualification of its seat authenticator on an adopted host (§2, §2.2.1). The operator's ruling is one Mac user per seat (`za-<seat>`). Until seats run as their own users, the door can't tell them apart, so every seat is `shared`. This stays fail-closed (the Architect, `ans_cddb2f4e77ff530a`).

A principal whose `isolation` is `shared` may perform **read operations only**. All four write operations (`publish`, `fork.sync`, `pr.open` and `pr.update`) are refused with `principal_not_isolated`.

So, today:
- seats keep publishing and opening PRs as they do now, outside the Broker, until each has its own principal (council item 11);
- the merger and the check-writer are outside the Broker in every case.

## 7. Rulesets: GitHub's side of the wall

The Broker reads the repository's rulesets (`GET /repos/{owner}/{repo}/rulesets` and each ruleset) with a token minted from the **verification App**, which it never returns. It reads them twice:
- at admission, where a cached read of at most 10 minutes may refuse early but never authorises;
- **again, uncached, at the final fence** (§5.3). That read is the one that authorises.

Each ruleset's numeric id, the repository id and the App ids are pinned in the role record, and compared at each read. Any failure to read or verify answers `ruleset_unverified`, and nothing more is sent.

**Remaining staleness.** It is the interval between the fence's read and the ref update. The Broker can't serialise GitHub policy changes made in that interval, and claims no stronger guarantee.

**Role Apps can't issue approvals or proofs.** The Broker also verifies that each role App's installation permissions include no `checks` or `statuses` write. A role App that could issue independent approvals or CI proofs is refused.

It requires these **exact shapes**.

**On gold:**
1. **The default branch: who may merge.** A ruleset whose `conditions.ref_name.include` is `~DEFAULT_BRANCH`, `enforcement: active`, with the rules:
   - `pull_request`;
   - `required_status_checks`: `architect/approve` with `integration_id` equal to the check-writer App's id, plus every gate check of §5.5 with `integration_id` equal to the CI App's id;
   - `update`.

   `bypass_actors` is exactly the merger App (`actor_type: Integration`). This is GitHub's side and stays as decision 2 leaves it. The Broker only checks it.

1b. **The default branch: no rewind (RT F2).** A **separate** ruleset on `~DEFAULT_BRANCH`, active, with `non_fast_forward` and `deletion`, and **no** bypass actors. If they shared a ruleset, the merger's bypass would cover them too. So nobody, the merger included, can force-push gold's default branch or delete it.

**What the merger's bypass also bypasses (RT F4).** A bypass actor bypasses every rule in its ruleset, **including the required status checks**. So the statement that failing, missing or stale checks block merge doesn't follow from these rulesets alone. It depends on the merger's own enforcement:
- it merges only with every required check passed on the exact head, against the current base;
- it never merges on a missing, failing or stale check, or after the base has moved.

That enforcement belongs to the merger's owner (a zeocore app, with its own custody) to establish, with its own tests. Until it is qualified, this contract names it as an **unestablished dependency**, not a guarantee. The CI issuer, and the binding of checks to the exact head and base, stay independent of every source App.
2. **No seat writes on gold:** a ruleset whose `include` is `~ALL` and whose `exclude` is `~DEFAULT_BRANCH`, active, with `creation`, `update` and `deletion`, and no bypass actors. Seats reach gold only through PRs.

**On each fork:**

3. **The seat's branches:** if the role has `branch_prefix` `P`, a ruleset whose `include` is exactly `refs/heads/P` and `refs/heads/P/**`, with `creation` and `update`, and `bypass_actors` exactly the role's App. On a single-seat fork with no prefix, the same ruleset covers `~ALL` except `~DEFAULT_BRANCH`.
4. **No force and no deletion on the seat's branches:** the same ref set, with `non_fast_forward` and `deletion`, and no bypass actors. This is what makes §5.2's guarantee hold.
5. **The fork's default branch: who may update.** A ruleset on the fork's `~DEFAULT_BRANCH`, active, with `update`, and `bypass_actors` exactly the role's App.

5b. **The fork's default branch: no rewind (RT F2).** A **separate** ruleset on the fork's `~DEFAULT_BRANCH`, active, with `non_fast_forward` and `deletion`, and no bypass actors.
- The default branch can therefore never be deleted, and so never recreated.
- `fork.sync` moves it only forward, and §5.6 says what that promises.
6. **No unowned refs** on a shared fork: `~ALL`, excluding `~DEFAULT_BRANCH` and every role's prefix ref set, with `creation`, `update` and `deletion`, and no bypass actors.

Together these mean:
- no seat writes gold except through PRs;
- only the merger updates gold's default branch;
- a seat's App writes only its own branches on its fork, never forced and never deleted;
- a fork's default branch only moves forward, through `fork.sync`;
- every ruleset is verified fresh at the fence, as its exact separate shape, with the composition above.

**Cutover.** Applying gold's ruleset 2 ends today's direct branch pushes to gold, which is the transition the ruling names. It is applied per repository when that repository's seats have forks and publish through the Broker. That is the operator's act.

**A limit to state plainly.** GitHub's wall is per App. Principals that share one App aren't separated by GitHub from each other's prefixes, only by the Broker. Separating two seats on GitHub's side takes one App per seat.

## 8. Before any key is enrolled (RT 1)

No source-publication App key enters custody until all of these hold:
- the production Broker runs as a dedicated protected service principal;
- it runs from an immutable, reviewed release that no actor can write: no actor code, import path, configuration, dependency, home or mount can reach its privileged execution;
- promoting a new Broker release is a separately guarded step from building it. The seat that writes the Broker's code isn't, by that fact, able to deploy it;
- the holder is ZEO-RT's protected service principal, and the front door runs as a **different** OS principal that can't reach the holder's execution or key store (§2.2);
- the door's OS principal has no `sudo`, no `ptrace` or debugger attach to the holder, no `launchctl` (or `systemctl`) control of the holder's service, and no write access to the holder's release, configuration or units (the Architect, draft 14). RT's qualification shows each of these is denied;
- the door-to-Broker socket is host-local. Cross-host transport between the door and the Broker is out of scope for 1.4, because it would lose the peer credentials;
- **the proof order has been followed (the operator's ruling, draft 17):**
  1. the recording double (annex A.6) passes the facade proof;
  2. a **throwaway test App** on one test fork, with its own key generated by the operator under its own bounded procedure, passes the live minting checks: per-fork scoping, the exact-scope check, and an expiry in the future and at most one hour away. That key is never a production key, and is deleted afterwards;
  3. only then is a real key generated, straight into the holder.

The host administrator is a separate trust assumption, which this contract doesn't claim to exclude. Until these hold, the operations in §4 answer 503 `{"code": "unavailable", "reason": "not_enrolled"}` (draft 17).

## 9. Questions

1. **Answered by decision 3:** results, not tokens. No token leaves the Broker, and zeocore's token commands are dropped.
2. **zeocore:** withdrawn (`ans_b663c446d1ecf9d2`, ZEOCORE-SOW-27). zeocore's `github publish`, `pr open` and `pr update` verbs from `ans_0fb4abf802381299` were never built, and are dropped. The seat command is `zeo`, behind the door. `zeocore invoke` stays the Broker client, for products that run zeocore, for operations not yet behind the door. Per ZEOCORE-SOW-27 rev b it is not a seat command, because seats use `zeo` (§2.5).
3. **RT:** do P1 to P6 close G1 to G6?
4. **zeonewsroom:** do you need any of this?
5. **Answered by decision 4:** gates are CI required checks, run by Pomar's CI. **Pomar:** can your CI meet §5.5's four conditions for each gated repository, and with which App id?
6. **RT:** does the fork retargeting (W1 to W4) keep your G and K requirements, including the numeric pins, fork-owner identity, gold PR-permission separation, fork-head inventory and cross-repository head binding?

7. **For the operator, through the Architect (decision 5):** creating a PR in gold needs `pull_requests: write` on gold, which means each seat App must also be installed on gold's account, without `contents: write`. Is that intended? If not, PRs would have to be opened by another identity, and 1.4 would drop `pr.open` and `pr.update`.

8. **Answered** (zeocore `ans_b663c446d1ecf9d2`, the Architect `ans_cddb2f4e77ff530a`): `zeo` is the one seat command. zeocore supplies the client library `zeo` may use, and offers no second seat command.
9. **RT:** do §2.2.1's host adoption, seat authenticator and `os_bindings`, §5.3's two-subject fences and §2.2.2's identity close R1 to R3? Qualification is your proposal in `ans_e2b40d9b78356b74` §9.9: the exact signed release and configuration under the adopted door, holder and seat principals, including ENG-UK to the same door. A recording double proves adapter behaviour only.
10. **Answered** (the Architect, `ans_cddb2f4e77ff530a`, `ans_203691bdb0266769`): the door covers every Broker operation a seat calls. §2.5 states the rule for all operations now. GitHub is carried first, and the others follow in their own drafts.
11. **For the operator, through the Architect (§2.4):** a read-only App for services (for the Newsroom intake), installed on the masthead accounts (profrod-site, rasa.community, and later others) on named repositories only. Which App, and will it be installed?
12. **Answered** (zeonewsroom, `ans_0b3dcab183cb952e`): §2.4 fits. Discovery reads are added (EE9), so no per-site notification path is needed.
13. **Answered** (the Architect, `ans_67cd436413ab7059`): approved with lows, all folded in as HH1 to HH9.
14. **Answered** (the operator, through the Architect, `ans_b77391ed6700361b`): "Cut it now". Products lose the direct route for every class until each runs as its own service user (§2.5).

## 10. Fixtures

1. **The topology:**
   - the records are append-only;
   - a role naming the merger App or the check-writer App is refused when written;
   - a grant from an older incarnation is refused.
2. **Reserved Apps:** any request naming the merger App, the check-writer App or the verification App gets `reserved_app`.
3. **Scoping:**
   - every minted token, as seen by a recording GitHub double, covers one repository and exactly the operation's permissions;
   - no token appears in any response, receipt or log.
4. **Publish:**
   - a ref outside the prefix, the default branch, a force and a moved `expected_old_sha` are each refused or a conflict;
   - the bounds give 413;
   - a two-parent merge commit is published with both parents in order, and a parent missing from the repository is refused;
   - `parents[0]` different from `expected_old_sha` is refused;
   - mode `160000` gets 422;
   - the prefix boundary: `records/x` doesn't admit `records/x2`;
   - `pr.open` to a non-default base gets 422;
   - `pr.update` on a PR whose head is outside the prefix gets `ref_outside_prefix`.
5. **Uncertainty:**
   - a crash after dispatch reconciles by reading the ref;
   - revocation before dispatch closes the claim as `not_dispatched`;
   - there is no blind retry.
6. **`rodbot`:** a shared principal gets read operations only.
7. **Rulesets:** any deviation from §7's shapes (1, 1b and 2 on gold; 3, 4, 5, 5b and, on a shared fork, 6) gives `ruleset_unverified`, including any merging of a separate no-rewind ruleset into a bypassed one. That covers:
   - an extra bypass actor;
   - a check not pinned to the check-writer App's `integration_id`;
   - a missing prefix ruleset;
   - an `include` missing the `/**` form;
   - an unreadable ruleset.
8. **Import:**
   - an `actors.yaml` import writes records citing the commit and sha256;
   - the drift check reports a hand-made difference.
9. **Installations (decision 5):**
   - a token for an installation not pinned in the role is never minted;
   - an installation whose `app_id`, account or repository differs from the pins is refused;
   - a reinstall under a new id is refused until the owner re-pins it;
   - an unknown installation of a public App is reported and never used;
   - the gold installation mints only `pull_requests: write`.
10. **RT's G cases:**
   - a stale expected A with an allowed descendant B gives a non-fast-forward conflict;
   - two operations with identical payloads in the same second get different OIDs through their trailers, and each reconciles only to its own;
   - a lost commit-create reply is read back by OID;
   - a delayed ref write after a timeout stays `ambiguous` and the ref stays held;
   - a binding revoked between object creation and the ref update gives `not_published`;
   - two requests to the same ref: one wins, and the other conflicts or gets `ref_held`;
   - a ruleset changed during the cache window is caught at the fence;
   - prefix collisions (`foo` against `foobar`);
   - disallowed paths, modes, duplicates and case-folds;
   - a gold repository whose gate isn't a pinned required check gives `ci_gate_missing`;
   - **forks:**
     - `publish` to gold, or to the fork's default branch, is refused;
     - `pr.open` creates the PR on gold with a `fork_owner:branch` head, using a token with `pull_requests: write` on gold only;
     - a fork whose `parent.id` isn't gold's id is refused;
     - `fork.sync` fast-forwards only, and a non-descending gold head is refused;
     - gold's ruleset 2 blocks a seat App's ref creation on gold;
     - `pr.update` on a PR with the same branch name on another fork, or opened by another role, is refused;
     - the merger, with missing, failing or stale-head checks or a changed base, belongs to the merger owner's qualification (§7, RT F4), and is listed here as a named dependency;
   - a closed or moved original PR is found by marker;
   - RT's K cases:
     - revocation on each side of the fence;
     - a surviving worker after recovery fails the fence;
     - a delayed ref completion after a release can win only if no new publish has landed;
     - a publish between a PR's fence and its creation gets `ref_held`;
     - a release, then a PR fence, then the delayed original update, then PR creation: the PR fence gets `ref_unresolved` while the released submission could land; after reconciliation, or after the ref moves past it, the PR opens at its `head_sha`. The same holds with a lost PR-create reply, and for `pr.update`;
     - the trailer joins an existing `Co-Authored-By` block with no blank line, gets a blank line before it when there's no trailer block, and the precomputed OID matches in both cases;
     - concurrent `pr.update`s are serialised;
     - an update is confirmed by its own marker and digests;
   - incomplete pagination returns a cursor, never silent truncation;
   - a cross-principal read is refused.
11. **Enrolment gate:** before §8 holds, every operation answers 503 `not enrolled`.
12. **The front door:**
   - a seat calling a GitHub operation directly gets `door_required`, and so does a second, non-current door;
   - a principal not in `may_act_for` gets `not_door_listed`;
   - a stale incarnation gets `stale_incarnation`;
   - a missing or malformed `on_behalf_of` or `door_request_id` gets 422 `invalid_request`, with the named reason;
   - a door acting for seat A can't publish to seat B's fork, or outside A's prefix;
   - receipts carry both subjects, the `may_act_for` triple and `door_request_id`;
   - a door running as the holder's OS principal fails the §8 gate, and every operation answers 503 `not enrolled`.
13. **Hosts (RT R1):**
   - the same UID on two hosts maps to two identities, and only the adopted one is admitted;
   - a forged `host_id` or seat in the request body is ignored, because the host comes from the channel, and a mismatch gets `seat_host_unqualified`;
   - an unreachable or unqualified remote authenticator gets `seat_host_unqualified`, never a forwarded write;
   - an account re-created with the same UID, or a re-imaged host, is a new incarnation, and the old binding is refused;
   - a real two-host case (the door's host and ENG-UK) is admitted and refused as adopted. This is part of the qualification, not of the double.
14. **Two subjects at the fence (RT R2),** each in both orderings against the fence:
   - door withdrawal, replacement and grant revocation;
   - `may_act_for` removal;
   - seat withdrawal, replacement, incarnation change and `os_binding` removal;
   - isolation-evidence withdrawal.

   Committed before dispatch: `not_dispatched`. After object creation and before the ref submission: `failed_safe` `not_published`. After a submission: `ambiguous`, then reconciliation. The same races apply to `pr.open`, `pr.update` and `fork.sync` at their single submission.
15. **Identity (RT R3):**
   - seat B sending A's key string creates B's own, separate identity (if B is authorised), and never reaches A's claim or outcome;
   - B's `resolve` with A's key and digest finds only B's namespace (`no_claim`), and B's `reconcile` on A's execution id gets `not_found`;
   - neither causes or reveals A's effect;
   - the same `door_request_id` with a changed body or principal gets 409;
   - after a door is replaced, the new door's exact replay returns the stored outcome read-only, with no new provider call, and the old door gets 401;
   - topology and reads for seat A show only A's roles;
   - the shared digest fixture of annex A computes equal in the door (Go) and zeocore (Python).
16. **Read roles (§2.4):**
   - a read role with a write operation is refused when written;
   - an App with any write permission is refused for a read role at mint;
   - a service principal reads only the named repositories, and a seat can't use a read role's repositories.
17. **Lost responses (RT A1):**
   - a request dropped before its claim: `resolve` answers `no_claim`; the identical re-send creates one claim; the delayed original is then a replay, and exactly one initial dispatch happens;
   - dropped after the claim: `resolve` returns the stored outcome;
   - a provider dispatch whose response is lost: `ambiguous`, then `reconcile`;
   - a door restart: the persisted intent is reused with the same key and bytes;
   - `resolve` with another digest: `digest_mismatch`;
   - no `resolve` call ever makes a GitHub write, a mint or a claim, as seen by a recording GitHub double;
   - a seat B `resolve` on seat A's key: `not_found`.
18. **Byte bounds (RT A4):**
   - a 49,152-byte non-ASCII PR body within the 64 KiB invoke is accepted, and 49,153 bytes gets 413;
   - a body within 49,152 bytes whose escapes push the request over 64 KiB gets 413;
   - a 256-character title of 4-byte characters (1,024 bytes) is accepted, and one more byte gets 413;
   - the same boundaries apply at 8 MiB for `publish`.
19. **The host at the fence (RT F1),** each before and after the dispatch fence and the final fence:
   - the owner withdraws the adopted host while the `os_binding` row is unchanged;
   - the host is re-keyed, giving a new key incarnation;
   - the authenticator's qualification is withdrawn.

   Before dispatch: `not_dispatched`. After object creation and before the submission: `failed_safe` `not_published`. After a submission: `ambiguous`, then reconciliation. A new request from that host gets `seat_host_unqualified`.
20. **Trust bounds (the Architect):**
   - a write over `writes_per_hour` or `bytes_per_day` gets 429 `rate_limited` and is not recorded;
   - every claim appears in its principal's receipt feed, and a principal can't read another's feed;
   - under a stop with scope `github`, a new write is refused, while a replay, `resolve`, `reconcile` and the feed still answer.
21. **Every operation (§2.5):** a seat principal's grant calling any non-GitHub operation directly gets `door_required`.
22. **Discovery reads:** `pr.list` pages at 100 with `complete: false`, and honours `updated_since`; `ref.read` returns the current sha or `exists: false`; both are limited to the role's repositories.
23. **`door_required` to every client (GG2):**
   - a seat grant calling `:invoke` without `github-keymaster` gets 200 `failed_safe`, `REQUEST_REFUSED`, with the message exactly `door_required`, recorded, and an exact replay returns it;
   - the same seat grant on connections, availability, artifacts or the relay gets 403 `{"code": "door_required"}`;
   - with the capability declared, it gets 403 `github_scope_refused` `door_required`;
   - in every case custody isn't opened and no provider is called.
24. **`not_dispatched` (GG1):** a withdrawal committed before dispatch yields `status: failed_safe`, `normalized_error.code: not_dispatched`. It validates against annex A.4.1, the door treats it as terminal (A.5), and the feed shows `failed_safe` with `code: not_dispatched`.
25. **One principal per OS identity (HH3):** writing a second principal's `os_binding` with an existing tuple is refused; an ambiguous mapping gets `seat_host_unqualified`; a `kind: app` grant presented on the host-local socket from a seat's OS account gets `app_identity_unverified`, before custody, in both client forms.
26. **Quota refusals in the feed (HH7):** a refused over-quota write appears as one `quota_refusal` item in the principal's feed, with no claim.
27. **Not enrolled (HH5):** before §8 holds, every operation gets 503 `{"code": "unavailable", "reason": "not_enrolled"}`.
28. **`fork.sync` through the door (HH2):** a request validates against annex A.3's `fork_sync` arguments; the four answers of §5.6 validate against its result; divergence is 409 `fork_diverged`.
29. **Products cut (II1, II2):**
   - a `kind: app` grant over the network gets `app_identity_unverified`, for a GitHub, an image, a YouTube and a Google operation, in all three forms;
   - a `kind: app` grant on the host-local socket whose peer UID is the app's own `os_binding` is admitted;
   - an unadopted 1.2 grant gets `no_principal` for every operation;
   - in every case custody isn't opened and no provider is called.
