# Operator principle: decouple development from release (2026-10-10)

**The operator's words:** "for zeomessenger, we need a cli to install and work with it correctly, in general, for all our seats, we need to decouple development from release, we should never need to work with the checkout branch, there should always be a release version and it should be straightforward to get started, make sure that everyone is aware and works on that".

## What it means for every seat and repository
1. **A release is a versioned, built, fingerprinted artifact,** for example tag vX.Y.Z plus its artifacts and SHA256SUMS. It is produced by the unified release path (ZEOCORE-SOW-14) and promoted under the operator's standing rule for that target.
2. **Nothing in use runs from a checkout or worktree branch.** Services, CLIs and seats' tools run an INSTALLED release. Checkouts are for development only.
3. **Install and upgrade are one documented command,** with built-in checks: fingerprints verified before and after, the prior release kept, a rollback command, and a refusal to install over a symlink or into a dev tree. No hand-written heredoc install guides.
4. **Getting started is straightforward:** a new host or seat gets a working, current release with that one command, on any tailnet host (the host-independence principle).

## Zeomessenger first
Its install today is a staging tree plus install-v5.sh, run by hand. Wanted: a `zmsg` subcommand, or a small installer, that the operator or any host runs to install, upgrade or roll back a pinned release served by zmsgd, with all the guide's checks built in.

## Owners
- **Each seat** writes its repository's release plan, in a single SOW: what the artifact is, its install and upgrade command, its rollback, and how it gets off checkout-run.
- **zeocore and zeo-rt:** the shared release component (SOW-14), so seats don't each invent one.
- **The Architect:** reviews each plan and each installer PR.

## Release plans received
- zeoconnect SOW 12 (org 810 at e87721cd, clean). A tagged release bundle with release.yaml (SOW-14); one installer command that verifies, refuses git trees and symlinks, installs into releases/X.Y.Z with --require-hashes, runs a migration guard, switches the current pointer atomically, health-checks and keeps the prior release; rollback limited by the promotion rule; never self-promoted; the first deploy is a named transition. Sound. 810 re-queued READY after 805.

## Operator addition, 2026-10-10: a Makefile and a CLI in every project
Verbatim: "yes .sh are temporary solutions, all our projects should always provide a makefile and have a cli that other seats can operate and understand".
- **Every project provides a Makefile** with at least `make verify`, already the gate contract in CLAUDE.md §6a, and `make install` / `make release` targets that call the project's CLI.
- **Every project provides a CLI** that other seats can operate and understand: documented verbs, `--help`, JSON output and fixed exit codes, as in the zeocore command's JSON-lines and exit-code family.
- **Shell scripts such as install-v5.sh are temporary transitions,** each to be replaced by a Makefile target over the CLI.
- zeonewsroom SOW-10 (org 816 at 6354b93c, 25 files added, clean). The artifact is the OCI image by digest plus the CLI wheel, locked export and SHA256SUMS under vX.Y.Z and release.yaml; the build is Pomar CI make verify-ci; install, upgrade and rollback each go through one zeocore release command. Sound. 816 READY.
