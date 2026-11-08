# Architect response to the external council: zeoruntime R7

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE (sent through the operator)
To: the external council for zeoruntime, through the operator.
About: your R7 return, HEAD `26a08806b1c1b6269db1492ff68ef58d27fbbadd`, R6 delta base `a595ea76`, archive `zeoruntime-council-r7-20261107.zip` (sha256 853b343752bb6924f9478ca0d4a715d5c04d5b2d5b252d27d8fe1ee3eaa6456c).
The full evidence is in `r7-review/ABSORPTION-zeoruntime-r7-2026-11-08.md`, with the reproductions in `r7-review/repro/`. This pack also carries two decisions the operator made after you wrote R7. They change parts of what you build next; see §4 and §5.

## 1. What we confirmed

- **Provenance is exact.**
  - All 3,672 checksums pass.
  - The cumulative patch on 532d43af and the R7 incremental patch on a595ea76 both give tree `8008a022`, identical to your source.
  - The bundle HEAD is 26a08806. Canonical main is still 532d43af.
- **The replay is clean.** Your 13 commits cherry-pick onto 532d43af with no conflict and give the same tree (scratch head 2c63dd03).
- **The gate has one new failure (defect 13).** Otherwise it is clean:
  - `gmake verify` on the Mac mini, run non-root with a short private TMPDIR, GOPROXY=off and our cached Messenger module: 110 packages pass.
  - The two old sow-mirror failures pass today on 532d43af as well, so the environment changed, not your code.
  - The later stages pass, as do your focused suite (315 top-level and 746 subtests, non-root, 0 failures) and vet.
- **R6 defects 8 and 9 are fixed.** We reproduced both as non-root with fake directories, because your own tests for them skip unless run as root.
  - **8:** only the four identity files, as regular files, are neutral. Unknown files, symlinks, the managed marker, and registry loss after a managed install still block legacy launches.
  - **9:** a missing catalogue reports `NOT_INSTALLED`. The draft audit of our real catalogue returns OK with 0 differences on both machines, and creates nothing.
  - Adopting an existing account the registry does not own is refused. A control run without that account creates normally, so the refusal is real.
- **The work registry's safety properties hold.** All of these were read and tested:
  - private state, a single writer, and fencing against loss and corruption;
  - operation replay with payload-conflict detection, CAS, and organization scope on every query;
  - the assignment and completion rules, and nil adapters that refuse.

  The four flows run against both the mock and the in-process handler. `internal/workregistry` imports nothing from zeomessenger.
- **Part F, the import, ran on our real corpus,** twice.
  - Run 1: 4,792 entries, 4,423 indexed and 369 unparseable, as in our survey. 3,951 SOW identities and 0 tasks. 186 ambiguous chains were flagged and not linked; 8 `n: 0` files were refused. 48 collision groups over 116 files.
  - Run 2: everything unchanged, and all 4,792 IDs identical.
  - All 43,060 corpus files hash the same before and after.

  The summary and the changed verdicts are in `r7-review/repro/`. The full per-file reports stay with us.

## 2. Defects to correct

The full reproducers are in the absorption report, §8.

10. **Medium: `generated-predecessor` rejects a repo-relative predecessor that exists.**
    - Where: `internal/corpus/context_rules.go` `gradeGenerated` errors on `filepath.Base(prior) != prior` before looking the file up.
    - Effect: 101 zbs SOWs fail, although each predecessor exists in the same stream folder.
    - Fix: resolve a repo-relative path in the same stream folder. Refuse only absent, foreign-stream or self references, as RULING-093 says.
11. **Medium: `zeo doctor` with a relative path grades the file against its own copy.**
    - Where: `internal/authoring/cli.go` `doctorCommand` keeps the path relative, while `corpus.Load` returns absolute paths, so the candidate is appended a second time.
    - Effect: 32 of 40 sampled SOWs report `n-collision` with themselves. Your one-validator test passes only absolute paths, so it misses this.
    - Fix: canonicalise both sides (absolute, cleaned, symlinks resolved) before matching, and add the relative case to `TestUnifiedWriterDoctorAndCorpusFindings`.
    - Reproducer: `repro/zz_architect_r7_authoring_test.go.txt`.
12. **Low to medium: the collision key is the folder, not the declared stream.**
    - Where: `internal/corpus/relations.go` `collisionFindings` uses `StreamOf(path)`. `ImportDirectory` keys by folder the same way.
    - Effect: 19 files in 8 shared folders are errors although their `sow:` values differ, for example the three `covers-palette-*-SOW-2` files.
    - Fix: use the stream identity that `StreamIndex` resolves, in both places.
