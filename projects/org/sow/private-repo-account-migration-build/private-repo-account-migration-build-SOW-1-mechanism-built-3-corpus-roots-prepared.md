---
sow: private-repo-account-migration-build
n: 1
rev: a
schema_rev: 17
project: org
genre: sow
created: '2026-08-22'
updated: '2026-08-22'
supersedes:
requested_by: projects/org/sow/private-repo-account-migration/CHARTER-private-repo-account-migration-build.md
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
done_when: "Part A (steps 1-5) built and each subcommand actually run at least once live except after-transfer/verify-corpus-root (no real transfer has happened yet to run them against); Part B step 1 (prepare-transfer) run for real against all 3 corpus roots producing exact operator commands; manifest tracks all 36 real repos; disposable fixture cleanup attempted and its real disposition (deleted or still-blocked) recorded."
restaufwand: 3
abweichung: "n/a — first rev of this chain, no prior next_three_acts to diverge from"
ledger:
  - claim: plan-tier-preflight-check-built-and-run-live-real-structural-finding-not-a-todo
    state: SHIPPED
    commit: self
    check: "tools/doctrine/private-repo-migrate.sh preflight rodriveracom, run live this session. Real finding, not assumed: gh api users/rodriveracom exposes rich public profile fields (login, type, public_repos:147, followers:70, created_at, updated_at) under matorclawson's own auth, but plan is always null for a non-self account — confirmed structurally, not just for rodriveracom, by also running gh api user --jq .plan against matorclawson's OWN account (self), which ALSO returned null. Cross-checked against GitHub's own REST docs (WebFetch, live this session): 'OAuth app tokens and personal access tokens (classic) need the user scope in order for the response to include private profile information' — matorclawson's token scopes (gh auth status, live: admin:public_key, gist, read:org, repo) do not include user, which is the real, precise, structural reason, not a guess or a shrug. The script prints the exact operator-side command (gh auth switch --user rodriveracom or gh auth login --scopes user, then gh api user --jq '{login, plan}') needed to close this for real."
    gate: "live run of `tools/doctrine/private-repo-migrate.sh preflight rodriveracom`, output captured verbatim in this session"
  - claim: tracking-manifest-built-36-real-repos-3-corpus-roots-plus-33-incidental-live-spot-checked-zero-drift-from-SOW-1
    state: SHIPPED
    commit: self
    check: "projects/org/sow/private-repo-account-migration-build/MANIFEST-private-repo-account-migration.md — per-repo rows (source org, corpus-root status, migration status enum, notes) for all 36 real private repos. Live spot-check this session, gh api orgs/<org>/repos --paginate --jq '.[] | select(.private==true) | .full_name' against all 3 orgs: zeroemployeeorg 14 (+1 disposable), ducktyper-ai 9, profrodai 13 — matches SOW-1's own enumeration exactly, zero drift. Reconciled a real arithmetic discrepancy: the build charter's headline '37' and SOW-1's own '39' both undercounted/overcounted differently (37 counted the disposable fixture as a 37th real repo; 39 double-counted the 3 org/ repos on top of totals that already included them) — this manifest states the correct, reconciled 36 and shows the arithmetic."
    gate: "live gh api orgs/<org>/repos --paginate calls against all 3 orgs, this session, cross-checked against SOW-1's own table"
  - claim: prepare-transfer-step-built-and-run-live-against-real-3-corpus-roots-exact-operator-commands-produced
    state: SHIPPED
    commit: self
    check: "tools/doctrine/private-repo-migrate.sh prepare-transfer, run live against zeroemployeeorg/org, ducktyper-ai/org, profrodai/org this session. For each: confirmed local checkout clean (no tracked diffs, no staged changes) and fully pushed (HEAD == @{u}, 0 ahead / 0 behind), via real git commands, not assumed. Corrected a real, load-bearing error the charter's own prose repeated from SOW-1's framing: 'gh repo transfer' is NOT a real gh CLI subcommand — verified live via `gh repo --help` (gh 2.97.0): the TARGETED COMMANDS list has create/list/archive/autolink/clone/delete/deploy-key/edit/fork/gitignore/license/read-dir/read-file/rename/set-default/sync/unarchive/view, no transfer. The real, correct mechanism (matching what SOW-1 actually ran against its disposable fixture) is `gh api repos/<owner>/<repo>/transfer -X POST -f new_owner=<dest>`. The exact 3 commands produced: `gh api repos/zeroemployeeorg/org/transfer -X POST -f new_owner=rodriveracom`, `gh api repos/ducktyper-ai/org/transfer -X POST -f new_owner=rodriveracom`, `gh api repos/profrodai/org/transfer -X POST -f new_owner=rodriveracom`."
    gate: "live run of `tools/doctrine/private-repo-migrate.sh prepare-transfer <owner/repo> rodriveracom` against all 3 corpus roots, output captured verbatim; live git status/rev-parse/rev-list checks against all 3 local checkouts"
  - claim: after-transfer-and-verify-corpus-root-steps-built-reasoned-through-NOT-live-run-no-real-transfer-has-happened-named-honestly
    state: FINDING
    commit: self
    check: "tools/doctrine/private-repo-migrate.sh after-transfer and verify-corpus-root subcommands exist, are syntax-valid (bash -n, passing), and follow the same shell-script conventions as the proven tools/doctrine/resync-inherited-corpus.sh (set -euo pipefail, guard checks before destructive acts, no hardcoded host paths). after-transfer applies Master's ruling (RENAME convention, TOPOLOGY-02 s3 precedent) via a plain `mv`, updates the git remote, and runs a real `git fetch` as its own verification step. verify-corpus-root checks the claude-md/CLAUDE.md marker, runs `zeo --triage .`, and lists `.codex/agents/*.toml` personas. NEITHER has been run live end-to-end because no real transfer has happened yet under this charter's own explicit scope fence (operator-only act, not yet executed) — the script's own provenance header states this plainly (proven-at note: 'NOT yet live-run against a real completed transfer'). This is FINDING, not SHIPPED, because the claim is 'built and reasoned correctly,' not 'proven against real post-transfer state' — that proof is real future work, gated on the operator's own transfer act."
    gate: "bash -n syntax check (passing); direct Read comparison against tools/doctrine/resync-inherited-corpus.sh's own conventions; no live end-to-end run possible yet, stated honestly rather than overclaimed"
  - claim: implementation-shape-decided-standalone-script-not-a-new-zeo-verb-reasoned-not-silent
    state: SHIPPED
    commit: self
    check: "Investigated zero-employee's real contribution bar before deciding (dispatched research: the --codex bridge precedent commit 68190e2 was cheap, 44 lines, specifically BECAUSE it reused an existing flag/bridge abstraction, not evidence new verbs are cheap generally; CONTRIBUTING.md requires an issue-first discussion for new features/verbs; `zeo help --all` shows 38 usage lines and the CLI is ACTIVELY CONSOLIDATING flags into subcommands specifically to fight sprawl, evidenced live; migrate.py/--migrate is a single-file schema-backfill flag with zero manifest/multi-step tracking, no pattern to extend). Decided: tools/doctrine/private-repo-migrate.sh, a standalone shell script in this corpus, following the exact convention already ratified for this class of tool (RULING-048/049, tools/doctrine/'s own existing scaffold/resync scripts) — not a new `zeo migrate-project` verb. No zero-employee code was touched; make verify was not required to run for this decision (no zero-employee source changed)."
    gate: "none — an implementation-shape judgment call, reasoning stated in full in the prose body below; not a runnable check, this is the honest form for this kind of claim"
  - claim: disposable-fixture-cleanup-attempted-still-blocked-real-403-confirmed-live-again
    state: FINDING
    commit: self
    check: "Re-attempted `gh api -X DELETE repos/zeroemployeeorg/zeo-migration-transfer-probe-disposable` live this session (not assumed still-blocked from SOW-1's own earlier finding). Real result: HTTP 403, 'Must have admin rights to Repository.' Token scopes unchanged since SOW-1 (admin:public_key, gist, read:org, repo — no delete_repo). Repo confirmed still archived (archived: true, live gh api read). This remains a genuine, small, open cleanup item for Master/operator — named plainly in the manifest, not silently dropped."
    gate: "live gh api -X DELETE attempt this session, real HTTP 403 captured verbatim; live gh api read confirming archived:true"
