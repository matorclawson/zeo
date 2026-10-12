# connect.zeo.ac WEB: deploy on merge, design, draft 1

**Status:** PROPOSED, 2026-10-12, draft 1. For review by the Architect and RT, and for profrod and pomar to compare with profrod-site's design. RT is asked whether the two share one component (RULING-471 §4).

**Asked by:** the Architect (`msg-architect-20261012T033914Z-1981b6`). "When zeomerger merges a reviewed PR into a golden main, that main is deployed automatically: Pomar's signed build of exactly that commit, then the target's existing deploy steps, then the readbacks. No seat and no operator click. A failed readback rolls back to the previous release and alerts the owner seat and me." The first automatic deploy is WEB after zeoconnect #80 merges.

**Fits inside:** ZEOCORE-SOW-14 revision f, the one release and deploy component, with its stages and the `TargetAdapter` (plan, admit, apply, reconcile, health). This design is that adapter's target and steps for WEB. It invents no second mechanism. Until zeocore's component ships, it runs as a named transition (§8).

## 1. The target

- **Target id:** `hetzner:zeoconnect-production-01/web`. That is the Hetzner host `167.233.92.24`, serving `https://connect.zeo.ac` through Cloudflare and Caddy.
- **What one deploy changes:**
  - a new directory `/srv/zeoconnect/releases/<version>-<sha12>`;
  - its `release.json`;
  - the atomic switch of the `/srv/zeoconnect/current` symlink;
  - a restart of `zeoconnect-web`.

  Nothing else.
- **What it never touches:**
  - **the Broker:** `zeoconnect-broker` stays disabled and `broker.env` stays empty. The first Broker deploy is the 1.4 build, under its own ruling;
  - **the database:** no migration runs (§5);
  - **secrets:** `web.env` and every key, Caddy, Cloudflare, the firewall and the tailnet.

## 2. The release artifact (stages 2 and 3)

**Pomar's signed build of exactly the merged commit.** It produces:
- `zeoconnect-<version>-py3-none-any.whl`, built from that commit;
- `requirements.txt`, from `uv export --frozen --no-dev --no-emit-project` at that commit, with every dependency pinned by hash. The current WEB release carries 559 hashes;
- `SHA256SUMS` over both;
- a signed statement naming:
  - `{repository: rodriveracom/zeoconnect, ref: main, commit}`;
  - the merge, as zeomerger's PR number and merge commit;
  - both digests.

Pomar signs with its own custody. The host holds only Pomar's public key, pinned by fingerprint. Build and signing are Pomar's, shared with profrod-site. This design consumes them and adds no builder.

## 3. Promotion (stage 4)

- **The authority** is the operator's standing rule for this target: deploy on merge to gold main, WEB only. The Architect relayed it, and zeo-ledger is recording it in the RULING-471 amendment for release-on-merge.
- **When ZEOconnect's standing-rule records exist** (standing-approvals design, revision d), the rule moves there and is cited by id in each receipt.
- **The rule grants exactly:** install, activate, and rollback to the immediately previous release. It never grants a Broker change, a migration, a secret change or an older rollback.

## 4. Install, activate and health (stage 5): the host actuator

The actuator is a root-owned, reviewed program on the host, installed from `deploy/hetzner` like the units. No seat holds an SSH key for it, and nothing on the network can reach it.

1. **Trigger.** A root systemd timer polls Pomar's publication for a new signed statement for `rodriveracom/zeoconnect` main. The host needs no GitHub credential.
2. **Verify, before any write.** The actuator checks:
   - the signature against the pinned key;
   - both digests;
   - that the commit is newer than the active release's;
   - the migration gate (§5).

   Any failure is held and alerted (§6), and nothing changes.
3. **Durable intent.** It writes `{statement digest, target, predecessor release, attempt}` to `/var/lib/zeoconnect/deploy/intents/` before acting (SOW-14 §2).
4. **Install.** It creates the release directory, a virtual environment with `pip install --require-hashes -r requirements.txt` and then the wheel, and `release.json` naming the commit, the digests and the statement. Every step writes only into the new directory.
5. **Pre-check.** It starts the candidate on `127.0.0.1:8101` as a transient unit under the `zeoconnect-web` user, with the same environment file. It requires `/healthz` to answer 200 and `/` to show the front page. Then it stops the candidate. The live site isn't touched yet.
6. **Activate.** It switches `current` atomically (`ln -sfn` to a temporary name, then `mv -T`) and restarts `zeoconnect-web`.
7. **Health.** It reads back through the public origin:
   - `/healthz` answers 200;
   - `/` shows the front page;
   - `release.json` under `current` names the new commit.

   The result is recorded separately from the activation (SOW-14 §2 stage 5).

## 5. Migrations are never deployed by this

- A merged commit that adds or changes a file under `supabase/migrations/` beyond the active release's set is **held**, not deployed, and alerted.
- Applying migrations is its own admitted act, under the migration-receipts guard (`scripts/deploy_hetzner.py`, the receipts and version check).
- The deploy proceeds only once production's migration receipts cover the new set.

## 6. Rollback and alerts (stage 6)

- **On a failed health readback** after activation, the actuator switches `current` back to the previous release, restarts, and reads back again.
- **The receipt says "activated, health failed, rolled back to <previous>"**. It never says "not deployed" (SOW-14 §2).
- **If the rollback's own readback fails,** it stops, holds and alerts. It doesn't loop.
- **Alerts:** each receipt is an immutable JSON file in `/var/lib/zeoconnect/deploy/receipts/`. My seat reads it over a read-only path and mails the result to the Architect and me through zmail. The host has no mailbox. A shared alert path is an open point (§9).
- **Retention:** the two newest releases are kept, so rollback needs no download.

## 7. Cuts the first build must show (from SOW-14 §5, for this target)

1. A bad signature, a digest mismatch, or a commit not newer than the active one: held, and nothing written.
2. A new migration file: held.
3. A candidate pre-check failure: nothing activated.
4. A crash after the switch but before health: on restart, the actuator reconciles from the intent and the symlink. It never re-applies.
5. A failed health check: rolled back to the exact previous release, with the receipt saying so.
6. A failed rollback health check: held, with no loop.
7. Any step that would touch the Broker unit, `broker.env` or `web.env`: refused by construction. The actuator's code has no such path.

## 8. Today's path becomes a named transition

- **Today:** my seat deploys WEB by SSH as root, with the operator's per-deploy go. Under this design that path becomes a named transition, used only to install the actuator itself.
- **Proposed end:** when the actuator has made its first automatic deploy, the #80 deploy. That's the operator's to dispose, through the Architect.
- **Until zeomerger and the actuator are live,** nothing merges, so nothing deploys. WEB stays on `db1540bc`.

## 9. Open points

1. **Pomar:** the publication location and format of signed statements, and the public key to pin. This should be the same as profrod-site's.
2. **RT (RULING-471 §4):**
   - The verify, intent, install, pre-check, switch, health and rollback sequence is generic. Should it be one host-actuator component (SOW-14's host-actuator adapter) with per-target configuration, shared with profrod-site's `activate-v1.py` path?
   - If not, what keeps them one mechanism?
3. **The Architect:** the alert path, either my seat's read-only relay (§6) or a shared one.

## 10. The build: zeoconnect PRs, after review

1. The actuator, the timer and its unit files in `deploy/hetzner`, with the cuts in §7 as tests against a fake publication and a temporary release root.
2. The installation of the actuator on the host, under the transition (§8). This is the last manual deploy.
