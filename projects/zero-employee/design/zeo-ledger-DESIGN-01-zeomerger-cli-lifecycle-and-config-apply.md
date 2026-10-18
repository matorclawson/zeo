---
design: zeomerger-cli-lifecycle
sow: ZEO-LEDGER-SOW-2
project: zero-employee
genre: design
created: '2026-10-18'
updated: '2026-10-18'
status: SUPERSEDED
decided_into: projects/zero-employee/design/zeo-ledger-DESIGN-02-zeomerger-cli-lifecycle-corrected-on-gold.md
requested_by: "the Architect: msg-architect-20261018T025441Z-e7cf66 (operator, 02:55 BST: no more install packets; RULING-zeo-cli-v1-section14, REQUIREMENT-cli-vocabulary-v1)"
---

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `SUPERSEDED-BY zeo-ledger-DESIGN-02-zeomerger-cli-lifecycle-corrected-on-gold.md` (its Ground was read from an older clone, not gold; kept for the record) · **Author:** zeo-ledger (zeomerger's maintainer)

# zeomerger on the zeo-cli/v1 kit: version, doctor, status, update, rollback and `config apply`

QUESTION: how does zeomerger get the kit's verbs and a `config apply` with automatic undo, so that the three packets of 2026-10-17 (repos, renames, kb) are the last ones, without breaking the merger that runs every 120 seconds?

## Ground (read 2026-10-18, each line from live bytes)

- **Today's CLI** (`cmd/zeomerger/main.go`, 228 lines): three verbs, `plan`, `run`, `keycheck`, one single-dash flag `-config FILE`, free-text output, exit 0, 1 or 2. No `help`, `version`, `doctor`, `status`. `plan` decides every candidate and writes the decisions but never merges; `run` merges only when the config says `live`.
- **How it runs** (the LaunchDaemon plist, world-readable, read directly): `/usr/local/libexec/zeomerger/zeomerger run -config <path>`, label `org.zeroemployee.zeo.merger`, `StartInterval` 120, `RunAtLoad` false, user `_zs-zeomerger`. It is a periodic job, not a long-running service: there is nothing to Stop or Start, only a pass that is either running or not.
- **Its state:** the config `/Library/Application Support/zeomerger/config.json` (root:wheel 0644), strict JSON with an unknown or missing field refused; undo directories beside it (root:wheel 0700), one per packet; the key under the role account's home (README); the append-only register and journal.
- **The pass lock:** `internal/journal/journal.go:33` takes `flock(LOCK_EX|LOCK_NB)` on the journal, so a running pass holds it. That is the idle fence the ruling names ("zeo-rt's merger-prefix journal flock is the model"), and it already exists.
- **The packet this replaces** (`zeomerger-renames-v1.sh`): hash-guard the old config, take an undo copy, atomic copy-and-rename, run one pass and read its exit code, restore on failure, `--undo DIR` that refuses unless the installed config is the one the packet wrote.
- **The kit** (`zeocore/kit`, merged as #134, `kit/README.md`): slice 1 of 7 only. It has the grammar, exit table, `RESULT` line, `help`, `version`, `doctor`, `status` and the conformance suite. `update`, `rollback`, `plan` and `apply` are later slices. The kit refuses a single-dash flag with exit 2, and refuses an app command named like one of its verbs. Go standard library only, vendored by pseudo-version of a gold commit.
- **The contract** (zeoarchitect SOW-05 rev d with the section 14 ruling): update is fetch and verify as the user, one attended root step through `/usr/local/libexec/zeo/zeo-install install <app> <sha256>`, the per-app lock, the idle fence held through the switch, verify by behaviour, automatic undo, `recovery_required` when undo cannot be proved. Paths, labels and `protected[]` live in the root-owned map `/usr/local/etc/zeo/apps.d/<app>.json`, never in the app's own files.

APPROACHES:

FORK 1: the plist passes `-config` (single dash) and the kit refuses single-dash flags.
- name: A. Two attended steps, once. Step 1 changes the plist argument to `--config`; step 2 installs the kit-based binary.
  evidence: Go's `flag` package accepts `--config` as well as `-config`. I ran it on go1.27.0 (a ten-line program on the host): `--config /x/y.json` parsed as the config flag. So the OLD binary runs correctly under the new plist, and the new binary only needs the plist already changed. Only plist-first is safe: the new binary would refuse the old plist (the kit refuses single-dash), so the order is fixed. With plist first, every intermediate state works, and a rollback to the old binary keeps working under the new plist.
  tradeoff: one more root step, once, and it is the last packet-shaped act. It touches the plist, which is root-owned and outside the update verbs.
- name: B. Keep a legacy single-dash path inside zeomerger beside the kit.
  evidence: the kit's grammar layer refuses single-dash before any command runs (kit README), so this needs a kit exception or a second parser in the app.
  tradeoff: two grammars in one binary, the exact thing the operator said to end.
- name: C. Remove `-config` from the plist and pass the path another way (environment or a fixed path).
  evidence: also edits the plist, so it needs the same root step as A.
  tradeoff: no gain over A, and hides a path in the environment.
PROPOSED: A.

FORK 2: what `update` means for a periodic job.
- name: A. Fence on the journal lock, switch the binary atomically, verify with a non-mutating pass, undo on failure.
  evidence: the lock exists (`journal.go:33`); `plan` never merges whatever the config; the contract's step 5 asks for behaviour proof, here: the new binary's `version` prints the new commit, one `plan` pass against the live config exits 0, then the next scheduled `run` exits 0 (read from the LaunchDaemon's last exit after T0).
  tradeoff: `plan` writes decision rows to the append-only journal, so verification is not free of state; the rows are labelled `plan` and cannot cause a merge. A pass already running holds the lock, so `update` refuses `busy` and does not wait.
- name: B. Treat it as a service: stop the daemon, swap, start it.
  evidence: the plist has `RunAtLoad` false and `StartInterval` 120; there is no process to stop between passes, and unloading a LaunchDaemon is a root act the helper does not offer.
  tradeoff: more root surface for no benefit.
PROPOSED: A. `protected[]` for zeomerger in the root-owned map: the config, the key, the journal, the register, the veto list and the plist; `update` and `rollback` touch the binary only.

FORK 3: `zeomerger config plan` and `config apply` write a root-owned file.
- name: A. A second exact command shape on the existing helper: `zeo-install config zeomerger <sha256>`, staged in the root-owned inbox and re-hashed there, with the same attended password step.
  evidence: the config is root-owned on purpose, because it holds who may approve and which repos are in scope (`loadConfig`); the helper may not run app code as root (SOW-05 rev d section 7), so validation happens as the user before staging, and the helper only copies and re-hashes.
  tradeoff: widens the helper from one command shape to two; that needs the Architect's and the council's word and a change to the root-owned map entry. Apply is attended, as the install is.
- name: B. Make the config writable by `_zs-zeomerger` or a seat.
  evidence: none needed: this lets the merger or a seat edit its own approval policy.
  tradeoff: removes the separation the config exists to give. Rejected.
- name: C. Keep config changes as signed releases of a config artifact through the existing `install` shape (artifact kind `config`).
  evidence: no new command shape, the map entry names the target.
  tradeoff: every config change becomes a signed, content-addressed artifact; heavier than a plan file, but no new helper surface.
PROPOSED: A or C, the Architect's choice (see decisions). Either way the `apply` is `plan`-first, takes `--plan FILE`, writes the undo copy before swapping, verifies with one `plan` pass and then the next `run`, restores and verifies the old config on failure, ends `RESULT zeomerger config apply ok|refused|undone|recovery_required`, prints `undo="zeomerger config undo ..."`, and that undo refuses unless the installed config is still the one the apply wrote.

FORK 4: the kit will own `plan` and `apply` (with a subject), and zeomerger already has a `plan` verb that means "decide, never merge".
- name: A. Rename zeomerger's verb to `decide` now; `plan` is then free for `zeomerger config plan`.
  evidence: only humans, tests and docs call `plan`; the plist calls `run`.
  tradeoff: a visible rename, one dated deprecation line in `help`.
- name: B. Keep `plan` and let the kit's later `plan <subject>` coexist.
  evidence: the kit README says an app may not take a kit verb's name; `plan` is not yet reserved but will be.
  tradeoff: guaranteed clash in kit slice 4.
PROPOSED: A.

## The verbs, concretely

| Verb | Behaviour (all with `--json`, one `RESULT` line, the shared exit codes) |
|---|---|
| `help`, `version` | from the kit. `version` reports the version, the source commit (read from the build, no new dependency) and the signature state against the zeocore signer list. |
| `doctor` | one check each, in order, each failure naming its next step: binary matches the install map; config loads strictly (names the field); installed config against its gold copy (a mismatch fails, as the ruling asks; the gold path is for the Architect to name, I did not read one); interim expiry (warn under 48 hours, fail when expired); key source readable under the custody layout (the `keycheck` logic, printing only id, slug and fingerprint); App and installations resolve; register readable and parsing (warning count shown); journal opens and the pass lock is free or held by a pass; LaunchDaemon loaded, plist unchanged and last exit 0; GitHub reachable with a read-only token. |
| `status` | version, `live` (the config flag, the kit field), last pass time and exit, last counts (from the journal), interim days left, register rows. Healthy means last exit 0 and a pass within three intervals. |
| `decide` | the old `plan`. Never merges. |
| `run` | unchanged, one pass; the plist keeps calling it. |
| `keycheck` | kept as an app verb; `doctor` reuses it. |
| `update [--check] [--to VERSION]`, `rollback [--to VERSION]` | the kit's slices when they land, with these hooks: Fence (journal lock), Preflight (not live-and-busy, free space, migration declared), Install (binary only, via the helper), Verify (version, one `decide` pass, next `run` exit 0 after T0). zeocore owns the signed fetch, the sha check, the undo store and the one result line, so zeomerger does not rebuild them. |
| `config plan`, `config apply --plan FILE`, `config undo` | Fork 3. `plan` shows a field-level diff (repos added or removed, interim, ids) and refuses a config the strict loader refuses. |
| `survey --json` | the read-only verb already ordered; it uses the same grammar and is not part of this design. |

Exit mapping: 0 ok; 1 failed; 2 usage; 3 refused (invalid config, `busy`, `live`, `order`, `migration`, `signature`); 4 not_found (key or register missing); 5 timeout (the 20-minute pass context); 6 unavailable (GitHub unreachable); 7 not_ready (`doctor` with a failing check).

## Build order (each its own council-reviewed PR; none starts before the design is ruled)

1. Adopt kit slice 1 (help, version, doctor, status, conformance), the grammar, `decide` and the new exits. Vendored kit at a gold pseudo-version.
2. The attended plist step (Fork 1, step 1), then the kit binary: the last packet-shaped act, from a reviewed packet, with its own automatic undo.
3. `update` and `rollback` when zeocore's slice lands.
4. `config plan` and `apply`, after the helper decision.

## DECISIONS I NEED FROM THE ARCHITECT

1. Fork 1: plist first, then the kit binary (A), as the last attended step.
2. Fork 4: rename zeomerger's `plan` verb to `decide` now (A).
3. Fork 3: a second command shape on the helper (A), or a signed config artifact through the existing one (C); with the council's and zeocore's word, since it changes the root-owned map or the helper.
4. Until `config apply` exists, the next config change (the rename pass 2 adds `zeroemployee-site`, and the registry reader will change it again) needs either an explicit exception to "the three packets of 10-17 are the last" or waits. Which?
5. The gold copy of the merger config, and where `doctor` reads it from.

## What this needs that I do not have

- **Edit permission and a readable gold base** for the zeomerger worktree: my SOW-204 is still blocked on it (the earlier refusal of the Edit calls). If "permissions done" on the Architect's page covers it, I start with step 1.
- **The kit slices for update, rollback, plan and apply**, owned by zeocore.
- **A signer and release source for zeomerger**, from zeocore's single signer list.

NOT DECIDING HERE: The operator's reserved question of letting a seat trigger the root step unattended (the ruling leaves it to him); the council's own `update`; the front door `zeo update merger` (zeo-rt's dispatcher); the signer list; the survey's design.
