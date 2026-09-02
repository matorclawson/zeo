---
sow: autonomous-delivery-t1
n: 2
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
done_when: App-owned exact-head checks, SHA-fenced merge, Unit 2C certification, and
  one secret-free MergeReceipt complete without an Operator merge or close click
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: msg_2c7f9e41-5a83-4d06-b1e8-7f24c6a9d3b5
---

# SOW-02: APP-V0 exact-head checks and merge effect

## Status and delta from SOW-01

This successor incorporates Sparring request `msg_2c7f9e41-5a83-4d06-b1e8-7f24c6a9d3b5` and supersedes SOW-01 before dispatch. The first draft read existing checks but did not emit the two decisive App-owned contexts. APP-V0 must emit them. The wider unattended Controller remains deferred; this packet builds the credential boundary and deterministic local integration command now.

Principal chooses sequencing option **(a)**: APP-V0 is `zem4`'s first implementation priority. Watchdog T0 and RIM0 planning bytes remain preserved; their implementation moves right. The measured 69-merge daily tax dominates the queue.

## Problem

Routine technical integration still terminates in an Operator GitHub click even though Unit 2C already proves exact-head authorization and post-merge certification. The runtime lacks a least-privilege App credential client, App-owned exact-head authority-check projections, a SHA-fenced merge executor, a durable effect receipt, and ambiguity reconciliation.

## Desired invariant

Given durable exact-head independent review, Principal conditional release, valid lease, current base, green trusted checks, an installed App, and an unexpired Unit 2C preparation record, `zeo delivery integrate` publishes `zeo/review-accepted` and `zeo/integration-authorized` for that exact head, submits exactly one merge-commit request fenced by the same head, reconciles every response before retry, certifies containment, and files one secret-free MergeReceipt without an Operator merge or close click.

The GitHub App is a capability mechanism. It is never a seat, reviewer, decision maker, or authority source. Authority remains in the verified receipt set under R-AD1.

## Release and ownership

- Coordinating project: `zero-employee`, renamed `zeo-runtime` by the active migration packet.
- Accountable executor: `Master (zero-employee)`, binding `zem4`.
- Independent preflight and exact-head verdict: `Sparring (zero-employee)`, binding `zes3`.
- Principal release: this SOW and its enveloped decision, under the Operator's explicit super-focus instruction.
- Implementation may begin only after Sparring preflight. Live provider mutation remains disabled until exact-head implementation acceptance and the App setup receipt exist.

Repository-wide lease for this packet:

- `internal/delivery/**`
- `internal/governance/git.go`
- `internal/governance/git_test.go`
- `cmd/zeo/delivery.go`
- `cmd/zeo/delivery_test.go`
- the minimal dispatch edit in `cmd/zeo/main.go`
- `packaging/github-app/**`
- `docs/decisions/autonomous-delivery-app-v0.md`
- only APP-V0 target additions in `Makefile`

No other `internal/governance/**`, organization substrate, migration path, Console path, role file, ruling file, workflow, or repository setting is leased by this packet. A newly discovered required path is a Principal lease amendment, not an implicit expansion.

## App permission floor

The chosen APIs require:

- `contents: write` — SHA-fenced merge endpoint and repository content read;
- `pull_requests: read` — inspect PR head, base, state, author, and merge result;
- `checks: write` — create and reread the two exact-head Check Runs;
- `issues: write` — file the bootstrap MergeReceipt on the governed packet thread;
- implicit `metadata: read`.

The App does **not** request statuses, pull-request write, Actions, workflows, administration, members, secrets, or organization permissions. Check Runs are the sole decisive provider projection; commit statuses are not emitted in parallel. Tokens are down-scoped by repository and permissions for each effect. The App is installed only on the governed selected repositories and is never placed in a bypass list.

Permission expansion is a new packet and Operator approval event.

## Credential custody

