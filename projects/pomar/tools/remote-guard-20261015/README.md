# Pomar local remote guard

Developer-tool fix for Architect's 2026-10-14 21:28 ruling, activated only with
operator approval. This is separate from the frozen Codex seat PR132.

The shell hook retains its existing direct-gh prohibition, explicit repository
URL allowlist and named mirror-source policy. Its Git checker now reads the
tool request's cwd/workdir and the literal command's Git target. It does not
scan other clones or mirrors. It runs only read-only Git metadata commands,
never the submitted command, a fetch, push, clone or network probe.

`pomar-remote-check --repo PATH --operation push --remote NAME` checks one
selected destination. With no repository flag it uses the current directory.
Hook mode is `--hook-json`, accepting the original bounded tool request on stdin.
Both shell entries delegate directly to the compiled `pomar-remote-guard` beside
them, so replacing one shell entry cannot call an incompatible old checker.

Push targets with neither `://` nor a `host:path` form are DISABLED, as ruled;
this applies after configured Git URL rewrites. A disabled target cannot hide
another active outside destination. Fetch checks the fetch URL; push checks its
own push URLs and branch pushRemote/remote.pushDefault selection. Named remote
URL values are read via `git config`, including command-local `-c` overrides.
Rewrites follow Git's longest-prefix insteadOf/pushInsteadOf rule; explicit
pushurl skips pushInsteadOf. Literal clone/push/fetch destinations are checked
without creating persistent Git configuration. The allowlist is unchanged.

Supported shell scope is deliberately conservative: literal `cd` followed by
one Git command, quoted paths, Git `-C`/`--git-dir`/`--work-tree`/`-c`, and simple fixed
command wrappers. Other shell commands and repeated Git operations must run separately so their
state changes cannot invalidate the target observation. Dynamic shell expressions,
tilde directory expansion, pipelines/groups and unsupported
Git network options refuse with an actionable error. Use a simple explicit
Git command instead. Recursive submodule transport is not qualified. This is
not a complete shell parser, credential boundary or sandbox, and cannot
identify Git invoked indirectly by an arbitrary program.

The hook does not log raw command bodies. Refusals retain reason/time only.
No authentication stores, SSH configuration, keys or GitHub tokens are read.
No source worktree remote setting is edited. This modifies a rodbot developer
tool only, not Pomar services, accounts, admission or deployed binaries.

Run `go test -race .` and `go vet .`. Integration tests feed synthetic tool
requests to the staged shell hook using private local Git fixtures. No tested
Git push/fetch/pull/clone command is actually executed. Build with Go's standard
library only; the compiled runtime requires no Go installation or Python.
