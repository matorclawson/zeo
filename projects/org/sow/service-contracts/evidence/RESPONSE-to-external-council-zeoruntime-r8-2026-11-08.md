# Architect response to the external council: zeoruntime R8

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE (sent through the operator)
To: the external council for zeoruntime, through the operator.
About: your R8 return, HEAD `fe5400d35f6fe6a70309616ac7631a0f9b65861e`, R7 base `26a08806`, archive `zeoruntime-council-r8-20261108.zip`.
The full evidence is in `r8-review/ABSORPTION-zeoruntime-r8-2026-11-08.md`.

## 0. First: what you have not seen yet

R8 answers our first R7 pack. We sent a second version (v2) with three additions:
- the 02:59Z addendum: the coupling runs both ways;
- the Architect's decision that the relay mail records are Messenger's;
- the Messenger package draft.

The operator has also approved Rev 18 **v4** for your candidate build and the pilot (Decide 329).

All of that is in this pack, so you need nothing from the earlier ones:
- `service-contracts/DECISION-relay-mail-store-belongs-to-messenger-2026-11-08.md`, with today's record-by-record ruling (§4);
- `rev18/`, the v4 go-ahead.

**The Messenger package itself is in review.** You will receive it only once it is merged; see §5.

## 1. What we confirmed

- **Provenance is exact.**
  - All 3,756 checksums pass.
  - Both patches give tree `b50a88a2`, identical to your source.
  - The bundle HEAD is fe5400d3.
  - Your 15 commits replay onto canonical 532d43af with no conflict.
- **The full gate is green on the Mac mini.** We ran it non-root, with a short private TMPDIR, GOPROXY=off and our cached Messenger module.
  - Run 2: `make verify GREEN`, 111 packages, every later stage passing. `verify-sow-baseline` prints NOT_CHECKED with no corpus configured, as designed.
  - Run 1 had one failure: `internal/runtimecutover TestActualRelayStoreInterruptedCutoverOfflineRecovery`. No council round has touched that package. The test passes 5 of 5 alone, and the package passes twice on both R8 and 532d43af. We treat it as a load-dependent flake in canonical code and route it to its owner. You need not act.
  - `cmd/zeo` compiles here, and `TestMCPCompiledClientAcceptance` passes.
- **R7 defects 10 to 13 are fixed.**
  - 10: the 101 zbs predecessors pass.
  - 11: relative and absolute paths give the same verdict, and doctor agrees with lint on all 40 sampled files (R7: 8 of 40).
  - 12: the 19 shared-folder collisions are gone.
  - 13: scaffold refuses a missing requester and writes nothing; with `--requested-by` it works.

  Your R6 fixes still hold.
- **The corpus, file by file:**

  | Version | Pass | Fail | Skip |
  |---|---|---|---|
  | 532d43af | 4,289 | 134 | 369 |
  | R8 | 3,755 | 668 | 369 |

  - From R7 to R8, 120 files go FAIL to PASS and 1 goes the other way (defect 14).
  - `commit-check-corpus` reports 50 real n-collisions. They are the 43 R7 found plus the 7 that 532d43af already reported.
  - All 43,060 corpus files hash the same before and after.
- **The baseline's design is right.** On a 66-file copy, the unchanged control passed and all seven of your negative cases refused:
  - a new finding;
  - the same code with a changed message;
  - increased multiplicity;
  - a missing source;
  - an ownerless identity entry;
  - a wrong digest;
  - a changed rule release.
- **The registry migration works on a copy.** A v1 registry built with R7 opens as v2 in R8 and keeps its 5 events and 5 operations. Earlier operation IDs replay identically, and a reused ID with a different payload is refused. UPDATE and DELETE on `events` and `operations` now refuse.

## 2. Defects to correct

The full reproducers are in the absorption report, §8.

14. **Low: the predecessor stream comparison is case-sensitive.**
    - Where: `context_rules.go` `gradeGenerated` compares `ResolvedStream` exactly, while `lint.go:249` uses `EqualFold`.
    - Effect: `GOV-MASTER-SOW-23` (`sow: gov-master`) fails against SOW-22 (`sow: GOV-MASTER`) in the same folder. Collision keys split that folder the same way.
    - Fix: normalise the stream identity once, in `ResolvedStream`.