The App private key is created and stored by the Operator in macOS Keychain. The production command retrieves it through an injected secret-source interface backed by `/usr/bin/security`, through standard input/output internal to the local process; the key is never supplied as a command-line argument or environment variable. Tests use a generated in-memory RSA key and fake secret source.

The App ID, installation ID, App slug, API base URL, repository allow-list, packet-thread coordinates, and expected App integration ID are non-secret configuration. Installation tokens are minted just in time, repository- and permission-scoped, retained in memory only until a bounded expiry, and never persisted.

No agent is asked to read, paste, echo, upload, inspect, or verify the private key or installation token. The one-time Operator setup happens only after fake-provider acceptance.

## Implementation

### A. App authentication

Implement RS256 GitHub App JWT signing with Go standard-library crypto. Set `iat` with GitHub's clock-skew allowance, keep `exp` within GitHub's maximum, bind the issuer to configured App identity, and reject invalid PEM/key type. Exchange the JWT for an installation token using the installation-token endpoint with explicit repository and permission down-scope.

All provider failures map to controlled diagnostic codes. Raw bodies, authorization headers, JWTs, PEM bytes, tokens, Keychain paths, and local usernames never enter errors, logs, JSON, receipts, or tests.

### B. Verify durable authority

Consume rather than duplicate Unit 2C authorization and preparation records. Before any mutation, verify:

1. exact repository, PR, target, base, and delivered head;
2. independent ACCEPT verdict at that head and different author/reviewer numeric subjects;
3. Principal conditional release and unexpired single-use authorization;
4. valid repository-wide path lease covering the delivery;
5. current base and merge-commit-only policy;
6. required checks green at the exact head from trusted publishers;
7. inspected head advertised by the named trusted remote ref, not merely a reachable remote.

Any unreadable or unrepresented authority fact refuses. GitHub approval alone is never substituted for the durable verdict.

### C. Emit exact-head projections

Create two completed successful Check Runs on the delivered head:

- `zeo/review-accepted` — binds head, verdict ID, verdict digest, reviewer subject, and review timestamp;
- `zeo/integration-authorized` — binds head, authorization receipt ID/digest, lease IDs, base, target, strategy, and expiry.

Each uses deterministic `external_id`, stable ordering, no secret-bearing text, and a `details_url` to the packet thread. Re-running identical input converges to the same logical projection; changed bytes or identifiers refuse rather than overwrite authority history. Before merge, re-fetch both check runs and verify exact head, successful conclusion, configured App integration ID, and matching external IDs/digests.

### D. Submit and reconcile one merge effect

Persist a versioned `MergeEffectRecord` intent keyed by authorization receipt, preparation receipt, repository, PR, and head before mutation. Submit `PUT /repos/{owner}/{repo}/pulls/{number}/merge` with `sha` equal to the authorized head and `merge_method` equal to `merge`.

After every response, including timeout, connection loss, `409`, `422`, `5xx`, or malformed success, fetch PR and protected-target state before deciding. If the exact head already landed in the permitted merge shape, converge to one observed effect. If no effect is positively proved and the authorization remains valid, permit one newly recorded attempt. If provider state cannot distinguish those cases, remain `AMBIGUOUS`, emit an incident, and never retry automatically.

Invoke the existing Unit 2C post-merge verifier. File one MergeReceipt on the packet thread using a token down-scoped to the org repository and `issues: write`; the receipt records request ID, exact head, observed merge commit, certification receipt, App slug/integration ID, and controlled outcome but no credentials or raw provider response.

Merge, certification, receipt filing, closure, PR close-without-merge, branch deletion, and worktree retirement remain separately named effects. APP-V0 performs only merge, certification, and the bootstrap receipt filing. It does not delete anything.

### E. Registration artifacts

Add a private App manifest/config fixture and an exact runbook for:

1. registering the App under the organization;
2. installing it only on `org-zeroemployeeorg`, `zero-employee`, and `zeocore` initially;
3. generating one private key and storing it directly in the named Keychain item without exposing it to an agent;
4. recording non-secret App and installation identifiers;
5. running a read-only identity/permission probe;
6. revoking and rotating a key;
7. uninstalling and disabling APP-V0 safely.

