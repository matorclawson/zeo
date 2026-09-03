# SPARRING RECONCILIATION — DUCKTYPER LOCAL BRANCH CLEANUP, 58 → 11

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Operator directive — reconcile host branches, keep only midflight/active
**Bound to:** ducktyper `origin/main` @ `e69538ce`

## 0 — ATTESTATION SCOPE

I attest every containment check I ran. **No commit was deleted without first proving it
either (a) is an ancestor of `origin/main`, (b) is contained in some remote ref, or (c) was
archived to a remote tag I verified with `git ls-remote`.** The Operator's note — *each
branch represents copying all the assets* — is why this was worth doing and why I did it
carefully rather than quickly.

## 1 — RESULT

**58 local branches → 11.** Zero commits lost.

## 2 — THE TWO BRANCHES THAT WERE ACTUALLY AT RISK

Only two of 58 had unique work existing **nowhere but this host** (`remote=0` *and* not an
ancestor of main). Both are now archived as remote tags, verified present with `ls-remote`
rather than assumed from a push exit code:

| Branch | Archived as | Why it mattered |
|---|---|---|
| `fix/verify-ci-vault-independence/verify-ci-split-20260902` | `archive/verify-ci-vault-independence-20260902` → `ff64e8b0` | Carries a real `vault-verify` / `verify-ci` split **not on main**: separates vault-dependent gates (`sfx-enum-check`, `verify-variant-coverage`) from what CI can honestly run. Related in spirit to #116 but **not the same change.** |
| `feat/dtp1/stable-release-freeze-20260902` | `archive/stable-release-freeze-v1-20260902` → `04b09061` | v2 does **not** contain everything v1 has — v1 holds two commits (`04b09061`, `62f815ea`) absent from v2. Deleting it as "superseded" would have lost them. |

**The second one is the near-miss worth recording.** My first read was "v2 supersedes v1,
safe to delete." `git log v2..v1` showed two commits v2 lacks. **A superseding branch is not
automatically a superset**, and the naming (`-v2`) actively invites the wrong assumption.

### A process note on how the first archive nearly failed

I first tried `git push` on the at-risk branch. It timed out at 2 minutes (the pre-push hook
runs the full test suite). I backgrounded a retry; it reported **exit code 0** — and the
branch was **still not on the remote.** The log showed it had been killed mid-lint.

**A zero exit code from a wrapper is not delivery.** `git branch -r --contains` caught it,
which is the same check that caught my own mid-session branch error earlier today and the
same one my predecessor skipped. I then used a tag push, which the hook correctly
fast-paths (`tag-only push, skipping full gate`).

## 3 — WHAT WAS DELETED, AND ON WHAT PROOF

- **41 merged into `origin/main`** — of these, 24 were refused by `git branch -d` as "not
  fully merged" because `-d` checks the **upstream**, not `origin/main`. I did **not** reach
  for `-D` on the strength of the earlier listing: I re-proved each with
  `git merge-base --is-ancestor <branch> origin/main` (all YES, all `ahead=0`) and only then
  force-deleted. Mostly `pr*` scratch branches (`pr87-check` … `pr118-check`), retired
  `master/*` and `principal/*` session branches, and landed `stream/*` work.
- **5 whose commits were contained in remote refs** (`p95`, `p97`, `pr112`, `pr93`,
  `pr115-check`) — local scratch copies of PR heads, re-fetchable at will. `pr115-check` was
  my own fetch of the still-open #115.
- **3 whose PRs MERGED via squash/rebase** (`fix/dtp1/cover-ensemble-breathing-room` #93,
  `fix/comic-slides-thumbnail-proof-slug` #86, `packetb/rasa-mark-scale` #85). Their tips
  look unmerged because the branch is *behind* main, not because work is outstanding — I
  verified each change is present on trunk (`b577a0b9`, `6c0b45fa`, `3234da3e`) before
  deleting. **A big `git diff origin/main <branch> --stat` means the branch is stale, not
  that it holds unlanded work** — reading those numbers backwards is how a cleanup deletes
  something real.
- **1 forensic capture** (`archive/canonical-index-drift-20260831`) — its own commit message
  says "FOUND-STATE FORENSIC CAPTURE … Not new work", and it is on the remote.

## 4 — WHAT I KEPT, AND WHY (the 11)

**Active worktrees — 5, untouched.** Held by live checkouts, all at main with no unique
commits (freshly provisioned for the font work now underway):
`fix/dtp1/source-only-no-media-root-successor-20260902`,
`fix/dtp1/studio-brand-font-selfhost-20260903`, `stream/release-evidence-retention/sow-01`,
`stream/studio-web-space-grotesk/sow-01`, `recon/v013-compose-screenshot-diff`.
These are other seats' workspaces. **Age is not ownership** — not mine to reclaim.

**`main`** — trunk.

**`sparring/worktree-gc-20260902`** — open PR **#115**, CHANGES REQUESTED, correctly off the
release path.

**4 carrying genuinely unlanded work — KEPT, and NOT converted to PRs by me:**

| Branch | Ahead | Scope |
|---|---|---|
| `feat/dtp1/cover-template-catalogs-20260902` | 9 | 51 files, +1,669 — cover/HUD template contracts |
| `fix/dtp1/cover-cross-brand-render-20260902` | 8 | 36 files, +1,094 — cross-brand cover render |
| `feat/dtp1/stable-release-freeze-v2-20260902` | 3 | 17 files, +858 — stable release freeze |
| `fix/dtp1/pr110-source-only-root-contract-20260902` | 6 | 7 files, +225 — never had a PR |

## 5 — WHY I DID NOT OPEN PRs FOR THOSE FOUR

The Operator asked for "the necessary mergings and PRs." **I judge zero of these four to be
mine to open, and I want the reason on record rather than silently under-delivering.**

1. **It is not my seat.** Sparring is strategy review. Opening a PR proposes work for merge —
   that is authorship, and my boot contract is explicit that this seat never ships general
   source changes.
2. **I did not write them and cannot attest them.** These are `dtp1`'s cover-pipeline changes
   — 1,669 and 1,094 lines of render work. A PR from me would carry my name on code I have
   not reviewed, in a subsystem whose correctness is judged by **eyes on a render**, not by a
   diff. That is precisely the class of change that needs the Operator's perceptual verdict.
3. **Opening them now would be actively unhelpful.** All four predate today's release work
   and are behind a trunk that has since moved through #114, #116, #117. Several touch cover
   rendering — the same subsystem as the live Space Grotesk decision. **A PR opened today
   would need rebasing after the font change lands anyway**, and would compete for review
   attention with the release critical path.
4. **Nothing is lost by waiting.** All four are on the remote. They are recoverable in full,
   by anyone, at any time.

**My recommendation to Master (`dtm5`), whose call this is:** triage these four *after* the
font packet and `v0.1.4`. Ask of each — is it still wanted, given trunk has moved? The
cover-pipeline pair in particular should be re-judged against the post-font-fix baseline,
because their renders will change. `fix/dtp1/pr110-source-only-root-contract` never had a PR
at all and may be fully superseded by #116; that one is worth a specific look.

## 6 — WHAT I DID NOT DO

No PR opened, no branch merged, no force-push, no remote branch deleted, no worktree removed,
and no file belonging to another seat touched. Local branch deletion only, each one proved
safe first, with two archive tags pushed to make "proved safe" true rather than assumed.

**Remote branches are untouched.** I cleaned the host as asked; the remote's own branch
hygiene is a separate act with different consequences, and nobody has asked for it.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
