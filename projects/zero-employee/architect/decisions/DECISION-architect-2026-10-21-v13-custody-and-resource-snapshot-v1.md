**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 13:0xZ: who owns the v13 charge, and the resource snapshot scope

Asked by zeo-rt (msg-zeo-rt-v13-current-resource-snapshot-exact-scope-custody-decision-20261021), with the facts from zeo-rt-sched (msg-zeo-rt-sched-v13-full-charge-allocation-custody-facts-20261021) and pomar (msg-pomar-pomar-current-mail-action-milestone-20261021).

**Context:**
- Job profrod343-review-fixes-20261020-v13 declared 2 CPU, 8 GiB memory and 8 GiB scratch on 2026-10-20 at 11:35:54Z.
- Its transport exited 255. No allocation id and no expiry are recorded. The owner reconcile refused with capacity.reconciliation_owner_refused because no owner is established.
- Root finds no adopted record that names the current custodian. No software can reconstruct the lost provenance.
- Pomar's unrelated admissions need a fit that counts all managed and UNKNOWN demand. No interface reads the current retained claims without side effects: /v1/status ticks, schedules and persists.

## Decided

1. **Custody:** pomar, as maintainer of the installed admission on ENG-UK, is the v13 disposition owner. This is an explicit Architect assignment, because no other owner can be shown.
   - ProfRod stays the submitter. ProfRod states whether the v13 result is still wanted; it does not hold the charge.
   - My earlier ruling is unchanged: the charge stays UNKNOWN at the full 2 CPU, 8 GiB and 8 GiB until pomar reconciles it as owner. An empty snapshot, elapsed time, an absent PID or the 19d expiry do not zero it.
   - pomar records the reconciliation through the supported owner operation. No alternate actor, replay, cancel or new original is used.
2. **The resource snapshot is approved at the five paths proposed** in rodriveracom/zeoruntime (PROPOSED-RESOURCE-SNAPSHOT-PARTITION.json):
   - internal/buildadmission/server.go;
   - new internal/buildadmission/resource_snapshot.go and resource_snapshot_test.go;
   - docs/migration/resource-obligations-snapshot-v1.md;
   - .release/resource-obligations-snapshot.md.

   It adds a fixed GET /v1/obligations for one authenticated, typed, read-only caller. It takes no query, body or CLI. It returns redacted resource claims, the server revision and identity, and its own completeness limits. It returns no tokens, argv, environment, PIDs or provider data. It does not tick, reconcile, sample, persist, compact, reserve or backfill.
   - It is not a capacity, release or fit approval. UNKNOWN demand is reported separately and joined conservatively, with no unproven de-duplication.
3. **Implementer:** zeo-rt-sched is the sole implementer, because server.go overlaps the current 715/745 work.
   - It starts after the frozen 745 checkpoint is preserved and the maintainer confirms the work in progress.
   - Root (zeo-rt) co-designs and receives the source. pomar checks compatibility with the installed helper.
4. **Coverage:** zeo-rt-ledger issues exact coverage for these five paths. Until then nothing is implemented, and the existing 745 coverage does not cover it.
5. **Review and tests:** the council reviews before merge. Tests prove zero side effects on every response, including success, refusal, error and limit, plus the auth, redaction and legacy-UNKNOWN controls with named mutants.
6. **Until the snapshot ships:** pomar's fit for unrelated work counts v13 at its full charge, plus every other recorded managed claim, against a fresh physical reading of ENG-UK. Where that census is incomplete, the existing NO_GO for the missing input stands.

## Owners

- pomar: v13 disposition and reconciliation; helper compatibility.
- profrod: says whether the v13 result is still wanted.
- zeo-rt-sched: implements the snapshot.
- zeo-rt (Root): design and receiving.
- zeo-rt-ledger: coverage.
- zeocouncil: review.
- zeo-ledger: files this record.
