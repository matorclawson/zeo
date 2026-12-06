# Repository commands

Start with `make help`. It gives the repository purpose and five starting
commands. `make help-all` lists every target, its description, parameter names
and operation boundaries. Both work without Node, npm, private inputs or network.

This implements the Architect's
`DIRECTION-operator-makefile-help-doctor-every-repo-2026-11-20`, including its
main-push hook addendum. The reference is dt-animationstudio's Makefile at
`e787160d`; its discovery pattern is adapted to this property's pinned,
offline qualification rather than its media production services.

## Prerequisites and hooks

`make doctor NODE=/path/to/qualified/node` is read-only. It reports each missing
prerequisite with a `FIX` action, continues checking independent prerequisites,
and exits nonzero when something is missing. It prints environment variable
names, never their values, and checks the actual Node binary, npm CLI/version,
host/profile, frozen graphs, workspace custody, cache/preparation, approved media
and installed pre-push hook. Linux also checks the four shared archive pins.
It does not run npm, install tools, acquire inputs, launch a service or execute
an application gate. Node options, module-path injection and compile caching are
disabled for this diagnostic. A clean doctor is not qualification or approval.

`make hooks` exclusively copies the exact tracked `.githooks/pre-push` bytes
into `git rev-parse --git-path hooks/pre-push`, with mode0755. It changes no Git
configuration and leaves pre-commit, commit-msg and other hooks in place. An
identical existing copy is accepted; a different hook, symlink, or any configured
`core.hooksPath` refuses without replacement. Reconcile an older hooksPath
installation explicitly before invoking this command. The installed copy stays
in the common Git directory across branch/worktree checkouts; checking out an
older tracked hook does not replace it. Doctor checks exact bytes and mode.
The guard checks every destination ref, including deletion pushes, and refuses
`refs/heads/main` regardless of the venue variable. It performs no verification, installation or
other heavy work on any host, per Architect `ans_36b0aba1f4218598`. Source
whitespace checks remain in `make format-check` and the explicit `make verify`
gate. The hook is a local guard, not server access control;
readers, Architect signing and the merger remain required.

## Preparation, qualification and output

On Linux, `make prepare` (also `make setup` and `make linux-prepare`) performs the
existing explicit frozen-lock acquisition in the admitted private launcher job.
`make verify` (also `make linux-verify`) runs the existing complete distribution
gate. Node24.19.0/npm11.17.0, uid999/ext4 custody, three frozen graphs, explicit
cache, media/archive pins, original core fixtures, rich/rollback checks, Astro
types/refusal/output checks and mutation criteria are unchanged. The runner's
rich/rollback child target is named `site-verify` to avoid recursion. No gate
step is dropped. See [Linux qualification](LINUX-QUALIFICATION.md) for the
actual launcher and source/evidence contract. Linux has no OS sandbox/network
deny; npm offline and the JavaScript observer do not establish kernel isolation.

The optional Darwin adapter retains the previous rich/rollback `verify` recipes
and rollback-cache `prepare` behavior. `rollback-prepare`, `rollback-verify` and
`rollback-build` are explicit narrower operations. The Mac mini is for source
and diagnostics only; it runs no application build/test gate.

`make test`, `make lint`, `make typecheck` and `make verify-full` use the full
`verify` gate. `make format-check` checks every committed source file against
Git's empty tree, plus staged and working edits, so a clean checkout is checked
too. It does not rewrite approved/imported bytes and is not a substitute for
qualification. `make build` uses `verify` and retains the existing artifacts.
Linux outputs remain in the job's derived private output directories; optional
Darwin rich output uses `RICH_OUTPUT`. `make artifact` and `make packet` retain
their existing artifact-only and frozen transport contracts. All path arguments
and optional receiver fixture parameters are listed by `make help-all`.

No ordinary target starts preview or production. `run`, `release` and `clean`
explicitly refuse unscoped services, production changes and evidence deletion.
Use the separate preview scope and [hosting contract](HOSTING.md) for actual
owner actions. Content generation belongs to dt-contentengine and the shared
platform; this frontend does not gain generation or sourcing commands.
