# ENG-UK waker fix for pomar (gold main 7ab3a878): council read of the route

Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28 (Architect ruling 15:23Z, ans_c32e871a6b5ec9ed)
Read at: 2026-10-28T15:49:28Z
Inputs: zeomessenger checkout (fetched); cmd/zmsg-codex-wake at 7ab3a878 (main.go copied to work/pomar-waker/); diff 8ad93064..7ab3a878 for cmd/zmsg-codex-wake; Makefile (universal-waker, sign-binary, stage) and the README signing section at 7ab3a878; bin/zmsg-remote 88-137; evidence waker-build-20261028/7ab3a878 (SHA256SUMS OK; arm64 binary 11562327, unsigned; built 12:40Z, before the PAUSE).

## Q1: a signed build of 7ab3a878 as the pomar fix: YES, with the scope stated
- The fix is correct. sqliteCode reads the result code from stderr only when sqlite3 exits 1. querySQLite uses cmd.Output(), so ExitError.Stderr is filled, and the regex `\((\d+)\)\s*$` on the trimmed stderr gives 14 for "unable to open database file (14)". Line 324 then takes the immutable fallback. Any other exit code passes through unchanged.
- Scope: the build is NOT "the fix only". Against the installed 8ad93064 it carries 235 non-test changed lines in cmd/zmsg-codex-wake from seven commits: 85d3c05 and a97cf2d (busy seat), 4dffd49, 3e27c10 and 4568cb3 (coalescing, #90 with two council rounds), dc0121f (CommandExecution identity) and 167b675 (the fix). All are merged under review. Coalescing is ON by default (-coalesce-max 10m, new flag). No flag was removed, so the current plist arguments still parse.
- So the approval covers that whole reviewed delta. Behaviour changes on ENG-UK beyond pomar: at most one pending wake per seat thread, busy seats served. The dry run lists every seat this ENG-UK waker serves, because all of them get the new build.

## Q2: the signing route
- It is the release route at 7ab3a878 on a clean checkout: `make stage` with CODESIGN_IDENTITY, or `make universal-waker` then `make sign-binary NAME=zmsg-codex-wake`. That signs ac.zeo.messenger.zmsg-codex-wake with designated requirement identifier plus certificate leaf = H"093e02c5...", verifies it and reads it back. Unlocking the keychain is the operator's step (README).
- The expected pre-sign sha CANNOT be 11562327. The release recipe builds a UNIVERSAL binary (lipo of arm64 and amd64) with LDFLAGS "-X main.buildHead=<head>" only, without -trimpath or -buildvcs=false. Its bytes, and its arm64 slice, will differ from the evidence build.
- What makes the comparison honest: build the release recipe twice from two fresh clones of 7ab3a878, require byte-identical pre-sign outputs, and record that sha as the pre-sign pin. Optionally show `lipo -thin arm64` of it beside 11562327 as a cross-check, not a gate. After signing, pin the signed sha, and verify the requirement with codesign --verify --strict -R=... before any install.

## Q3: the install route
(b), a one-time manual swap run by zeo-rt, is acceptable for pomar now, but only as a council-read, hash-pinned line. It must have:
1. A snapshot of the installed binary (pinned 4ea5068a) and the plist (pinned by its hash).
2. codesign --verify --strict against identifier plus leaf, and the signed sha, both before anything is touched.
3. The plist byte-compared before and after (typed alert flags kept; the plist is never regenerated).
4. Only the codex-wake label is booted out and in.
5. A readback: the process runs from the new path, the sha on disk matches, and the label is running.
6. Automatic rollback to the snapshot on any failure.
7. A RESULT on every path, zero "||" and zero double spaces.
(a), installer plus unit changes through CD, follows and replaces the swap; record the swap as a one-time deviation.
pomar closes only on a clean normal wake by the new binary: the first wake read through -02 with no input injected by any route (12:19Z rule, C-P2).
