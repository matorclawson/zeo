**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — Zeocore

This is the cognitive half of `zeo.seat-handover/v1` for the outgoing Zeocore
Principal session known as `zcp1`. Reachable bytes prevail over this summary.
The incoming binding must verify the bundle digest, re-fetch every mutable
observation, report discrepancies, and file a ResumeReceipt before making a
Zeocore decision or mutation.

## 1. Authority, identity, and occupancy

The Operator directed this Principal to prepare and execute a SeatHandover.
That direction authorizes issuance of this remotely preserved bundle. It does
not select or provision a successor, release the current registry binding,
transfer authority to an unnamed runtime, merge org PR #532, publish another
Zeocore release, admit a live customer credential, deploy ZEOconnect, transfer
the private ZEOconnect repository, or restart the paused Master and Sparring
workflows.

The canonical outgoing binding is:

- seat: `principal-zeocore`;
- instance: `zcp1`;
- binding: `principal-zeocore-zcp1-20260902-0120`;
- subject: `matorclawson/261499607`; and
- registry occupancy at cutoff: `ACTIVE`.

The inherited process environment is not this seat. It names
`master-ducktyper-renderer-grounded-20260830-1` and reports seat `master`.
Do not use, retire, or reinterpret that environment identity as the Zeocore
Principal. Registry bytes, not inherited shell variables, establish occupancy.

The outgoing binding remains `ACTIVE` until the Operator seats a successor and
the resulting cutover is durably recorded. This handover is issuance, not
cutover.

## 2. Durable anchors at cutoff

The canonical handover thread is org issue #533:

`https://github.com/rodriveracom/org-zeroemployeeorg/issues/533`

Repository state re-derived immediately before authoring:

| Surface | Exact state |
| --- | --- |
| Org protected main | `3f213d6615ecc53b0c5fb605ed04d4b9f4b9c5ad` |
| Zeocore protected main | `0a65423154c0d25384c19f534e88ee3598fef89e` |
| ZEOconnect protected main | `fc82b60c0d22c1e0cf4702142e4459f3ac28e198` |
| Sovereign Agent Resources protected main | `79ad97f1282e0d072a574c0e9b1b31c072ecf852` |
| Zeocore open PRs | none |
| ZEOconnect open PRs | none |
| Org PR #532 | `OPEN`, `APPROVED`, `CLEAN`, check `zeo` successful at head `e702d0dfce0236e5dc8e80886f52fa7788fa8e1c` |
| Latest public Zeocore release | `v0.9.0`, published 2026-09-06T03:10:17Z |

Org PR #532 is the only open `zcp1` org PR. It carries the native ZEOconnect
profile SOW-02 and SOW-03. Its approval is bound to the exact head above. Do
not rebase, update, amend, or push to that branch merely to make it current;
head movement invalidates the exact-head review boundary.

## 3. What this Principal session shipped

The following work is already implemented and must not be restarted as if it
were still a proposal:

1. **Credential transport repair.** `AuthResult.token` was removed rather than
   cosmetically redacted. Construction with the removed field fails, and the
   ruled disclosure matrix plus mutation controls proved the repair. This
   removed the Zeocore code-level credential blocker; it did not by itself
   authorize hosted credential admission.
2. **Durable execution kernel.** The released kernel includes bounded provider
   execution, Keychain custody, durable state ordering, idempotency,
   reconciliation, sanitized receipts, and protocol-shaped storage seams.
3. **Complete current Notion integration.** The public Notion surface includes
   the admitted `notion.page.upsert` operation, dispatcher, and reconciler. Its
   documentation and examples were refreshed for the release line.
4. **Comprehensive Supabase integration.** Zeocore provides the public
   Supabase integration and documentation. ZEOconnect's private Supabase
   project remains behind its own API boundary; the native client must never
   query it directly.
5. **Public releases.** Zeocore `0.8.0` delivered hosted-consumer seams.
   Zeocore `0.9.0` delivered the comprehensive Supabase and Notion release with
   changelog, documentation, examples, PyPI publication, and GitHub release.
   Package metadata points to `profrodai`, not the former organization.
6. **ZEOconnect secure foundation.** The private application imports Zeocore,
   uses PostgreSQL broker protocols, Supabase/Supavisor, bounded Vercel
   execution, and a deny-by-default credential-admission switch.
7. **Envelope custody correction.** ZEOconnect PR #4 merged at
   `fc82b60c0d22c1e0cf4702142e4459f3ac28e198`. Provider credentials are sealed
   by the existing AES-256-GCM `CredentialVault`; Supabase Vault contains
   per-envelope random DEKs rather than provider tokens. The direct-secret
   adapter was removed and explicit web, broker, migrator, and no-login role
   boundaries were added.