next_three_acts:
  - "operator personally runs the 3 exact transfer commands (see prose below) for zeroemployeeorg/org, ducktyper-ai/org, profrodai/org, one at a time, confirming each before the next"
  - "once operator confirms each transfer, run `tools/doctrine/private-repo-migrate.sh after-transfer <owner/repo> rodriveracom <local-path> [--rename <new-path>]` for real, then `verify-corpus-root`, and update the manifest's status column for that repo — this is the first live proof of those two subcommands"
  - "operator (or anyone with delete_repo scope) deletes zeroemployeeorg/zeo-migration-transfer-probe-disposable for real, closing SOW-1's own named loose end"
---

# private-repo-account-migration-build — SOW-1 — mechanism built, 3 corpus roots prepared

This SOW answers `CHARTER-private-repo-account-migration-build.md` directly
(`requested_by:` above). It builds Part A (the reusable mechanism) and runs
Part B step 1 (prepare-transfer) for real against the 3 corpus roots. It does
**not** execute any real `gh api .../transfer` call — structurally impossible
under this session's identity (confirmed live, real HTTP 422, SOW-1) and
explicitly reserved for the operator personally, per the operator's own
decision this session and the charter's own explicit scope fence.

## What this SOW inherits, does not re-litigate

Per Master's own ruling (cited in the charter's commit message): the
local-path convention is **RENAME**, not symlink, not a new registry
mechanism, applying `TOPOLOGY-02 s3`'s already-ratified precedent directly
(the org already lived through `sovereignagents` → `zeroemployeeorg`,
`riverar` → `rodbot`; machine-surface current-state files update to truth,
historical SOW prose bodies never get edited). This SOW does not re-compare
approaches — `after-transfer` in the script below implements RENAME via a
plain `mv`, full stop.

