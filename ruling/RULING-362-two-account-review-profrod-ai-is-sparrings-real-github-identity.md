---
ruling: "362"
title: "Branch-protection review requirement, made real instead of toggled:
  `profrod-ai` is now a live, independent GitHub collaborator identity
  (write access, all 5 actively-protected repos) that Sparring's own
  sessions authenticate as, distinct from Master/little-Claude's
  `matorclawson`. `required_approving_review_count: 1` on every repo's
  branch-protection ruleset stays permanently at 1, satisfied by
  `profrod-ai` running `gh pr review <n> --approve` after actually
  reading the diff -- not by an admin repeatedly dropping the count to 0
  to unblock a merge and restoring it after, which the operator correctly
  named as review theater that both defeated the point of the check and
  cost real manual toggling on every merge round. Machine-local
  identity-switching (a sourced `zeo-seat-account` shell function, tmux
  window-name convention, isolated `GH_CONFIG_DIR`/SSH-key pairs) makes
  the correct identity the automatic default per seat, not a
  remember-every-time manual step."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "Operator, live in-session 2026-08-22: after watching the
  review-count-toggle workaround used to land RULING-360's own PRs, named
  it directly -- 'we can't each time remove the number of approving
  reviews and then enable them again, it is so inefficient, and
  ultimately, it defeats the purpose, as we aren't really doing any
  review, we are just lying to ourselves' -- and chose, from three
  options offered, a real second identity for Sparring over both
  permanently dropping the review requirement and a manual per-PR
  human-approval queue. Separately confirmed working end-to-end this
  session: `profrod-ai` accepted its collaborator invitations, was
  independently verified to hold real `write` permission on all 5 repos,
  and gave real, substantive approvals (not blank rubber-stamps) on 8
  PRs across 5 repos, all of which then merged clean."
created: 2026-08-22
updated: 2026-08-22
landing_commit: self
folds_into: roles/agents/zeo-sparring.md
conformance: "(1) `required_approving_review_count` stays at 1,
  permanently, on every ruleset covering
  rodriveracom/org-zeroemployeeorg, zeroemployeeorg/zero-employee,
  rodriveracom/ducktyper, rodriveracom/org-ducktyper-ai, and
  rodriveracom/org-profrodai -- confirmed live this session, not toggled
  again absent a new, separately-ruled reason. (2) A Sparring session,
  before approving any PR, actually reads the diff (or, at minimum, the
  filing/commit messages it summarizes) -- an approval with no
  substantive review body attached is the same rubber-stamp failure the
  toggle was, wearing a different mechanism; §2 below states this as a
  standing instruction, not merely a hope. (3) `profrod-ai`'s token/SSH
  key are scoped to review + push (not admin) -- it cannot itself alter
  branch-protection rulesets, matching the same real-second-party
  reasoning that makes its approval meaningful. (4) The local
  `zeo-seat-account` mechanism (~/.config/zeo-seat-account.sh,
  ~/.tmux.conf window-name convention) is the DEFAULT path for selecting
  an identity on matormini; a seat that finds itself operating as the
  wrong account for its role should self-correct (source the right
  profile) rather than proceed under the wrong identity, per S3."
cosign: "org-scope; a real, standing change to how this org's own review
  mechanism works, cross-tool (Claude Code and Codex Sparring seats both
  use the same profrod-ai identity). Sparring's own review of this
  ruling is invited but not required before the mechanism goes live --
  unlike RULING-360/361, the underlying change here isn't a doctrine
  reinterpretation Sparring needs to co-sign before it binds; it's an
  operator-directed infrastructure change already tested working live,
  named here for the corpus record. A Sparring session should still read
  this ruling at boot per the roles/agents/zeo-sparring.md fold."
binds: [master, sparring, all-streams]
binds-class: role
genre: ruling
---

# RULING-362 — the review requirement is real now: profrod-ai is Sparring's own GitHub identity