Webhook is inactive. Auto-merge, provider merge queue, and rule changes are not part of the code packet. After exact-head acceptance, Principal separately calls the one Operator settings session that adds the two App-owned required contexts and removes the transitional manual approval requirement.

## Files expected to change

- `internal/delivery/app_auth.go`
- `internal/delivery/github.go`
- `internal/delivery/checks.go`
- `internal/delivery/effect.go`
- `internal/delivery/store.go`
- `internal/delivery/*_test.go`
- `internal/governance/git.go`
- `internal/governance/git_test.go`
- `cmd/zeo/delivery.go`
- `cmd/zeo/delivery_test.go`
- `cmd/zeo/main.go`
- `packaging/github-app/manifest.json`
- `packaging/github-app/README.md`
- `docs/decisions/autonomous-delivery-app-v0.md`
- `Makefile`

## Non-goals

- No new seat and no authority granted to the App.
- No background controller, webhook daemon, provider wake, PublicationBatch, or native ledger.
- No provider auto-merge or ruleset mutation in the implementation PR.
- No personal token, `gh` user config, App key, JWT, installation token, or raw provider response in agent context or durable bytes.
- No squash, rebase, branch deletion, worktree deletion, bypass actor, or ruleset administration.
- No reopening or renaming of closed Unit 2C semantics.
- No App installation or live merge before fake-provider gates, Sparring verdict, and Principal acceptance.

## Mandatory adversarial probes

1. changed delivered head after verdict refuses before check emission;
2. changed base after preparation invalidates preparation;
3. self-verdict or mismatched numeric identity refuses;
4. missing Principal release or lease refuses;
5. expired authorization or preparation refuses;
6. green required check at another head refuses;
7. right check name from the wrong App integration ID refuses;
8. squash or rebase attempt refuses;
9. reachable remote without the inspected object on the trusted ref refuses;
10. identical check emission converges; conflicting digest refuses;
11. installation token request is repository- and permission-down-scoped;
12. permission response broader or narrower than expected refuses;
13. SHA mismatch at the merge endpoint refuses;
14. timeout after provider accepted merge enters reconciliation without second mutation;
15. restart after intent, after submission, and after observed merge converges;
16. already-merged exact head certifies exactly once;
17. unrelated merged head cannot satisfy reconciliation;
18. malformed or secret-bearing provider response is reduced to a safe diagnostic;
19. duplicate effect key is idempotent; conflicting reuse refuses;
20. MergeReceipt filing uses an org-repository token with no target-repository content permission;
21. success leaves PR branch and worktree intact;
22. App identity never appears as review author or organizational authority;
23. no output contains PEM markers, JWT shape, token prefixes, credential path, raw response, or user home;
24. a complete non-self-authored fixture merges, certifies, and files its receipt without an Operator GitHub merge or close click.

## Done when

- `go test ./internal/delivery ./internal/governance ./cmd/zeo` passes the complete fake-provider and temporary-remote mutation battery.
- `make verify-go` passes.
- App manifest and runbook match the permission floor exactly and include rotation/uninstall recovery.
- Sparring verifies the SOW and implementation at exact heads.
- The Operator completes only the three one-time setup acts after Principal call.
- One governed fixture reaches an immutable certified MergeReceipt without an Operator merge or close click.

## Immediate sequence

1. `zes3` preflights this SOW at its exact org commit.
2. `zem4` declares the runtime worktree and exact lease, then builds against current `zero-employee/main`.
3. `zes3` reviews the implementation head and mutation evidence.
4. Principal accepts or returns findings.
5. Operator performs App registration, selected-repository installation, and Keychain storage using the accepted runbook.
6. Read-only App identity and permission probes run without exposing credentials.
7. One sacrificial governed fixture proves APP-V0.
8. Principal calls the separate ruleset cutover session; routine Operator merge assignment ends.
