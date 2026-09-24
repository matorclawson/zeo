---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0120Z-ZEO-RT-STEPS-11-ledger-push.md"
source_sha256: 81a853818192399c442374078dd4bda1e3acd94ebeb7b324c0ad905ca1929a94
source_bytes: 2499
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-11 — ledger made trackable and pushed

**Block:** `ZEO-RT-STEPS-11` · **Written:** 2026-09-23T01:20Z · **Status:** see *Result* · **Rules:** R-25 §2, R-22

Resumed from `HANDOFF.md` after the operator ran `zero-employee-move.sh`
(log `/Volumes/ZeoWork/tmp/zeo-rt/zero-employee-move-20260922T213140Z.log`: controller worktree
`6f26535b` proven, clean tick at 2026-09-22T21:32:23Z). `~/code/zeroemployeeorg/zero-employee`
is a symlink to AIPEMedia1; its parent `~/code/zeroemployeeorg` is still a real directory, and
`org`, `org-zeo-rt` still live there (the org move is held).

## Act

1. `.gitignore`: added `!ops/*/STATE.md` directly after the global `STATE.md` rule.
   `git check-ignore -v` confirms `ops/zeo-runtime/STATE.md` is re-included by line 8 while the
   root `STATE.md` (line 7) and `stream-index.md` (line 9) stay ignored.
   Committed alone by explicit path as `51be4319`.
2. First push of `HEAD:refs/heads/ops` was refused by the org pre-push hook:

   ```
   untracked or nonregular consumed input: ops/zeo-runtime/STATE.md
   PUSH BLOCKED: committed-input preflight refused
   ```

   Un-ignoring the file made it an untracked input, which the preflight rejects. The fix is to
   commit it, which is the point of the rule. The file on disk was stale (2026-09-22T20:25Z,
   still listing PR 132's merge and act 9 as upcoming), so it was rewritten from live reads and
   committed with this entry. Nothing was moved aside to get past the hook.

## Target branch

R-25 §2: `main` if the seat can push there, else a long-lived `ops` branch, no PR. Org `main`
carries rulesets `deletion`, `non_fast_forward`, `required_status_checks`, `pull_request`
(read via `gh api repos/rodriveracom/org-zeroemployeeorg/rules/branches/main`), so the ledger
goes to `ops`.

## Correction to STEPS-10

STEPS-10 says "the ledger commit `4fe15eff` plus this one are pushed." **That was false.**
`git ls-remote origin` (1,341 refs, 2026-09-23T01:15Z) had no ref at or containing `4fe15eff`
or `e9e97b57`, and the worktree reflog shows no push. STATE.md's *Needs Rod* item 5 (org repo
unpushable) was the accurate record. This entry's push is the first time the ledger leaves the
host.

Also noted: `HANDOFF.md` is headed `2026-09-22T22:45Z` but was committed in `e9e97b57` at
2026-09-22T21:23:33Z. Some of that session's `Z` timestamps are not UTC. Times in this entry
are from `date -u`.

## Result

Recorded in the commit that carries this file; the push outcome is in STEPS-12.