## 0 — what was broken, named plainly by the operator, not smoothed over

Landing RULING-360's own PRs required GitHub's branch-protection ruleset to
approve a merge (`required_approving_review_count: 1`), but `matorclawson`
— the identity every Master/little-Claude session runs as — authored every
one of those PRs, and GitHub correctly refuses to let an account approve
its own PR. The only way to unblock a merge was an admin (the operator, the
only identity with `admin` rather than `write` on any of the 5 repos)
repeatedly PATCHing the ruleset's `required_approving_review_count` to `0`,
merging, then PATCHing it back to `1`. The operator named exactly why this
was wrong, not just annoying: **it is not a review** — nobody read anything,
the number just moved down and back up. Leaving it at `0` permanently was
considered and correctly rejected too: that would remove the one real thing
branch protection was built to provide (a genuine second check before code
reaches trunk), which is the opposite of the fix this session's own
`RULING-359`/`RULING-360` work was trying to build toward.

## 1 — RULED: profrod-ai is a real, live, independent identity — confirmed working, not merely proposed

`profrod-ai` (a real GitHub user account, distinct from the `profrodai`
*organization* that owns the `profrodai/org` corpus root — named here
because the two are easy to conflate and this ruling's own drafting nearly
did) is now:

- Authenticated via its own SSH key (`~/.ssh/id_ed25519_profrodai`,
  registered on the account) and its own `gh` OAuth token, isolated from
  `matorclawson`'s in a separate `GH_CONFIG_DIR`
  (`~/.config/gh-profrodai/`), confirmed via `gh auth status` showing two
  genuinely distinct logged-in identities on the same machine
  simultaneously.
- A real `write`-permission collaborator on all 5 actively-protected
  repos (`rodriveracom/org-zeroemployeeorg`, `zeroemployeeorg/zero-employee`,
  `rodriveracom/ducktyper`, `rodriveracom/org-ducktyper-ai`,
  `rodriveracom/org-profrodai`) — confirmed by direct
  `gh api repos/<repo>/collaborators/profrod-ai/permission` query on each,
  not assumed from the invitation having been sent.
- **Proven, not merely provisioned, this same session**: `profrod-ai` gave
  8 real, substantive approvals (each with a written review body citing
  the specific finding/scope being approved, not a blank click) across all
  5 repos, and every one of those PRs then merged clean through the
  unmodified `required_approving_review_count: 1` ruleset — including the
  ORIGINAL PR that started this whole chain
  (`org-ducktyper-ai#3`, the Codex Sparring session's own trunk-gate
  deadlock finding).

## 2 — RULED: what "Sparring approves" means, so this doesn't become the same theater in a new shape

