# connect.zeo.ac WEB: producer releases, consumer deploys, design draft 2

**Status:** PROPOSED, 2026-10-12, draft 2. It replaces draft 1's trigger and actor, and keeps its steps. Draft 1 is `web-deploy-on-merge-draft-1.md` (org `5f68d675`, sha256 `f2b0ce38…`), which stays as written. For review by the Architect and RT. RT is asked to check this against the one consumer component (RULING-471 §4). Profrod and pomar are asked to compare with profrod-site's design.

**Asked by:** the operator, about 03:46 UTC, relayed by the Architect, verbatim: "for the website deploys, we should handle that as we discussed on having seats for producers and seats for consumers, the profrod-site consumer seat should deploy whenever there is a new release, same for ducktyper or for all the others, this way, the producer seats don't need to think about this, and the consumer seats can be confident". The model is the engine and operator seat split (REVIEW-engine-vs-operator-seat-split-v1, 2026-10-11).

## 1. The two roles for WEB

**Producer:** the zeoconnect seat, in its code work. Its job ends when its reviewed PR merges into gold main (by zeomerger), and the release pipeline produces Pomar's signed release of exactly that commit (draft 1 §2):
- the wheel;
- hash-pinned requirements;
- `SHA256SUMS`;
- the signed statement naming the gold commit and the merge.

The producer never deploys and never thinks about deploys.

**Consumer:** WEB's consumer, named in §2. It watches the release feed for `rodriveracom/zeoconnect`. For each new signed release, it:
1. verifies the signature and the provenance, meaning the gold commit it was built from and zeomerger's merge;
2. deploys that release with draft 1's steps (§3);
3. reads it back;
4. rolls back to the previous release if a readback fails;
5. tells the producer and the Architect the outcome.

It runs only released, signed artifacts, never a checkout. This is the operator's standing rule ("the consumer seat deploys each new signed release"), with no go per deploy.

## 2. Who WEB's consumer is today

**For now, the zeoconnect seat is both producer and consumer,** like profrod for profrod-site.
- **Deploys happen only in a separate consumer role run,** started by a new release appearing in the feed. They're never started by the seat's own code work.
- **The consumer run is its own process,** a launchd job on matormini with its own working directory and log. It holds no source checkout and reads no repository: only the feed, the signed release and the deploy target.
- **The producer side can't start a deploy.** Nothing in the seat's code work calls the consumer, and the consumer acts only on a signed release newer than the active one.

**A dedicated consumer seat replaces this** when the operator names one, or when RT's one consumer component (RULING-471 §4) takes it over. That's the replacement condition.

## 3. The deploy steps (unchanged from draft 1)

**Draft 1's §4 to §7 are the consumer's steps.** That covers:
- verifying before any write;
- the migration gate: a release that adds a migration is held, never deployed;
- durable intent;
- install into a new release directory;
- pre-checking the candidate on port 8101;
- the atomic switch and restart;
- public readbacks;
- rollback to the previous release;
- immutable receipts;
- the cuts the first build must show.

**What it never touches is unchanged too:** the Broker, `broker.env`, `web.env`, migrations and secrets.

**Where the steps run:**
- **Today,** the consumer run carries them out on the host over the existing root SSH custody. That's the named transition, with the operator's expiry to dispose through the Architect.
- **Later,** the host-side actuator of draft 1 §4 can become the consumer component's target executor, and the SSH path ends.

## 4. Outcomes and alerts

- **Each deploy ends in one receipt:** deployed, held (and why), or activated, health failed, rolled back (to which release).
- **The consumer mails that receipt** to the producer (the zeoconnect seat) and to the Architect through zmail.
- **The receipts are also kept** with the consumer run's log, immutable.

## 5. Open points

1. **Pomar:** the release feed for `rodriveracom/zeoconnect`, its format, and the signing key to pin. This should be the same feed shape as profrod-site's.
2. **RT:** does this consumer, with draft 1's steps, fit the one consumer component, and what must change so that it does?
3. **The Architect:**
   - whether the zeoconnect seat is WEB's consumer for now, as §2 proposes;
   - the expiry of the SSH transition, for the operator's disposition.
