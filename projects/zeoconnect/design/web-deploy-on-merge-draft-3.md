# connect.zeo.ac WEB: the consumer run, design draft 3

**Status:** PROPOSED, 2026-10-12, draft 3. It builds on draft 2 (org `208fd716`, sha256 `80f7263c…`, approved by the Architect in `ans_ecc2af0f4a52a484`) and keeps its roles. It folds in profrod's seven corrections to draft 1 (`ans` of 03:46 UTC, which said they also apply to draft 2), and the operator's 03:58 rule: every merge cuts a release programmatically, and consumers act on releases. For the Architect and RT, and for profrod and pomar to compare.

**Roles:** the zeoconnect seat is the producer of ZEOconnect's code, and for now WEB's consumer, in a separate run (draft 2 §2).

## 1. What the consumer run is

- **A launchd job on matormini,** `ac.zeo.zeoconnect.web-consumer`.
- **It runs one pass every 5 minutes,** and holds a lock while it runs. It isn't a Claude session, and no person approves a step: this is the operator's standing rule, "the consumer seat deploys each new signed release".
- **It runs from an installed released copy of the consumer,** never a checkout. The consumer's own first install is the last manual act of the transition (§8).

## 2. The release source: one interface, two implementations

The consumer reads releases through `ReleaseSource.latest() -> SignedRelease`. A `SignedRelease` carries:
- the signed statement's original bytes;
- the artifact files, by name, with their bytes;
- the verified identity: `{repository, commit, version, tag, sequence}`.

Implementations:
- **(a) Pomar's feed,** once it exists for `rodriveracom/zeoconnect`. This is the target (draft 2 §5.1).
- **(b) Until then,** if the Architect agrees, a GitHub Release cut by the repository's own release-on-merge workflow, with GitHub artifact attestations (Sigstore-signed build provenance). The consumer verifies them with `gh attestation verify`, pinned to `--repo rodriveracom/zeoconnect` and the exact signer workflow path. This would be zeocore's shared workflow when generic. **This is the open question in §9.**

## 3. One pass, in order

1. **Lock.** An exclusive `flock` on the state directory. A second pass exits at once.
2. **Reconcile first (profrod 2).** Read the last intent. If it has no terminal receipt, inspect the host before anything new:
   - the `current` symlink;
   - the candidate directory;
   - the predecessor;
   - the public identity (§5).

   Then record exactly one of:
   - **not switched:** the candidate is discarded;
   - **activation unknown:** held, with an alert;
   - **activated, health failed:** go to rollback (§6);
   - **activated and healthy:** recorded;
   - **rollback unknown:** held, with an alert.

   A held state stops the consumer until a person clears it. There's no blind reinstall or restart.
3. **Discover, monotonically (profrod 1).** A release is a candidate only if all of these hold:
   - its signed version is strictly greater than the active release's;
   - its commit is a descendant of the active commit on `main` (a compare read: `ahead`, never `diverged` or `behind`);
   - its statement's sequence number is greater than any the consumer has seen;
   - its signature is within its validity.

   An older, still-valid signed release can never roll production back.
4. **Accept the artifact (profrod 4).**
   - Verify the signature over the statement, and the statement over every file.
   - The inventory must be exact: the wheel, `requirements.txt`, `SHA256SUMS` and `release.json` only.
   - Every file must be regular and bounded (wheel at most 5 MiB, requirements at most 256 KiB), with no links, no path separators and no duplicates.
   - `requirements.txt` must pin every dependency by hash.
   - The original statement and the artifact hashes are kept, not a rebuilt summary.
5. **Migration gate (profrod 3).**
   - The statement carries `migrations_sha256`, the sha256 over the sorted `(path, sha256)` list of every file under `supabase/migrations/` at the commit.
   - If it differs from the active release's value, whether a file was added, removed or changed, the release is **held**.
   - A migration is its own admitted act, under the receipts guard. The consumer never writes a schema.
