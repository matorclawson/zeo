# Absorption report: external council zeoruntime R8 (R7 defects 10 to 13, the legacy baseline, registry v2, Q1)

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE

From: the Architect (verification fork), read-only.
- **Return:** `zeoruntime-council-r8-20261108.zip`, sha256 a522c41a65fb5c9425d9a857a3bf1db0eedd2142e3670e36138a438373a006cc.
- **Candidate:** fe5400d35f6fe6a70309616ac7631a0f9b65861e. R7 base: 26a08806.
- **Evidence:** zeoruntime-r8-review-20261108/repro/ and baseline/.

Nothing was pushed, installed, or run as root. No account, seat, mail or operator page was touched. Scratch only:
- the zr7 clone, with new worktrees zr8/land, p1 and p2;
- scratch tests in zr8/p1 and zr7/v, uncommitted;
- short private temporary folders /private/tmp/zr8t and zr8u.

**Which pack R8 answers.** R8 answers our R7 pack **v1**, `zeoruntime-council-r7-answer-and-service-contracts-20261108.zip`, sha256 c69f0558…. It does not answer v2 (608711b7…). So the council had not seen these three:
- DECISION-relay-mail-store-belongs-to-messenger;
- the 02:59Z addendum;
- the zeomessenger package draft.

It had also not seen Rev 18 v4. Its "no package received" note and its Q1 answer were written without them.

## 1. Provenance and replay: exact and clean

- **Checksums:** all 3,756 SHA256SUMS lines pass.
- **CANDIDATE.json claims:**
  - native_qualified, pilot_accepted, deployed, rev18_approved, all_acceptance_complete and messenger_dependency_removed are all false;
  - baseline is `implemented_review_required`.
- **Patches:** the cumulative patch on canonical 532d43af and the R8 incremental patch on 26a08806 both give tree `b50a88a27042d9908cadd34828a667705d02e600`. `diff -r` against zeoruntime-src is empty for both.
- **Bundle:** verifies with complete history. HEAD is exactly fe5400d3, and 26a08806 is an ancestor. R8 adds two commits, 9c87604c and fe5400d3.
- **Canonical main:** `git ls-remote` reads 532d43af.
- **Replay:** `cherry-pick 902fe9a8..fe5400d3` onto 532d43af gives 15 commits with no conflict (repro/replay-cherry-pick.log).
  - Scratch head `96cf5a9e49ea156a9f82d4b1b9ff93d0d1006ce4`, tree b50a88a2.
  - Merge base 532d43af.

## 2. Gate (Mac mini, non-root, private 0700 short TMPDIR, GOTOOLCHAIN=local, GOPROXY=off, the cached Messenger module, no pin change, no SOW_* variables), on the replayed head

**Run 1: exit 2** (repro/verify-r8.log).
- 110 packages pass, **cmd/zeo included**, so `TestMCPCompiledClientAcceptance` passes.
- One failure: `internal/runtimecutover TestActualRelayStoreInterruptedCutoverOfflineRecovery`, `relay_integration_test.go:92: writer still active at interrupted boundary`.
- **Not R8's:** the council line has never changed internal/runtimecutover or internal/relay (`git diff --stat 532d43af fe5400d3` is empty for both).
  - Alone, the test passes 5 of 5 on the replayed head and 5 of 5 on 532d43af.
  - The whole package passes twice on each (repro/runtimecutover-rerun.txt).
  - So it is a load-dependent flake in canonical code, passed to the owner of runtimecutover. It is not an R8 defect.

**Run 2: exit 0, `make verify GREEN`** (repro/verify-r8-run2.log).
- 111 packages pass.
- All later stages pass.
- `SOW baseline: NOT_CHECKED (no org corpus configured)` is printed as designed.

**The council's own logs** (verification-r8/): its full gate and cmd/zeo or service builds fail at setup, because it has no Messenger module. Organization non-root fails on setgroups; socket and Landlock fail on its host. Those are its environment limits, as it says. Our run covers the full gate and cmd/zeo.

## 3. R7 defects 10 to 13 on this head: all fixed