8. **Native ZEOconnect profile, Slice A.** Zeocore PR #52 merged at
   `0a65423154c0d25384c19f534e88ee3598fef89e`, from reviewed head
   `efbeb941e75db1a8f40b05c2a9d3c0bcbad5c69b`. All three hosted checks passed.
   Slice A is on `main` but post-dates `v0.9.0`, so it is not yet in a PyPI
   release.

The corresponding durable SOW chains begin at:

- `projects/zeocore/sow/authresult-credential-repair/`;
- `projects/zeocore/sow/execution-resilience/`;
- `projects/zeocore/sow/notion-api/`;
- `projects/zeocore/sow/supabase-integration/`;
- `projects/zeocore/sow/hosted-readiness-zeoconnect-alpha/`; and
- `projects/zeocore/sow/native-zeoconnect-profile/`.

Read the current tail of each relevant chain before changing its subject.

## 4. Native profile Slice A — accepted implementation facts

Slice A makes Zeocore connection-aware while remaining inert until explicit
composition and consent. It includes:

- explicit `fake`, `local`, `hosted`, and `governed` profiles;
- local, zero-network service resolution;
- separate service-resolution and operation-disposition vocabularies;
- explicit pairing initiation rather than networking during resolution;
- first-class connection selection;
- a fixed-origin, protocol-versioned hosted transport;
- Keychain-backed or injected secure device-session storage with fail-closed
  behavior when secure storage is unavailable;
- safe retry only for the proven observational Drive read;
- no automatic retry for effects; and
- a governed port that cannot load hosted device sessions or fall back to the
  hosted member authority path.

The exact verified head produced:

- `make verify`: 3,470 passed, 4 skipped, 90.11% coverage; and
- focused hosted suite: 26 passed, 91.25% package coverage.

These figures belong to head `efbeb941e75db1a8f40b05c2a9d3c0bcbad5c69b`.
Do not carry them forward after any code movement without rerunning the gates.

## 5. Current critical path

The next work is not more public-kernel abstraction. It is the cross-repository
member journey, in order:

### Slice B — private ZEOconnect server

Implement the server side matching the now-merged Zeocore client contract.
Reconcile existing member API routes before renaming anything. The frozen
surface is:

```text
POST /v1/device/authorizations
POST /v1/device/token
POST /v1/device/token/refresh
GET  /v1/connections
POST /v1/operations/{operation_id}:invoke
GET  /v1/artifacts/{artifact_id}
POST /v1/device/revoke
```

Every response must carry `ZEOconnect-Protocol-Version: 1`. Tenant identity
comes from the authenticated device session. The server derives connector
revision and custody references; clients do not provide them. Required
behavior includes pairing, rotating device sessions, connection selection,
bounded artifacts, invocation idempotency, exact browser approval for public
effects, revocation, and sanitized dispositions.

The usable member loop remains:

```text
login and entitlement
→ device pairing
→ Google connection and Picker selection
→ selected Drive or Docs observation
→ Bluesky connection
→ exact browser preview and approval
→ single dispatch and receipt
→ revoke
→ next attempt refuses
```

### Slice C — Sovereign Agent Resources

Change only the connection-bearing resources so the same Drive-read business
function runs under `fake`, `local`, and `hosted` composition without source
changes. Offline demonstrations and DuckDB examples remain offline. No user
copies a hosted bearer credential into `.env`; pairing stores reusable device
authority only in the secure store.

### Slice D — live acceptance

Run the complete pair → select → read → digest verify → revoke → refused
next-read path. Then prove the exact Bluesky confirmation path separately. The
live receipt belongs to the cross-repository acceptance record, not to an
isolated Zeocore completion claim.

Only after the server contract is compatible should the successor decide the
next Zeocore version and release sequence. No version number has been ruled for
the post-0.9.0 Slice A bytes.

## 6. Credential and platform boundary

ZEOconnect's canonical private repository remains
`rodriveracom/zeoconnect`. The Operator explicitly prohibited transfer because
the private-repository GitHub rulesets and Vercel deployment depend on that
owner. Do not reopen or perform a transfer.

Supabase is binding, with separate project and security boundary for
ZEOconnect. Consistent platform does not mean a shared database. The public
Zeocore Supabase integration may serve an application's own data; it is not a
route into ZEOconnect tenancy or custody.

The required custody invariants are:

- provider credentials never enter Supabase Vault directly;
- one independently random DEK exists per credential version;
- AES-256-GCM associated data binds organization, connection, provider,
  credential kind, version, and custody schema or connector revision;
- the web runtime does not possess the broker database identity;
- `service_role` is platform administration, never a general runtime custody
  identity;
- preview deployments have no production broker, OAuth, Vault, or customer
  credential access;
- no model, browser, device, receipt, log, trace, or support surface receives
  a provider credential; and
- dispatch uncertainty after a public effect becomes `AMBIGUOUS`, never an
  automatic repost.

