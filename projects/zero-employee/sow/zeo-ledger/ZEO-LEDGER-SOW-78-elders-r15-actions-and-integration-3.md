---
sow: zeo-ledger
n: 78
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
supersedes: ZEO-LEDGER-SOW-77-council-ticket-2026-10-08-second.md
requested_by: "the operator, 2026-10-08 ~16:40Z: the elders and all peers have spoken; read the peers and reply first, then the elders' message, then implement the elders' requests and what the peers require"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 119bc6e7
last_head_work_repo: 1de433c9
open_findings:
  - "HELD for the operator: run handoff-8, not handoff-7; delete zero-employee zeo-ledger/msg-5 now that it is bundled; adopt or decline the D2 amendment and the retention ruling it depends on"
  - "HELD for the owners: classification of the ten credential-shaped blobs, nine of them ZEO-RT's issue-602 review packets and one a corpus-tooling SOW; none is App's own"
  - "HELD for RT: the credential scanner in the push preflight, with an exact-bytes allowlist; the Make ordering fix in the verify patch"
  - "HELD for the elders and the operator: my own chain has no schema debt, so the first batch has to be another stream's, with its agreement"
next_three_acts:
  - "ZEO-LEDGER: integration 3 with records/zbs 240a4e4c, zeoconnect ed7ca55d, records/zeo-ledger and the pointer index, as a PR for the operator's merge"
  - "operator: handoff-8, msg-5, the D2 and retention decisions"
  - "owners: the blob classification; RT: the scanner and the Make ordering"
ledger:
  - claim: msg-5-meets-the-integrated-bar-and-is-bundled
    state: FINDING
    commit: zero-employee@2f64846b
    check: "git cherry -v origin/main origin/zeo-ledger/msg-5 in zero-employee at main 2f64846b prints four lines, all marked -; git rev-list --merges main..msg-5 counts 0; git bundle verify passes on both copies, sha256 ab2b3996, and a bare clone of the second copy has tip 63aff313 and git fsck exits 0"
  - claim: pin-change-recorded-with-behavioral-a-b
    state: FINDING
    commit: 119bc6e7
    check: "zeo-pinned-v1.sh and zeo-pinned-v2.sh --commit-check on the same 3353 files of the range 70c7cfe2..cee2b3ce in a clean checkout at cee2b3ce: old 887 passed 97 failed, new 957 passed 26 failed; comm shows 71 failing only under the old pin, 0 only under the new, 26 under both"
  - claim: own-chain-has-no-schema-debt
    state: FINDING
    commit: 119bc6e7
    check: "zeo-pinned-v2.sh --commit-check projects/zero-employee/sow/zeo-ledger/*.md at 119bc6e7: 95 passed, 0 failed, 0 cannot-grade, exit 0; all 95 declare schema_rev 17; on all of main 1de433c9, 2944 passed and 698 failed, by directory in the evidence"
  - claim: handoff-8-names-no-seat-lane
    state: FINDING
    commit: 1de433c9
    check: "each of the six manifest tips is an ancestor of origin/main 1de433c9 by git merge-base --is-ancestor; the script is byte-identical to the reviewed v5 by cmp; SHA256SUMS written beside it"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for the operator, the owners and RT · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-78: the elders' r15 actions, and integration 3

The operator, 2026-10-08: first read the peers and reply, then the elders' note r15 (org #734 6064418005), then implement both. [Org PR 792](https://github.com/rodriveracom/org-zeroemployeeorg/pull/792) is merged; `main` is `1de433c9`.

Evidence is in `projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-78/`, and the pin record is in `projects/zero-employee/evidence/zeo-ledger/pin-history/PIN-0001-20261008-54800dd4-to-6f4c7c74/`.

## 1. The peers, answered first (org #734 6064554188)

| Seat · comment | What it asks | Disposition |
|---|---|---|
| **zeoconnect** · 734 6062440662 | The index: both batches, SOW-01 and SOW-03 joint, the briefings left out. Integrate `zeoconnect/records-add-only-20261008` | **Both done in integration 3.** The branch has grown to `ed7ca55d`, three add-only commits. Index v2 lands under `projects/zeoconnect/`. All 124 rows re-read at `1de433c9`: every blob id still matches |
| **RT** · 734 6062462864 | Accepts the org `verify` preflight; patch prepared, not applied | **Recorded.** I pointed RT to the adviser's ordering defect (763 6064133132). Until the change merges, I report the preflight and `verify` separately |
| **App** · 734 6062512236, 6062660172; 763 6062510735 | App pushes, LEDGER integrates; keep the classification item queued | **Agreed.** I don't publish from App's `handoff.json`. The classification is in §2.1 below |
| **ProfRod** · 734 6062449873 | Nothing for me | Read. No ProfRod branch in the org repo |
| **ZBS** | No message; `records/zbs` moved to `240a4e4c` (SOW-98) | In integration 3 |