- **10:**
  - On the real corpus, the 101 zbs predecessor false positives are gone (repro/changed-verdicts-lint-r7-vs-r8.tsv).
  - The R7 reproducer `ZBS-SOW-100` lints PASS (repro/defects-10-12-on-r8.txt).
  - The 7 genuinely missing predecessors still fail.
- **11:**
  - `TestZZR7DoctorRelativePathSelfCollision` passes (repro/zz-r7-reproducers-on-r8.txt).
  - On the R7 sample of 40 (seed 7), relative equals absolute 40 of 40, and doctor agrees with lint 40 of 40; R7 had 8 of 40 (repro/doctor-vs-lint-sample40-r8.txt).
- **12:** the 19 shared-folder collisions are gone; covers-palette has 0 hits in commit-check-corpus.
- **13:**
  - Scaffold without a requester refuses (`requested_by is required; supply --requested-by or ZEO_REQUESTED_BY`), and the scratch tree is unchanged; with `--requested-by` it works.
  - `mint sow`, by code (mint.go:176-194): BuildFrontmatter refuses before PublishSOW. Not run live, because allocation needs a remote fetch.
  - Stubs are now HELD, with no filler (repro/scaffold-mint-refusal.txt).
- **R6 defects 8 and 9 still fixed:** my R7 fence-matrix and draft-audit reproducers pass on R8. The unowned-account test needs the R7 scratch bypass and was skipped here.

## 4. The real corpus, file by file

Corpus: org main 6f118c74, the clone used by the survey and R7. 4,792 canonical-depth SOWs. Commands: `zeo lint --json projects`, and `zeo --commit-check-corpus --root`.

| Binary | PASS | FAIL | SKIP |
|---|---|---|---|
| 532d43af | 4,289 | 134 | 369 |
| R7 26a08806 | 3,636 | 787 | 369 |
| R8 fe5400d3 | 3,755 | 668 | 369 |

**532d43af to R8** (repro/changed-verdicts-lint-532-vs-r8.tsv): 534 files go PASS to FAIL, and none go back.
- 479 `requested_by-missing`.
- 81 `working-no-done-when`, overlapping 81 `working-no-restaufwand`.
- 42 n-collision.
- 8 predecessor: the 7 real ones plus defect 14.
- 3 acceptance placeholders and 2 requester placeholders.

These are the commit-mode and writer-default debts we accepted in the R7 answer §3.

**R7 to R8** (repro/changed-verdicts-lint-r7-vs-r8.tsv): 121 files change.
- 120 go FAIL to PASS: 101 predecessor and 19 n-collision.
- 1 goes PASS to FAIL: defect 14.

**commit-check-corpus** (repro/commit-check-corpus-r8.txt): exit 1.
- n-collision ERROR is 50: the 7 from 532d43af plus the 43 genuine collisions; R7 reported 69, including the 19 false ones.
- ruling-collision 4 and n-gap 13 are unchanged.
- Premigration warnings fall from 42 to 35. The 7 that left are evidence-folder copies, now keyed by their declared stream. They are warning level only.

## 5. The baseline

**Generated twice on the real corpus**, into scratch, never filed. Both copies are kept in baseline/:

| File | sha256 |
|---|---|
| sow-baseline-r8-candidate-run1.json | f12ba44d28a79eb076a05dcf29de76baa15319a84ef2cceeaef69308c6c002ae |
| sow-baseline-r8-candidate-run2.json | fe946c14ce8d00a5d589343b0031d985909e2b547d5bed91368cc7a9ef225be7 |