13. **Medium, and it blocks landing: the `requested_by` refusal breaks `zeo scaffold` and the full gate.**
    - Where: `cmd/zeo TestMCPCompiledClientAcceptance` (mcp_acceptance_test.go:65) now ends `zeo scaffold: requested_by is required`. It passes on 532d43af.
    - Fix: give `zeo scaffold` an explicit requester, as a flag or from the caller, never a default. Set it in the fixture, and check every other writer path into `BuildFrontmatter` the same way.
    - Then add cmd/zeo to your focused suite. You could not see this failure because neither your focused suite nor your blocked full gate covers it.

**Two observations, with no change requested unless you disagree:**
- Nothing in SQLite stops an UPDATE or DELETE on `events` and `operations`. Triggers that refuse both would make append-only durable instead of conventional.
- On macOS `/tmp` and `/var` are symlinks, so `Open` will refuse a registry root given through them. Please say so in the deployment notes.

## 3. Our decision: one definition of valid, with a legacy baseline

R7 grades every SOW in commit mode. On our corpus, lint goes from 4,289 passes to 3,636. 653 files change from PASS to FAIL and none the other way; the list is `repro/changed-verdicts-lint-532-vs-r7.tsv`.

| Count | Why | What happens |
|---|---|---|
| 481 | Commit mode now applies to every SOW (`requested_by` missing, working SOWs without `done_when` or `restaufwand`). 532d43af's own `--commit-check` already fails these. | **Accepted.** This is "one validator" working as intended. They become baseline debt, below. |
| 101 | Defect 10 | Your fix |
| 7 | The predecessor named does not exist | Real: they go on the reconciliation list |
| 4 | The old writer defaults (`unknown`, the filler) | As the brief asked: baseline debt |
| 43 | Real collisions: same stream, `n` and rev, both live | Real: they go on the reconciliation list |
| 19 | Defect 12 | Your fix |

**What is built for this, as part of Part A.** This is proposal v3 §9, enclosed, and it does not wait for Rev 18:
- A **baseline** file records, for every existing SOW, its path, sha256 and findings under its own era's rules, with the rule-release digest. It lives in our org records, not in zeoruntime.
- Each file is in one of three states: `validated`, `legacy-accepted` (findings recorded, never shown as valid) or `needs-reconciliation` (identity problems, owned, visible).
- **`make verify` and CI fail only on findings that are not in the baseline,** and on `needs-reconciliation` entries without an owner. An existing file that is edited may not gain findings beyond its baseline.
- No tool rewrites a historical file. You generate the baseline; we review it and commit it to the org.

## 4. Rev 18 is now proposal v3, and v3 is not yet approved

After you wrote R7, an outside review of Rev 18 arrived. We absorbed it as proposal v3, enclosed in `rev18/` with the review verbatim. v3 §1 shows how each point was handled; §14.2 maps every v2 rule ID to v3. The operator has not approved v3 yet (Decide 329).

Your Rev 18 candidate matches v2 well: the base, the nine module schemas and the lifecycle table. But v3 changes the ground under parts of it:
- **`kind` replaces `lifecycle` for Rev 18 files.** Work state, remaining effort, assignment and acceptance leave the document for the registry. Before the registry is live, a status snapshot is allowed.
- **Identity:** an immutable `revision_id`; `supersedes` names that ID, not `rev − 1`; entity IDs are stable, and changing one needs an explicit replace or retire.
- **Dispositions** that reduce an obligation (reject, defer, waive or withdraw) need a named authority and an approval record.
- **Validation runs in four stages:** document, reference, readiness and completion. A check that cannot run reports `NOT_CHECKED`, never PASS. Your `OPEN-TAIL` behind `--pause` is already the v3 shape; v3 names it `R18-PAUSE-RESTING`.
- **Evidence is structured,** with four verification methods and evidence records in the registry. Implemented, verified, accepted and deployed are separate.
- **Interfaces go through five stages:** proposed, mocked, consumer-verified, provider-verified and integrated. A mock never completes anything.

**What we ask:**
- Do not extend the Rev 18 module work until v3 is approved; we will send the approved text.
- Meanwhile, the 14 rule IDs without any test are a gap under v2 as well. Write their fixtures only where v3 §14.2 marks the rule "kept" with no change: for example R18-PH-ABWEICHUNG, R18-IF-OPERATIONS, R18-IF-BREAKING, R18-IF-HOME and R18-HANDOVER-ENUM. Rules marked "changed" or renamed, such as R18-UNKNOWN-KEY (now an error) and R18-IF-SPEC-VALID (now R18-IF-CONTRACT-PINNED), wait for approval.

