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
credential-pattern grep whose matched values are always redacted. A rendered
shell command means that safe probe actually ran; sanitized or parsed output is
labeled with its output policy.

With no chain, the command writes SOW-01. With a legacy partial tail, it appends
the next collision-free ordinal and binds the predecessor by ordinal, path, and
SHA-256 without changing prior bytes. With a full tail, `ALREADY_COLD_STARTED` is
a successful, write-free result. An ordinal collision refuses rather than
overwriting or silently choosing another number.

Use `--compat-existing-noop` only when the caller deliberately needs the former
behavior for an existing partial chain. Never hand-change a generated ordinal.
