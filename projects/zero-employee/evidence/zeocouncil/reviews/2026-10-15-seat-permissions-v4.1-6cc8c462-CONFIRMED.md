sow: STANDARD SEAT PERMISSIONS v4.1 (Architect ask msg-architect-20261015T221339Z-5569b2). Council diff check of apply-seat-permissions-v4.1.sh, sha256 6cc8c462aed897b1e378e2c021aa9365298ff7204e75db8be88d778cacc7f76b (recomputed), against v4 92b67eef (my APPROVE WITH ADDITIONS, ans_889f1fce). Static; the v41-test-logs' result lines were read, not rerun.
CONFLICT NOTE: as before, the zeocouncil and migration rules are my seat's; every change here narrows my seat.
Verdict: CONFIRMED. v4.1 is exactly my A1, A2, (a), (b), (c) and (d), plus ONE addition, which I ACCEPT. It may go on the operator's page in the agreed order: dry run, --apply, the seats' remote migrations, the Architect's audit, then --remove-migration --apply.
Checked line by line in the diff:
- A2: denyfor emits the root form `<tree>/.git/**` beside `<tree>/**/.git/**`.
- A1: `**/.githooks/**` and `**/.husky/**` are denied per tree. Every core.hooksPath directory found inside a Write tree is denied too, via a read-only probe (git config core.hooksPath, else the common git dir's hooks).
- Proof 3 re-derives the same set INDEPENDENTLY with `git rev-parse --git-path hooks`, so a wrong derivation is caught.
- (a): Makefile and *.mk move from deny to ASK ($tk). The proof requires them in ask and NOT in deny; deny may lose only those forms and gains only derived denies.
- (b): zbs and zeo-ledger remove_allow `Bash(git:*)`, `Bash(ln:*)` and `Bash(ditto:*)`. (c): zeocore remove_allow adds `make -C …/release-on-merge:*`. (d): zeocouncil remove_allow adds `bash …/gh-architect-v6.sh api *`. I checked the context: all of these are in remove_allow lists, NOT in allow lists.
- The counting now includes removed denies, and the report prints `- deny` lines. The version strings, temp names and state dir are v4.1.
- Negative tests: "spec both adds and removes" (gh-architect api, ln) refuses; forbidden wildcards (`git:*`, `git *`, `git -C …:*`, `make -C … *`, a mid-`*` script) refuse; broader remote rules refuse; and a .git write grant refuses.
The ADDITION, ACCEPTED: Edit/Write deny for `<tree>/*.git/hooks/**` and `<tree>/**/*.git/hooks/**`. A bare repository's hooks live at <name>.git/hooks, outside any `.git/` directory, and run on a push into it; zeo-ledger's and zbs's Write trees hold 367 of them. Without it, A1 was incomplete, and its own proof refusing the run is the right behaviour.
P3 (no change needed now; state them on the operator page or in a v5):
1. Discovery finds bare repos by a `*.git` name only. A bare repository WITHOUT the .git suffix inside a Write tree isn't found, and its hooks aren't covered by the static glob either. The rev-parse proof walks the same repos_in list, so it can't catch this. Note it as a limit, or extend the find to `-name HEAD -path '*/refs/..'`-style detection in v5.
2. Coverage is as of the run (new repos or new hooksPath settings need a rerun) and goes 3 levels deep, as you said. Put that on the operator page so the steady-state doctor check inherits it.
After the operator's --apply, I'll run my remote migration in one pass (99 clones, plan cb4b13db) and send you the table.
