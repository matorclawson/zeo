---
ruling: "363"
title: "Push-scope guard — a branch push carries every commit beneath it; enumerate before you push a shared trunk"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: quackverse/sow/repo-hygiene/SOW-RepoHygiene-baseline-Rev19.md   # the rev that paid the failure (carried guide-sweep's ddb9cc9)
created: 2026-07-19
updated: 2026-07-19
landing_commit: self
binds: [all-streams, master]
genre: ruling
---

> **PROVENANCE NOTE (2026-08-22, filed by `zeocore-orphaned-rulings-renumber`).** This ruling
> was drafted 2026-07-19 as `RULING-001`, before RULING-200 (2026-08-02) reserved 200+ for
> org-scope rulings and before it was ever committed to this corpus. Found still untracked on
> disk 2026-08-22 and re-minted at this, the next free org-band integer, per RULING-200's own
> band rule — never landed under the old number, so this is a pre-commit mint correction, not a
> renumber-after-landing (RULING-200 §2's "no landed file is renamed" does not apply; this file
> was never landed). Content and decision are unchanged from the original draft. `quackverse`
> project-scope citations to this ruling (e.g. RULING-113) have been updated to cite RULING-363.

# Push-scope guard

## The fork as posed
repo-hygiene (Rev 19, `77e59a0`) pushed the sows trunk with a correctly-staged, explicit-path
commit — and the push carried a *second*, foreign commit (`ddb9cc9`, guide-sweep's SOW-01) to
origin. The stream had done everything right at the commit layer: `git add` by explicit path,
foreign SOWs left untracked (`??`). It did not help, because the two are different mechanisms.

## The bytes it was ruled against
- `git log --oneline ac80803..77e59a0` → TWO commits, not one (`77e59a0` mine, `ddb9cc9` foreign).
- `git log --format='%h parent=%p' -1 77e59a0` → `parent=ddb9cc9`: the foreign commit was the
  literal parent of the stream's own commit.
- The push's object count (10 objects for a claimed 1-file-at-depth-3 commit) never reconciled
  with the ~5 expected — the object-count instrument, firing against the class it was built for.
- `[BYTES-READ: repo-hygiene Rev 19 ledger, `77e59a0`]`

## The ruling (imperative)
**Before ANY push to a shared trunk, run `git log --oneline @{u}..HEAD`. If it prints a single
commit that is not yours, STOP and report — do not push.** Run it where you EXPECT it clean, too:
a rule applied only where you suspect trouble is not a gate. This is the push-side twin of
explicit-path `git add`.

## Why (so it is not re-litigated)
`git add <path>` scopes THE COMMIT. `git push origin <branch>` pushes THE BRANCH, and a branch
carries every commit beneath its tip — including commits another actor landed locally between your
last push and this one. The existing doctrine (§4 §SOW-COMMIT) had only the commit-side half:
"stage by explicit path." Explicit staging cannot prevent a branch push from carrying a foreign
parent, because staging and pushing operate on different objects. The failure is invisible to a
clean `git status` and to a correct `git add` — only an explicit before-push enumeration of
`@{u}..HEAD` surfaces it. One read closes the whole class.

## What this does NOT rule
- It does not forbid a stream pushing its OWN feature branch (that is a standing durability duty,
  RULING-007). It governs WHAT you verify before the push, not WHETHER you may push.
- It does not rule on unwinding a foreign commit already pushed. A benign extra commit on a shared
  trunk is left in place and reported; force-pushing a shared trunk to undo it trades a low-harm
  breach for a high-harm one. Report to the affected stream (their `last_head_*` is now stale) and
  to Master; do not rewrite shared history.
- It does not change §SOW-COMMIT; it is its push-side complement. Fold both under one push/commit
  scope discipline when §4 next consolidates (DOCS-SORT owns the CLAUDE.md fold).

## Execution it clears
Immediate and fleet-wide: every stream adds the `@{u}..HEAD` enumeration as the first step of any
shared-trunk push. repo-hygiene already applies it (Rev 20/21 push-guards cite it). DOCS-SORT folds
the prose into CLAUDE.md §4 as `§PUSH-SCOPE`, sibling to §SOW-COMMIT, and it compresses to a
pointer there once folded (§12 mechanize-then-compress).