## Part A — the reusable mechanism, `tools/doctrine/private-repo-migrate.sh`

Filed at `tools/doctrine/private-repo-migrate.sh`, following this
directory's own existing convention exactly (`scaffold-org-corpus.sh`,
`resync-inherited-corpus.sh`): shebang, a three-line provenance header
(`JOB`/`PAID-FAILURE-CONTEXT`/`proven-at`, the operational-script cousin of
the `PROVES`/`PAID-FAILURE`/`proven-at` header `authoring/stream-instruments-
SKILL.md` mandates for pure proof-instruments — this is a close but distinct
class, named as such rather than force-fit under a doctrine it doesn't quite
match), `set -euo pipefail`, no hardcoded host paths, subcommand dispatch.
Five subcommands:

1. **`preflight <dest-account>`** — real finding, not a stub: `gh api
   users/rodriveracom` under `matorclawson`'s own auth exposes rich public
   profile fields (`login`, `type`, `public_repos: 147`, `followers: 70`,
   `created_at`, `updated_at`) but **`plan` is always `null`** for a
   non-self account. Proven structurally, not just anecdotally: `gh api
   user --jq .plan` against `matorclawson`'s **own** account also returned
   `null`. Cross-checked against GitHub's live REST docs (fetched this
   session): *"OAuth app tokens and personal access tokens (classic) need
   the `user` scope in order for the response to include private profile
   information."* `matorclawson`'s token scopes (`admin:public_key`,
   `gist`, `read:org`, `repo`) lack `user`. This is the precise, confirmed
   reason — not "didn't try hard enough." The subcommand prints the exact
   operator-side command: authenticate as `rodriveracom` (or hold a token
   with `user` scope for that account), then `gh api user --jq '{login,
   plan}'`, expecting `{"login":"rodriveracom","plan":{"name":"pro",...}}`.

2. **`list [org]`** — live `gh api orgs/<org>/repos --paginate` spot-check,
   used to build and verify the manifest below.

3. **`prepare-transfer <owner/repo> <dest-account>`** — checks local
   checkout cleanliness (tracked-diff + ahead/behind against `@{u}`) and
   prints the exact ready-to-run operator command. **Corrected a real error
   present in both the charter's own prose and SOW-1's framing**: `gh repo
   transfer` is not a real `gh` CLI subcommand. Verified live via `gh repo
   --help` (installed version 2.97.0) — the TARGETED COMMANDS list has no
   `transfer` entry at all (create, list, archive, autolink, clone, delete,
   deploy-key, edit, fork, gitignore, license, read-dir, read-file, rename,
   set-default, sync, unarchive, view). The real, correct mechanism —
   matching what SOW-1 actually ran against its disposable fixture — is the
   raw API call: `gh api repos/<owner>/<repo>/transfer -X POST -f
   new_owner=<dest>`.

