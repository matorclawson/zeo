# CHARTER - private-repo-account-migration-build

> Created: 2026-08-22 · Status: PROPOSED · Authority when cut: Master
> Requested by: operator directive 2026-08-22 (direct, live in-session):
> "we can have an org in rodriveracom where ducktyper and profrod-site will
> be located... we need to implement some form of 'removal' service where
> there is a source org and a destination org and projects can be
> transferred from one to the other with all its content" -- followed by
> two scoping decisions: destination is the operator's personal
> `rodriveracom` account (not a new org), and the FULL scope is all 37
> private repos across all 3 orgs, eventually, as one program of work, not
> just the 3 originally-named projects.
> Governs: the actual BUILD of a reusable migration mechanism, plus
> execution of the migration itself (repo-by-repo), following on from
> `private-repo-account-migration-SOW-1`'s already-completed recon (read it
> in full first -- it answers most of this charter's open mechanical
> questions already). This charter does NOT redo that recon.

## GROUND ALREADY ESTABLISHED (private-repo-account-migration-SOW-1, read in full, do not re-investigate)

- **37 real private repos** across 3 orgs (`zeroemployeeorg`: 14 real +
  1 disposable test fixture the investigating stream created and archived
  but could not delete, `delete_repo` scope missing -- Master should clean
  this up personally, it is NOT a 38th real target;
  `ducktyper-ai`: 9; `profrodai`: 13). Full per-org lists are in that SOW's
  own ledger -- read them there, do not re-enumerate from scratch.
- **Only 3 are real zeo corpus roots**: `zeroemployeeorg/org`,
  `ducktyper-ai/org`, `profrodai/org` (confirmed via the `claude-md/
  CLAUDE.md` marker test). These are the highest-blast-radius, highest-
  priority targets -- migrate these with the most care and verification,
  even though the operator's own scope decision means all 37 eventually move.
- **Transfer permission is a hard wall, confirmed by a real, live 422**:
  the `matorclawson` identity this session and every dispatched stream runs
  under is `member` (not `owner`) in all three orgs. GitHub's own docs,
  quoted verbatim in SOW-1: transferring a repo requires org-owner
  permissions or repo-admin permissions. **No stream, and no future Master
  session running as this identity, can execute the actual `gh repo
  transfer` API call.** This is not a bug to route around -- per the
  operator's own second scoping decision this session, the tool should do
  everything it safely can, and the operator executes the actual transfer
  step personally, every time, for every one of the 37 repos.
- **`zeo` itself barely depends on `sow_repo`/`work_repo` frontmatter
  accuracy**: `sow_repo` is never read for navigation (display/citation
  only); `work_repo` has exactly one soft, non-blocking read
  (`orient.py:358-359`, a display hint); `sow_worktree`/`work_worktree` are
  never read back programmatically anywhere. This means frontmatter
  correctness across however many SOW files exist per migrated repo is
  LOW-PRIORITY relative to the actual GitHub-side transfer and local path
  correctness -- do not over-invest here.
- **Symlinks behave correctly for every real git operation this org's
  doctrine relies on** (commit, push, fetch, worktree add/list/remove),
  confirmed live on the real installed git version (2.55.0), with one named
  nuance (`git worktree list` normalizes to the real, non-symlinked path in
  its own output -- cosmetic, not a functional break).
- **GitHub's own transfer mechanics, confirmed from current docs**: git
  history/SHAs are preserved exactly; a redirect covers `git clone`/`fetch`/
  `push` against the OLD `owner/repo` URL, not just browser/API traffic
  (though GitHub's own docs recommend updating remotes manually rather than
  relying on the redirect long-term); org-to-personal-account transfers keep
  only the new owner's own issue assignments, others are cleared;
  **transferring a private repo TO a Free-tier account or org loses
  protected-branches/Pages access** -- this is the exact mechanism the
  operator's plan depends on working in reverse (moving TO the ALREADY-PRO
  `rodriveracom` account to GAIN it). **SOW-1 could not independently
  verify `rodriveracom`'s current Pro status** (no credential for that
  account existed in that session) -- this charter's own build should
  include a real pre-flight check for this before any transfer is attempted
  for real, not assume it based on the operator's own unverified statement.
- **A directly on-point internal precedent exists**: this org already lived
  through an org-level rename (`sovereignagents` -> `zeroemployeeorg`), and
  its own ratified doctrine `TOPOLOGY-02 §3` already answers the "do we
  retroactively edit old path/org-name references" question. Read and apply
  that precedent rather than re-deriving a fresh answer to the same
  question.
- **Real blast radius of hardcoded absolute/org-name paths**: 2,614
  occurrences across 899 files in `org` alone (this session's own shipped
  work -- `docs/codex-swap.md`, every `.codex/agents/*.toml` persona, every
  ruling filed today citing an absolute path -- is part of this count).

## THE JOB

This charter has TWO real parts: (A) build a reusable mechanism, (B) use it,
repo by repo, starting with the 3 corpus roots. Both are real work; do not
treat (A) as a prerequisite gate that must fully complete in the abstract
before (B) starts on the highest-priority repos -- build enough of (A) to
safely do the FIRST real migration, learn from it, then generalize.

### Part A — the reusable mechanism

Design and build (this is real code, not just a design filing -- SOW-1
already did the design/recon phase; this charter authorizes the actual
build) something in the shape the operator named: a source-org /
destination-account transfer helper. Concretely, this should include:

