---
name: zeo-cold-start
description: Bounded Ist-Aufnahme of a work repo.
---

# zeo-cold-start

`zeo cold-start <repo-path> [--sows-root PATH] [--project NAME]`
runs RULING-278's fixed ten-item survey. The target work repo is read-only.
Target-controlled commands require an approved external containment provider;
without one they do not execute and the row says `CANNOT-COMPLETE`. A temporary
copy alone is not containment.

Evidence retains only a sanitized remote host/repository identity, never URL
userinfo, query, or fragment. The full survey distinguishes the actual remote
default from the checked-out branch, renders contributor count and `docs/`
presence, age-buckets TODOs and issues, and runs a bounded committed
credential-pattern grep whose matched values are always redacted. Only the
`EXECUTED: $ ...` evidence form means a safe probe actually ran. A discovered
target-owned command is labeled `DISCOVERED, NOT EXECUTED`; an inert inspection
with no subprocess is labeled `DISCOVERY MECHANISM`. Sanitized or parsed output
is labeled with its output policy. Default-branch resolution uses inert local
refs only; it never contacts a remote or dispatches a configured transport
helper, and records `CANNOT-COMPLETE` when local `origin/HEAD` is absent.
Configured remote identity is accepted only under a strict ordinary
`http`/`https`/`ssh`/`git` or userinfo-free SCP-like grammar. Helper syntax,
userinfo, query, fragment, whitespace/control, shell syntax, and unknown
transports become `UNKNOWN`; their raw input is never retained in the survey.
Without an origin, only a provably unborn repository may use symbolic `HEAD` as
its initial default. A born repository without inert local `origin/HEAD`
records the default branch as `CANNOT-COMPLETE` rather than guessing from the
checked-out branch.

With no chain, the command writes SOW-01. With a legacy partial tail, it appends
the next collision-free ordinal and binds the predecessor by ordinal, path, and
SHA-256 without changing prior bytes. With a full tail, `ALREADY_COLD_STARTED` is
a successful, write-free result. An ordinal collision refuses rather than
overwriting or silently choosing another number.

Use `--compat-existing-noop` only when the caller deliberately needs the former
behavior for an existing partial chain. Never hand-change a generated ordinal.
