---
sow: asset-additions
project: ducktyper
rev: d
n: 4
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: c
status: FINDING
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/worktrees/assets
branch: feat/asset-additions
last_host: ENG-UK-0006
last_head_sow_repo: bf19435
last_head_work_repo: be004a6d
issue_first: true
ledger:
  - claim: the-profrod-path-does-NOT-EXIST-on-ducktyper-main
    state: FINDING
    commit: ducktyper@be004a6d
    check: "git ls-tree -r --name-only main -- packages/assets/src/assets/profrod | wc -l -> 0. git ls-tree -r --name-only main -- packages/assets/src/assets/rod | wc -l -> 17. So a seat reading ducktyper main sees the PRE-partition tree: 17 old rod sprites, and NO profrod directory at all. profrod-site's BUILD-SOW-1 §2 step 4b instructs copying from packages/assets/src/assets/profrod/ — that instruction is UNEXECUTABLE against main, not merely incomplete."
  - claim: the-variants-are-durable-at-a-pushed-branch-sha
    state: FINDING
    commit: ducktyper@be004a6d
    check: "git rev-parse --short HEAD = be004a6d; git rev-parse --short origin/feat/asset-additions = be004a6d; git log --oneline @{u}..HEAD | wc -l = 0. The SHA is on origin and fetchable. At it: 65 tracked SVGs under packages/assets/src/assets/profrod/, of which 47 match profrod-(act|face)-, and ProfRodTypes.ts declares 60 variant keys."
  - claim: a-branch-sha-satisfies-the-vendor-pattern-no-merge-required
    state: FINDING
    commit: sovereignagents-org@bf19435
    check: "sovereignagents/RULING-091 §3a pins a vendored copy to `proven-at: ducktyper@<sha>` plus a make check-vendor drift gate. It specifies a SHA, not a branch, and nowhere requires the SHA be an ancestor of main. be004a6d is pushed, so it is as durable a pin as any trunk commit. Both destination repos are PRIVATE (RULING-091 A1), so the visibility gate is discharged."
  - claim: the-asset-commits-are-separable-from-the-902-IR-risk
    state: FINDING
    commit: ducktyper@be004a6d
    check: "git log --oneline main..HEAD -- packages/assets/src/assets/profrod packages/assets/src/characters returns exactly TWO commits: 818e9576 (HumanRod registry un-nest) and dedd4810 (47 act/face variants + tree-wide C2PA strip). The 902 disambiguation risk recorded in SOW-2 §C lives in .episode-cache/*.ir.json and content/episodes/902*, neither of which appears in that list — so the asset half is mergeable independently of the ten-branch fixture question."
---

# SOW-4 — the profrod variants are available at a pushed branch SHA; main does not have them

> **Created:** 2026-08-01 · **Status: FINDING / HANDOVER** · supersedes rev-c. Filed at the
> operator's direction because a little Claude on profrod-site needs the latest variants NOW and is
> reading a tree that does not contain them. Cross-org citations qualified. ASCII-only.

## A. THE PROBLEM, MEASURED
The profrod-site build charter tells its executing seat to copy ProfRod SVGs from ducktyper
`packages/assets/src/assets/profrod/`. **On ducktyper `main` that directory does not exist** — main
still carries the pre-partition `assets/rod/` with 17 files. The seat is not seeing "old variants";
it is seeing a path that resolves to nothing, and an adjacent one whose contents were superseded.

## B. THE UNBLOCK — NO MERGE REQUIRED
`RULING-091 §3a` pins a vendored copy to `proven-at: ducktyper@<sha>`. **A SHA is a SHA.** Nothing in
that ruling requires it to be an ancestor of `main`, and `be004a6d` is pushed to
`origin/feat/asset-additions`, so it is exactly as durable a pin as a trunk commit. Both destination
repos are PRIVATE (`RULING-091` A1), so the visibility gate is already discharged.

**The executing seat vendors from the branch SHA today:**

    # fetch the SHA without checking anything out
    git -C <ducktyper-clone> fetch origin feat/asset-additions

    # inventory at the pin
    git -C <ducktyper-clone> ls-tree -r --name-only be004a6d -- packages/assets/src/assets/profrod

    # extract only what the design uses (example)
    git -C <ducktyper-clone> show be004a6d:packages/assets/src/assets/profrod/<file>.svg > <dest>

**What is at the pin:** 65 tracked SVGs, of which **47 are `profrod-act-*` / `profrod-face-*`**; the
registry (`ProfRodTypes.ts` / `ProfRodRegistry.ts` at that SHA) declares **60 variant keys**. Every
vendored file carries `SOURCE:` + `proven-at: ducktyper@be004a6d`, and `make check-vendor` fails on
drift — §3a's standard, unchanged.

**Do not copy all 65.** Charter §2 step 4 stands: copy only variants the design uses; the full set is
~200MB and sa-site's whole repo is 46MB. The registry is a MAPPED TYPE — poses, assets and alt-texts
must agree exactly or `tsc` fails.

## C. A CORRECTION TO THE PROFROD-SITE CHARTER
`profrodai/org` `projects/profrod-site/sow/build/BUILD-SOW-1` §2 step 4b names the source as
`packages/assets/src/assets/profrod/` **without a branch or SHA**, and cites "61 exist". Both need
amending by that seat: the path resolves only at `be004a6d` (not on main), and the measured counts
are **65 files / 47 act-face / 60 registry keys**. The "61" was this seat's number, stated from
branch knowledge without pinning the branch — the error is upstream of their charter and is named
here so the correction is attributable.

## D. THE MERGE, SEQUENCED SEPARATELY AND DELIBERATELY NOT DONE TONIGHT
The asset work is **two commits** (`dedd4810`, `818e9576`) and is **separable** from the 902/IR
fixture risk, which lives in `.episode-cache/` and `content/episodes/902*` and is gated on a
disambiguation ruling this seat still owes (SOW-2 §C — a fixture ten branches share).

So a narrow merge or cherry-pick of the asset half to `main` is genuinely low-ripple **and it is
still trunk surgery**: 61 untriaged modified files sit on this branch (SOW-3 §F), the partition
ripples across ten worktrees (measured this session: 13 worktrees on this host), and a trunk push is
Master's act under `RULING-007`. **It is filed as the next act, not performed at a session close** —
the vendor pin removes the urgency that would have justified rushing it.

## E. RECEPTION
**The profrod-site executing seat:** §B is your unblock today; §C is a correction your charter needs.
**The PROFROD Master:** §C is yours to amend; §D tells you when the path stops needing a branch pin.
**This lane, next session:** triage the 61, then sequence the asset-half merge to main.

## CHANNEL AUDIT
All findings this session are filed in the SOW chain: yes. §C names an error in this seat's own
earlier charter input rather than leaving the downstream seat to discover it.
