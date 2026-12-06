# Run APP-V0 GitHub delivery safely

APP-V0 is ZEO's deterministic GitHub delivery executor. It publishes two
exact-head checks, merges one already-authorized pull request, reconciles an
uncertain provider response, and records post-merge proof. It is machinery,
not a seat, reviewer, or source of authority.

This guide intentionally assumes no CI or GitHub App experience. Follow it in
order. A failed or unknown check means **stop**; it never means "try the merge
anyway."

## What is automated today

The `zeo delivery integrate` command can:

1. retrieve a GitHub App private key from macOS Keychain;
2. exchange it for a short-lived installation token limited to the named
   repository and three required permissions;
3. re-fetch the pull request head, protected base, author, reviewer, paths, and
   required checks, then verify them against the supplied durable lease and
   authorization;
4. publish and re-fetch `zeo/review-accepted` and
   `zeo/integration-authorized` at the exact head;
5. record intent before asking GitHub to merge;
6. submit one SHA-fenced merge request;
7. reconcile instead of blindly retrying after an ambiguous response; and
8. prove the reviewed head landed and persist the post-merge record.

APP-V0 does **not** decide that work is good, create authority, read or write
GitHub Issues, delete branches, clean worktrees, or recover dirty local trees.
Those are separate governed mechanisms.

The current command consumes a machine-generated transaction file. Automatic
candidate discovery and transaction generation are the next `APP-LIVE0`
runtime packet. Until that lands, a technical seat prepares the file from
durable records. The Operator must never hand-author or repair it.

## Words used in this guide

- **GitHub App:** the least-privilege machine identity that performs the merge.
- **Installation:** permission for that App to operate on selected repositories.
- **Private key:** the App credential. It belongs only in macOS Keychain.
- **Transaction:** secret-free JSON binding one PR head to its reviews, leases,
  authorization, checks, base, and merge request.
- **Canary:** a deliberately harmless PR used to prove the complete production
  path before normal work depends on it.
- **Required context:** a check name GitHub requires before allowing a merge.

## Phase 1: build and start the local runtime

Open Terminal in a fresh clone or clean worktree of `zero-employee`.

```bash
make app-v0-help
make app-v0-build
make app-v0-daemon-install
make app-v0-daemon-start
make app-v0-daemon-status
```

The last command must print exactly these three true values, although JSON key
order is not important:

```json
{"installed":true,"loaded":true,"running":true}
```

If any value is false, stop. `install` writes the launchd definition but does
not start it. `start` loads or restarts it. Neither command configures GitHub.

## Phase 2: create or verify the GitHub App

This is a one-time Operator credential ceremony. An agent may navigate and
explain, but the Operator performs the credential actions.

1. Open GitHub **Settings -> Developer settings -> GitHub Apps**.
2. Create a private App from `packaging/github-app/manifest.json`, or open the
   existing **ZEO Delivery Controller** App.
3. Confirm webhooks are inactive and no events are subscribed.
4. Confirm repository permissions are exactly:
   - Checks: read and write;
   - Contents: read and write;
   - Pull requests: read and write;
   - Metadata: read-only, supplied by GitHub.
5. Confirm there are no Issues, Actions, Workflows, Administration, Members,
   Secrets, or organization permissions.
6. Install the App only on the explicitly governed repositories. The initial
   allow-list is `org-zeroemployeeorg`, `zero-employee`, and `zeocore`.
7. Record the non-secret App ID, slug, installation ID, API base URL, and
   integration ID in the local deployment configuration. Do not put them in a
   chat message and do not guess them from a screenshot.

Do not add the App to a ruleset bypass list.

## Phase 3: place the private key in Keychain

1. In the App settings, generate one private key.
2. Import its PEM bytes into a macOS Keychain generic-password item. Use the
   service and account names recorded in the non-secret deployment
   configuration.
3. Prove the item can be retrieved through `/usr/bin/security` without printing
   its value.
4. Delete the downloaded PEM file, then empty Trash.

Never paste the PEM into Terminal arguments, environment variables, JSON,
issues, logs, receipts, or an agent conversation. APP-V0 retrieves it directly
from Keychain.

## Phase 4: prepare a harmless canary

The canary PR must be independently reviewable and safe to merge. It should
change one disposable documentation fixture and no production behavior.

Before continuing, a technical seat must provide:

- an absolute path to a machine-generated transaction JSON;
- the exact PR number and 40-character head SHA;
- the exact review and authorization receipt identifiers;
- evidence that the transaction contains no credential; and
- a statement that the PR is the sacrificial APP-V0 fixture.

Do not accept a transaction sent only through chat or `/tmp`. Its authoritative
inputs and generation receipt must be durable.

Run the local, non-mutating checks:

```bash
make app-v0-preflight \
  APP_V0_TRANSACTION=/absolute/path/to/canary-transaction.json
```

This checks the binary, operating system, Keychain command, transaction shape,
absolute paths, absence of credential-shaped fields, and daemon state. It does
not contact GitHub and does not prove the installation is valid.

## Phase 5: execute exactly one canary merge

Read the PR and its exact-head review one final time. Then run:

```bash
make app-v0-integrate \
  APP_V0_TRANSACTION=/absolute/path/to/canary-transaction.json \
  APP_V0_CONFIRM=MERGE_EXACT_HEAD
```

This command **can merge the PR**. The confirmation phrase only prevents an
accidental invocation; it grants no authority. APP-V0 still refuses unless all
durable and live predicates agree.

Success is not merely "the PR says merged." Preserve and independently review:

1. the two App-owned check runs at the exact reviewed head;
2. the merge receipt;
3. proof that the reviewed head—not merely some merge commit—is contained in
   the protected branch;
4. the post-merge certification; and
5. the persisted governance record.

If the network response is uncertain, do not rerun with a new transaction.
APP-V0 records a pre-submission marker and enters observation-only
reconciliation.

## Phase 6: enable unattended delivery

Only after an independent reviewer accepts the canary:

1. add `zeo/review-accepted` and `zeo/integration-authorized` to the protected
   branch's required status checks;
2. bind both contexts to the ZEO Delivery Controller App identity;
3. keep strict up-to-date status checks enabled;
4. remove routine Operator approval only after the App-owned requirements are
   active and tested; and
5. leave the App outside every bypass list.

This settings change does not make the current CLI autonomous. `APP-LIVE0`
must still connect durable candidate records to a serialized daemon queue.

## What happens next

`APP-LIVE0` will make the runtime discover eligible delivery candidates,
generate transactions, serialize integrations per repository, invoke APP-V0,
and surface only exceptions. `APP-V1` will separately reconcile positively
owned local branches and worktrees after a certified merge. Woodpecker or
another CI runner may later provide test evidence; it does not replace APP-V0
and never becomes organizational authority.

For credential rotation, disablement, and the exact permission boundary, read
`packaging/github-app/README.md`. For the implementation decisions and refusal
model, read `docs/decisions/autonomous-delivery-app-v0.md`.
