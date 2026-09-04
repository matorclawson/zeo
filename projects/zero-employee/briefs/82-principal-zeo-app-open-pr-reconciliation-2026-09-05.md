---
genre: principal-recon
project: zero-employee
scope: "zeo-app:open-pr-reconciliation; zeo-runtime:managed-actor-lifecycle; delivery:protected-main"
created: 2026-09-05
updated: 2026-09-05
status: HELD
authority: "Principal zap1 reconciliation under the Operator's Principal-only pause. This brief records verified disposition and requests Operator review; it authorizes no self-review, self-merge, branch deletion, workflow rotation, release, or new product work."
correlation_id: corr_zeo_app_open_pr_reconciliation_20260905
org_ground: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
work_main_ground: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
app_consolidation_pr: 52
app_consolidation_head: 4db7a378cb0609b6d93120d53035e8669ecbb5c6
runtime_lifecycle_pr: 51
runtime_lifecycle_head: 5656fe296f7a1715cafeb2b1e4bcbe9a17b5bc5c
supersedes: "none; first durable reconciliation of work-repository PRs 40, 43, 46, 47, 50 and 51"
---

# Principal recon — reconcile the ZEO app open-PR stack before further work

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome

The five open pull requests remaining after the Operator approved PR 50 were not five
independent merge candidates. Four were a stale, stacked ZEO app lineage; one was an
independent runtime lifecycle change. The app lineage is now reconciled onto one fresh
`main`-based integration candidate, and the obsolete review surfaces are closed without
deleting their branches or commits.

The work-repository queue now contains exactly two open pull requests:

