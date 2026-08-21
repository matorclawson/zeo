# CHARTER - github-workflow-adoption-implementation

> Created: 2026-08-21 · Status: PROPOSED · Authority when cut: Master
> Requested by: operator directive 2026-08-21 (direct, live in-session,
> proposing "force PRs, no direct merges" via GitHub branch protection as a
> mitigation for the concurrent-seating force-push gap `codex-concurrent-
> seating-SOW-1` found and Master independently re-verified: Codex's
> `workspace-write` sandbox does not block a `git push --force` that lands
> on a remote, and `org`'s own `.claude/settings.json`/`settings.local.json`
> today has NO protection against this for either tool)
> Governs: the actual build RULING-347 §1 already ruled but explicitly left
> unchartered ("Master owes a follow-on charter scoping a minimal CI
> workflow for `org` and `quackverse` before branch protection is turned on
> for those two... Not decided here: the exact rule configuration per
> repo"). This charter does NOT reopen whether to adopt branch protection
> (decided, RULING-347 §1) -- it builds it.

## WHY THIS IS URGENT NOW, NOT JUST "the ruling from earlier today"

RULING-347 named this as real, needed work, but nothing forced it to happen
today. What forces it now: `codex-concurrent-seating-SOW-1` (read in full,
same chain, projects/org/sow/codex-concurrent-seating/) found, and Master
independently re-verified with a SEPARATE live test (built a fresh disposable
fixture + fake remote from scratch, ran `codex exec --sandbox workspace-write`
with a real authenticated session, confirmed the force-push landed on the
remote, confirmed via direct `git show-ref` on the remote afterward) that
**Codex's sandbox does not mechanically prevent a force-push from actually
reaching a remote** -- the sandbox fences local filesystem writes only, not
the semantic/network effect of a git command. Combined with the also-verified
fact that `org`'s own live `.claude/settings.json` has no permissions block
and `settings.local.json` explicitly allows push/merge/rebase unrestricted,
**`org`'s trunk is not mechanically protected against a force-push from
EITHER Claude Code or Codex today.** The operator's own instinct -- require
PRs, no direct merges, enforced by GitHub itself rather than either tool's
local sandbox -- is exactly RULING-347's own already-decided mechanism
(GitHub-side required status checks + required reviewers on `main`), just
never built. This charter builds it, `org` first.

## THE JOB, IN SEQUENCE (org first, then zero-employee/ducktyper in parallel)

### Part 1 — `org`: minimal real CI, then branch protection (the two-step RULING-347 §1 named as a real dependency)

`org` has NO GitHub Actions workflow today (confirmed live this session,
`.github/workflows/` does not exist) -- a required-status-check rule needs a
real check to name, so this has to land in this order:

1. **Find or build the minimal, real, already-proven-locally check(s) to
   run in CI.** `org`'s own `CLAUDE.md` doctrine references `sow-lint`
   grading and self-lint-before-filing discipline (`CLAUDE.md` §5/Rev 12)
   as a real, standing mechanism -- find the actual command this maps to
   (check `zeo doctor`, `zeo --commit-check`, or equivalent -- read `zeo
   --help`/`zeo doctor --help` directly, do not guess the verb name) and
   confirm it runs clean, locally, right now, before wiring it into CI. If
   `zero-employee` ships a real gate command usable against a corpus repo
   (it has its own `make verify`/pytest suite -- check whether `zeo doctor`
   or similar is the corpus-side equivalent), use that as the CI job's real
   content -- do not invent a new check, reuse what already exists and is
   already trusted.
2. **Write `.github/workflows/<name>.yml`** running that check on `pull_request`
   (and optionally `push: branches: [main]`, matching `ducktyper`'s own
   `content-lint.yml` shape -- read it directly as a real, working pattern
   already in this org's fleet, don't design from scratch) -- keep it
   genuinely minimal (this is the CI-first PREREQUISITE, not a full test
   suite port), scoped to real, already-passing checks only.
3. **Verify the workflow actually runs and passes** on a real PR against
   `org` (open one, even a trivial one, to prove the Action fires and goes
   green) before touching branch protection at all -- a required status
   check that has never actually run green is worse than no check, it can
   permanently block merges.
4. **Turn on GitHub branch protection on `org`'s `main`**: required pull
   request before merging (closes the direct-push/direct-force-push gap the
   operator asked about specifically), required status check naming the new
   CI job from step 2, required reviewers (name a count -- 1 is the minimum
   that satisfies "not a direct merge"; check `zero-employee`'s own `pypi`
   Environment convention, `prevent_self_review: false`, as a real precedent
   for what to set here and whether the same soft spot applies -- name it
   plainly if it does, do not silently repeat the same gap RULING-351's own
   session already found and left open for `pypi`). **Decide and state
   plainly** whether "include administrators" is set -- RULING-347 §1 named
   this as real, unresolved, with a real cost (an admin working solo can
   lock themselves out of their own hotfix path) -- pick a default (this
   charter's own lean: set it, since an unlockable admin bypass on the exact
   repo just found to have zero protection defeats the point of doing this
   at all; a stuck admin can still temporarily disable the rule via the
   GitHub UI/API in a genuine emergency, which is a deliberate, visible,
   audit-logged act, unlike a silent bypass) but flag this as a real
   judgment call for Master/operator confirmation, not something to bury as
   already-settled.

### Part 2 — `zero-employee` and `ducktyper`: branch protection only (they already have real CI)

Both repos already have working GitHub Actions (`zero-employee`: `ci.yml`/
`publish.yml`; `ducktyper`: `content-lint.yml` at minimum, verify if there
are others) -- no CI-first prerequisite blocks these two. For each:

1. Confirm the real, current, passing workflow name(s) to require as a
   status check (read `.github/workflows/` directly, verify the workflow
   actually passes on the current `main` HEAD before requiring it).
2. Turn on branch protection: required PR, required status check(s) from
   step 1, required reviewers (same count/rationale as Part 1 step 4 --
   consistency across the fleet matters here, don't pick a different number
   per repo without a real reason).
3. Same "include administrators" judgment call as Part 1 -- state the
   decision and reasoning per repo, they need not be identical if a real
   reason differs (e.g. `zero-employee`'s `pypi` publish flow may have a
   real operational reason to differ from `org`'s pure-corpus repo shape --
   investigate, don't assume symmetry).

### Part 3 — `quackverse`: name the gap, do not build (still genuinely blocked)

`quackverse` also has no CI (per RULING-347 §1's own original recon) and is
not checked out on this machine (`codex-concurrent-seating-SOW-1`'s own
finding: could not independently re-verify quackverse's `.claude/settings.json`
state this session for the same reason). **This charter does not require
quackverse work** -- name its status plainly in your closing SOW (still
needs CI + branch protection, still not started, still not this session's
reach) rather than silently drop it.

## EXPLICITLY OUT OF SCOPE

- Reopening whether to adopt branch protection at all (decided, RULING-347).
- Building any Codex-side or Claude-Code-side sandbox/hook mechanism as an
  ALTERNATIVE to GitHub branch protection -- `codex-concurrent-seating-SOW-1`
  named a `ducktyper`-style `check-trunk-guard.sh` hook as one possible
  mitigation approach; the operator's own live direction was GitHub-side
  protection specifically, which this charter builds. If, once this lands,
  a real gap remains that only a local hook would close (e.g. protection
  against a force-push to a NON-main branch, which required-PR-on-main does
  not fence), name that as a real, separate, still-open item -- do not build
  it under this charter without checking back.
- Rewriting or expanding `org`'s CI beyond the minimal real check(s) needed
  to make branch protection meaningful -- broader CI investment, if wanted,
  is separate future work.

## GROUND ALREADY ESTABLISHED, DO NOT RE-INVESTIGATE

- RULING-347 (adopt branch protection, CI-first dependency named).
- `codex-concurrent-seating-SOW-1` (the live force-push gap, both in Codex's
  sandbox and in `org`'s own settings.json/settings.local.json today --
  independently re-verified by Master with a separate live test before this
  charter was written).
- `ducktyper`'s `check-trunk-guard.sh` and `content-lint.yml` are real,
  already-working, already-battle-tested references for pattern-matching
  against, not to be modified by this charter.

— GOVERNANCE Master, 2026-08-21
