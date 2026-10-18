---
sow: pomar-cc
n: 24
rev: 1
created: 2026-10-10
updated: 2026-10-10
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: HELD   # the role Apps wait on Rod's Part 1 clicks and the App-ownership decision; tokens wait on ZEOconnect's keymaster and per-seat principals
last_head_sow_repo: "records/pomar-cc @ 18f363858, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 85dfabb; PR #114 (fea3eff3) open"
title: "POMAR-CC: #108's last teardown hang fixed forward (#114); the Architect's asks answered; the role-App plan under the operator's keymaster decisions"
authority: "Rod, 2026-10-10: 'the architect needs you'; the operator's decisions relayed by the Architect on 2026-10-10 (ZEOconnect as the GitHub keymaster; the merge key kept outside it; the actor permissions policy; the Architect holds the architect account; every gate into CI); the POMAR Codex's review of #108 (BLOCKED at 0285806e); ZEO-RT SOW 116"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "Rod; the Architect"
done_when: "each role in use acts through its own App, proven first on the master role (SOW 19 §7)"
restaufwand: "the operator's App-ownership choice and Part 1 clicks; ZEOconnect's keymaster with per-seat principals; the scratch forks; the elders on SOW 22's batch with R-36e and R-36i"
---

# POMAR-CC: #108 fixed forward, and the Architect's asks answered

## 1. #108's last teardown hang: fixed forward in #114

**The POMAR Codex reviewed #108 at `0285806e` and returned BLOCKED.** #108 had already been merged.

**The hang.** A stream accepts zero deadlines at admission but refuses the finite write deadline at teardown.
- The screen writer, its write unbounded, still holds the writer's lock.
- The bounded screen wait expires, and the unconditional final close then waits on that lock forever.

**The fix is Pomar #114, head `fea3eff3`.**
- The close frame goes out only when its write is bounded: the deadlines were set, the screen was released, and the writer's lock is free (`TryLock`).
- Otherwise it is skipped, and `Attach` returns `ErrTeardown` in bounded time.
- The reviewer's fixture is the regression. It fails without the fix and passes with it.
- `go test -race -count=3 ./internal/seatterm` passes, and `make verify` is green.

**The other verdicts** (the POMAR Codex, at exact heads): #109, #110, #111 and #112 all PASS.

| PR | Head | Verdict | Merged |
|---|---|---|---|
| #108 | `0285806e` | BLOCKED; fixed forward by #114 | `093e47d3` |
| #109 | `40956efd` | PASS | `5a42f141` |
| #110 | `c71f6cba` | PASS | `118622b3` |
| #111 | `891f626b` | PASS | `de19d038` |
| #112 | `f90f65d5` | PASS | `38bbee66` |
| #114 | `fea3eff3` | no review yet: sent to the Architect first (the operator's order), then the POMAR Codex | open |

## 2. The operator's decisions change the role-App plan

Relayed by the Architect, 2026-10-10:
1. **ZEOconnect is the GitHub keymaster.**
   - It holds the seat Apps' keys (`mator-master`, `mator-steward`, `mator-principal`).
   - It mints short-lived, scoped installation tokens only to principals whose role allows it.
   - It has no say over merging.
2. **The merge key stays outside ZEOconnect.** The merger's App key is in the merger's own protected custody, used only by the merger. No single keeper can both push and merge.
3. **The actor policy:**
   - every seat works on its own fork and opens fork-to-gold PRs;
   - the Architect reviews;
   - the merger is the only identity that merges into gold;
   - there are no per-seat exceptions, and today's paths keep running as named transitions.
4. **The Architect holds the architect account**, and every other seat commits through an App.
5. **Every local pre-push gate becomes a required CI check.** CI is Pomar's.