1. **A pre-flight check step**: verify the destination account's real plan
   tier live (`gh api users/rodriveracom` or the equivalent authenticated
   call, run under the OPERATOR's own auth since a `matorclawson`-scoped
   token cannot see billing details for another account) before treating
   any transfer as safe -- SOW-1 named this as a real, unverified
   assumption the whole plan depends on. Do not skip this.
2. **An enumeration/tracking step**: given SOW-1's own real, current list of
   37 repos, produce a real, trackable manifest (a checklist file in this
   corpus, or a `zeo`-native mechanism if one fits better -- your call,
   grounded in what already exists) recording, per repo: source org, real
   private/corpus-root status (from SOW-1's own findings), migration status
   (not started / operator-transferred / local-paths-updated / verified),
   so a 37-repo program of work doesn't lose track of where it is across
   multiple sessions.
3. **A "prepare the transfer" step the tool CAN safely do** (no owner
   permission needed): for a named repo, produce the exact, ready-to-run
   command(s) the OPERATOR needs to execute personally (the real `gh repo
   transfer <owner>/<repo> rodriveracom` invocation, or the exact UI steps
   if the operator prefers that), plus whatever local-repo prep is safe to
   do BEFORE the transfer (e.g., confirming the local checkout is clean and
   pushed, so nothing is lost mid-transfer).
4. **A "after the transfer" step**: once the operator confirms a specific
   repo's transfer completed, update the local git remote
   (`git remote set-url origin <new-url>`), apply whichever local-path
   convention approach (rename vs. symlink vs. registry) the operator/Master
   picks from SOW-1's own comparison (see "ONE REAL DECISION OWED" below),
   and verify the repo is genuinely reachable and functional post-move
   (a real `git fetch`, not just a config-file check).
5. **For corpus roots specifically** (`org`/`org`/`org`, the 3 highest-
   priority repos): after a transfer, verify `zeo --triage .` (or the
   equivalent corpus-health command) still runs correctly against the
   moved corpus, and that the `.codex/agents/*.toml` personas installed
   THIS SESSION (via `codex-swap-ux`'s own fleet rollout) still resolve
   correctly relative to whatever local path convention is chosen.

**Whether this becomes a real `zeo` CLI verb (e.g. `zeo migrate-project`)
built into the shipped tool, or a standalone script living in this corpus,
is an implementation judgment for whoever builds it** -- the operator asked
for "a real, general zeo verb/script," which leaves this open; investigate
`zero-employee`'s own contribution conventions (does a new verb need a real
test suite addition, `make verify` passing, etc. -- yes, per this session's
own precedent with the `--codex` scaffold work) before deciding which shape
fits better, and name the reasoning in your filing rather than picking
silently.

### Part B — the first real migration: the 3 corpus roots

Once Part A's mechanism exists (at minimum, steps 1-4 above, even if not
yet a polished general tool), use it for the 3 highest-priority repos
first: `zeroemployeeorg/org`, `ducktyper-ai/org`, `profrodai/org`. For each:

1. Prepare the transfer (Part A step 3).
2. **Stop and hand off to the operator for the actual `gh repo transfer`
   call** -- per the operator's own explicit decision this session, this
   step is never automated under this session's identity, always executed
   by the operator personally.
3. Once confirmed transferred, complete the local-path/remote update (Part
   A step 4) and corpus-health verification (Part A step 5).
4. File a real SOW per repo (or one SOW covering all 3, if that reads more
   coherently) documenting exactly what moved, what verification ran, and
   the manifest's updated state.

**Do not start migrating any of the other 34 non-corpus-root private repos
under this charter** -- the operator's own scope decision names all 37 as
the eventual goal, but this charter's own build-and-first-use scope is the
3 corpus roots; the remaining 34 are real, tracked (via Part A step 2's
manifest), future work under the same reusable mechanism, not this
charter's own execution scope.

## ONE REAL DECISION OWED BEFORE PART A STEP 4 CAN RUN FOR REAL

SOW-1 compared three approaches for the local-path question (rename the
local directory to match; symlink the old path to the new location; build
some registry/indirection mechanism) without picking one, per its own
design-genre scope fence. **Whoever builds Part A must either get a Master
ruling on this first, or -- if the charter-writer (Master) already has
enough evidence from SOW-1 to rule directly rather than route through
another full design/Sparring round -- rule on it as part of accepting this
charter.** Given this doesn't look like it reopens any doctrine (it's an
implementation-detail choice within an already-decided migration), a full
Sparring co-sign round is probably not required per RULING-286 §4's own
"doctrine-level, cross-repo" threshold -- but state that judgment plainly
when ruling, don't silently skip Sparring review without naming why.

## EXPLICITLY OUT OF SCOPE

- Executing any real `gh repo transfer` call under this session's own
  identity -- structurally impossible (confirmed 422) and, even if it were
  possible, explicitly reserved for the operator per their own decision.
- Migrating any of the 34 non-corpus-root private repos under this
  charter's own execution scope (Part B) -- track them, don't move them yet.
- Upgrading any org's billing tier (decided against this session).
- Rewriting `sow_repo`/`work_repo` frontmatter across the full historical
  SOW corpus as a blocking prerequisite -- SOW-1's own finding is this is
  low-priority; a mechanical, best-effort update as part of Part A step 4 is
  fine, a dedicated mass-rewrite project is not this charter's job.

— GOVERNANCE Master, 2026-08-22
