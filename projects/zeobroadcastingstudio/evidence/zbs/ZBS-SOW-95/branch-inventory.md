# Branch inventory: rodriveracom/zeobroadcastingstudio (and ZBS branches elsewhere)

**Prepared by ZBS, 2026-10-08,** at the operator's request: "delete all those that are already merged in main. Those who
have commits that are not in main, you must understand what is inside it and create an inventory … the elders … decide
what can be salvaged and what it can be discarded." `main` was `4509b8f` when this inventory was made.

## How each branch was judged

1. **Ancestry:** are all of the branch's commits in `main`? (`git rev-list main..branch`)
2. **Patch equivalence:** is each commit's patch already in `main` under another ID, through a squash, rebase or
   cherry-pick? (`git cherry main branch`, then the matching `main` commit found by subject)
3. **What merging would do today:** `git merge-tree --write-tree main branch`. If the result equals `main`'s tree, the
   branch adds nothing.

## Deleted (the operator's instruction: already merged in main)

Every commit is an ancestor of `main`, and merging adds nothing.

| Branch | Tip | PR |
|---|---|---|
| `zbs/chalkboard-python-2026-10-01` | `270a40e` | #77 merged |
| `zbs/ecamm-to-main-2026-09-30` | `219226d` | #39 merged |
| `zbs/engine-content-split-2026-10-06` | `40c93aa` | #97 merged |
| `zbs/prompter-lead-2026-10-01` | `0d649bc` | #67 merged |

## Kept for the elders: commits outside main's history, but their work is already in main

Merging any of these into `main` today would only create conflicts. `main` has moved on: the engine/content split moved
the episode files to the content repository, ducktyper-visuals was re-vendored, and post-production was rewritten
(#93). None of them carries a change that `main` lacks.

| Branch | Commits outside main | Where the work is in main | Recommendation |
|---|---|---|---|
| `zbs/concepts-series-opening-2026-09-29` (PR #37 merged) | `89562e4` "Ecamm follows the cues: the Director's → also switches Ecamm's camera scene", plus `01d6d45`, a merge of #38 into the branch | `89562e4` = main `199f300` (same patch). `01d6d45` is a clean merge: its tree is exactly the merge of its parents, both of which are in main, so it holds no hand-made change. | **Discard** |
| `zbs/diagrams-from-library-2026-10-01` (PR #75 merged) | `80e0c43` "Prof Rod diagrams on the chalkboard … vendored ducktyper-visuals at df2dd65" | = main `450d69c` (same patch). Main now vendors the merged library `a0ea91a` (#98), which is byte-identical to `df2dd65`. | **Discard** |
| `zbs/thumbnail-studio-2026-09-29` (PR #33 merged) | `1a26bc9` booth over Tailscale; `5775bc8` camera picker and head guide; `72e6808` thumbnails after the first live run; `1841e78` thumbnails as a series | = main `197f39a`, `8eacf78`, `e366afb`, `16985b1` (same patches). The six episode files they touched now live in the content repository. | **Discard** |
| `zbs/rescue-b3529c4` (no PR; made 2026-10-08 under r15 §1) | `b3529c4` "De-plosive by hand, not by filter" | = main `91fe0b3` (same patch). **The rescue was unnecessary:** ZBS reported `b3529c4` as on no remote, but its change was already in main under another ID. | **Discard** (Rod's local branch `zbs/post-2026-09-30` keeps the original) |
| `zbs/cut-never-inside-speech-2026-10-02` (PR #86 closed: "superseded by #87") | `a0a6e02` "The automatic cut never starts or ends inside a word" | #87 (merged, head `46f63ee` in main) is the same change rebuilt on main. The code in `voice.mjs`, `voice.test.mjs` and `post.mjs` is identical line for line; `POST.md` differs only in #87's conflict resolution (2 lines). Main's cut logic has since been replaced by the conservative cuts (#93). | **Discard** |

**Salvage value: none found.** Every change on these five branches is already in `main` (or, for content, in the content
repository). Deleting them loses only the old commit IDs, which the merged PRs' pages still reference.

## ZBS branches in other repositories (not touched; for the record)

| Repository | Branch | State | Owner and recommendation |
|---|---|---|---|
| rodriveracom/ducktyper-visuals | `zbs/katex-trust-test-2026-09-25` | 0 ahead (#8 merged) | ZBS: **delete** (fully merged) |
| rodriveracom/ducktyper-visuals | `zbs/rasa-rebrand-2026-09-29` | 0 ahead (#13 merged) | ZBS: **delete** (fully merged) |
| rodriveracom/ducktyper-visuals | `profrod/consumer-loose-typecheck` | 1 ahead (#7 merged) | ProfRod's; not ZBS's to judge |
| rodriveracom/zeoconnect | `principal/revolut-enrollment-r8-20260921` (5 ahead, #14 closed), `principal/runtime-identities-20260921` (0 ahead, #15 closed), `review-packet/pr8-11-1686d0e56216` (20 ahead, no PR) | | The principal stream's; not ZBS's to judge |
| zeroemployeeorg/zeocore | `gh-pages` | the docs site | Not a work branch |

## Decisions asked of the elders

1. May ZBS delete the five kept studio branches (all recommended **Discard**)?
2. May ZBS delete its two fully merged branches in ducktyper-visuals?
