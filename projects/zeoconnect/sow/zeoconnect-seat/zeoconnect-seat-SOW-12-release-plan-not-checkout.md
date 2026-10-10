---
sow: zeoconnect-seat
n: 12
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-10'
updated: '2026-10-10'
genre: sow
issue_first: false
requested_by: "operator principles 2026-10-10, via the Architect: decouple development from release, with nothing in use running from a checkout and one documented install, upgrade and rollback command (msg-architect-release-principle-zeoconnect); every project has a Makefile and a CLI other seats can operate, with .sh only as named transitions (msg-architect-makefile-cli-principle-zeoconnect)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: aadbe5c
done_when: "connect.zeo.ac and broker.connect.zeo.ac run an installed, versioned, fingerprinted release, promoted under the operator's rule, installed and rolled back by one command from zeocore's shared release component"
restaufwand: 4
ledger:
  - claim: zeoconnect-release-plan
    state: DECISION-PENDING
    commit: rodriveracom/zeoconnect@aadbe5cd6cf01e48f7cc2520aac505f6c5785d6e
    gate: "the Architect's review; built on ZEOCORE-SOW-14 (the shared release component) and the standing-approval promotion_rule (design/standing-approvals-one-design-proposal.md)"
    check: "this record"
---

# zeoconnect seat: SOW 12, release plan

**Covers:** how ZEOconnect, WEB at connect.zeo.ac and the Broker at broker.connect.zeo.ac, stops being anything run from a checkout, under the operator's principle. It is built on zeocore's shared release component (ZEOCORE-SOW-14) and the standing-approval `promotion_rule`, not a new mechanism.

## 1. The artifact

