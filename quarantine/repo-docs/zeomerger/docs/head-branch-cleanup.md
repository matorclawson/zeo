# Head branch cleanup and the backfill

Operator ruling, November 13, 2026: the merger deletes the head branch of every PR it merges, on the head repository,
including a seat's fork, exactly as branches on the main repositories are cleaned. Before this, every merged seat PR left its
branch on the fork.

## The switch

The cleanup is OFF unless the config's `head_branch_cleanup` is `true`; an absent field is off. Installing a new binary
therefore never turns the cleanup on by itself: deploying and enabling are separate steps. The operator's rollout sets it to
`true` in the same reviewed change that adds the fork owner's installation, for every owner including `matorclawson`. The
backfill is not governed by this switch: it only ever deletes what an operator-approved plan lists.

## After each merge

When a `run` pass confirms a merge (the merge call succeeded, or an unclear call was settled by a read that showed the PR
merged at the approved head), the merger reads the PR again and then reads the head branch. It deletes the branch only if all
of these hold; otherwise it keeps the branch and journals why:

1. GitHub reads the PR as merged at exactly the head the merger merged.
2. The head repository still exists (GitHub reports none when it was deleted: nothing is read, nothing is an error).
3. The branch still exists, is not the head repository's default branch and is not protected.
4. The branch tip is still the merged head. A branch that moved after the merge is kept and reported.
5. The branch is not still the head of another open PR of the merged PR's base repository (the same tip, another base branch):
   deleting it would close that PR. A read of the open PRs that fails keeps the branch too, never reads as "none". An open PR in
   some other repository of the fork network is not looked for.

The merge uses `merge_method: merge`, so every commit of the PR is reachable from the base branch after the merge. A branch
at the merged head holds nothing the base does not.

A branch the merger cannot read or delete never fails or reverses a merge. The outcome is a journal record and the pass goes on.
Only a record that cannot be journaled fails the pass, like any other receipt.

### Journal records

Each outcome is one journal line with the action `branch-deleted` or `branch-kept`, the receipt id of the merge plus
`:head-branch`, the PR, the merged head sha, the head repository (`head_repo`), the branch (`head_branch`), and the reason. These
actions are journal-only. They are never in a pass's receipts, so the published observation and its action vocabulary are
unchanged.

### Limit to know

GitHub's delete-ref call takes no condition on the branch tip. The merger reads the tip and deletes in two calls. A commit
pushed to the branch in the milliseconds between them would be deleted with the branch. The PR's own commits are unaffected (they
are on the base), so the exposure is a push to an already-merged branch inside that window.

Merges the merger did not perform, and an unclear merge call a later pass reconciles, are not cleaned by `run`. The backfill
below covers them.

## Credential

There is no token in this repository. Every call uses the merger App's single-repository installation token, minted for the
repository the call touches, with the permissions the merger already has (contents write, and read of metadata, pull requests,
statuses, checks and administration). Contents write is what deleting a ref needs, so no permission is added.

For a branch on a fork, the token is the App's installation on the fork's owner account. The App must therefore be installed on
that account for the fork repositories, and the config's `installations` map needs an entry for the owner. Where it is not, the
call fails before any request is sent, the branch is kept, and the journal records why. The operator or ZEOconnect, which holds
the App's key custody, installs it.

### Startup check

Each `run` pass checks, before it does any work, that the head repository owners it expects have an entry in `installations`,
whether or not the switch is on (the notice says which).
The expected owner is the interim window's `fork_owner`. A missing one is named on stderr on every pass, for example `installation
check: no installation for head repository owner matorclawson in the config's installations map: head branch cleanup on its
forks is skipped, and each branch is journaled as kept`, and journaled once per owner per day as an `installation-missing`
record (its id begins with `held-`, which is what makes the journal's log-volume control apply across passes). `doctor` shows the
same as a passing check with a `warning:` and the next step, so a missing installation never reads as an unhealthy merger. The
check never stops a pass and never changes what merges.

## Backfill

`backfill` is the one-time cleanup of branches that merged before this change.

```
zeomerger backfill --config FILE --forks FILE --json > plan.json          dry run (the default): lists, changes nothing
zeomerger backfill --config FILE --apply --plan plan.json --approve-sha256 HASH --json     deletes exactly that plan
```

`--forks` is a file of fork repositories, one `owner/name` per line (`#` starts a comment). For each fork the dry run reads the
repository, its parent and its branches. The comparison is made from the parent, with the parent's installation token
(`GET /repos/<parent>/compare/<parent default>...<fork owner>:<sha>`), so it works when the parent is private; a fork whose
parent has no installation is reported with the reason, and any comparison that cannot be read leaves the branch unlisted and
counted as unreadable. A branch is listed only if GitHub compares its tip with the parent's default branch
as `behind` or `identical`, which means the commit is already inside that branch, and it is a finished leftover: it is not the
head of an open PR (deleting it would close that PR), and it is the head of at least one merged PR from this fork (a new branch
made from main, with no commits of its own, is inside main too but is not a leftover). The fork's own default branch and
protected branches are never listed. The parent's PR history is read once per parent; if it cannot be read, nothing from that
parent is listed and the fork says why. The output counts, per fork, the branches listed, held back for an open PR, held back as
never merged, not contained, skipped and unreadable, and records a fork it could not read with the reason.

`--apply` needs a live config, the plan file exactly as saved and the sha256 of that file as the operator approved it. A plan
whose hash differs, a file of another schema or a plan with an unknown field is refused whole before anything is deleted. Each
entry is read again immediately before its delete and is kept if the branch is gone, is a default or protected branch, has moved
since the plan, is no longer contained in the parent's default branch, or has since become the head of an open PR (or that
cannot be read). Every outcome is journaled the same way. A failed
delete is kept and the run goes on. Applying needs the journal, so it cannot run while a pass holds it.