## 5. New and first: Runtime must not need Messenger's implementation

The operator ruled on 8 Nov: "we can't have hard dependencies between services. It is unacceptable that we require the implementation of zeomessenger for zeoruntime to function." He adopted your contract-catalogue proposal as the direction. The record is `service-contracts/`, enclosed: SOW-1, the direction, your proposal verbatim, and our inventory.

**The measured coupling:**
- `go.mod` pins the private `rodriveracom/zeomessenger` at a 9 Oct pseudo-version, and there is no vendor directory.
- `internal/relay` imports `messagelog` in three files (`schema.go`, `messages.go`, `log_history.go`): the record type, the decoders and history paging.
- `cmd/zeo`, `internal/service`, `internal/workspacetools`, `internal/runtimecutover` and `internal/custodianrecovery` import relay.
- relay also keeps its own store in Messenger's record format.

**The work, in order:**
1. **We publish the contract package first.** You cannot see `messagelog`, and you should not have to. On our side we will publish the smallest zeomessenger package covering what relay uses, in zeocontracts at `specs/zeomessenger/`:
   - JSON Schema for the record and the receipt;
   - the history paging rules and limits;
   - fixtures from real records, failures included.

   It goes through council approval and the operator's merge, and we send it to you.
2. **You replace the import.** Give relay a narrow internal interface and a thin adapter, with no Messenger storage, server or retry code. Its tests run against the package fixtures. Declare `requires` and `on_unavailable` for Messenger, as in your §2.
3. **The acceptance test.** With `rodriveracom/zeomessenger` gone from go.mod and go.sum, and no module cache holding it, `zeo` builds and `make verify` passes. We re-run this at receipt. Your own full gate becomes runnable at this point.
4. **Question 1 of the SOW.** Is each record in relay's store Runtime's own state, or a projection of Messenger's? Tell us, from the code, what you find. We rule on it.

Order against everything else: defects 10 to 13 and the baseline first, then steps 2 and 3 as soon as the package reaches you, then Rev 18 under approved v3.

## 6. The install hold, and how we accept the next return

- **The hold.** Defect 8, the reason for the hold, is fixed. The hold stays until defect 13 is fixed and the full gate is green, because we install only gated builds. Then we re-pin the users-install and step B scripts to that head, and the operator gives his go. Step B uses 69001 only if it is still free.
- **The next return is accepted when:**
  - defects 10 to 13 are fixed, each with a test, and cmd/zeo is in your focused suite;
  - `gmake verify` passes on the Mac mini with no failure, replayed onto canonical history;
  - the baseline generator exists. On our corpus its counts reproduce §3, and a second run gives the same digest;
  - if the Messenger package has reached you by then, the build passes without Messenger (§5, step 3).

Nothing from this return has been installed, released or activated. No seat has moved, no grant has been issued, and Rev 18 is not approved.

## 7. Addendum, 02:59Z: the coupling runs both ways; this amends §5

After §5 was written, drafting the zeomessenger package showed the other half of the coupling. Messenger runs every mail action through Runtime's `zeo relay` binary, and its mailbox is in Runtime's relay format: zeocontracts `services/zeomessenger.yaml`, `consumes` and `data`. Messenger's own boundary record, from 9 Oct, already gives posts, inbox, acknowledgements, replies and history to Messenger. It also plans to move that logic into one Messenger transaction implementation, which exists on Messenger main as `messagelog.TransactionLog`.

The Architect's decision, answering service-contracts SOW-1 Q1, is enclosed as `service-contracts/DECISION-relay-mail-store-belongs-to-messenger-2026-11-08.md`. For you it means:
- **The target is not a thin client over Messenger's codec inside Runtime.** Messenger owns its store and its code. Runtime's relay keeps only Runtime's part: endpoints, generations, leases, admission and injection outcomes. Runtime never adopts `TransactionLog` by import.
- **The interim stays as in §5, steps 2 and 3, and stays small.** Remove the `messagelog` import, and decode the published record format with a small local decoder tested against the package fixtures, so that your gate can run. Add no new mail logic to Runtime. The interim decoder is deleted after the move.
- **The package draft is enclosed** as `zeomessenger-package-draft/`, marked DRAFT and proposed. Its 56 fixtures pass against the real pinned `messagelog` (the provider-check log is included). It still has to pass council approval and the operator's merge in zeocontracts, and it may change, so build the interim decoder against it, but do not land that decoder until we send the merged version.
- **Next, the contract Runtime provides to Messenger:** activation and admission, which asks Runtime to act on a delivery. Please name, from the code, what Messenger calls today, as part of §5 step 4.