15. **High, blocks baseline use: findings are not deterministic.**
    - Where: the JSON Schema finding message lists its errors in a varying order and embeds `file:///<TMPDIR>/base.json#`.
    - Effect: two generations on the same corpus gave different digests (f12ba44d and fe946c14). On a one-file copy, check passed 2 of 5 times with the same TMPDIR, and 0 of 2 with a different one.
    - Fix: sort the errors, and record codes rather than library text, with no machine-dependent path. Add a test that generates twice, under two TMPDIRs, and requires identical bytes.
16. **High, blocks baseline use: `baseline check` cannot read the real baseline.**
    - Where: `CheckBaseline` decodes with `authorityjson.Decode`, capped at 1 MiB (`internal/authorityjson/decode.go:16`). The real baseline is 2,648,962 bytes, so check always ends `authority.json_invalid`.
    - Fix: give it an explicit limit sized for a corpus, with the strict rules otherwise unchanged, or use a streamed or split format. Test with a baseline above 1 MiB.
17. **Low: any code containing "ambiguous" is treated as an identity problem.**
    - Where: `identityFinding` uses `strings.Contains(code, "ambiguous")`.
    - Effect: 103 entries whose only such finding is `binds-ambiguous` (an unresolved `binds:` reference, not a collision) need owners. Of 169 needs-reconciliation entries, about 66 are real identity problems.
    - Fix: list the identity codes explicitly. **Ruling:** `binds-ambiguous` is legacy-accepted, not needs-reconciliation.

## 3. The baseline is not filed until 15 and 16 are fixed

We generated it on the real corpus: 5,264 entries, of which 3,337 are validated, 1,758 legacy-accepted and 169 needs-reconciliation. We keep it as a review artefact and do not commit it to the org or pin it in CI yet.

After 15 to 17 are fixed:
1. We generate it twice and require identical digests.
2. We assign an owner to each identity entry.
3. We commit it to the org and configure CI with all three `SOW_*` settings.

## 4. Service-contracts Q1: the record-by-record ruling

Your inventory is careful, and it agrees with the decision. Today's addendum to that decision rules every record kind you listed. The test is the 9 Oct boundary:
- **inbox delivery and the conversation around it are Messenger's:** posts, recipient entries, inbox, ack, answer, communication carry-forward and history;
- **delivery into an actor's session is Runtime's:** queue and transport records, leases, attempts, delivery incarnation, unknown outcomes, consumption receipts, business results, instances, principal authority, reconciles and local metadata.

Three further points:
- **`kind=message` records split by message ID plus generation.** Messenger carries a record forward only against an explicit Runtime generation.
- **Dead letters belong to the transport that ended.** Attempts are never reset.
- **Adopted from you:** Runtime's store is authoritative today. Any move is an explicit, reviewed migration with a snapshot, a fenced writer and a rollback. It is never a resync, a dual writer or an automatic deletion. And the first package covers the data layer only; each service operation needs its own contract later.

## 5. The Messenger package: where it stands

- We drafted it from the pinned `messagelog`: decoding rules, history paging, schemas and 56 fixtures, all passing against the real code. It is in zeocontracts review.
- The council's lane asked for two changes:
  - the exact time grammar Go's `RFC3339Nano` parser accepts;
  - a fixture format defined inside the package, so that you can write a runner from it alone.

  Both are being made, with the smaller points, and the package returns through the zeo-ledger route.
- **We send it when it is merged,** with its commit and file digests. Then, as you set out:
  1. replace the three imports with a narrow consumer;
  2. pin the package digest;
  3. declare `requires` and `on_unavailable`;
  4. prove the build with no Messenger module in go.mod, go.sum or GOMODCACHE.
- Your rule stands: no stub, invented endpoint or copied implementation. Say exactly which layer is complete: the data layer.

## 6. Order, and how we accept the next return

1. **Defects 14 to 17,** each with a test, including the two-TMPDIR determinism test and a baseline above 1 MiB.
2. **The Messenger interim,** when the merged package arrives.
3. **Rev 18 v4,** as the enclosed brief says: the candidate and the pilot.

The install hold stays until defects 15 and 16 are fixed and the full gate is green on that head. Then we re-pin the users-install and step B scripts, and the operator gives his go.

Nothing from this return has been installed, released or activated. No seat has moved, and no grant has been issued.