Credential admission remains false until the product journey, cross-tenant
refusals, callback replay and state failures, revocation, ambiguous timeout,
canary scan, backup/restore, production rollback, and two controlled test
identities are proven against live infrastructure. The first live credential
belongs to the Operator; the second is a designated test identity.

## 7. Must not restart, infer, or bypass

- Do not restart the AuthResult repair, execution kernel, Notion API,
  Supabase integration, releases 0.8.0/0.9.0, ZEOconnect foundation, envelope
  custody, or native-profile Slice A.
- Do not transfer `rodriveracom/zeoconnect`.
- Do not reintroduce provider credentials into direct Vault secrets.
- Do not let Zeocore contact or query ZEOconnect's Supabase project.
- Do not network on import or service resolution.
- Do not silently switch a local connection to hosted execution.
- Do not permit governed mode to load a hosted session or fall back to member
  authority.
- Do not invent a second operation-ID vocabulary or accept arbitrary URLs,
  methods, headers, or provider credentials from an application.
- Do not automatically resume mutations after pairing or approval.
- Do not admit live credentials merely because code-level tests are green.
- Do not restart paused Master or Sparring workflows without new Operator
  direction.
- Do not clean foreign or historical worktrees based on age or branch name.
- Do not move org PR #532's approved head.

## 8. Paid failures and falsified premises

Carry these because they are more useful than a success list:

1. The incoming native-profile decision named an exact SOW-01 commit that did
   not exist. Its quoted content was sufficient causation, not an exact-head
   review. SOW-02 records the correction. Never manufacture or silently repair
   a binding identifier.
2. The first full Slice A gate showed nine Notion and Bluesky failures while
   their isolated suites passed. The defect was not either connector: a new
   test changed process cwd before the first cached filesystem service was
   created, poisoning a global singleton. Injecting the write boundary fixed
   the actual cause. A test may mutate process state even when the product code
   does not.
3. Direct Supabase Vault storage was initially described as custody. Hard-byte
   review showed the runtime could query decrypted provider material. The
   architecture was corrected to envelope encryption with per-envelope DEKs.
   Encrypted-at-rest marketing is not a privilege boundary.
4. A green mutation test cannot prove a required edge exists. Conformance must
   compare the ruled set and the implementation in both directions.
5. An import can read dirty working-tree bytes while Git reports a clean commit
   identity elsewhere. Grade a detached clean worktree and print the commit the
   instrument actually reads.
6. Coverage output once printed a threshold failure while the overall command
   returned success. Gate acceptance depends on the process exit path and a
   deliberately failing control, not the final green sentence.

## 9. Worktrees and repository hygiene

Relevant clean worktrees at issuance were:

- `/private/tmp/org-zcp1-seathandover-20260906` on
  `principal/zcp1/seathandover-20260906` at the org cutoff base;
- `/private/tmp/org-zcp1-native-zeoconnect-20260906` at org PR #532 head; and
- `/private/tmp/zeocore-zcp1-native-zeoconnect-20260906` at the merged Zeocore
  PR #52 head.

The shared org checkout contained untracked work belonging to other active
Principals. It was not touched. Many historical worktrees also exist. The
successor must inventory ownership, reachability, cleanliness, open reviews,
and unique commits before any cleanup. Branch existence is not proof that a
worktree is disposable.

## 10. First bounded continuation

The successor's first acts are:

1. Verify this manifest, fetch all four protected repositories, inspect issue
   #533, confirm registry occupancy, and file a canonical ResumeReceipt after
   the Operator seats the new binding. Any mismatch is a hold.
2. Preserve org PR #532's exact approved head and route it to normal merge. Do
   not self-approve, force, rebase, or use an administrative bypass.
3. Read the current ZEOconnect composition and routes to EOF, then issue the
   smallest append-only Slice B SOW that reconciles the existing server with
   the merged Zeocore protocol. Build Slice B before Slice C, and Slice C before
   claiming Slice D.

## 11. Resume protocol and limitations

The successor reads `handover.yaml`, `manifest.sha256`, and this file to EOF;
recomputes the orientation digest; verifies every referenced commit and PR;
re-fetches protected heads, checks, releases, issue state, registry state, and
deployment state; records every discrepancy; then files a canonical
ResumeReceipt after explicit Operator seating.

The installed ZEO 0.12.0 CLI has no native handover verb. GitHub and this
governed repository bundle are therefore the bootstrap substrate. This bundle
does not pretend a native journal receipt exists. It also does not attest a
live ZEOconnect deployment, a successful provider journey, credential
admission, a post-0.9.0 PyPI release, successor identity, or cutover authority.

**RESTING STATE: `HANDOVER_ISSUED / ZCP1_ACTIVE_PENDING_SUCCESSOR / SLICE_B_NEXT / CREDENTIAL_ADMISSION_HELD`.**