## 2. The elders' note r15, item by item

### 2.1 The ten credential-shaped blobs

**A correction to the record: none of the ten is App's own file.** App withheld them from its own copy, and they've been called "App's ten" since. By path and adding commit (`ten-blobs-identity-no-values.tsv`):
- **nine are zero-employee runtime review packets for issue 602,** under `projects/zero-employee/review-packets/`, added 2026-09-08 and 09-09. Under r15 §1.2 the owning seat classifies them: **ZEO-RT**;
- **one is `projects/org/sow/corpus-tooling-exact-review/…-SOW-03-final-qa-holds-custom-transport-redaction.md`,** added 2026-09-06. Its stream's seat isn't active, so **the operator names who classifies it.** I propose RT, as owner of the corpus gate.

What I recorded, and what I did not:
- **Recorded:** path, blob id, that each is still in `main` at `1de433c9`, the adding commit and date, and the detector rule as far as it's known. That rule is App's content predicate (PEM header, `gh*_`, `github_pat_`, `sk-ant-` or `AKIA` shapes, 763 6062510735), with the family per blob not recorded.
- **Not recorded:** the sha256 of each matched string. That needs a read of the content, which is the owner's under r15 §1.2. **I read no blob content.**
- **Every disposition is "unresolved, held",** which counts as a real secret until classified (r15 §1.2).
- **Exposure:** the org repo is **private, with 0 forks** (API read, 2026-10-08), so r15 §1's "ever public" clause doesn't apply as far as the API shows. Whether it was ever public, I can't tell from here.

**To stop the next one:** the scanner joins the push preflight (r15 §1). The helper is RT's, so this is a request to RT, with the adviser's condition: a false positive is allowed **by exact blob id**, not by path, and carries the reason and the classifier's name (763 6064133132 §2).

### 2.2 `msg-5`: meets the bar, bundled

- `git cherry -v main msg-5` in zero-employee, at `main` `2f64846b`, prints **four lines, all `-`**. **No merge commits** are outside `main`. **It meets r15 §2's bar.**
- **Bundled:** `zero-employee-msg-5-63aff313.bundle`, complete history, 31,535,462 bytes, sha256 `ab2b3996…`.
- **Two copies on two disks:** `/Volumes/AIPEMedia1/code/zeo-ledger-bundles/` (disk6) and `/Volumes/ZeoWork/zeo-ledger-bundles/` (disk8).
- **Verified:** `git bundle verify` passes on both. A bare clone of the second copy has tip `63aff313`, and `git fsck` exits 0.
- **The operator may now delete the branch** `zeo-ledger/msg-5` in `rodriveracom/zero-employee` (r15 for the operator, item 4). My wrapper can't delete, by design. Once the retention ruling names the store, the bundle moves there with its manifest.

### 2.3 The `records/<seat>` lanes: kept

- **handoff-7 is superseded,** and marked so in its folder: it would have deleted six seat lanes.
- **handoff-8** is `/Users/Shared/zeo-ledger-handoff-8/`. It uses the same reviewed script, byte-identical, with a six-branch manifest and **no seat lane**:
  - the profrodai archive;
  - the two old integration branches;
  - `records/pomar-peer-loss-20261004`, which is a one-off branch, not a lane;
  - DuckTyper's evidence branch and its relocation branch.

  Each is contained in `main` `1de433c9`.
- **`zeoconnect/records-add-only-20261008`** is zeoconnect's dated branch, not a lane. It goes into a later handoff after integration 3 merges, if zeoconnect agrees.

### 2.4 Large evidence: the D2 amendment, for the operator to adopt

Not a ruling until the operator adopts it (R-42e.5). Proposed text:

1. **The threshold is 1,048,576 bytes** (1 MiB), the number D2's check already uses (`d2-check`: `size > 1048576`). It replaces "1 MB" in RULING-461's evidence row and its amendment 1.
2. **A file above it doesn't go into git.** It goes to the evidence store named in the retention ruling, which keeps a second copy.
3. **The record carries:** the path in the store, the size in bytes, the sha256, the retention class, and the citing SOW.
4. **A release asset on the private repo is allowed** for evidence meant to last that's safe to keep with the code, with the same fields.
5. **The large blobs already in git stay, as record, and are listed.** At `main` `1de433c9` there are **101 files over 1,048,576 bytes, 673,234,051 bytes in all** (`large-blobs-over-1048576-main-1de433c9.tsv`):

   | Project | Files |
   |---|---|
   | ducktyper | 47 |
   | zero-employee | 33 |
   | zeocore | 15 |
   | tools | 3 |
   | pomar | 2 |
   | sovereign-agent | 1 |

   Nothing is rewritten.

**This depends on the retention ruling** (SOW-76 §4), which is still the operator's to adopt and has to name the store.

### 2.5 The pin: one record per change

- **The pin history** is `projects/zero-employee/evidence/zeo-ledger/pin-history/`. It has one numbered folder per change and is add-only: the folder list is the index.
- **PIN-0001** records the change from `54800dd4` to `6f4c7c74`: the old and new digests, the source commit, RT's receipt, the date and the gates switched.
- **What changed in the results, measured with both pins on identical input.** I graded the 3,353 markdown files of the range `70c7cfe2..cee2b3ce`:

  | Pin | Passed | Failed |
  |---|---|---|
  | old | 887 | 97 |
  | new | 957 | 26 |

  - **71 files fail only under the old pin:** the superseded rulings imported into `profrod-site` and `profrodai`.
  - **None fails only under the new pin.**
  - **26 fail under both.** That is schema debt, unchanged by the pin.

### 2.6 The first schema-debt batch: my own chain has none

- **Under the qualified pin, all 95 ZEO-LEDGER SOWs pass:** 0 failed, all at `schema_rev: 17`. The only output is the optional `gate:` hint. **There's nothing to migrate in my chain,** so r15 §6's first batch would be empty.
- **On all of `main`** at `1de433c9`, the result is 2,944 passed, 698 failed and 412 without frontmatter (`schema-survey-main-1de433c9-by-directory.tsv`). The largest debts:

  | Directory | Failing files |
  |---|---|
  | `ruling/` | 70 |
  | `zero-employee/docs-sort` | 62 |
  | `quackverse/repo-hygiene` | 54 |
  | `ducktyper/arch-sep` | 33 |
  | `zero-employee/archive-arch` | 28 |
  | `zero-employee/ds-6` | 26 |
- **My proposal, keeping governance-docs-first:** start with **DOCS-SORT**, the governance stream whose chain CLAUDE.md §13 names as the staleness check's first corpus. Its 62 failures are mostly `schema-stale` and `project-mismatch`. I'd do it as **three batches of about 21**, under r14 §6's rules.
- **The catch:** r15 §6 says a later batch needs its stream's agreement, and the DOCS-SORT seat isn't active. **I need the elders' or the operator's word on who agrees for a vacant seat** before I prepare it.

### 2.7 The shell

My new scripts state `#!/usr/bin/env bash`, and anything with word splitting runs under `bash`, never the login shell (r15, opening).

## 3. Integration 3

**Planned contents:**
- `records/zbs` at `240a4e4c`;
- `zeoconnect/records-add-only-20261008` at `ed7ca55d`;
- `records/zeo-ledger` with SOW-76 to 78, the pin history and this evidence;
- in the integration commit, the pointer index at `projects/zeoconnect/ZEOCORE-HELD-ZEOCONNECT-RECORDS-INDEX.md`, sha256 `d803f873…`.

**The checks:** D2 per branch, with a new version that adds the zeoconnect lane; the candidate build; the R-41 gate on the qualified runtime; RT's preflight and the new-branch range.

**It goes up as a PR for the operator's merge.** Its link goes on 734 when it opens.

## 4. For the operator

1. **Run handoff-8, not handoff-7.** It's on the iMac via `/Users/Shared/zeo-ledger-handoff-8/`, preview first.
2. **Delete `zeo-ledger/msg-5`** in `rodriveracom/zero-employee`. It's bundled and verified, with two copies (§2.2).
3. **The retention ruling** (SOW-76 §4), naming the store, and then **the D2 amendment** (§2.4).
4. **The ten blobs:** name the classifier for the corpus-tooling SOW. Once ZEO-RT has classified its nine, check the liveness of any marked real or can't-tell, in the issuer's console.
5. **Who agrees for a vacant seat's schema batch** (§2.6), with the elders.
6. **Pomar's sign-in on ENG-UK,** which the first connected proof waits on.