4. **`after-transfer <owner/repo> <new-owner> <local-path> [--rename
   <new-path>]`** — updates `origin` to the new owner, applies RENAME via a
   plain `mv` if `--rename` is given, and verifies with a real `git fetch`
   (not a config-file check). Prints, but does not auto-apply, the bounded
   set of machine-facing surfaces worth checking (this migration's own
   manifest; `TOPOLOGY.md`'s fact table if the repo has a row there; any
   actively-maintained boot doc/skill hardcoding the OLD path as a *current*
   instruction) — explicitly does not touch the 2,614-occurrence historical
   prose corpus, per the charter's own out-of-scope fence and TOPOLOGY-02
   s3's own append-don't-revert rule.

5. **`verify-corpus-root <local-path>`** — for the 3 highest-priority repos
   specifically: confirms the `claude-md/CLAUDE.md` marker is still present
   (i.e. `zeo`'s own `discover_corpus_root()` still recognizes it), runs a
   real `zeo --triage .`, and lists `.codex/agents/*.toml` personas for
   manual confirmation they still resolve.

**Honesty on live-proof status**: subcommands 1–3 were run live this session
against real targets (output captured verbatim in the ledger above).
Subcommands 4–5 are built, syntax-checked (`bash -n`, passing), and follow
the exact conventions of this directory's own proven scripts, but have
**not** been run end-to-end — no real transfer has happened yet to run them
against. The script's own `proven-at` header states this gap plainly rather
than implying a false full-proof. This is a `FINDING`-state ledger claim for
that part, not `SHIPPED`.

## Implementation-shape decision: standalone script, not a new `zeo` verb

Investigated zero-employee's real contribution bar before deciding (this
session's own `--codex` bridge flag work, commit `68190e2`, is the named
precedent). That precedent was cheap — 44 lines across 4 files — but
**specifically because it slotted into an existing flag/bridge abstraction**
(`_TOOL_FLAGS`, `parse_tool_flags`, `install_bridges`), not because new verbs
are generally cheap. Three more findings pushed the decision the same
direction: (a) `CONTRIBUTING.md` requires an issue-first discussion for any
new feature/verb, which this charter does not authorize opening; (b) `zeo
help --all` already lists 38 usage lines and the CLI is **actively
consolidating** legacy flags into subcommands specifically to fight verb
sprawl — adding a new verb now cuts against the grain of the codebase's own
current direction; (c) the closest existing analogue, `migrate.py`/the
`--migrate` flag, is a single-file, single-shot schema backfill with zero
manifest or multi-step tracking — there is no existing pattern to extend,
meaning a new verb would mean building wholly new orchestration machinery
inside `zero-employee` for what is fundamentally a bounded, operator-gated,
one-time-ish 36-repo program, not a repeatable general capability.
**Decision: `tools/doctrine/private-repo-migrate.sh`**, following the
directory's own already-ratified convention (RULING-048/049) for exactly
this class of tool. No `zero-employee` source was touched, so `make verify`
was not required and was not run for this claim.

## Part B step 1 — prepare-transfer run for real against the 3 corpus roots

All three local checkouts confirmed **clean and fully pushed** via real git
commands (not assumed): `HEAD == @{u}`, `0` ahead / `0` behind, no tracked
diffs (untracked files present in `zeroemployeeorg/org`, 112 of them,
pre-existing and irrelevant to transfer safety since git does not preserve
untracked files across a transfer regardless).

**The exact 3 commands the operator needs to run personally, one at a time:**

```
gh api repos/zeroemployeeorg/org/transfer -X POST -f new_owner=rodriveracom
gh api repos/ducktyper-ai/org/transfer -X POST -f new_owner=rodriveracom
gh api repos/profrodai/org/transfer -X POST -f new_owner=rodriveracom
```