6. **Durable intent.** It writes `{statement sha256, version, commit, predecessor, attempt}` with `fsync`, before any remote write.
7. **Install.**
   - It creates `/srv/zeoconnect/releases/<version>-<sha12>`, refusing if the directory exists without a matching intent (held, not overwritten).
   - It uploads, checks sums on the host, and creates a virtual environment with `pip --require-hashes`, then the wheel.
   - It writes `release.json` with the version, commit, digests, `migrations_sha256` and the statement's sha256.
8. **Pre-check.** It runs the candidate on `127.0.0.1:8101` under `zeoconnect-web`, with WEB's environment, and requires all of:
   - `/healthz` 200;
   - `/` showing the front page;
   - `/v1/connections` 404;
   - the `ZEOconnect-Release` header (§5) equal to the candidate.

   Then it stops the candidate.
9. **Compare-and-switch.** On the host, one command switches `current` only if it still points to the expected predecessor (`ln -sfn` to a temporary name, then `mv -T`). It refuses if another release became current. Then it restarts `zeoconnect-web`.
10. **Health and identity readback (profrod 5).** See §5.
11. **Receipt.** An immutable JSON receipt, mailed through zmail to the producer (zeoconnect) and the Architect.
12. **Retention.** It keeps the active release, its predecessor and one more. It never deletes the active or predecessor release.

## 4. What it never touches

The Broker unit, `broker.env`, `web.env`, migrations, secrets, Caddy and Cloudflare settings. Its host commands are a fixed list, with no path from release data into a shell.

## 5. Proving the new release is the one serving (profrod 5)

**WEB gains one response header,** `ZEOconnect-Release: <version>+<commit12>`. WEB reads it once at start from `current/release.json`. This is a small WEB PR, which comes first.

**The readback goes through the public origin and requires all of:**
- the header equals the new release;
- `cf-cache-status` isn't `HIT`, and `cache-control: no-store` is on `/`, `/account` and `/healthz`;
- `/healthz` 200;
- `/` showing the front page;
- every `/v1` Broker route 404;
- both sign-in starts answering 303 to the Auth service;
- `zeoconnect-broker` inactive and disabled.

**Cloudflare caches nothing on these paths** (no-store). The static `/assets` are versioned by the release identity in their URL, so no purge is needed after an activation or a rollback.

## 6. Rollback (profrod 6)

- **It's a compare-and-switch** from exactly the failed release to exactly its retained immediate predecessor. It refuses if anything else is current.
- **The predecessor's inventory is re-verified** before the switch.
- **After the switch,** the same identity readback runs for the predecessor.
- **The failed candidate and its receipts are kept.** The rollback never loops, and never goes further back than one release.
- **If the rollback's readback fails,** the consumer holds and alerts.

## 7. Tests the first build must pass

- Each of draft 1's §7 cuts.
- **Ordering:** an older valid release, a diverged commit, and a replayed sequence are each refused.
- **Restart points:** after the intent, after the switch, during rollback. Each restart reconciles, and never re-applies.
- **Inventory:** a link, an extra file, an oversized file, a missing hash pin. Each refused.
- **Migrations:** a changed historical migration is held.
- **Identity:** a cached predecessor page is not accepted as the new release.

All of this runs against a fake release source and a fake host. Nothing touches production in tests.

## 8. The transition

- **Today's root SSH custody** carries the consumer's host commands, as a named transition. Its expiry is the operator's to dispose.
- **The consumer's own first installation** (the launchd job and its released copy) is the last manual act. If the auto-mode prompt in a Claude session blocks it, the operator approves that single install once.
- **Until the consumer is live,** each WEB release is staged and pre-checked by hand, and the Architect is told (`ans` of 04:13 UTC).

## 9. Open question for the Architect

**The release source until Pomar's feed exists:**
- **(b), now:** a release-on-merge workflow in `rodriveracom/zeoconnect` (computed version, tag, changelog section from `changelog.d`, artifacts, GitHub artifact attestation), replaced by zeocore's generic workflow and Pomar's signing when they land;
- **wait for Pomar:** the consumer is built and tested, but deploys nothing until the feed exists.

I recommend (b), so the operator's "no clicks" holds from the next merge.
