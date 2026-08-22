# CHARTER - private-repo-account-migration

> Created: 2026-08-22 · Status: PROPOSED · Authority when cut: Master
> Requested by: operator directive 2026-08-21/22 (direct, live in-session):
> "we have github pro in my personal account, but all the orgs are free, we
> will keep all the public repos there, and move all the privates to my
> personal account" -- followed by a direct question naming the real
> unresolved mechanics: repo renaming, local directory/symlink conventions,
> and how the corpus tooling (zeo, Claude Code, Codex) keeps finding the
> right repo pairing afterward.
> Governs: a `design/` filing (RULING-286's fifth genre) comparing real
> approaches, then whatever ruling that design resolves into. This charter
> does NOT itself decide the migration mechanism -- it assigns the
> investigation, same discipline as `codex-multi-tool-adoption`,
> `github-workflow-adoption`, and `codex-concurrent-seating` before it.

## WHY THIS IS ITS OWN CHARTER, NOT AN EXTENSION OF github-workflow-adoption-implementation

The branch-protection work (`github-workflow-adoption-implementation-SOW-1`,
already shipped and verified live on `zeroemployeeorg/zeocore`'s `main`)
surfaced a real, hard blocker: GitHub Free (org or personal, doesn't matter
which) does not support branch protection on PRIVATE repos at all -- only
Pro/Team+ tiers do. The operator's own decision, made live this session: all
THREE orgs (`zeroemployeeorg`, `ducktyper-ai`, `profrodai`) stay on Free.
Public repos stay where they are (branch-protectable today, no billing
change, no migration). **All private repos move to the operator's own
personal GitHub account (`rodriveracom`), which already carries a paid Pro
plan** -- this closes the billing wall without an org-wide paid upgrade.

This is NOT a small follow-on to the branch-protection work. It is a real
account-ownership change to a genuinely large slice of this org's operating
surface: `zeroemployeeorg/org` (the SOW/ruling corpus itself, ~2,089 SOW
files, 155 rulings, 1,978 commits of decision history), `zeroemployeeorg/
ducktyper` (confirmed private), `ducktyper-ai/org` and `profrodai/org` (both
corpus roots equipped with real Codex personas THIS session -- verify their
current visibility, do not assume), and potentially other private repos in
each org not yet enumerated. A repo rename/transfer changes its GitHub URL,
which affects: local git remotes everywhere it's cloned, any CI secrets/
webhooks configured against the old owner/name, GitHub Pages if any repo
uses it, and -- the operator's own specific, real question -- how `zeo`'s
own `sow_repo`/`work_repo`/`sow_worktree`/`work_worktree` frontmatter
(present in literally every one of ~2,089 SOW files) and every human/agent's
local directory layout stays coherent afterward.

## GROUND ALREADY ESTABLISHED THIS SESSION, DO NOT RE-INVESTIGATE

- Confirmed live: `zeroemployeeorg`, `ducktyper-ai`, `profrodai` are all on
  the GitHub Free plan (`gh api orgs/<name>` `.plan.name == "free"`).
- Confirmed live: `zeroemployeeorg/org` and `zeroemployeeorg/ducktyper` are
  private; `zeroemployeeorg/zero-employee` is public.
- Confirmed by direct source read (`zero_employee/core.py`, `migrate.py`,
  `orient.py`): `zeo` itself does NOT hardcode any org name or GitHub URL
  shape anywhere in its own logic. `sow_repo`/`work_repo` are free-text
  fields (in fact `Any`-typed in `schemas/sow.py`, per `core.py`'s own
  `check_sow_repo_placeholder` comment) and `sow_worktree`/`work_worktree`
  are real local filesystem paths, not derived from the repo's remote name.
  This means the MECHANISM has no structural objection to a rename/move --
  the real question is what values to put in ~2,089 files, and whether that
  even needs doing (see item 2 below -- it may not).
- Confirmed live: `zeroemployeeorg/org` and `profrodai/org`/`ducktyper-ai/org`
  are the 3 real zeo CORPUS roots on this machine (per `codex-swap-ux`'s
  own fleet-rollout scoping this same session) -- these are the highest-
  blast-radius repos in this migration, not incidental ones.
- `github-workflow-adoption-implementation-SOW-1` (read in full) already
  named and handed off the exact `gh api` branch-protection call shape --
  this charter's own findings should note which repos, once moved, become
  eligible for that same treatment under the operator's Pro plan.

## THE JOB

Investigate, with real evidence -- read real `zeo` source, test on a
disposable fixture repo before recommending anything be done for real to
`org`/`ducktyper` -- and produce a `design/` filing comparing real
approaches. **Do the recon and comparison. Do not execute a rename/transfer
of any real repo this org depends on -- that is a Master ruling, once this
filing exists, and even then an act Master should perform personally given
today's own precedent (the branch-protection flip was deliberately kept out
of a stream's hands for exactly this "admin-scope, hard-to-reverse" reason).**

### 1. What does a GitHub repo rename/transfer actually do, mechanically, verified not assumed

- Does `gh repo transfer` (or the Settings-UI equivalent) preserve the
  repo's issues, PRs, stars, and -- critically -- does it preserve `git`
  history/SHAs exactly, or does anything about the object database change?
  Read GitHub's own current docs, don't rely on general knowledge that may
  be stale.
- Does GitHub set up an automatic redirect from the old `owner/repo` URL to
  the new one (GitHub is documented to do this for renames within an org;
  verify whether an ORG-TO-PERSONAL-ACCOUNT transfer behaves the same way,
  it may not)? If a redirect exists, does it cover `git clone`/`git push`/
  `git fetch` over the old remote URL, or only browser/API requests? Test
  this for real on a disposable throwaway repo (create one, transfer it,
  observe) rather than trust documentation prose alone -- this whole
  session's own discipline.
- What happens to existing LOCAL clones on this machine and any other
  machine (the operator's, any concurrent session's) that have `origin`
  pointing at the old `owner/repo` URL? Does `git push`/`git fetch` keep
  working transparently (if GitHub's redirect covers git protocol), or does
  every local clone need `git remote set-url origin <new-url>` run by hand?

### 2. Do the ~2,089 SOW files' `sow_repo`/`work_repo` frontmatter fields actually need to change at all?

- Read how `zeo` actually USES these fields at runtime (`grep` every real
  call site, not just the schema definition) -- are they read for anything
  besides display/documentation (e.g. does `zeo --triage`, `zeo orient`, any
  authoring verb, actually re-derive a filesystem path FROM `sow_repo`'s
  string value, or is `sow_worktree`/`work_worktree` -- the literal local
  path -- the only field anything actually navigates by)? If `sow_repo` is
  purely a human-readable citation/documentation field never used for actual
  navigation, changing it retroactively across 2,089 files may be far lower
  priority (a cosmetic staleness, fixable gradually or not at all) than the
  operator's question implies -- verify this precisely, do not assume either
  way.
- If `sow_worktree`/`work_worktree` (the real local paths) are what actually
  matters, and the operator's own plan keeps the LOCAL directory names/paths
  unchanged (only the GitHub-side owner changes) -- does anything actually
  break for `zeo` itself, as opposed to for a human reading `sow_repo:
  zeroemployeeorg/org` and finding it now points to a 404 (redirect
  permitting) or a renamed repo?

### 3. Local directory/path convention -- the operator's own two named ideas, plus any better one found

Investigate, with real evidence:

- **Idea A (operator's own first framing): rename the local directory too**
  (e.g. `~/code/zeroemployeeorg/org` -> `~/code/rodriveracom/org-
  zeroemployeeorg` or similar) and see what breaks -- every reference in
  every doctrine file, every hardcoded absolute path in shipped personas
  (`.codex/agents/*.toml`, `.claude/agents/*.md`), any script/hook that
  assumes the `~/code/<org>/<repo>` shape. Grep for real absolute-path
  citations across this session's own shipped work (docs/codex-swap.md,
  the persona TOMLs, RULING-351/353/347 etc. all cite real absolute paths
  under `/Users/rodbot/code/zeroemployeeorg/...`) as a concrete measure of
  blast radius.
- **Idea B (operator's own second framing): a symlink so the OLD
  `~/code/zeroemployeeorg/org` path keeps resolving** to wherever the repo
  actually lives post-move -- investigate whether a plain filesystem symlink
  is sufficient (does `git` inside a symlinked directory behave identically
  to a real directory for every operation this org's doctrine relies on --
  commit, push, worktree operations? verify, don't assume) or introduces any
  real gotcha (e.g. `git worktree` and symlinks have known historical
  rough edges in some git versions -- check the real installed git version
  and test directly on a disposable fixture).
- **A third option the operator's own message hints at but doesn't fully
  spell out: a `.zeo/` directory-level indirection** -- investigate whether
  `zeo` already has (or could cheaply gain) some kind of registry/config
  file mapping a logical org/project name to its real current local path,
  so tooling resolves the mapping instead of relying on either the literal
  directory name or a symlink. Check whether `ZEO_SOWS_ROOT` (seen used
  earlier this session) or any other existing env var/config mechanism
  already provides this, even partially.

### 4. What's the actual enumerated blast radius -- every private repo, not just the 2 already confirmed

`zeroemployeeorg/org` and `zeroemployeeorg/ducktyper` are confirmed private.
Enumerate, live, via `gh api orgs/<org>/repos --paginate --jq '.[] |
select(.private==true)'` for ALL THREE orgs (`zeroemployeeorg`,
`ducktyper-ai`, `profrodai`) -- do not assume only these two exist. Cross-
check against which of these are also real zeo corpus roots (highest
priority/highest risk) vs. incidental private work repos.

## EXPLICITLY OUT OF SCOPE

- Actually transferring, renaming, or moving any real repo this org depends
  on. This charter is recon + design comparison only, same as its
  predecessors. A follow-on charter, gated on this one's own ruling, owns
  the actual migration -- and per today's own precedent (branch-protection
  flip kept to Master personally), the actual transfer of `org`/`ducktyper`/
  the other corpus roots should very likely be a Master-personal act too,
  not delegated to a stream -- name this as a recommendation in the design
  filing, final call is Master's/the operator's.
- Re-deciding whether to keep public repos where they are (decided, this
  session, live).
- Deciding whether to upgrade any org to a paid tier instead (decided
  against, this session, live -- staying Free, moving private repos
  instead).

— GOVERNANCE Master, 2026-08-21