| PR | Exact reviewed head | Purpose | Remote gates | Current hold |
|---|---|---|---|---|
| [#51](https://github.com/rodriveracom/zero-employee/pull/51) | `5656fe296f7a1715cafeb2b1e4bcbe9a17b5bc5c` | Managed actor lifecycle and rotation controller | `python`, `zeo`, `go`, `macos-unit1` all success; deep governance skipped by path | Review required |
| [#52](https://github.com/rodriveracom/zero-employee/pull/52) | `4db7a378cb0609b6d93120d53035e8669ecbb5c6` | Consolidated ZEO app stack on current `main` | `python`, `zeo`, `go`, `macos-unit1` all success; deep governance skipped by path | Review required |

No further product implementation should begin until the Operator reviews and integrates
these two candidates, then a Principal verifies protected `main` contains both exact heads
and the open work-repository PR set is empty.

## 1. Authority and safety boundary

The Operator paused Master and Sparring operation while org workflows are refactored and
directed Principals to own their projects and leave a durable record. This reconciliation:

- did not contact, rotate or act through a Master or Sparring;
- did not modify the shared dirty org checkout;
- did not modify or clean another Principal's lifecycle worktree after concurrent activity
  was observed;
- does not treat approval of PR 50 as approval of any other head;
- does not self-review or self-merge the final protected-trunk candidates; and
- preserves every excluded branch and exact commit so cleanup is reversible.

## 2. Initial five-PR ground

Immediately after PR 50 was merged into its feature branch, the work repository exposed:

| PR | Exact head observed | Base | Finding |
|---|---|---|---|
| #40 | `9e79062b21779cf5b9c06a2d17de0269fe89824e` | `main` | M0 topology; draft and behind `main` |
| #43 | `dce8a3d414363e5006fa49f4000193732d577607` | PR 40 branch | playtest.2 candidate; stacked and not independently mergeable |
| #46 | `28d2e2334e3aaad61b5da82cec268a38a569bfe0` | PR 43 branch | VQ-1; stacked and not independently mergeable |
| #47 | `af435d78fb29a135a8e737507666c2a320caa40f` | PR 46 branch | VS0 substrate skeleton; stacked and incomplete as a user outcome |
| #51 | initially `a59ef76...`, now `5656fe296f7a1715cafeb2b1e4bcbe9a17b5bc5c` | `main` | independent runtime lifecycle work |

PR 50 itself was merged by the Operator at merge commit
`8d60da430fce0a4f2287f42a04019822d418097d` into
`stream/zeo-app-signing-notarization/sow-01`, not protected `main`. Its microphone-fix
head is `a9f30c144f1f4f552caec6aa0a4b767129f2dfca`.

## 3. Exact-head verification

Dedicated detached worktrees were created for PRs 40, 43, 46, 47 and 51. The bytes, not
their summaries, produced these results:

- **PR 40:** `make verify` passed. `make verify-app` returned its declared
  `NOT_IMPLEMENTED` result because this commit establishes topology only.
- **PR 43:** serial `make verify` passed with 1,078 Python tests passing, one structural
  skip and all Go tests passing. Its app gate is not wired at this head, so it is not an
  independent delivery candidate.
- **PR 46:** serial `make verify` and `make verify-app` passed, including all 14 voice
  command cases and a native app build.
- **PR 47:** serial `make verify` and `make verify-app` passed, including 14 voice cases,
  four model-pack digest cases, corrupted-byte refusal, helper kill-and-survive isolation
  and a native app build.
- **PR 51:** the initially observed remote head failed only because public runtime paths
  changed without a current-diff release fragment. The remote branch subsequently gained
  the release fragment and two admission fences. At current head
  `5656fe296f7a1715cafeb2b1e4bcbe9a17b5bc5c`, every required remote check passes.

The first parallel execution of several full suites produced timing failures in runtime
tests. Serial reruns passed. That is evidence of a contention-sensitive test instrument,
not evidence that the corresponding app commits failed; the serial results are recorded
explicitly so a future reviewer does not misread the first red or silently ignore it.

## 4. Reconciliation decision

### 4.1 Admitted app lineage

PR 52 was built from work-repository `main` at
`df65d83fce9963d8e9d32fb9e6f77a3a569ef74e`, then merged with the Operator-approved
signing/microphone branch. Its remote exact head is
`4db7a378cb0609b6d93120d53035e8669ecbb5c6`.

Remote containment was verified:

- PR 40 head `9e79062b21779cf5b9c06a2d17de0269fe89824e` is an ancestor;
- PR 46 head `28d2e2334e3aaad61b5da82cec268a38a569bfe0` is an ancestor;
- PR 50 microphone head `a9f30c144f1f4f552caec6aa0a4b767129f2dfca` is an ancestor; and
- PR 43 head `dce8a3d414363e5006fa49f4000193732d577607` has the same Git tree as included commit
  `b35552dc1307de62d199c21c82c1f8a1b7fcf495`, so its payload is byte-preserved even
  though its historical commit is not an ancestor.

Two small repairs were added on the consolidation branch:

1. inherited terminal blank lines that made `git diff --check` fail were removed; and
2. a Git 2.55 date-parser regression in `tests/test_digest_item4.py` was repaired by using
   an explicit RFC 3339 timestamp. An A/A probe showed `--since=1970-01-01` returned no
   commit while `--since=1970-01-01T00:00:00Z` and `--since=@0` returned the expected
   commit. The focused test then passed twice.

At the exact PR 52 head, local `git diff --check`, `make verify` and `make verify-app`
passed; 1,083 Python tests passed with one structural skip, all Go tests passed, 14 voice
cases passed, and the native app built and passed strict signature verification. The
remote required checks independently pass at the same head.

### 4.2 Preserved but not admitted: VS0

PR 47 was closed as an obsolete merge surface, but its exact source remains remotely
preserved at branch `stream/zeo-app-vs0/sow-01`, commit
`af435d78fb29a135a8e737507666c2a320caa40f`.

It was intentionally not included in PR 52. Its tests prove a useful model-pack and XPC
substrate skeleton, but it does not contain NeuTTS weights, an embedded decoder or
generated speech. It also contains documentation and assumptions from the earlier
ad-hoc-signing state, and its helper trust requirement is not yet bound or consumed.
Admitting those 1,137 lines now would make the protected tree look closer to the promised
local-voice outcome without making that outcome work. The correct next step after queue
cleanup is a fresh implementation against current signed bytes, using PR 47 as preserved
evidence rather than merging the scaffold wholesale.

## 5. Closed PR disposition

The following PRs were closed with explanatory comments after preservation was proved:

- **#40:** superseded by PR 52; exact head contained.
- **#43:** superseded by PR 52; tree byte-identical to the included playtest commit.
- **#46:** superseded by PR 52; exact VQ-1 head contained.
- **#47:** superseded as a merge surface; exact source preserved remotely but deliberately
  deferred for the reasons in §4.2.

No branch was deleted. “Closed” therefore means the stale review surface was retired; it
does not mean evidence or implementation bytes were erased.

## 6. Current hold and resumption check

This brief rests in `HELD` because protected-main integration still requires Operator
review. The bounded resumption sequence is:

1. Operator reviews and merges PR 51 at exact head
   `5656fe296f7a1715cafeb2b1e4bcbe9a17b5bc5c`.
2. Operator reviews and merges PR 52 at exact head
   `4db7a378cb0609b6d93120d53035e8669ecbb5c6`.
3. Principal fetches protected `main`, proves both accepted heads are contained, runs the
   repository gates on the integrated result and enumerates open PRs again.
4. Only after that result is green and the queue is empty may new app implementation
   resume: repair the microphone permission experience, propagate the ZEO identity and
   polished ephemeral visual language, then implement the NeuTTS/llama.cpp path from a
   fresh current-main branch.

If either head changes before merge, its present green and this reconciliation decision
do not travel; re-verification is required at the new exact head.

## 7. Workspace record

- Clean org worktree used for this record:
  `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zap1-zeo-app-pr-reconciliation`
- Clean work-repository consolidation worktree:
  `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-app-pr-reconciliation`
- Final remote app branch:
  `principal/zap1/zeo-app-main-consolidation-20260904`
- A local experimental branch containing the attempted VS0 combination remains unpushed;
  it is not evidence and must not be mistaken for the integration candidate.
- The shared org checkout and the lifecycle Principal's dirty worktree were left untouched.
