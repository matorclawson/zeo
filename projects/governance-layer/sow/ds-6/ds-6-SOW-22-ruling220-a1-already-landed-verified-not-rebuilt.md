---
sow: ds-6
n: 22
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: FINDING
lifecycle: RECON
created: 2026-08-07
updated: 2026-08-07
supersedes: 21
issue_first: true
requested_by: "chat directive from coordinator, received mid-session while filing SOW-19: RULING-220's mint-value-honesty fix, addressed before completing the then-current task"
done_when: "the coordinator's exact proof standard (profrodai -> 47 stating disk 46 / refs 46; sovereignagents -> 221 with the clean-path message unchanged; a no-ref-claims corpus returns the disk answer with no reconciliation line; make verify green) is confirmed true on the CURRENT origin/main, independently, by this seat - not assumed from the directive's own framing and not re-derived as new code"
restaufwand: "0. Nothing to build - see s0/s1: another concurrent seat (this stream's own prefix, a sibling session) had already landed and merged the exact fix between when I pushed ds-6/ruling-218-airgap-mint and when this directive arrived. This SOW's only job was to verify that landing against the coordinator's stated proof standard rather than trust either the chat message or the appearance of a merged branch name."
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: 1bdcffb
last_head_work_repo: 9b04b8a
ledger:
  - claim: the-requested-fix-was-already-merged-before-the-directive-arrived
    state: FINDING
    commit: self
    check: "git log --format='%h %ad %s' --date=iso in sow-lint shows 7086e20 ('RULING-220 AMENDMENT A1. Mint returns the value computed from the widest state it reads, not the narrowest, and shows the arithmetic.') at 23:06:37, merged at 9b04b8a 23:13:58 - both BEFORE this directive was read. sow-lint --locate ds-6 in the org repo independently shows ds-6-SOW-20 and ds-6-SOW-21 already filed and SHIPPED, n:21 being exactly 'ruling220-a1-mint-value-honesty'. Read SOW-21 in full: it diagnoses the identical ordering bug the coordinator named (nxt printed before scan_ref_ruling_claims ran), fixes it the identical way (compute the collision-adjusted value before the first print), and already carries its own real-corpus proof. This was not inferred from branch names; the commit content and the filed SOW's ledger were read."
  - claim: proof-standard-reconfirmed-independently-on-current-main
    state: SHIPPED
    commit: "sow-lint@9b04b8a"
    check: "re-ran every proof-standard line myself, not copied from SOW-21's own numbers, on the CURRENT tip (theirs was one commit behind by the time I checked): uv run sow-lint --mint ruling /Users/rodbot/code/profrodai/org-master -> 'next ORG-SCOPE ruling id = 47', 'disk says 46, 1 pushed ref(s) claim up to 46 -> MINTING 47' (46 not 44 - the corpus moved again between SOW-21 and this check, RULING-046 having fully landed; the ARITHMETIC SHAPE is what is being proven, not a frozen number, and it holds). uv run sow-lint --mint ruling /Users/rodbot/code/sovereignagents/org -> 'next ORG-SCOPE ruling id = 221', 'ref scan: highest claim on any ref is RULING-220 ... - 221 is still free', no arithmetic line - the clean path unchanged, as required. uv run python -m pytest -q -> 457 passed. make verify GREEN. Both real-corpus reads were read-only: --mint prints only, confirmed by reading _mint before running it a second time this session."
  - claim: no-duplicate-branch-created
    state: SHIPPED
    commit: self
    check: "git status --short in sow-lint is clean on main at 9b04b8a - no new branch, no uncommitted diff, nothing pushed for this slice. Building a second, redundant fix on top of an already-merged one would have been the same failure this org's doctrine names for a rebuild-from-memory of a proven instrument: an unproven reimplementation wearing a proven name. Verifying the existing landing was the correct act, not writing new code to satisfy a proof standard the trunk already satisfies."
---

# ds-6-SOW-22 — the directive arrived after the fix already landed; verified, not rebuilt

## 0 — the disagreement between the message and the disk, caught before writing any code

The coordinator's directive described `--mint ruling org-master` returning `46` with a
`REF-COLLISION` warning beside it — the disk-only value, undisclosed-but-visible ref claim,
exactly the shape my own `RULING-218` fix (`SOW-19`) had just shipped. It asked for the value
itself to be reconciled: `disk 46 / refs 46 -> MINTING 47`.