**What this changes in SOW 19 to 23:**
- **The keys never go onto seat machines.** SOW 19 §3's key devices and Part 2 of the click list (an import line per machine) are withdrawn. Each App's key goes into ZEOconnect's custody, by ZEOconnect's own intake.
  - So the headless-Keychain question (the Architect's step B4) no longer arises for seats.
  - ZEO-RT's point (SOW 116) is met by the same move: one App's key reaches every installation of that App, so a model-readable seat must never hold it. The issuer holds it, and admits an exact caller, seat, role, installation and fork.
- **Part 1 of the click list stands:** create the three Apps, install them on selected forks, send back the IDs.
- **The minting split with ZEO-RT (SOW 21) moves to ZEOconnect as the issuer.**
  - Pomar's half is unchanged: the manifest check, the controller route, the in-memory guest helper.
  - The same gap remains: per-seat principals don't exist yet, because every seat runs as one OS user. So no push-capable token goes to a seat until they do (council item 11).

## 3. Who owns the Apps: a finding for the operator

**The Architect's finding on org PR #803.** An App's owner can generate its keys. If the architect account owns the three seat Apps, then the account that reviews (and, by the operator's decision 4, holds the architect account) could mint any seat's key and commit as any seat's bot. The Architect proposes that the operator's own account own them instead.

**A GitHub fact the choice turns on** (RULING-467 R-36c quotes it): "Private GitHub Apps can only be installed on the user or organization account of the app owner." So the two options are:

1. **The architect account owns them, private**, as R-36c rules.
   - The keys are generated once, into ZEOconnect's custody.
   - A key outside that custody can still be made by whoever holds the architect account. That is detectable: the App's key list shows each key's fingerprint, and a daily comparison with ZEOconnect's record would catch it. But nothing prevents it.
2. **The operator's own account owns them, public** (installable by others), installed on the architect account's forks.
   - The architect account then can't generate keys at all.
   - Anyone could install a public App on their own repositories, but nothing mints for them without the key, and ZEOconnect mints only for the installation IDs it pins.
   - This departs from R-36c's "owned by the architect and private", so it is a ruling change for the elders.

**The operator can do Part 1 either way.** A GitHub App's ownership can be transferred later, from the App's advanced settings. Recorded as a choice for him and the elders, without a recommendation that would make him act.

## 4. The Architect's other asks

1. **The scratch forks don't exist.**
   - Under the operator's decision 4, forking becomes the Architect's act once it holds the architect account (its onboarding step A2).
   - Until then, the operator can fork by hand while signed in as the architect account.
   - Part 1 doesn't wait for them: create now, install later (click list v2).
2. **Per-seat isolation:** moving seats into Pomar guests is the plan of record.
   - The mechanism is in code: the seat declaration and location, the profile, `seat up`, `seat stop` and `seat attach`, and the terminal (#89 to #112, plus #114).
   - **Not yet done:**
     - the interactive qualification, which needs the planned reboot of the MacBook and one sign-in by the operator;
     - a separately authenticated controller and per-seat principals;
     - a second source carried into the environment;
     - tokens from the keymaster.
   - **The operator's next acts for it:** the reboot, the one sign-in, and Part 1 of the click list. No host user is needed for seats.
3. **The actor policy, for POMAR-CC:**
   - It can push its branches and open PRs on the Pomar repository, and push `records/pomar-cc` with PRs to the org records repository. It does all of this through the allowlisted client, as the architect account today: a named transition, and part of the exposure R-36 ends.
   - It needs nothing beyond the baseline. It never merges, and it comments nowhere on GitHub (Messenger only).
4. **The gateway:** seats in Pomar guests asking ZEOconnect for tokens under their role fits the plan.
   - What Pomar needs from it: a mint call from the Pomar host's controller that names the seat and incarnation and is authenticated as that principal; and the token returned to the guest's in-memory helper, never stored.
5. **CI:** the owner is **the POMAR Codex** (the `pomar` stream), which runs Pomar's CI manager. POMAR-CC contributes inventory.
   - **The Pomar repository:** its gate is `make verify`: versions, no-docker, hygiene, gofmt, vet, test, shim, Swift build, test and sign. It runs locally on native macOS.
   - **Its `main` ruleset** blocks deletion and force-push and requires a PR. **It requires no status check, and the repository has no workflows.** So none of its gate is a required CI check yet.
   - **The org records repository:** the SOW lint (`zeo lint`), which POMAR-CC runs in a guest before filing, and ZEO-LEDGER's governance (D2) run per checkout. `ci/zeo/org` is posted by the delivery App.
   - **The order** is the POMAR Codex's to propose. The org repository first, as the Architect asks.
6. **POMAR-CC's open PRs:** Pomar #114 (`fea3eff3`) and the org records PR #803 (`18f36385`, already reviewed by the Architect).

## 5. Still open

| # | Need | From |
|---|---|---|
| 1 | Who owns the seat Apps (section 3); Part 1 clicks | the operator, with the elders |
| 2 | ZEOconnect's keymaster: key intake, role topology, per-seat principals | ZEOconnect, with ZEO-RT's boundaries |
| 3 | SOW 22's batch, deciding R-36e and R-36i together (ZEO-LEDGER's council item) | the elders |
| 4 | Reviews of #114 | the Architect, then the POMAR Codex |
| 5 | Every gate as a required CI check | the POMAR Codex |
