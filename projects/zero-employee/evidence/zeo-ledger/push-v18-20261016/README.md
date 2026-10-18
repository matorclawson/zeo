**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `DRAFT` · **Author:** zeo-ledger

# api-push-records-v18: the fork-route push script, written, never run against GitHub

sow: zeo-ledger push route

Written after the operator applied standard permissions v4.3 (`msg-architect-20261016T205246Z-fc3564`: the named v18 push is allowed explicitly). It implements `PUSH-V18-SPEC.md` (`/Volumes/ZeoWork/zeo-ledger/v18-spec-20261014/`) as a diff over `api-push-records-v17.sh` (sha256 `1306298b1eb66b31ce69ded5eba23e1d0bd316da2ec0db6c23dead611a2089a6`). The installed copy is `/Volumes/ZeoWork/tmp/zeo-ledger/api-push-records-v18.sh` (it replaces the stray v18 that was byte-equal to v17); this directory holds an identical copy, `diff-v17-v18.txt` is the full diff, and `SHA256SUMS` binds both.

## What it changes (all five spec points)
1. `REPO=matorclawson/org-zeroemployeeorg` (the fork), not the org repository.
2. Every call goes through `gh-ledger-v14.sh` (path in `WRAP`), and the script refuses to start unless that file's sha256 is `b213142e99fcf8a6b6d2a3b0707a84574dbf7f4d50c8f1d5241e961b6de81771`.
3. Branch allowlist: only `zeo-ledger/integrate-YYYYMMDD` with an optional `-N` suffix. `records/zeo-ledger` and `org-fix` branches are refused; they stay on v17.
4. An integrate branch that does not exist is created at the last pushed commit (the first commit's parent must be readable in the fork); one that exists is fast-forwarded with `force=false`.
5. Everything else is v17: single parent, no signature, tree and commit shas equal the local ones, the deletion-manifest rule, chunking, the readback.

## Tests run (offline only; no GitHub call was made)
- T1 `records/zeo-ledger` refused: `REFUSE: records/zeo-ledger is not covered by the v18 push route …`.
- T2 `zeo-ledger/org-fix-x` refused with the same message.
- T3 `WRAP=gh-ledger-v8.sh` refused: `REFUSE: wrapper … is not the approved v14 (sha256 b213142e…)`.
- T4 the installed `gh-ledger-v14.sh` hashes to `b213142e99fcf8a6b6d2a3b0707a84574dbf7f4d50c8f1d5241e961b6de81771`.
- `bash -n` passes.

## NOT tested, and why
The spec's multi-parent and signed-commit refusals and the create-then-fast-forward pair need a reachable fork branch and GitHub reads; they are left for the reviewers' first controlled run. The script has never created or moved a ref. I do not run it before the Architect's review of this file and the council's review of its exact bytes.

## Open points for the reviewers
- The push is a single-parent commit whose tree equals the candidate's final tree (no merge history), as the spec says; accept or change.
- The records fork `matorclawson/org-zeroemployeeorg` must exist and share main's objects (it does for the zeroemployee and pomar branches I have been checking).
- The super PR (one, with a `sow:` first line, closing #872 into it) is opened only after this script is approved.