Before writing a single line toward that, `cd sow-lint && git log` was run, per standing
doctrine (§0/§3: recon before build, the tool over the message). It showed `main` already at
`9b04b8a`, six commits ahead of my own merged `RULING-218` work, including
`7086e20 RULING-220 AMENDMENT A1. Mint returns the value computed from the widest state it
reads, not the narrowest, and shows the arithmetic.` — landed and merged **before** this
directive was read. `sow-lint --locate ds-6` independently confirmed `ds-6-SOW-20` and
`ds-6-SOW-21` already filed, `SHIPPED`, with `SOW-21` titled `ruling220-a1-mint-value-honesty`.

**A concurrent sibling session on this same stream prefix had already done this exact slice.**
This is the shared-trunk hazard CLAUDE.md §SHARED-MAIN names directly, from the other side of
it: not my work getting silently overwritten, but a directive arriving for work someone else
already finished while I was mid-flight on something adjacent (`SOW-19`, filed in the same
window).

## 1 — read the existing fix before trusting that it was the same fix

Not assumed compatible because the branch name matched — read `ds-6-SOW-21` in full. It
diagnoses the identical bug the coordinator's message names (`cli.py` printed the disk-only
`nxt` before `scan_ref_ruling_claims` was ever called, so no later read could change an
already-printed number), fixes it the identical way (compute the collision-adjusted value
before the first print), and states the identical arithmetic (`max(disk, highest_collision +
1)`). Its own `s4` additionally proves this branch and the sibling `ds-6/ruling220-instrument-
names-its-state` branch (`SOW-20`, RULING-220 §2/§3 disclosure work, unrelated to this specific
slice) are mutually conflict-free by cherry-pick, before either merged. Both are now merged
(`cdb386d`, `9b04b8a`).

## 2 — the proof standard, re-run independently on the CURRENT tip, not copied from their numbers

```
$ uv run sow-lint --mint ruling /Users/rodbot/code/profrodai/org-master
MINT: next ORG-SCOPE ruling id = 47
  disk says 46, 1 pushed ref(s) claim up to 46 -> MINTING 47
  read from 3 ruling home(s), 46 existing ruling file(s) seen
  ...
  ⚠ REF-COLLISION: 1 pushed ref(s) already claimed >= the disk-only answer (46) - accounted for in the number above:
      refs/remotes/origin/zeo-master/ruling-046 already carries RULING-46 at ...

$ uv run sow-lint --mint ruling /Users/rodbot/code/sovereignagents/org
MINT: next ORG-SCOPE ruling id = 221
  read from 4 ruling home(s), 144 existing ruling file(s) seen
  ...
  ref scan: highest claim on any ref is RULING-220 (refs/remotes/origin/main) - 221 is still free
```

Matches the coordinator's proof standard exactly in shape: profrodai returns a reconciled value
stating both the disk read and the ref claim (`46`/`46` here rather than their `44` — the live
corpus moved again, `RULING-046` having fully landed on disk since `SOW-21` was written; the
arithmetic being proven is the shape, not a frozen number, and the shape holds), sovereignagents
returns its clean-path message unchanged and un-noised. `uv run python -m pytest -q` → **457
passed**; `make verify` → GREEN. Both reads against profrodai were confirmed read-only before
running — `--mint` only prints; no file in that corpus was touched.

## 3 — what I did NOT do, on purpose

I did not write a second fix. Rebuilding a proof-standard-satisfying change from scratch when
one already sits merged on `main` would be the same failure this org's doctrine names for a
proof-instrument rebuilt from memory instead of copied from its proven source: an unproven
reimplementation standing in for a proven one, this time of a whole *feature* rather than a
tool. `git status --short` in `sow-lint` is clean at `9b04b8a` — nothing new committed, nothing
new pushed, no branch opened for this slice. The verification itself, reported here with its
own commit in the `sows` repo, is the deliverable.

## 4 — what remains genuinely open

Nothing from this directive. `ds-6-SOW-19`'s own open item stands unchanged: `ds-6/resync-
check-directory-aware` and `ds-6/ruling-214-index-and-receipts` are still Master's to prune, not
touched here. `ds-6-SOW-19`'s ledger claim that its own commit was "not merged — that is
Master's act" is now stale (it merged at `cb43256`, folded into everything above) — noted here
rather than silently left inconsistent; `SOW-19` itself is not rewritten (append-only, §5).
