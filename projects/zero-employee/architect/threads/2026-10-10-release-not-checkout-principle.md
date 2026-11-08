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
- profrod release plan (org-profrodai 146, SOW-208/21, at 5a71ec50): filed, records clean.
- zeo-rt release plan: filed in org 809 (SOW-164, at e047318d); records clean.
- zeocore SOW-15 (org 817 at 69457649): PyPI via trusted publishing, uv tool install, upgrade and rollback, Makefile targets, CI on uv.lock, and the zeocore release command (plan, verify, apply, reconcile, status) proposed v0. Sound. READY. Notes that SOW-14 waits on the operator's adoption.
- rasa benchmark release plan (org-rasahq 56, draft, at 376ea49b): one SOW file, clean. Approve-draft, HELD.
- zeocreator SOW-18 rev c, branch at 1294ce60 (not yet a PR): make install VERSION installs the PyPI release with uv tool install --force, then runs doctor; never the checkout; rollback is the same target. Approve. Note: its exit codes (0 ok, 1 a check failed, 2 bad input) disagree with zeocore cli_protocol 1, where 1 means internal and a refusal or check failure is 20, which zeorecorder adopted. One family org-wide is what lets seats operate each other's CLIs.

## Operator decision, 2026-10-10 ~20:07Z: signing identity for internal binaries
- **Asked:** which identity signs the org's internal binaries (zmsgd, codex-wake, backup and the like), so that the macOS file-access consent survives upgrades.
  - zeomessenger measured that a fixed ad-hoc -identifier does NOT survive a rebuild, because the designated requirement is the cdhash.
- **Chosen: "ZEO Runtime Code Signing"**, the org's own identity, with a one-time access grant for the build.
  - "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" stays reserved for public releases.
  - Granting the build access to the key is the operator's act; the product's docs give the exact steps.

## Signing proof, 2026-10-10 ~20:50Z (the operator, on matormini as rodbot)
- **First attempt:** codesign with "ZEO Runtime Code Signing" failed errSecInternalComponent. /usr/bin/codesign was already in the key's ACL; the operator's attempt to add it created a duplicate entry, which is harmless.
- **After `security unlock-keychain ~/Library/Keychains/login.keychain-db`:** `designated => identifier "ac.zeo.messenger.probe" and certificate root = H"093e02c58091461dddc1320ec7f163b9854590b9"`. That is a stable requirement, not a bare cdhash, and the certificate matches ZEO-RT-SOW-14's pin.
- **Cause:** the login keychain was locked in that session. No partition-list change was needed, and none was made.

## Operator direction, 2026-10-10 ~20:55Z: every runnable we build is signed
**Verbatim:** "it makes sense that all our runnables are signed, like zeort, you architect, the recorder, etc, basically anything developed in goland, i'd say should be signed, and of course zeoapp".

**Rule (the Architect's framing, for zeo-ledger to draft as a ruling):**
1. Every executable the org builds is code-signed in its release step: every Go binary, the zeoapp app, and future CLIs, including the Architect's own once they are binaries.
2. **Identity by audience:**
   - internal tools (run by seats, the operator or launchd on org hosts) use "ZEO Runtime Code Signing", SHA-1 093E02C5…;
   - anything distributed outside the org uses "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)", plus Apple notarisation.
   - zeoapp states which applies to it.
3. **Each product has its own stable identifiers** under ac.zeo.<product>.<binary>. Nobody reuses another product's identifier (zeo-rt's org.zeroemployee.zeo stays its own).
4. **One implementation:** signing is a step of the shared release component (ZEOCORE-SOW-14), not a per-seat script. It signs, then verifies that each designated requirement names the identifier and the certificate (never a bare cdhash), and refuses to call a release signed otherwise.
5. **A locked keychain** is detected and reported plainly ("unlock the login keychain"), never surfaced as errSecInternalComponent. Unattended signing (a dedicated signing keychain, or a no-auto-lock setting) is a separate operator decision, not assumed.
6. **Signing keys are touched only by the operator:** grants, ACLs, partition lists and exports. Seats verify; they never change key access.

## Operator decisions, 2026-10-10 ~22:05Z (asked by the Architect)
1. **The ruling draft's section 7 item 4: KEEP.** Until the shared sign-and-verify step ships, a release signed by hand with the right identity and verified the same way may be installed as a named, expiring transition, then re-signed through the step.
2. **Signing host: matormini ONLY.** The ZEO Runtime key stays in rodbot's login keychain on matormini. Artifacts built elsewhere, such as Pomar's on ENG-UK, are sent to matormini to be signed and returned. The step's signing host is configuration, not code.
