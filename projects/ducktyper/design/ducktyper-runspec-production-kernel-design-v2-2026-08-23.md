# DuckTyper RunSpec production kernel design v2 — canonical bootstrap

**Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** ACTIVE · **Supersedes:** `ducktyper-runspec-production-kernel-design-2026-08-23.md`

RULING-370's RunSpec/RunRecord design remains binding. This v2 adds the
operator-directed P0 bootstrap earned by the `rasa-hud#8` missing-media-link
failure. Where this supplement is silent, v1 applies unchanged.

## Public contract

`dt boot [--path=<worktree>] [--json]` is the only setup command an agent needs.
Path defaults to the current repo. It operates on an existing DuckTyper worktree;
worktree creation remains a separate Master provisioning act. The command emits a
single outcome containing overall readiness and ordered rows:

```text
action: env | dependencies | browser | media-link | font-link | verify
result: created | repaired | cached | verified | refused
path: local bridge path
target: resolved non-secret target when applicable
detail: bounded diagnostic without env contents
```

The human format renders the same data. JSON mode emits no incidental setup text.
Failures retain completed action rows and one structured refusal; exit is nonzero.

## Safety and idempotence

Boot resolves Git worktree identity with Git, identifies an env source only from
the repository's enumerated worktrees, and creates an ignored `.env` symlink only
when the target is absent or already a symlink. A real file is never overwritten.
Env contents may be loaded into the process to resolve approved configuration but
are never copied into output, logs, or tracked files.

The media root must exist before link mutation. Every planned media/font target is
normalized and proven to be the media root or its descendant. Escaping targets
refuse before link creation. Missing and stale symlinks are atomically repaired;
non-symlink paths refuse rather than being deleted. Verification re-reads every
link and target after mutation.

Dependency readiness uses `npm ci`, never `npm install`, and therefore refuses a
lock mismatch rather than rewriting tracked bytes. A machine-local stamp binds
readiness to the package-lock SHA-256; an equal stamp plus required executables is
cached on rerun. Browser readiness uses the repository-pinned Playwright install
after dependencies and records only executable/version facts. Neither step calls
a content provider or renders.

Boot snapshots tracked Git status before and after. Any delta is a command failure
even if all machine-local checks passed. Untracked ignored bridges are expected;
tracked changes are never normalized away.

## Production integration

RunSpec construction and every production adapter require a successful BootReport
from the same worktree and package-lock hash. The report itself is a RunRecord
prerequisite observation, not a machine-specific RunSpec input. Diagnostic/Gate
may report bootstrap refusal but cannot use it to promote output.

## Behavioral fixtures

Tests create disposable Git repositories with linked worktrees and injectable
process runners. They cover fresh setup, absent media, stale link repair,
non-symlink refusal, escaping target refusal, idempotent rerun/cache, tracked-status
identity, JSON-only emission, and a sentinel secret that must not appear in any
serialized report/error. A registry test proves `dt boot` is discoverable with
typed `path` and machine JSON semantics.
