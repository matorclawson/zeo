> **Created:** 2026-09-22 · **Last-updated:** 2026-09-22 · **Status:** `HELD` (on the operator's go, and the one decision below)

# Proposal: commit the public repo's pre-push gate

## Finding

In `profrodai/sovereign-agent` the pre-push gate exists only as an installed
`.git/hooks/pre-push` (the interim ZEO v1, sha256 `a0cb22e4a022ff33…`). `origin/main` tracks no
`.githooks/`, no `.pre-commit-config`, and no document mentions a hook. `core.hooksPath` is unset.
A fresh clone, a second machine, or an outside contributor therefore gets **no local gate**.

What does exist:

- `.github/workflows/ci.yml` runs the same gate on push and pull request: ruff format, ruff, mypy,
  pytest, the dependency/source-budget/hygiene/book-asset verifiers, and README onboarding. The
  local hook is an earlier copy of CI, not the only gate. Its value is catching a red tree before
  the bytes become public, which matters for a public PyPI package.
- The installed `.git/hooks/pre-commit` is a no-op in this repo. It runs `make verify-fast`, a
  target this Makefile does not have, plus a `zeo --commit-check` on `sow/` and `ruling/` files,
  which this repo does not contain.
- Its header says the interim hooks are "retired by `zeo hooks install` when the package ships".
  `zeo hooks install [path]` ("Write gate stubs") exists today.

## Proposed public PR (small, one concern)

Branch `master/commit-prepush-hook-<date>`, cut from `main`:

1. **`.githooks/pre-push`**: the v1 logic, with a neutral public comment and the SIGPIPE hint:
   ```sh
   #!/usr/bin/env sh
   # pre-push: run the full gate (make verify) before anything leaves this machine.
   # Enable once per clone:  make hooks   (sets core.hooksPath to .githooks)
   # If an SSH push dies with exit 141 after the gate passes, the idle connection was dropped
   # during the gate; add "ServerAliveInterval 30" for github.com to ~/.ssh/config.
   set -e
   if [ -f Makefile ] && grep -qE '^verify:' Makefile; then
     echo "pre-push: full gate (make verify) before push."
     make verify
   fi
   ```
2. **`Makefile`**: a `hooks` target, `git config core.hooksPath .githooks`, plus a `help` line.
   It is opt-in, and `make install` does **not** call it, so no contributor's git config changes
   without them asking.
3. **One line** in the README's contributor or development section: run `make hooks` once per clone.
4. **Not included:** pre-commit. It does nothing here, and committing it would publish internal
   `zeo` SOW machinery that has no job in this repo.

Verification before push: `make verify` through the new hook itself, meaning `make hooks`, then an
ordinary `git push`. `git config --get core.hooksPath` should print `.githooks`. `git ls-files
.githooks` should list exactly one executable file.

Known limits:

- git cannot set `core.hooksPath` on clone, so each clone still needs one `make hooks`. This
  proposal makes the gate one command away and versioned. It does not make it automatic.
- Once `core.hooksPath` is set, git ignores `.git/hooks/` entirely. In the operator's checkout the
  installed v1 pre-push would be replaced by the committed copy, which is the same logic, and the
  no-op pre-commit would stop running.

## Decision needed before the PR (operator or Master)

The interim header assigns hook ownership to `zeo hooks install`. The two directions are:

- **(a) Recommended: the committed `.githooks/` is the source of truth for this public repo.**
  `zeo hooks install`, when run here, would set `core.hooksPath` rather than write stubs into
  `.git/hooks/`. Reason: outside contributors do not have `zeo`, and a public repo's gate should be
  readable in the repo.
- **(b)** Keep hooks ZEO-installed and uncommitted, and accept that fresh clones have no gate
  until `zeo hooks install` runs.

With (a), the `zeo hooks install` behaviour change belongs to whoever owns `zeo`; it is not part
of this public PR.
