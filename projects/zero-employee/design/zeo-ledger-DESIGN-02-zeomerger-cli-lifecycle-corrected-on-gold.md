---
design: zeomerger-cli-lifecycle-corrected
sow: ZEO-LEDGER-SOW-2
project: zero-employee
genre: design
created: '2026-10-18'
updated: '2026-10-18'
status: OPEN
requested_by: "the Architect: msg-architect-20261018T025441Z-e7cf66 (operator, 02:55 BST: no more install packets; RULING-zeo-cli-v1-section14, REQUIREMENT-cli-vocabulary-v1)"
---

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `OPEN` · **Author:** zeo-ledger (zeomerger's maintainer)

# zeomerger on the zeo-cli/v1 kit, corrected against gold: DESIGN-02

SUPERSEDES `zeo-ledger-DESIGN-01-zeomerger-cli-lifecycle-and-config-apply.md` (commit 765c7ce4, which stays filed and is marked superseded). **What was wrong in DESIGN-01:** its "Ground" was read from an older local clone of zeomerger (`82b964a`), not from gold. Gold main is `766937ce` (checked with `git ls-remote` against `rodriveracom/zeomerger` and equal to my worktree; `82b964a` is an ancestor of it). On gold the CLI is richer than DESIGN-01 said (it already has `help`, `explain`, `-json`, versioned JSON and its own exit table), which adds a fork DESIGN-01 missed (Fork 5: the exit codes and schemas collide with the kit's). Forks 1 to 4 and their evidence stand; they are repeated here so this file is self-contained.

QUESTION: how does zeomerger get the kit's verbs and a `config apply` with automatic undo, so that the three packets of 2026-10-17 are the last, without breaking the merger that runs every 120 seconds and without breaking whoever reads today's exit codes and JSON?

## Ground (gold main 766937ce and the installed host, each line read from live bytes)

- **Today's CLI** (`cmd/zeomerger/main.go`, 326 lines; `cmd/zeomerger/cli.go`, 179 lines): five verbs, `plan`, `run`, `keycheck`, `explain`, `help`. Flags are single-dash (`-config FILE`, `-json`, `-observation`, `-owner-uid`, `-stale-after`); `help` also accepts `--json`. Output is text, or one versioned JSON object with `-json`: `zeomerger.pass/v1`, `zeomerger.keycheck/v1`, `zeomerger.error/v1`, `zeomerger.help/v1`, `zeo.merger-explanation/v1`. No `version`, `doctor`, `status`, `update`, `rollback` (grepped).
- **Its own exit table** (`cli.go:23-36`): 0 ok, 1 internal, 2 usage, 3 config-refused, 4 key-refused, 5 register-refused, 6 busy, 7 journal-failed, 8 github-failed, 9 observation-unavailable. The kit's table is 0 ok, 1 failed, 2 usage, 3 refused, 4 not_found, 5 timeout, 6 unavailable, 7 not_ready. Codes 3 to 7 mean different things in the two.
- **What `explain` already gives** (`observation.go`, `internal/explain`): it reads the merger's public observation file, default `/private/var/db/zeo-merger/observation/explanation.json`, owner uid 452 (the code says these defaults are "to be confirmed by the council and zeo-rt"); the document carries the last completed pass (id, mode, live, start and finish), the config's public digest, and `source_build` (the binary's sha256, `vcs.revision`, `vcs.modified`, read with `debug.ReadBuildInfo`). So `version` and most of `status` already have a source.
- **How it runs** (the LaunchDaemon plist, world-readable): `/usr/local/libexec/zeomerger/zeomerger run -config <path>`, label `org.zeroemployee.zeo.merger`, `StartInterval` 120, `RunAtLoad` false, user `_zs-zeomerger`. A periodic job, not a service: no process to stop between passes.
- **Its state:** the config `/Library/Application Support/zeomerger/config.json` (root:wheel 0644; strict JSON, an unknown or missing field refuses), undo directories beside it (root:wheel 0700, one per packet), the key under the role account's home, the append-only register and journal.
- **The pass lock:** `internal/journal/journal.go:33` takes `flock(LOCK_EX|LOCK_NB)`; a running pass holds it. That is the idle fence the ruling names, and it exists.
- **The packet this replaces** (`zeomerger-renames-v1.sh`): hash-guard the old config, take an undo copy, atomic copy-and-rename, run one pass and read its exit code, restore on failure, `--undo DIR` that refuses unless the installed config is the one the packet wrote.
- **The kit** (`zeocore/kit`, #134, `kit/README.md`): slice 1 of 7 only: grammar, exit table, the `RESULT` line, `help`, `version`, `doctor`, `status`, conformance suite. `update`, `rollback`, `plan`, `apply` are later slices. The kit refuses a single-dash flag with exit 2 and an app command named like one of its verbs. Go standard library only, vendored by gold pseudo-version.
- **The contract** (zeoarchitect SOW-05 rev d with the section 14 ruling): fetch and verify as the user, one attended root step through `/usr/local/libexec/zeo/zeo-install install <app> <sha256>`, a per-app lock, the idle fence held through the switch, verify by behaviour, automatic undo, `recovery_required` when undo cannot be proved; paths, labels and `protected[]` live in the root-owned map `/usr/local/etc/zeo/apps.d/<app>.json`.

APPROACHES:
- name: FORK 1 A. The plist passes `-config` (single dash) and the kit refuses single dash: two attended steps, once. Step 1 changes the plist argument to `--config`; step 2 installs the kit-based binary.
  evidence: Go's `flag` package accepts `--config` as well as `-config`. I ran it on go1.27.0: `--config /x/y.json` parsed as the config flag. So the OLD binary runs correctly under the new plist. Only plist-first is safe: the new binary would refuse the old plist, so the order is fixed; with plist first every intermediate state works and a rollback to the old binary keeps working under the new plist.
  tradeoff: one more root step, once, the last packet-shaped act; it touches the plist, which is root-owned and outside the update verbs.
- name: FORK 1 B. Keep a legacy single-dash path in zeomerger beside the kit.
  evidence: the kit's grammar layer refuses single dash before any command runs, so this needs a kit exception or a second parser in the app.
  tradeoff: two grammars in one binary, the thing the operator said to end.
- name: FORK 2 A. `update` for a periodic job: fence on the journal lock, switch the binary atomically, verify with a non-mutating pass, undo on failure.
  evidence: the lock exists (`journal.go:33`); `plan` never merges whatever the config says; step 5 of the contract asks for behaviour proof, here: the new binary's `version` prints the new commit, one `decide` pass against the live config exits 0, and the observation file then shows a completed pass whose finish time is after T0 (more direct than the LaunchDaemon's last exit, and it already exists).
  tradeoff: `plan` writes decision rows to the append-only journal, so verification is not free of state; the rows are labelled `plan` and cannot cause a merge. A pass already running holds the lock, so `update` refuses `busy` and does not wait.
- name: FORK 2 B. Treat it as a service: stop the daemon, swap, start it.
  evidence: `RunAtLoad` is false and `StartInterval` 120; no process to stop between passes, and unloading a LaunchDaemon is a root act the helper does not offer.
  tradeoff: more root surface for no benefit.
- name: FORK 3 A. `config plan` and `config apply` write a root-owned file: a second exact command shape on the helper, `zeo-install config zeomerger <sha256>`, staged in the root-owned inbox and re-hashed there, same attended password step.
  evidence: the config is root-owned on purpose (it holds who may approve and which repos are in scope, `loadConfig`); the helper may not run app code as root (SOW-05 rev d section 7), so validation happens as the user before staging and the helper only copies and re-hashes.
  tradeoff: widens the helper from one command shape to two; that needs the Architect's and the council's word and a change to the root-owned map entry.
- name: FORK 3 B. Make the config writable by `_zs-zeomerger` or a seat.
  evidence: none needed: it lets the merger or a seat edit its own approval policy.
  tradeoff: removes the separation the config exists to give. Rejected.
- name: FORK 3 C. Config changes as signed config artifacts through the existing `install` shape (artifact kind `config`).
  evidence: no new command shape; the map entry names the target.
  tradeoff: every config change becomes a signed, content-addressed artifact; heavier than a plan file, but no new helper surface.
- name: FORK 4 A. Rename zeomerger's `plan` verb to `decide` now, so `plan` is free for the kit's `plan <subject>` (`zeomerger config plan`).
  evidence: on gold only humans, tests and docs call `plan`; the plist calls `run`.
  tradeoff: a visible rename, with one dated deprecation line in `help`.
- name: FORK 4 B. Keep `plan` and let the kit's later `plan <subject>` coexist.
  evidence: the kit README says an app may not take a kit verb's name; `plan` is not reserved yet but will be.
  tradeoff: a guaranteed clash in the kit's slice with plan and apply.
- name: FORK 5 A (NEW). Adopt the kit's exit table and move today's finer outcomes to `reason=` tokens on the RESULT line, as one breaking-change PR with a CHANGELOG entry.
  evidence: the kit's table is the contract (REQUIREMENT-cli-vocabulary-v1: "the shared exit codes"), and SOW-05 section 7 already maps `busy` to exit 3 with a reason. The mapping I propose: 0 to 0; 1 internal to 1; 2 to 2; 3 config-refused to 3 reason=config; 4 key-refused to 3 reason=key; 5 register-refused to 3 reason=register; 6 busy to 3 reason=busy; 7 journal-failed to 1 reason=journal; 8 github-failed to 6; 9 observation-unavailable to 7. Single-dash flags and `-json` become `--config` and `--json` (the plist is covered by Fork 1). The JSON documents keep their `zeomerger.*` or `zeo.*` schema ids as the app's own `Output` schemas; the kit's `zeo.help/v1` replaces `zeomerger.help/v1`.
  tradeoff: anything that reads today's numbers breaks. I can name the readers I know: the LaunchDaemon (launchd only reports the last exit, and the packets compare it to 0, which stays true), and `explain` callers. I cannot enumerate every seat script, so this is flagged unknown and the PR announces the change before the merge. Whether the kit has an error document beside the RESULT line I have not read; the open point for zeocore.
- name: FORK 5 B (NEW). Keep zeomerger's own table and add a mapping layer to the kit's.
  evidence: none better: two tables in one binary.
  tradeoff: breaks "shared exit codes", the point of the kit.
PROPOSED: Fork 1 A, Fork 2 A, Fork 3 A or C (the Architect's choice), Fork 4 A, Fork 5 A.

## The verbs, concretely

| Verb | Behaviour (all with `--json`, one `RESULT` line, the shared exit codes) |
|---|---|
| `help`, `version` | from the kit. `version` reports the version, the source commit and signature state; the commit and the binary sha256 come from the existing `sourceBuild()`, no new dependency. |
| `doctor` | one check each, in order, each failure naming its next step: binary matches the install map; config loads strictly (names the field); installed config against its gold copy (a mismatch fails, as the ruling asks; the gold path is for the Architect to name, I did not read one); interim expiry (warn under 48 hours, fail when expired); key source readable under the custody layout (the `keycheck` logic, printing only id, slug and fingerprint); App and installations resolve; register readable and parsing (warning count shown); journal opens and the pass lock is free or held by a pass; the observation file present, owned by the expected uid and fresh; LaunchDaemon loaded and plist unchanged; GitHub reachable with a read-only token. |
| `status` | the kit's document built from the observation file `explain` already reads: version, `live`, last completed pass (time, mode, config digest), counts, interim days left, register rows. Healthy means a completed pass within three intervals. |
| `explain` | kept as an app verb with its own schema `zeo.merger-explanation/v1`. |
| `decide` | the old `plan`. Never merges. |
| `run`, `keycheck` | unchanged in behaviour; `doctor` reuses `keycheck`. |
| `update [--check] [--to VERSION]`, `rollback [--to VERSION]` | the kit's slices when they land, with these hooks: Fence (journal lock), Preflight (not busy, free space, migration declared), Install (binary only, via the helper), Verify (version, one `decide` pass, an observation finished after T0). zeocore owns the signed fetch, the sha check, the undo store and the one result line, so zeomerger does not rebuild them. `protected[]` in the root-owned map: the config, the key, the journal, the register, the veto list, the plist and the observation directory. |
| `config plan`, `config apply --plan FILE`, `config undo` | Fork 3. `plan` shows a field-level diff and refuses a config the strict loader refuses. `apply` is `plan`-first, takes `--plan FILE`, writes the undo copy before swapping, verifies with one `decide` pass and then a completed `run` observation, restores and verifies the old config on failure, ends `RESULT zeomerger config apply ok\|refused\|undone\|recovery_required`, prints `undo="zeomerger config undo ..."`, and that undo refuses unless the installed config is still the one the apply wrote. |
| `survey --json` | the read-only verb already ordered; same grammar; not part of this design. |

Exit mapping: the kit's table (0 ok, 1 failed, 2 usage, 3 refused with reasons `config`, `key`, `register`, `busy`, `live`, `order`, `migration`, `signature`, 4 not_found, 5 timeout, 6 unavailable, 7 not_ready), through Fork 5 A.

## Build order (each its own council-reviewed PR; none starts before the design is ruled)

1. Adopt kit slice 1 (help, version, doctor, status, conformance), the double-dash grammar, `decide`, and the Fork 5 exit and schema change, with the vendored kit at a gold pseudo-version.
2. The attended plist step (Fork 1, step 1), then the kit binary: the last packet-shaped act, from a reviewed packet, with its own automatic undo. (Step 1 can go first, with the old binary, as soon as it is ruled.)
3. `update` and `rollback` when zeocore's slice lands.
4. `config plan` and `apply`, after the Fork 3 decision.

## DECISIONS I NEED FROM THE ARCHITECT

1. Fork 1: plist first, then the kit binary (A), as the last attended step.
2. Fork 4: rename zeomerger's `plan` verb to `decide` now (A).
3. Fork 5: the breaking change of exit codes and flags to the kit's (A), announced before the merge; and who else reads today's codes (I know only launchd and `explain`).
4. Fork 3: a second command shape on the helper (A), or a signed config artifact through the existing one (C); with the council's and zeocore's word.
5. Until `config apply` exists, the next config change (the rename pass 2 adds `zeroemployee-site`, and the registry reader will change it again) needs an exception to "the three packets of 10-17 are the last", or waits. Which?
6. The gold copy of the merger config and where `doctor` reads it from; and the observation path and owner uid (the code's own defaults are "to be confirmed", `/private/var/db/zeo-merger/observation/explanation.json`, uid 452): `status` and `doctor` depend on them.

## What I need that I do not have

My earlier blockers, checked today: Edit permission in my own zeomerger worktree is allowed (a one-line test on `README.md` and on `internal/merger/merger.go`, both reverted, worktree clean) and gold main is readable (`git ls-remote` returns `766937ce`, equal to my base; `go vet` is silent and `go test ./...` passes on it). So step 1 can start on the Architect's word. Still needed from others: the kit slices for `update`, `rollback`, `plan` and `apply` (zeocore) and a signer and release source for zeomerger (zeocore's single list).

NOT DECIDING HERE: the operator's reserved question of letting a seat trigger the root step unattended; the council's own `update`; the front door `zeo update merger` (zeo-rt's dispatcher); the signer list; the survey's design.
