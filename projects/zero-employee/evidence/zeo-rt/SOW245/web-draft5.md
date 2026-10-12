# connect.zeo.ac WEB: the consumer run, design draft 5 (RT SOW 241's three points, profrod's draft 4 notes)

**Status:** PROPOSED, 2026-10-12, draft 5. It is an additive pinned successor to draft 4 (org `eb9ec954`, sha256 `c5d5e710…`), which stays as written.

**It answers:**
- RT's three remaining points (`ans_0af80d59a99e9ba6`, SOW 241);
- profrod's notes on draft 4 (`ans_f2a9d97f9e10a8d8`);
- the Architect's catch-up decision (`ans_76ee293315ee76b7`).

**The build that implements it:** `matorclawson:zeoconnect/web-consumer` at `b6f8039c296c1a2883cef33b541bde05f0a73930`, zeoconnect #83.
- `make verify` passes there: 1119 passed, 51 skipped, coverage 92.98%. 63 of those tests are the consumer's.
- **The actuator's sha256 at that head is `5043c033e90539d36ebae3a8d7e432897748084f83d377df8550eb4001433348`.** It supersedes draft 4's pin.

## 1. Authority and executor generation at every effect and clearance (RT 1)

- **Host side:** the root-owned file `/etc/zeoconnect/web-consumer-generation` holds the admitted generation. The actuator refuses every effectful verb (prepare, receive, install, precheck, switch, remove) that doesn't present it as `--generation N`. A withdrawn consumer acts on nothing, even holding the host lock, and even if its own state is stale.
- **Consumer side:** `state/generation` holds the same number. Every pass checks it before reconciling or acting, and every hold clearance checks it before writing.
- **Withdrawing a consumer** means changing both numbers.
- **What the lock and the generation each do:** the lock serialises callers, and the generation decides which caller may act at all.

## 2. Durable alerts, and keeping everything unresolved (RT 2; profrod)

- **Alerts:**
  - every alert is written to `state/alerts/pending/<stable id>.json` before delivery;
  - ids are `receipt-<attempt>` and `hold-<hold id>`;
  - an undelivered alert stays pending, and is retried at the start of every pass under the same id;
  - a delivered one moves to `alerts/sent/`;
  - delivery never changes a deploy's outcome.
- **Unresolved artifacts:**
  - nothing an unresolved intent refers to is removed;
  - retention runs only after a deployed receipt, never while an intent is open or a hold stands;
  - a not-switched, not-installed or pre-check-failed candidate stays as evidence;
  - a hold is never deleted. Its clearance, which cites the reconciliation evidence, closes any open intent with a receipt.

## 3. The full public identity (RT 3; profrod)

- `ZEOconnect-Release` is now `<version>+<full 40-character commit>`, and so is every identity in the intents, receipts and the actuator's checks.
- The readback requires full equality with the accepted statement's identity. Each receipt carries the time it was written, so a readback is bound to its activation.

## 4. Rollback only to the actuator's recorded predecessor (profrod)

- The actuator records each activation in `/srv/zeoconnect/activation.json` as `{current, predecessor}`, fsynced and then renamed.
- **A switch to a release of the same or a lower version** is refused unless the target is exactly the recorded predecessor of the expected current release.
- The consumer can therefore never roll back to a release it chose itself.

## 5. Catch-up: decided (the Architect)

- The newest eligible release is deployed.
- Every intermediate gets a terminal "superseded" receipt, in version order, naming its successor. Nothing is skipped silently.
- Migrations are never superseded:
  - the newest release's per-file migration set must contain every intermediate's;
  - a release may never remove or change an applied migration;
  - added migrations hold until a clearance records the applied set's digest.

## 6. The transitions, stated with their scope and expiry (profrod; RT)

- **The release source:** a hash-pinned local build of the exact merged gold commit. **It is unsigned,** and it is labelled so in every statement (`"source"`).
  - Its scope is connect.zeo.ac WEB only, and it expires on 2026-10-26.
  - Its authority is the Architect's ruling (`ans_dc814daccb0aaf46`), recorded in RULING-471 amendment 1 by zeo-ledger.
  - It is not a precedent for profrod-site's signed-Pomar path, and can't be generalised into one.
- **Host access:** root SSH custody, limited to the actuator's sha256 pin and its verbs, with no shell. Its expiry is the operator's to dispose, through the Architect.
- **The restart and health budget:** about 160 s inside the actuator, within the 300 s switch transport. Install steps are bounded at 340 s each, within a 1500 s install transport.

## 7. Still open

1. **The common feed, signing and consumer module,** for Pomar and RT to freeze. Neither target claims to be it yet.
2. **The first live run's confirmation of Cloudflare's behaviour** on `no-store` paths, recorded in that run's receipt.
