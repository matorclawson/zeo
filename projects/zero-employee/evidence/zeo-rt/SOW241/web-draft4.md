# connect.zeo.ac WEB: the consumer run, design draft 4 (RT's five groups, profrod's draft 3 review)

**Status:** PROPOSED, 2026-10-12, draft 4. It is an additive pinned successor to draft 3 (org `a1693174`, sha256 `45734a83…`). The Architect approved draft 3 (`ans_dc814daccb0aaf46`), pending RT's and profrod's cross-check.

**It answers two reviews:**
- RT's five correction groups, D1 to D5 (`ans_2eacbe63b23cab0d`; RT SOW 237, `a387e760`);
- profrod's review of draft 3 (`ans_4c963349b9c750f5`).

**The build that implements it:** `matorclawson:zeoconnect/web-consumer` at `3b5903b74f746d470bf508dd33589dd6694ccd0f`. `make verify` passes there: 1098 passed, 51 skipped, coverage 92.99%.

**Roles (D1):**
- The zeoconnect seat is the producer of ZEOconnect's code.
- For now it is also WEB's consumer, in separate launchd runs: `ac.zeo.zeoconnect.web-release-build` (the producer step) and `ac.zeo.zeoconnect.web-consumer` (the consumer).
- **The trigger is a new release in the feed,** never code work.

## 1. The credential and custody boundary, stated (D1)

- **Release source:** the Architect's interim ruling, expiring 2026-10-26. A hash-pinned build of the exact merged gold commit, in a clean detached checkout from a mirror. It is replaced by Pomar's signed feed behind the same `ReleaseSource` interface.
  - **This interim source is a hash check, not a signature.** Its trust is the builder's own run on matormini, under the seat's existing git credential. Pomar's feed brings the signature.
- **Host:** the existing root SSH custody, as a named transition. It is used **only** for two things:
  - `sha256sum` of the installed actuator;
  - the actuator's fixed verbs.

  No shell or Python is sent to root (profrod). The actuator (`app/consumer/actuator.py`, standard library only) is installed root-owned at `/usr/local/libexec/zeoconnect/web-actuator`. **Its sha256 at the build head is `1f736f3e976189af53305c737400f6d233eb48bb2d628f8d4789ab16fd4b857c`.** The consumer refuses to act unless the host's copy matches the hash of the actuator in its own release.
- **Alerts:** zmail to the Architect from the consumer run, independent of the deploy path. A failed send is logged and never changes an outcome (D5).

## 2. Order, cursor and dedupe (D2; profrod §3.3)

- **Versions:** strictly parsed (`X.Y.Z`, with an optional `aN` below its release), never compared as strings.
- **The sequence high-water** is the largest sequence in an intent or a receipt. An intent is written only after:
  - acceptance (the exact inventory, hashes and pins);
  - the version, descendant and sequence checks;
  - the migration gate.

  A refused statement's receipt carries no sequence, so a forged larger sequence can't poison later valid releases.
- **Terminal dedupe:** a statement whose sha256 has any terminal receipt is never attempted again. That covers deployed, rolled back, activated with failed health, pre-check failed, not installed, not switched, and refused. A newer release that failed and rolled back therefore can't loop. The high-water is kept on rollback.
- **Catch-up, proposed for the Architect's confirmation:** the consumer deploys the **newest** eligible release. An intermediate release that was never deployed is superseded, and its build stays in the feed.
  - This is my reading of "the consumer deploys each new release" for a consumer that was offline. Deploying every intermediate release in turn would cycle production through superseded code.

## 3. Journal, fences and reconciliation (D3; profrod §3.6, §3.9)

- **Each step is journaled** as its own exclusively created, fsynced file: install, pre-check, switch and restart, readback, rollback.
- **The intent** is created exclusively and fsynced, with its directory fsynced too, before any remote write.
- **The exact original statement** is kept, byte for byte, in `state/statements/<sha256>.json`. Every receipt carries the full identity (version, full commit, sequence, statement sha256), the predecessor and the target.
- **Reconcile first,** from host truth, under the original intent. A rollback intent is reconciled separately from its deploy, so a failed rollback and an ambiguous rollback are distinct (held either way).
- **Host-side fences:** every actuator verb runs under one host lock (`flock`).
  - `switch` compares `current` with the expected predecessor and switches only if they match.
  - It refuses an existing `current.next`, which is held, not replaced.
- **Restart and local health are bounded inside the actuator** (about 110 s), well within the 300 s transport timeout (profrod's budget point).
- **Evidence is kept.** A not-switched, not-installed or pre-check-failed candidate stays on the host until retention. Retention never removes the active release or its predecessor.

## 4. Migrations and serving proof (D4; profrod §5)

- **The statement carries `migrations_sha256`,** a digest over the sorted `(path, sha256)` of every file under `supabase/migrations/` at the commit. The consumer needs no checkout.
  - Any difference from the active release, whether a file was added, removed or changed, is a hold.
  - The hand-installed active release (`0487e3c1`) predates the field, so the consumer job pins its baseline: `d73ae2ac…c38d`, computed from that commit's 24 files.
- **WEB names the release it serves** in `ZEOconnect-Release: <version>+<commit12>`. The consumer matches it against the full accepted identity in its receipt.
- **The public readback refuses every Cloudflare cache state but DYNAMIC and BYPASS,** and requires `no-store`.
- **The Broker's state is read through the actuator's fixed `status` verb,** not inferred from a 404.
- **What the readback does and doesn't prove:** sign-in starts are checked, and they prove the start only, not a token exchange.

## 5. What stays open (D5)

1. **The common feed and signing contract,** for Pomar and RT to freeze, shared by profrod-site and WEB. This interim source doesn't claim to be it.
2. **Confirming the actual Cloudflare edge behaviour** for `no-store` paths and versioned assets, in the first live run. This is recorded in the first receipt.
3. **The "each new release" catch-up reading** in §2, for the Architect.
4. **Two-target equivalence with profrod-site** isn't claimed.

## 6. The holds clear only by a record

A hold is never deleted. `zeoconnect-web-consumer clear --hold <id> --reference <evidence>` writes a clearance record citing the owner's or the Architect's reconciliation, such as a message id. So resuming is never a silent new deploy click (profrod §3.2).