- **The digests differ:** defect 15.
- **Contents:** 5,264 entries; rule release `sha256:298c73b53a3314e4d5b05c02233fa69ffd3cf58e679904d476713a874532503e`; canonical_rev 17.
- **States:** validated 3,337, legacy-accepted 1,758, needs-reconciliation 169. Under projects/*/sow/: 4,467 entries (3,013, 1,395 and 59).
- **Owners:** none set, as designed. The list is repro/baseline-needs-reconciliation.tsv. Of the 169:
  - 50 n-collision, 11 predecessor, 4 ruling-collision, and 2 of the `*-ambiguous-stream-n` kind;
  - 103 that carry only `binds-ambiguous`: defect 17.

**Check on the real corpus: refused.** It ends `authority.json_invalid` (exit 2) under any TMPDIR: defect 16.

**Negative cases** (repro/baseline-negative-cases.txt), on a reset 66-file scratch copy (claude-md plus four streams), with an owners file. The unchanged control passes (exit 0), and every case refuses:

| Case | Result |
|---|---|
| New finding (`requested_by` removed) | exit 1, `requested_by-missing` |
| Same code, changed message (claim renamed) | exit 1, `hint-missing-gate` |
| Increased multiplicity (a second gateless claim) | exit 1 |
| Missing source (file deleted) | exit 1, `baseline-source-missing` |
| Ownerless identity entry | exit 1, `baseline-owner-required` |
| Wrong digest | exit 2, `baseline.reviewed_digest_required_or_mismatch` |
| Changed rule release | exit 2, `baseline.rule_release_mismatch` |

**The corpus is unchanged:** sha256 of all 43,060 files under projects/ is identical before and after (manifest 6183da5b…), and `git status` is empty.

## 6. Work registry v1 to v2 migration

Repro: repro/zz_migrate_v1_test.go.txt and repro/sqlite-migration-v1-to-v2.txt.
- **Setup:** R7 (26a08806) created a v1 registry and ran identity sync, project registration and three createSOW operations: 5 events, 5 operations. The folder was copied, and R8 opened the copy.
- **Migration:** user_version goes from 1 to 2, and the counts stay at 5 and 5.
- **Replay:** all three operation IDs replay results identical to R7's. The same ID with a different payload is refused.
- **New work:** one new operation gives 6 operations, and its events are added.
- **The triggers:** `UPDATE events`, `DELETE FROM events`, `UPDATE operations` and `DELETE FROM operations` all refuse with `work.append_only`.
- **Nothing breaks:** no code path updates `events` or `operations`. The UPDATEs touch only `records` and `counters`.
- **Not tested here:** reopening a v2 registry whose guards were removed. The council's test covers it.

## 7. Q1: the council's relay-ownership-review.md against the Architect's relay decision

**Agreed:**
- posts and per-recipient inbox, acknowledgement and answer state are communication state, and go to Messenger;
- Runtime keeps endpoint binding and generations, `principal-authority.json` until zeoconnect, `reconciles/`, and execution attempt and outcome proof;
- the first package covers records and history only;
- Runtime writes its own consumer from published fixtures, never a copy of Messenger's implementation;
- any migration takes a snapshot, keeps identities, receipts, generations and unknown outcomes, has no dual writer and deletes nothing automatically.

**Gaps in the decision,** which the council asks the Architect to rule record by record:
1. `messages/*.json` of kinds other than `message`: local queue records, transport state, delivery leases, attempt counters and unknown outcomes.
2. `dead-letter/*.json`.
3. How `kind=message` records split between consumption state (Messenger) and execution generation (Runtime), without dual writers.

**A point the decision did not state:** Runtime's store is authoritative today, not a replica of Messenger. Nothing can be rebuilt from Messenger, so the move is a migration, never a resync or a delete-and-recopy.

## 8. Defects

14. **Low: the predecessor stream comparison is case-sensitive.**
    - Where: HEAD fe5400d3, internal/corpus/context_rules.go `gradeGenerated` compares `ResolvedStream(...)` exactly. `ResolvedStream` returns the raw `sow:` value. lint.go:249 matches `sow:` against the filename with `EqualFold`.
    - Reproducer: `cd <org main 6f118c74> && zeo lint --json projects/zero-employee/sow/master/GOV-MASTER-SOW-23-two-dead-pointers-one-stale-block-one-fixed-finding.md`. Its `predecessor: GOV-MASTER-SOW-22-…` exists in the same folder, but SOW-22 declares `sow: GOV-MASTER` and SOW-23 declares `sow: gov-master`.
    - Expected: PASS, the same stream. Actual: FAIL, `predecessor belongs to an absent or foreign stream`.
    - Scope: the only case-mixed folder in the corpus (20 `gov-master`, 3 `GOV-MASTER`), and the only R7 PASS that becomes FAIL. Collision keys built on `ResolvedStream` split that folder the same way.
    - Fix: compare stream identity case-insensitively everywhere, or normalise it once in `ResolvedStream`.
15. **High, blocks baseline use: baseline findings are not deterministic.**
    - Where: the JSON Schema finding message (the Rev 18 base schema path) lists its errors in a varying order and embeds `file:///<TMPDIR>/base.json#`.
    - Reproducer 1: generate twice on the real corpus with the same TMPDIR. The digests are f12ba44d and fe946c14; the diff is one message, in `projects/zero-employee/evidence/runtime-canary1/UNFILED-MASTER-HANDOVER-ORIGINAL-BYTES-2026-09-05.md`.
    - Reproducer 2: on a copy holding only that file, check against one baseline. With the same TMPDIR it passed 2 of 5 times; with a different TMPDIR it passed 0 of 2 (repro/baseline-nondeterminism.txt).
    - Expected: the same inputs and rule release give the same bytes and the same verdict. Actual: random failure, and a dependence on the machine's temporary folder. `check` compares message text, so CI pinned to a reviewed digest would fail at random.
    - Fix: sort the schema errors, and strip or replace the schema URI in messages, or record the error codes rather than library text. Add a test that generates twice and under two TMPDIRs, and requires identical bytes.
16. **High, blocks baseline use: `baseline check` cannot read the real corpus's baseline.**
    - Where: internal/corpus/baseline.go `CheckBaseline` decodes with `authorityjson.Decode`, capped at `MaxBytes = 1 << 20` (internal/authorityjson/decode.go:16). The real baseline is 2,648,962 bytes.
    - Reproducer: `zeo baseline check --root <org> --file sow-baseline-r8-candidate-run1.json --sha256 sha256:f12ba44d…`, which gives `authority.json_invalid`, exit 2 (repro/baseline-check-tmpdir.txt). The 66-file copy, at 39,940 bytes, checks normally.
    - Expected: check reads a baseline of the corpus it was built for. Actual: it always refuses, so `make verify` with the SOW_* settings would always fail.
    - Fix: a bounded decoder with an explicit limit sized for the corpus (the strict rules otherwise unchanged), or a streamed or split format. Test with a baseline above 1 MiB.
17. **Low: "ambiguous" anywhere in a finding code makes the entry an identity problem.**
    - Where: baseline.go `identityFinding` uses `strings.Contains(code, "ambiguous")`.
    - Effect: 103 entries, mostly rulings, whose only such finding is `binds-ambiguous` become needs-reconciliation and each need a named owner. Example: projects/ducktyper/ruling/RULING-004-ruling-structure-design.md, `binds target cannot be resolved unambiguously: master`. That is an unresolved reference, not an identity collision.
    - Expected: only identity codes need reconciliation. Actual: 169 entries need owners, of which about 66 are identity problems.
    - Fix: list the identity codes explicitly. `binds-ambiguous` stays a legacy-accepted finding unless the Architect rules otherwise.

**Also routed, not R8's:** the runtimecutover flake (§2), to its owner.

## 9. What this means, and next steps

| Step | What | Who |
|---|---|---|
| A | Done: provenance, canonical replay, two gate runs (the second green), defects 10 to 13 confirmed fixed, the real-corpus lint and collision comparison, baseline generation, check and negative cases, the registry migration on a copy, and the Q1 comparison. | Architect |
| B | Send defects 14 to 17. The council has not seen pack v2 or Rev 18 v4: resend v2's decision, addendum and package draft with the R8 answer, and confirm that Do 342 (v4) went. | Architect drafts; operator sends |
| C | Rule the three Q1 gaps (§7) record by record, as an addendum to the relay decision. | Architect |
| D | **The install hold stays.** The code fixes are sound and the gate is green on run 2. But the baseline gate this return adds does not work on the real corpus (16), and is not deterministic (15). Configuring org CI with it would fail always, or at random. Re-pin the users-install and step B scripts only on the head that fixes 15 and 16, with a green gate, and then the operator's go. | Council, then Architect |
| E | Do not file or pin a baseline yet. After 15 to 17 are fixed: regenerate twice, compare bytes, assign owners for the identity entries, review, and file in org records with its sha256. | Architect, after the fix |

**Commits:** none in any real repository.