A release is tag `vX.Y.Z` on merged `main`, built by CI (Pomar's, once ready) into one **release bundle**, `zeoconnect-release-X.Y.Z.tar.gz`, containing:
- the wheel and sdist `zeoconnect-X.Y.Z`;
- the locked dependency set with hashes (`uv export --require-hashes`);
- the deploy units: `zeoconnect-web.service`, `zeoconnect-broker.service`, the Caddyfile and the nftables egress rules;
- the migrations, with their receipts, and `release.yaml`.

`release.yaml` is SOW-14's manifest. For every asset it lists the unsigned digest, and the signed digest where there is one. It also carries `schema_min`, the oldest database schema the release runs on, and the Broker contract pins it serves. `SHA256SUMS` and the signature sit beside the bundle. The wheel exposes `zeoconnect-admin` as an entry point, replacing `scripts/zeoconnect_admin.py` run from a tree.

## 2. Install and upgrade: one command

On the host, the command is SOW-14's installer with ZEOconnect's target adapter, for example `zeo-release install zeoconnect vX.Y.Z`. The name is SOW-14's to fix. In order, it:
1. **Verifies the bundle:** the manifest digests, the build-reproduced unsigned digests, and the signature against its signing receipt. Anything unlisted is refused.
2. **Refuses** to install into a git working tree, through a symlinked target, or over a release that already exists.
3. **Builds the release directory,** `/srv/zeoconnect/releases/X.Y.Z/`, with a fresh virtualenv installed from the wheel with `--require-hashes`, owned by root and read-only to the service users.
4. **Runs the migration guard,** `check_migration_receipts` from the release itself, then applies only receipted migrations. The production-version comparison of SOW 05 stays.
5. **Switches the pointer atomically,** `/srv/zeoconnect/current` to `releases/X.Y.Z`. The existing systemd units already run `/srv/zeoconnect/current/.venv`, so they need no change. It then restarts both services.
6. **Runs the health check:** WEB's and the Broker's health endpoints, the protocol header, and the pin self-test. The result is recorded on its own. A failure marks the run failed without relabelling the activation (standing approvals rev d).
7. **Keeps the previous release directory,** and verifies fingerprints after install as well as before.

A new host needs the same one command after the bootstrap (`deploy/hetzner/bootstrap.sh`, a named transition until SOW-14 covers host bootstrap).

## 3. Rollback

`zeo-release rollback zeoconnect` switches `current` back to a retained earlier release. It is permitted only to the releases the `promotion_rule`'s `rollback` term allows, and only when the database schema is at or above that release's `schema_min`. Migrations are forward-only, so a rollback across a schema the old release can't run on is refused, never forced. Each rollback is its own receipted act.

## 4. Promotion

The target "ZEOconnect production" has an operator-set `promotion_rule`. A qualified bundle is promoted by the protected executor under it. **This seat never promotes its own release** (RT SOW-150 point 1, 1.4 §8). The same holds for the GitHub keymaster: no App key is enrolled until the Broker runs this way.

## 5. Getting off checkout-run

- **Today:** nothing runs. connect.zeo.ac answers 521, and nothing is deployed (SOW 10). The seat runs its deploy scripts (`deploy_hetzner.py`, `deploy_release_v2.py`, `check_migration_receipts.py`) from its development checkout.
- **The first deploy,** when the operator says "go: push and deploy", is a **named, expiring transition**. The seat builds the bundle from a tagged commit, publishes `SHA256SUMS`, and installs it with §2's steps and layout by hand. Nothing runs from a checkout on the host. The transition ends when SOW-14's installer and Pomar's CI exist; the seat then stops installing.
- **Clients** don't run ZEOconnect code. They use zeocore's released `zeocore` command (client access proposal).

## 6. Makefile and CLI (operator, 2026-10-10)

Verbatim: "yes .sh are temporary solutions, all our projects should always provide a makefile and have a cli that other seats can operate and understand".

**The Makefile.** It already has `make verify` (the gate contract), `install`, `run`, `pin-check`, `receipts`, `venue-qualify` and `venue-packet`. It gains:
- `make release VERSION=X.Y.Z`, which builds the §1 bundle and its `SHA256SUMS` from a clean tagged tree, and refuses otherwise;
- `make release-verify BUNDLE=…`, which runs §2 step 1's checks offline.

Install, upgrade and rollback on a host are the shared installer's own targets, which call SOW-14's command (§2, §3).

**The CLI.** It is `zeoconnect-admin`, installed from the wheel, following the `zeocore` command's protocol:
- documented verbs, each with `--help`;
- JSON lines on stdout, with the result last, carrying `ok`;
- diagnostics on stderr, and never a secret;
- zeocore's fixed exit-code family: 0, 2, 10, 11, 12, 13, 20.

Its verbs replace the scripts:

| Script today (a named transition) | CLI verb |
|---|---|
| `scripts/check_migration_receipts.py` | `zeoconnect-admin migrations check` |
| `scripts/check_pin.py` | `zeoconnect-admin contract pin-check` |
| `scripts/venue_qualify.py`, `venue_packet.py`, `venue_verify.py` | `zeoconnect-admin venue qualify`, `venue packet`, `venue verify` |
| `scripts/hetzner_verify.py` | `zeoconnect-admin host verify` |
| `scripts/verify_custody_roles.py` | `zeoconnect-admin custody verify` |
| `scripts/zeoconnect_admin.py` | the CLI itself |
| `scripts/deploy_hetzner.py`, `deploy_release_v1.py`, `deploy_release_v2.py` | retired in favour of SOW-14's installer with ZEOconnect's adapter, after the first-deploy transition (§5) |
| `deploy/hetzner/bootstrap.sh` | a named transition, until SOW-14 covers host bootstrap |

The Makefile targets then call the CLI verbs, never the scripts. Each script stays only until its verb ships, and is listed here as a transition with that end.

## 7. Open

- SOW-14's installer name and target-adapter interface, from zeocore.
- Pomar's CI building and signing the bundle.
- The operator's `promotion_rule` for "ZEOconnect production", once the standing-approval WEB pages exist. Until then, the first-deploy transition of §5 applies.