Per the charter's own Part B step 2 and this stream's own dispatch
instruction: **this SOW stops here.** No transfer was attempted, no `gh api
.../transfer` call was made against any real corpus root this session. The
operator executes these personally; once confirmed, `after-transfer` and
`verify-corpus-root` (Part A steps 4–5) run for the first time against real
post-transfer state, and this chain's next rev records that.

## Tracking manifest

`projects/org/sow/private-repo-account-migration-build/MANIFEST-private-
repo-account-migration.md` — a markdown table (chosen over a `zeo`-native
mechanism: no such mechanism exists today per SOW-1's own finding that
`zeo` has no persisted name-to-path registry, and a plain, human/agent-
readable table in this corpus's own `sow/` tree is the lowest-friction
"a fresh Claude in a later session can read this cold" option for a
multi-session program of work). Rows for all 36 real private repos: source
org, corpus-root status, migration status (`not-started` /
`prepared` / `operator-transferred` / `local-paths-updated` / `verified`).
The 3 corpus roots are now `prepared`. The other 33 are `not-started`,
correctly out of this charter's own execution scope (tracked, not touched).

**Live spot-check this session** (`gh api orgs/<org>/repos --paginate --jq
'.[] | select(.private==true) | .full_name'` against all 3 orgs): exactly
matches SOW-1's own enumeration, zero drift. **Reconciled a real arithmetic
discrepancy** the charter's own headline and SOW-1's own prose disagreed on:
the build charter says "37" (14 real + 1 disposable for zeroemployeeorg,
+9, +13 — which is internally 14+9+13=36 real, the "37" comes from counting
the disposable fixture as a 37th row); SOW-1's own prose says "39" (adding
"36 non-org + 3 org repos," which double-counts the 3 `org/` repos already
included in the 14/9/13 totals). The correct, reconciled figure, shown with
its arithmetic in the manifest, is **36 real private repos**, 3 of them
corpus roots.

## Disposable fixture cleanup — still blocked, confirmed live again

Re-attempted `gh api -X DELETE repos/zeroemployeeorg/zeo-migration-transfer-
probe-disposable` this session rather than assume SOW-1's earlier 403 still
holds. **Same real result: HTTP 403, "Must have admin rights to
Repository."** Token scopes unchanged (`admin:public_key`, `gist`,
`read:org`, `repo` — no `delete_repo`). The repo is still archived
(confirmed live, `archived: true`). **I do not have `delete_repo` scope —
this is a genuine, small, still-open cleanup item for Master/operator**,
named in the manifest, not swept under a false-clean claim.

## Discipline ledger

- Read the charter, SOW-1's design filing, and `TOPOLOGY.md` in full before
  writing anything, per the dispatch instruction.
- Did not re-litigate the local-path convention — applied Master's ruling
  directly.
- Found and corrected a real factual error inherited from the charter/SOW-1
  framing (`gh repo transfer` does not exist as a CLI subcommand) rather
  than silently propagating it into the operator-facing commands.
- Reconciled a real arithmetic discrepancy (37 vs. 39 vs. the correct 36)
  rather than picking one number without explanation.
- Named the two remaining structural gaps plainly rather than overclaiming:
  the plan-tier check cannot be closed under this identity (real, confirmed,
  not a shrug), and the disposable fixture cannot be deleted under this
  identity (real, confirmed, not a shrug).
- Did not attempt any real transfer, per explicit dispatch instruction and
  the charter's own explicit-out-of-scope section.

## Resume pointer

Next real act is **operator-personal**: run the 3 commands above, one at a
time, confirming each in GitHub's UI or via `gh api repos/<owner>/org` (post-
transfer, `.owner.login` should read `rodriveracom`) before moving to the
next. Once even one completes, the very next SOW in this chain should be the
first live run of `after-transfer` + `verify-corpus-root` against that one
real repo — proving the two currently-unproven subcommands for real, then
generalizing to the other two corpus roots, then (a separate, later charter,
per this charter's own explicit scope fence) the other 33 tracked repos.

## Channel audit

All decisions/ruling-requests this session are filed in this SOW chain: yes.
No open questions were raised requiring escalation — the one real open
design fork (local-path convention) was already resolved by Master's ruling
before this stream was dispatched, and this SOW applies it rather than
re-opening it.