An approval from `profrod-ai` is only a real review if it is one. Standing
instruction, binding on every Sparring session going forward: **read the
PR's actual diff or its filing/commit messages before approving; the
review body states what was checked, not just "approved."** An approval
with no substantive body, or one that merely echoes the PR title, is the
same rubber-stamp failure the toggle-workaround was — a different
mechanism producing the identical lie ("this was reviewed" when nothing
was). This session's own 8 approvals are the working example: each named
the specific claim verified (e.g. "verified this session: 3 rewritten
tests correctly assert the new warn-but-land behavior... full suite
888/888 confirmed green twice" for `zero-employee#6`), not a bare
approval.

## 3 — RULED: identity selection is automatic by default, not a remembered manual step

A wrong-identity mistake (a Sparring session accidentally approving as
`matorclawson`, or a Master session accidentally filing as `profrod-ai`)
would silently recreate the "same party wearing two hats" defect this
ruling exists to fix. Rather than rely on every session remembering to
run the right `gh auth` command, matormini now has:

- `~/.config/zeo-seat-account.sh` — a sourced shell function
  (`zeo-seat-account master` / `zeo-seat-account sparring`) that sets
  `GH_CONFIG_DIR` and `GIT_SSH_COMMAND` (pointing at the right SSH key)
  together, so `gh` and raw `git` both resolve to the same identity.
- `~/.tmux.conf` — a window-name convention (`sparring*` selects
  `profrod-ai`; anything else defaults to `matorclawson`) propagated via
  `TMUX_WINDOW_NAME` into each new pane's environment.
- `~/.zshrc` — reads `TMUX_WINDOW_NAME` at shell start and applies the
  matching identity automatically, so a correctly-named tmux window needs
  no manual step at all.

This is a convenience default, not the actual security boundary — the real
enforcement is which SSH key/token a `gh`/`git` invocation is holding, not
what a tmux window happens to be named. A session that finds itself
operating under the wrong identity (e.g. `gh auth status` shows
`matorclawson` inside what should be a Sparring round) should correct it
directly (`source ~/.config/zeo-seat-account.sh sparring`) rather than
proceed, per this ruling's own `conformance` §4.

## 4 — a separate, real fix landed the same session, named here for the record

Two unrelated defects surfaced and were fixed while building this
mechanism, both affecting every shell on matormini, not just the
account-switching work:

1. **`eza`/`bat` aliased over `ls`/`cat`** repeatedly broke agent tool
   calls (Claude Code, Codex) that assume plain POSIX `ls`/`cat` output
   and flags — confirmed directly this session (an `ls` call choking on a
   directory-name-shaped argument as an invalid `--icons` value, mid-round,
   during this session's own triage work). Removed from `~/.zshrc`
   entirely rather than gated behind an "is this interactive" check, since
   a real test showed agent-spawned shells report `interactive` true too
   — the guard would not have actually excluded them. `eza`/`bat` remain
   installed and usable by their real names for a human at a real
   terminal.
2. **Powerlevel10k's `gitstatus` daemon failed on every non-terminal shell
   start** ("can't change option: monitor", "gitstatus failed to
   initialize", printed to stderr before any real command ran) — the
   daemon needs real job control a non-terminal subshell doesn't have.
   Fixed by loading the full `powerlevel10k` theme (and its instant-prompt
   cache) only when `[[ -t 1 ]]` (a real terminal), falling back to a
   plain theme (`robbyrussell`) otherwise — the only fix that actually
   suppressed the error, since no documented flag disables gitstatus
   without disabling the theme's own init path that starts it.

Both fixes were verified against the actual failure mode (a real
non-terminal invocation reproducing the original error, then confirmed
clean after) and against the real terminal case staying unchanged (the
operator's own actual prompt/theme experience untouched).

## 5 — reception

**To Master and every stream:** run as `matorclawson` (the default; no
action needed for ordinary work). Never approve your own PR under any
identity — that was never the point of this mechanism and defeats it
identically to the toggle it replaces.

**To Sparring:** run as `profrod-ai` (tmux window named `sparring*`, or
`source ~/.config/zeo-seat-account.sh sparring` directly). Your approval is
now a real, permanent, mechanically-enforced gate — read the diff, state
what you checked, per §2. This is in addition to, not a replacement for,
your own standing filed-cosign discipline on doctrine-level rulings; a
GitHub PR approval and a written Sparring cosign artifact answer different
questions (this code/filing is safe to land vs. this doctrine reasoning is
sound) and both remain real, separate acts.

**To the operator:** the toggle workaround is retired as of this ruling.
If a PR needs to land and `profrod-ai`'s approval isn't yet available for
some reason (e.g. a fresh repo not yet added as a collaborator target),
the fix is adding `profrod-ai` as a collaborator on that repo — an admin
act only you can do — not reverting to the count-toggle.

## CHANNEL AUDIT

Ruled against a live, working mechanism — not a proposal awaiting
confirmation. Every claim in this ruling (identity isolation, collaborator
permission, real approvals, clean merges, the two shell fixes) was
independently verified against real command output this session, not
assumed from a prior step succeeding. Filed in the ruling chain, not chat.

— GOVERNANCE Master, 2026-08-22
