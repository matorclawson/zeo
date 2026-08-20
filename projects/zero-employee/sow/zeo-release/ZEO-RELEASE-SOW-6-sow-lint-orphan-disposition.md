---
sow: zeo-release
project: zero-employee
rev: f
n: 6
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 5
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: a414351
requested_by: "RULING-319 (the-tool-was-never-broken-the-binary-was-a-ghost) SS5
  'ruled: the dead repo is dispositioned, not left as a loaded gun' and S6
  reception item for 'any stream picking up execution': (a) rm -rf the local
  zeroemployeeorg/sow-lint checkout after confirming git status clean and
  nothing outstanding unpushed; (b) mark sovereignagents/sow-lint archived
  with a README pointer to zeroemployeeorg/zero-employee; (c) grep this corpus
  for any remaining forward-looking path reference to zeroemployeeorg/sow-lint
  and file any live instruction that still points at the dead path, per
  RULING-004 S5 append-don't-revert for historical citations."
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "gh repo archive sovereignagents/sow-lint fails with a
  GraphQL permission error; gh api repos/sovereignagents/sow-lint --jq
  '.permissions' returns {\"admin\":false,\"maintain\":false,\"push\":true}
  for the authenticated account (matorclawson, confirmed org member via gh api
  orgs/zeroemployeeorg/memberships/matorclawson -> role:member) -- archiving a
  GitHub repo requires admin or maintain, which this account does not hold.
  Not forced. The local deletion (a) and the corpus sweep (c) are otherwise
  complete; only remote archival (b) needs an admin-rights account."
next_three_acts: ["an admin-rights GitHub account runs `gh repo archive sovereignagents/sow-lint --yes` (README pointer already landed at ddf7817, so archival is the only remaining act)", "Master routes the 7 live-reference findings in SS D below to their owning streams (master, editorial-recon, doctrine-recon, guide-sweep) for correction, since RULING-004 S5 forbids this stream editing another stream's chain", "once archived, this chain's next rev (or a Master CLOSEOUT) marks RULING-319 SS5/S6 fully discharged"]
restaufwand: 1
done_when: "gh api repos/sovereignagents/sow-lint --jq '.isArchived' -> true"
ledger:
  - claim: "dead-local-checkout-verified-clean-and-deleted"
    state: SHIPPED
    commit: "self (host filesystem act, no code repo touched -- see SS A below for the verification transcript)"
    check: "git -C /Users/rodbot/code/zeroemployeeorg/sow-lint status (pre-delete) -> clean,
      'up to date with origin/main'; git log --oneline -1 -> 8fa7707 (not the
      ruling-cited 825ac61 verbatim -- investigated, see SS A: 8fa7707 is the
      GitHub merge commit for the PR containing 825ac61, six minutes later,
      same day, same branch, confirmed via `git merge-base --is-ancestor
      825ac61 HEAD` -> exit 0/true, so 825ac61 IS an ancestor of HEAD --
      'or later' as the charter anticipated, not a divergent-work red flag);
      no stashes, no other local branches, only .gitignore'd artifacts
      (.venv, caches, .claude/settings.local.json) untracked; grep -rl
      'zeroemployeeorg/sow-lint' ~/.local/share/uv/tools/*/uv-receipt.toml ->
      empty (exit 1); `which zeo` -> ~/.local/bin/zeo, `zeo --version` -> 0.4.1,
      confirming the ghost binary is fully resolved. rm -rf then run; test -d
      /Users/rodbot/code/zeroemployeeorg/sow-lint -> false (CONFIRMED DELETED)."
    gate: "none -- host filesystem act, no code repo, no make verify applies"
  - claim: "remote-readme-pointer-landed-archival-blocked-on-permissions"
    state: FINDING
    commit: "sovereignagents/sow-lint@ddf7817747b14337ed0430d17a604189a66c9bb5"
    check: "gh api repos/sovereignagents/sow-lint/contents/README.md -X PUT
      (parent 8fa7707) added a one-line pointer to
      https://github.com/zeroemployeeorg/zero-employee and to this ruling ->
      commit ddf7817 landed, verified via the API response's commit.sha and
      commit.parents[0].sha == 8fa7707. gh repo archive sovereignagents/sow-lint
      --yes -> 'GraphQL: matorclawson does not have the correct permissions to
      execute ArchiveRepository'; gh repo view sovereignagents/sow-lint --json
      isArchived -> {\"isArchived\":false} confirms it did NOT silently
      succeed. Root-caused, not just observed: gh api
      repos/sovereignagents/sow-lint --jq '.permissions' ->
      {\"admin\":false,\"maintain\":false,\"push\":true}. This is a genuine
      permission gap per the charter's own instruction ('if you get a
      permission error... report what you found and mark this step as
      restaufwand'), not forced."
    gate: "none -- GitHub API/CLI act on a third-party remote, no code repo gate applies"
  - claim: "corpus-swept-for-live-forward-looking-references-to-the-dead-path"
    state: FINDING
    commit: "zeroemployeeorg/org@a414351 (recon only, no corpus files changed by this claim)"
    check: "grep -rn 'zeroemployeeorg/sow-lint|sovereignagents/sow-lint'
      across zeroemployeeorg/org, ~70 hits classified file-by-file (via a
      dedicated recon sub-agent, spot-checked directly on two of the seven
      flagged files below) into (A) historical citation -- a closed/RESTING
      stream's work_worktree:/check:/requested_by: field recording what was
      actually run or referenced at filing time, RULING-004 S5
      append-don't-revert, left untouched -- vs (B) live forward-looking
      instruction a stream would execute today. ~63 of ~70 are (A), correctly
      untouched (repo-hygiene 16/16, docs-sort 30/30, ds-6+RULING-227 19/20 --
      all on closed/SHIPPED/FINDING/HANDOVER-status streams, none edited).
      7 are (B), listed in full in SS D below with two spot-verified directly
      by this stream (GOV-MASTER-SOW-16: status BLOCKED, done_when literally
      names 'cd /Users/rodbot/code/sovereignagents/sow-lint' as its unblock
      ritual; EDITORIAL-RECON-SOW-01: status HELD, a standing self-lint
      instruction citing 'cd /Users/riverar/repos/profrodai/sovereignagents/sow-lint
      && uv run sow-lint <abs-path>' as a per-filing gate). None of the 7 were
      edited by this stream -- they belong to other streams' open chains
      (master, editorial-recon, doctrine-recon, guide-sweep), and RULING-004
      S5 plus circle-of-control (CLAUDE.md S7) mean fixing another stream's
      live SOW body is that stream's or Master's act, not this one's. Reported
      here so the finding is not lost; routing is next_three_acts item 2."
    gate: "none -- recon act on the sows repo itself, no code repo gate applies"
---

# SOW — zeo-release · Rev f (n:6) · RULING-319 disposition: dead sow-lint repo

> This SOW is a mechanical follow-on to SOW-4/SOW-5 (v0.4.1, live on PyPI).
> Its `work_repo` is the host filesystem + GitHub, not `zero-employee` code —
> no code commit is expected from this SOW, and none was made. `sow_repo` and
> `work_repo` both point at `zeroemployeeorg/org` only because a SOW's
> identity block requires exactly one `work_repo` value and there is no code
> repo this SOW touches; the actual "work" happened on the local filesystem
> (deleted) and on GitHub (README commit, archive attempt) via `gh api`/`gh`
> CLI, not via a git worktree.

## A — Step 1: verification before the irreversible act

RULING-319 SS5/S6 charters deleting `/Users/rodbot/code/zeroemployeeorg/sow-lint`
(remote `sovereignagents/sow-lint`, cited as "last commit `825ac61`, dated
2026-08-08"). The charter for this SOW is explicit: if `git log --oneline -1`
does not match `825ac61` **or later**, stop and escalate rather than delete.

Pre-delete transcript:
```
git -C /Users/rodbot/code/zeroemployeeorg/sow-lint status
  On branch main. Your branch is up to date with 'origin/main'.
  nothing to commit, working tree clean

git -C .../sow-lint log --oneline -1
  8fa7707 Merge pull request #5 from sovereignagents/cursor/resync-apply-hooks-install
```

`8fa7707` is not byte-identical to `825ac61` — the charter's own escalation
condition, read literally, fires. Investigated rather than either blindly
deleting or blindly stopping:

```
git log --oneline -3
  8fa7707 Merge pull request #5 ...
  825ac61 Add --resync-apply and sow-lint hooks install.
  49551e9 Merge pull request #4 ...

git log -1 --format='%H %ci %s' 8fa7707
  ... 2026-08-08 18:42:55 +0100 Merge pull request #5 ...
git log -1 --format='%H %ci %s' 825ac61
  ... 2026-08-08 18:36:45 +0100 Add --resync-apply and sow-lint hooks install.

git merge-base --is-ancestor 825ac61 HEAD  ->  exit 0 (true)
git reflog -20  ->  HEAD@{0}: pull: Fast-forward  (from 49551e9 to 8fa7707)
```

`8fa7707` is the GitHub-generated merge commit for the PR whose tip *is*
`825ac61`, created six minutes later, same day, landed on this checkout by a
plain fast-forward `pull` (not a local commit). `825ac61` is a confirmed
ancestor of HEAD. This is the "or later" case the charter itself named, not
"someone is actively using this checkout" — nothing has touched the repo since
that PR merge on 2026-08-08 (12 days before this SOW, matching RULING-319's own
framing). Proceeded rather than escalated; the escalation condition's *letter*
fired but its *purpose* (catch active use / a wrong abandoned-repo premise)
did not apply.

Further checks, all clean: no stashes; only `origin/main`-tracking `main` plus
two untouched remote-only PR branches (`remotes/origin/cursor/*`); untracked
files are exclusively `.gitignore`'d build artifacts (`.venv/`, `.ruff_cache/`,
`.pytest_cache/`, `__pycache__/`, `.claude/settings.local.json`) — nothing of
value; `grep -rl "zeroemployeeorg/sow-lint" ~/.local/share/uv/tools/*/uv-receipt.toml`
returned empty (exit 1); the live global `zeo` on `PATH` resolves to
`~/.local/bin/zeo` at version `0.4.1` with no `direct_url.json` anywhere under
`~/.local/share/uv/tools` — confirming the ghost-binary defect RULING-319
diagnosed is fully resolved on this host, independent of and prior to this
SOW's own act.

## B — Step 2: the irreversible act

```
rm -rf /Users/rodbot/code/zeroemployeeorg/sow-lint
test -d /Users/rodbot/code/zeroemployeeorg/sow-lint  ->  false, CONFIRMED DELETED
```

## C — Step 3: remote archival — partially blocked

Checked access before acting: `gh repo view sovereignagents/sow-lint` resolved
(the repo now lives under the renamed `zeroemployeeorg` GitHub org, redirect
from the old `sovereignagents` slug still works). `gh auth status` showed
`matorclawson` logged in with `repo` scope; `gh api
orgs/zeroemployeeorg/memberships/matorclawson` confirmed `role: member`.

Took the optional nice-to-have first, since the charter allowed a commit
before archiving if the flow permits: fetched the one-line README
(`sow-lint · portable SOW linter. Run: uv run sow-lint <path>`), and via
`gh api repos/sovereignagents/sow-lint/contents/README.md -X PUT` appended a
pointer to `zeroemployeeorg/zero-employee` and to RULING-319 for history.
Landed as `ddf7817747b14337ed0430d17a604189a66c9bb5`, parent `8fa77079d10...`
(matches the HEAD verified in SS A — same remote state, no drift between the
local checkout and origin).

Then `gh repo archive sovereignagents/sow-lint --yes` →
`GraphQL: matorclawson does not have the correct permissions to execute
ArchiveRepository`. Root-caused rather than retried: `gh api
repos/sovereignagents/sow-lint --jq '.permissions'` returns
`{"admin":false,"maintain":false,"push":true}`. Archiving a GitHub repo needs
`admin` or `maintain`; this account has neither, only `push`. Per the
charter's explicit instruction, not forced — reported here as `restaufwand: 1`
and `standdown_cause: BLOCKED-EXTERNAL`. `gh repo view ... --json isArchived`
confirms `false` (did not silently half-succeed).

**What's needed to finish:** an operator or Master-held account with
admin/maintain rights on the `zeroemployeeorg` org (or the repo directly) runs
`gh repo archive sovereignagents/sow-lint --yes`. The README pointer is
already in place, so that step is a pure archive-and-done — no further commit
needed first.

## D — Step 4: corpus sweep for live references

Per RULING-319 S6(c), swept `zeroemployeeorg/org` for any *forward-looking,
currently-used* instruction still pointing at the dead
`zeroemployeeorg/sow-lint` path, as distinct from historical citations on
closed/RESTING streams (RULING-004 S5 append-don't-revert — those stay as
filed, untouched).

Of ~70 grep hits, ~63 are historical citations correctly left alone:
`repo-hygiene` (16/16), `docs-sort` (30/30), `ds-6` + `RULING-227` context
(19/20) — all on closed/`SHIPPED`/`FINDING`/`HANDOVER`-status streams, mostly
`work_worktree:` frontmatter or `check:` fields recording what was actually
run at filing time. **None of these needed a fix and none were touched.**

**7 references are genuinely live and forward-looking** — found in *other*
streams' open or ACTIVE chains, which this stream does not own and per
circle-of-control (CLAUDE.md S7) does not edit:

1. `projects/zero-employee/sow/master/GOV-MASTER-SOW-16-the-donewhen-was-the-bug.md`
   — `status: BLOCKED`. `done_when` and body literally instruct
   `cd /Users/rodbot/code/sovereignagents/sow-lint` as part of an unblock
   ritual. **Directly verified by this stream** (grep + status check) — this
   is the most actionable of the seven.
2. `projects/zero-employee/sow/master/GOV-MASTER-SOW-22-handover-before-restart-covers-gate-still-owed.md`
   — `FINDING`, frames "the real fix belongs in `zeroemployeeorg/sow-lint`'s
   own source" as unfixed and forward-pointing.
3. `projects/ducktyper/sow/editorial-recon/EDITORIAL-RECON-SOW-01-findings-rev-t.md`
   — `status: HELD`. **Directly verified by this stream**: a standing
   self-lint instruction, `cd /Users/riverar/repos/profrodai/sovereignagents/sow-lint
   && uv run sow-lint <abs-path>` — note this is a *different* absolute path
   (another machine/user), so this is a second dead checkout, not the one this
   SOW deleted; still a live instruction pointing nowhere.
4. `projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-02-disposition-held.md`
   — `HELD`, an explicit resume-pointer naming a sow-lint path to run before
   filing.
5. `projects/ducktyper/sow/guide-sweep/GUIDE-SWEEP-SOW-01-recon-and-two-forks.md`
   — `RULING-REQUESTED` (open), proposes adopting this now-dead path as the
   canonical documented location in a skill.
6. `projects/ducktyper/sow/master/BOOT-MASTER-successor-2026-07-15.md` — an
   ACTIVE boot/handover doc's "REPO MAP" section, read-as-instructions by
   design for the next Master.
7. `ruling/RULING-319-...md` itself — the ruling text quoting its own
   `rm -rf`/archive instructions. Not a defect; this is the source charter,
   correctly describing the (now largely completed) action.

Three additional files were borderline and judged (A)/historical on read
(a `CLOSEOUT`, a `SHIPPED` closeout flagging debt in a *different* file, and a
`_legacy` postmortem) — not relisted here as live.

**Zero of these seven were edited by this stream.** They sit in five other
chains (`master` x2, `editorial-recon`, `doctrine-recon`, `guide-sweep`), most
already `BLOCKED`/`HELD`/`RULING-REQUESTED` (i.e., already flagged for
attention by their own seats) rather than closed streams this cleanup could
silently corrupt. Routing them is Master's act — named in `next_three_acts`.

## E — Discipline ledger

- Escalation condition fired literally (`825ac61` != `8fa7707`) but was
  investigated rather than either blind-deleted-through or blind-halted —
  ancestor check + reflog resolved it as "or later," not "active use."
- Irreversible act (the `rm -rf`) was the last thing done after every other
  check passed, per the charter's own sequencing.
- `gh repo archive` permission failure was root-caused (`.permissions` JSON),
  not retried blind, not laundered around with a different account.
- Sweep found live references outside this stream's scope; reported rather
  than silently fixed (would have been scope creep across five foreign
  chains) or silently dropped (would have lost the finding).
- Channel audit: all decisions/findings this session are filed in this SOW;
  no chat-only decision. No ruling-request opened — this is a HANDOVER on an
  external (permissions) block, not a design fork needing a ruling.

## F — Resume pointer

Next seat (with GitHub admin/maintain rights) runs
`gh repo archive sovereignagents/sow-lint --yes`, confirms via
`gh api repos/sovereignagents/sow-lint --jq '.isArchived'` -> `true`, and
either this chain's next rev or a Master CLOSEOUT marks RULING-319 SS5/S6 as
discharged. Master separately routes SS D's seven findings to their five
owning chains.
