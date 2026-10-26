---
sow: zeocore
n: 34
rev: d
supersedes: ZEOCORE-SOW-34 rev c (7e142b73a); rev b 8f14dfd54
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-15
updated: 2026-10-18
accepted: "council PLAN review APPROVED WITH CONDITIONS (ans_a01f7d3e9602a169, record 2026-10-15-zeocore-sow34-cli-kit-revA-efa1495a-PLAN.md), zeoarchitect's contract-author read (msg-zeoarchitect-zeoarchitect-sow34-review-1d3b5651), the Architect's rulings on q1 to q5 (ans_91cc765b7b835b21)"
requested_by: "the Architect, msg-architect-20261015T195230Z-e8d720: zeo-cli/v1 is ACCEPTED; zeocore files the kit SOW against zeoarchitect SOW-05 rev d (org-zeroemployeeorg@3cc7a030) and the ruling RULING-zeo-cli-v1-section14-v1-2026-10-15, and sends it to the council. Origin: the operator, 2026-10-15 about 19:15Z (REQUIREMENT-cli-vocabulary-v1): 'this should be as simple as zeo update ... every zeo app always had the same commands'"
cites: "zeoarchitect-SOW-05-cli-vocabulary-contract-Rev3.md at org-zeroemployeeorg@3cc7a030 (sections 2 to 8, 13 and 14); /Volumes/ZeoWork/zeo-evidence/architect/threads/RULING-zeo-cli-v1-section14-v1-2026-10-15.md; zeroemployeeorg/zeocore main e1a2e303 (0.21.0 tag v0.21.0 at ee2f0a5a)"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
restaufwand: 8   # (1) DONE: council plan review and the Architect's rulings on q1 to q5; (2) slice 1 grammar, RESULT line, catalogue; (3) slice 2 plan/apply; (4) slice 3 update/rollback/recover engine; (5) slice 4 trust and fetch; (6) slice 5 the root helper and its attended-install packet; (7) slice 6 the state store; (8) slice 7 the conformance suite, then zeocouncil adopts
next_three_acts: ["build slice 1 (grammar, RESULT line, help/version/doctor/status documents, single-dash refusal) and slice 7's conformance suite on a fork branch, offline, vendored-consumer test included", "open it as ONE PR when the #129 to #133 queue clears (the Architect: that queue stays first), with kit-verify and the one verify-all job in the same PR", "write the q2 trust-root proposal (section 6) for the operator, through the Architect, before slice 4 starts"]
done_when: "an app seat adds one dependency, registers its commands and its five hooks (Fetch, Preflight, Install, Verify, and for a service Stop, Start and Ready: seven hooks in all), and gets help, version, doctor, status, update, rollback, plan and apply with the zeo-cli/v1 grammar, exit codes, RESULT line and JSON documents, proved by the kit's conformance suite run against zeocouncil; nothing in the kit or its tests needs Docker, root or a network; the root-owned install helper exists as reviewed source and a reviewed install packet, never executed by a seat"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow34
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow34-cli-kit
last_head_sow_repo: a394bef9a
last_head_work_repo: 990ce147
last_host: matormini
open_questions:
  - id: zeocore#34#home
    q: "WHERE the Go kit lives and HOW an app pins it. This repo is a Python package whose releases are computed from changelog.d and tagged by the release workflow; gold tags are operator-only (RULING-471). A Go module consumed by other repos is normally pinned by a version tag. My lean: a subdirectory kit/ with its own go.mod (module path github.com/zeroemployeeorg/zeocore/kit), CI as a separate job in verify-all, and apps pin by a commit pseudo-version until the Architect rules how a kit/vX.Y.Z tag is made (no seat may create it). The alternative is a new repository for the kit, which needs the operator to create it. I will not create either."
    status: RESOLVED   # Architect: Go module in zeocore (kit/, own go.mod); apps pin by Go pseudo-version of a gold commit, never a tag; gold tags stay operator-only. Council: consumers VENDOR the kit (committed vendor/) so gates run with GOPROXY=off
  - id: zeocore#34#trust-root
    q: "THE signer list and release source (rev d section 7: 'one signer list for every zeo app, defined by zeocore, changes through the council'). zeocore's existing signing is the Python shared signing step (SOW-24 admission, SOW-32 bundle manifest v2) with no signer list a Go client could read, and no ZEO_RELEASE_TRUSTED_ROOT. Needed: (a) the signature scheme the kit verifies, (b) where the signer list is stored and who may change it, (c) the release source URL shape. My lean: the kit verifies the same Ed25519 signatures the existing signing step produces, reads a signer list file that is itself a council-reviewed change in this repo, and takes the release source from the app's root-owned install map. Not decidable by this seat."
    status: OPEN   # Architect: not now; the proposal is written in section 6 and the signer list itself is the OPERATOR's decision (a trust root). Slices 1 to 3 start without it; slices 4 and 5 wait
  - id: zeocore#34#python-cli
    q: "The installed Python command `zeocore` has its own exit family (0,2,10,11,12,13,20,1; cli_protocol 1, pinned by zeoapp). Rev d section 4 says 'one table for every app'. Is `zeocore` an app under zeo-cli/v1? Exit 2 and 1 differ, and 13 (outcome unknown, never retried) has no slot in 0-7. Lean: `zeocore` keeps cli_protocol 1 and documents a mapping; it is a library's client, not a zeo host app. Asked of the Architect in ans_daac90a85f23b3db; no answer yet."
    status: RESOLVED   # Architect, corrected (msg-architect-20261015T200608Z-056453): the Python zeocore command keeps cli_protocol 1 for now, as a LEGACY app (the council's view), with a published mapping; an exit-code migration, if ever, is a later separate breaking PR and is not part of the kit
  - id: zeocore#34#gate
    q: "The kit's gate. `make verify` is Python (format, ruff, mypy, import contracts, hygiene, secrets, plugin boundary, 90 % coverage). The kit needs go vet, go test -race, gofmt and a secrets/hygiene pass, run by one command and by a CI job. That needs a workflow change (.github/workflows) and a Makefile target, both security-sensitive and council-reviewed. Lean: `make kit-verify`, called from `make verify` only when kit/ exists, and one new job in verify-all. Go toolchain: go 1.27 is on matormini; the pin and the download source are the council's to accept."
    status: RESOLVED   # Architect: YES to the workflow and Makefile change in the kit's PR, every action pinned by full sha; any action or module not already in the repo is a NEW DEPENDENCY, named to the Architect first. Council: go.mod toolchain line with GOTOOLCHAIN=local, and a mutation gate for every guard in slices 3 to 6
  - id: zeocore#34#front-doors
    q: "Who builds the `zeo` and `dt` binaries and the fleet verbs (`zeo update`, `zeo status`, the manifest and `requires` ordering). Rev d section 8 describes them; section 14 says zeocore builds the kit and each app adopts. I read it as: the kit ships a frontdoor package (manifest, ordering, fleet RESULT lines, passthrough of exit code and output); the binaries `zeo` (zero-employee, zeo-rt) and `dt` (ducktyper) link it. Confirm."
    status: RESOLVED   # Architect: zeo is built in zero-employee (owner zeo-rt), dt in ducktyper (owner ducktyper); both link the kit's frontdoor package. Council asks to re-confirm zeo's current owner before slice 4's second half
---

# ZEOCORE-SOW-34: the zeo-cli/v1 command kit

**Status: ACTIVE, rev d. Slices 1 to 3 are merged (#134, #136, #140); slice 3c is below; slices 4 and 5 wait for the operator's q2 ruling.** Display ref: ZEOCORE SOW-34. The contract is zeoarchitect SOW-05 rev d, accepted by the Architect with the 2026-10-15 ruling; this SOW is only how zeocore builds the kit that implements it once. Where the contract is silent I say so and ask; I decide none of its rulings.

## 1. What the kit is

A Go library, linked by every zeo and dt app, that supplies the seven kit verbs of rev d section 2 (help, version, doctor, status, update, rollback, plan/apply) and the app verb `<app> recover` of section 5 with one grammar (section 3), one exit-code table (section 4), one RESULT line (section 5) and the versioned JSON documents (section 6). An app registers its own commands and a small set of hooks; it never reimplements `help`, `version`, `doctor`, `status`, `update`, `rollback`, `plan` or `apply`.

The ruling's pins are binding on the build:
- SQLite is `modernc.org/sqlite` v1.57.0, pure Go, no cgo; the app never chooses a driver or version.
- **No Docker anywhere**, in the kit, its tests or any app's hooks. Anything that needs a database or service comes from a pomar environment.
- The root step is attended: the sudoers rule names the operator's admin account only (`rodadmin` on matormini); seats may run `update --check` and stage a release but never trigger the root step.
- `recovery_required` and `<app> recover` are as rev d section 5 says; the manifest holds `requires` only; the root-owned install map is the only thing the helper trusts.

## 2. Build slices, one PR each, through the council

Each slice is a separate PR from the fork, each carries tests that run offline with no root, no network and no Docker, each is reviewed at its exact head. Order is the dependency order; slice 7 starts with slice 1.

| # | Slice | What lands | Proof |
|---|---|---|---|
| 1 | **Grammar, result line, catalogue** | command registry; double-dash parsing with single-dash refused (exit 2, message names the double-dash form); `--json` prints one document on stdout and nothing else; the exit table 0 to 7 as typed errors; the RESULT line writer (stdout in text mode, last stderr line with `--json`); `help`, `version`, `doctor`, `status` documents (`zeo.help/v1`, `zeo.version/v1`, `zeo.doctor/v1`, `zeo.status/v1`); `help --json` built from the command table so it cannot list a command that does not exist | table-driven tests per verb and per exit code; golden JSON for every document; a test that diffs `help --json` against the registry (the same drift check zeocore's Python catalogue already has) |
| 2 | **plan / apply** | the plan document; `plan_id` = sha256 of canonical JSON (RFC 8785); `apply --plan FILE` mandatory for shared external state (exit 2 without it); `plan_stale` refusal (exit 3); backup, then `undo` printed as an `apply --plan` of the backup, which refuses unless the state is still what the apply left | canonical-JSON vectors shared with zeocore's Python `digest` (same inputs, same sha256), stale-plan and undo round-trip tests against a fake subject |
| 3 | **update / rollback / recover engine** | the six steps of rev d section 7 as one state machine over app hooks (Fetch, Preflight, Install, Verify; Stop, Start, Ready for a service); per-app operation lock (`busy`); the idle fence held through stop, switch and restart; atomic switch by one rename with the previous version kept; outcomes ok / refused / failed / undone / recovery_required; the lock kept on recovery_required; `<app> recover`; migration refusal on rollback (`migration`) | a fake app with injectable failure at every step: failure before the switch gives `failed`, after the switch with a good switch-back gives `undone`, after the switch with a failed or unprovable switch-back gives `recovery_required` and every later update/rollback/apply refuses until `recover` proves one version; a service fake where the pid and the readiness event after T0 must both hold |
| 4 | **trust and fetch** | staging in a user-owned directory, the artifact's sha256, signature verification as the invoking user against the signer list, refusal reasons `signature` and `order`; `requires` ordering with cycle and unmet-minimum refusal; `version.signature` from the same list | signed, unsigned, invalid and unknown-signer fixtures; a cycle and an unmet minimum |
| 5 | **the root helper** | `/usr/local/libexec/zeo/zeo-install` as reviewed source: reads only the root-owned per-app install map, validates `<app>` as a map key and `<sha256>` as exactly 64 lowercase hex, takes the artifact only from its own root-owned inbox which it copies into and re-hashes, opens the fixed staging path with O_NOFOLLOW as a regular file, refuses to write or move any `protected[]` path, installs and returns; `rollback` by the previous sha256; plus the install **packet** (exact files, owners, modes, the sudoers line for the operator's admin account only) for the one attended install | every check behind a test seam that injects root-owned directories as temp dirs, so the tests run unprivileged; negative tests for symlink, traversal, wrong hash, unknown app, protected path and a user-writable map; **I never run the helper or the packet, and no seat does** |
| 6 | **state store** | section 13 of rev d: SQLite file at `$ZEO_STATE_DIR/<app>/<name>.db`, dirs 0700 and files 0600, WAL, foreign keys, busy timeout, UTC RFC 3339 text; append-only tables by BEFORE UPDATE/DELETE triggers, `supersedes` corrections, run rows for gaps, idempotent natural keys; forward-only numbered migrations with sha256 checked at apply and at open, one transaction each, `VACUUM INTO` backup before the first migration keeping the last three; refusal to open a newer store (`store_newer`); the `doctor` checks of section 13 | migration tests including a tampered migration, a newer store, a failed migration rolled back, concurrent writers past the busy timeout (exit 5); the trigger guard is tested as a guard, not a security boundary, exactly as rev d says |
| 7 | **conformance suite** | one reusable test package an app runs against its own binary: help/doctor/version shapes, every exit code, single-dash refusal, `--json` purity, RESULT line grammar, `help --json` equal to the command table | first consumer is zeocouncil; zeocore runs it against a sample app in its own CI |

The front-door package (manifest, ordering, fleet RESULT lines, `zeo update` stopping at the first refusal, `zeo status` table, passthrough of exit code and output) is slice 4's second half and slice 3's fleet loop; it is built only after q5 is confirmed.

## 3. Risks I am naming now

- **The root helper (slice 5) is the one irreversible-by-mistake piece.** It is why it is slice 5, behind four slices that need no privilege, why every check has a seam test, and why the attended install is the operator's act from a reviewed packet. The council reviews its source before any packet exists.
- **A Go module in a Python repo** touches CI, Makefile and workflows, all council-sensitive (q4).
- **The trust root does not exist yet** (q2). Slices 1 to 3 do not need it; slice 4 cannot land until it is ruled.
- **Tags** are operator-only (q1): until ruled, apps pin by commit, and the first kit release is a merge, not a tag.
- **Two exit families** in one repo (q3) is a documentation and mapping cost, not a code one, if the Architect keeps cli_protocol 1.

## 4. What I did not do

I read rev d (sections 1 to 14) and the ruling in full, and zeocore's own catalogue, exit table and signing step. I did not read zeocouncil's, zeomerger's or zeo's source, so how their hooks map onto the five-hook set is unverified; zeocouncil's adoption is where that is tested. I did not run Go, create `kit/`, touch a workflow or write any code. I did not decide any of q1 to q5.

## 5. Rev b: what the reviews changed

Sources: the council's plan review (APPROVED WITH CONDITIONS, C1 to C5 and two P3s), zeoarchitect's contract-author read (five gaps), and the Architect's rulings on q1 to q5. The slice table in section 2 stays as filed; this section amends it, and where they differ this section wins.

**Rulings that bind the build.** q1: the kit is a Go module under `kit/` with its own `go.mod`; apps pin it by Go pseudo-version of a gold commit, never a tag (gold tags stay operator-only, RULING-471), and **vendor it** (committed `vendor/`), because the council's gates run with `GOPROXY=off`, `-mod=readonly` and `env -i`; slice 1 is tested against a consumer built that way. q2: not now (section 6). q3 (as corrected by the Architect): the Python `zeocore` command keeps cli_protocol 1 for now as a legacy app, with a published mapping; moving its exit codes, if it ever happens, is a later, separate breaking PR with a CHANGELOG entry and is **not** part of the kit. q4: yes to the workflow and Makefile change, in the kit's PR, every action pinned by full sha; **any action or module not already in the repo is a new dependency and is named to the Architect first.** q5: `zeo` is built in zero-employee (zeo-rt), `dt` in ducktyper; both link the kit's `frontdoor` package.

| Slice | Amendment | From |
|---|---|---|
| 1 | `status.counts{}` in `zeo.status/v1`. An additive `skipped: true` on `zeo.doctor/v1` checks (zeocouncil's doctor has pass/fail/skip; additive, so v1 stays). The kit core takes **zero third-party modules** (stdlib only). A consumer-built-offline test: a sample app vendors the kit and builds with `GOPROXY=off -mod=readonly`. | zeoarchitect 1, council P3 and C4, q1 |
| 3 | The **live rule**: Preflight refuses when `status.live` is true unless the app's idle fence is held (reason `studio_live` for dt). **`recovery_required` is durable**: an intent record (app, from, to, step) is written BEFORE stop and switch and cleared only after Verify passes or the switch-back is proved; every state-changing verb refuses while it exists; `recover` is the only way out; the busy flock stays separate and dies with the process. A test kills the process between switch and Verify and the next run reports `recovery_required`, not `ok`. The switch is **one `rename(2)` of a new symlink over `current`** (a directory cannot be renamed over a non-empty target). The user-side steps refuse any `protected[]` path and a test fails a hook that touches one. The release manifest's `migrates: true` and the migration versions it adds are read by `update --check`, which says before any change that a migration and a backup will run. | council C3; zeoarchitect 1, 2, 3 |
| 4 | The signature covers a **release statement** `{app, version, commit, sha256, built_at}`, not the bytes alone, so an old signed artifact cannot be offered as newer or as another app; the kit checks app, version and `order` against the signed statement. The `requires` ordering reads **only** the front-door manifest, and the helper never takes install targets from it; the two files never mix. | council C2; zeoarchitect 5 |
| 5 | **The helper verifies the signature itself**, after copying into its root-owned inbox and re-hashing, against a **root-owned signer list** installed with the install map in the attended packet, and refuses `signature` otherwise; the user-space check in slice 4 is an early refusal only. `rollback` accepts only a sha256 the helper itself recorded as installed for that app (a root-owned history), never an arbitrary argument. | council C1, C5 |
| 6 | The SQLite store is **its own module** (`kit/store`, own `go.mod`), so an app linking only the kit core takes no third-party module; zeocouncil is stdlib-only by operator rule. Whether zeocouncil links the store at all is a separate operator OK, through the Architect. Same pin as the ruling: `modernc.org/sqlite` v1.57.0 (already in zero-employee, zeomessenger and zeoarchitect, so not a new dependency for the org; it is new to this repo and is **named to the Architect before it lands**). | council C4; ruling q4 |
| all | **Mutation gate:** a line per guard in `kit/scripts/mutations.txt`, a surviving mutant fails the gate: single-dash refusal, `plan_stale`, protected-path refusal, `signature`, the `O_NOFOLLOW` open, `store_newer`, `busy`, `studio_live`, and each outcome. zeoarchitect offers its `scripts/mutate.sh` as is; taking it is a copy of reviewed code, not a new dependency. The kit job pins `go.mod`'s `toolchain` line with `GOTOOLCHAIN=local` so no toolchain downloads silently. | council q4; zeoarchitect q4 |

**The gate (q4).** `make kit-verify` (gofmt check, `go vet`, `go test -race`, the mutation list, the offline consumer build), called from `make verify` only when `kit/` exists, plus one `kit` job in `verify-all` with every action pinned by full sha and the existing Python actions untouched. The workflow edit is the one security-sensitive file in slice 1 and goes to the council in the same PR.

## 6. q2, the trust root: the proposal (for the operator, through the Architect)

The signer list is a trust root, so it is the operator's decision. This is only what I propose, and nothing here starts before he rules; slices 1 to 3 do not need it.

- **Two layers exist and I propose both verify for a root install** (zeoarchitect's note): (1) the *release artifact signature*, Ed25519 over the release statement of section 5, which is fetch trust; (2) the *installed binary's code signature*, macOS codesign against a pinned certificate (zeoarchitect's installed binary is verified this way today by its `internal/release` self check), which is what a LaunchDaemon actually runs. One signer list names both the Ed25519 keys and the pinned certificate.
- **Where the list lives:** `kit/signers/signers-v1.json` in this repo, where a change is a council-reviewed PR. The helper reads **only** the root-owned installed copy (`/usr/local/etc/zeo/signers.json`, root:wheel 0644, in a root-owned directory), which changes only by the attended packet. A seat can propose a change, never apply one.
- **The release source** (URL shape and where artifacts are published) comes from the app's root-owned install map, so the helper never takes it from a user-writable file.
- **What `version.signature` reports:** the weakest of the two layers (`verified` only when both verify). **Open for the council:** which layer `version` reports for an app that has only layer 1 (a plain command, no daemon), and whether both are mandatory there.
- **Not mine to decide, and not decided:** which keys and certificate are the signers, who holds the private keys, and the key-rotation and revocation rule. Today there is no `ZEO_RELEASE_TRUSTED_ROOT` and no signer list a Go client can read (the Python signing step is a different thing). No signing key is touched by this SOW.

## 7. Resume pointer

Next act: build slice 1 with slice 7's conformance suite on a fork branch (`zeocore/kit-slice1-<yyyymmdd>`), offline and vendored-consumer tested; open it as one PR when the #129 to #133 queue clears, which the Architect keeps first. q2 goes to the operator through the Architect before slice 4 starts.

**Channel audit:** all decisions and ruling requests of this filing are in this SOW (the five open_questions): yes.

## 8. Rev d: slice 3c (Custody and rollback --to), 2026-10-18

Asked by the council's zeo-cli/v1 adoption (ZEOCOUNCIL-SOW-002, `msg-zeocouncil-zc-kit-asks-custody-rollback-to`) and approved by the Architect (ans_fbe36cebc1927274): one PR after the open one.

1. **Custody class.** `Updater.Custody []string`, beside Protected and AppendOnly. A custody path is never opened: the kit takes its `lstat` identity (device, inode, mode, owner and group, size, mtime, or absent) before Fetch (and before a rollback's preflight), just before the switch, and after the proof; any difference refuses with `reason=protected`. It is one entry (a directory is checked as an entry, not inside). It must be absolute, resolve, and not overlap the install root or a Protected path (Protected files are hashed). `Guard` refuses a path at or under it. A test proves the file is never read (mode 000 passes for a non-root user).
2. **rollback --to VERSION.** Among installed `versions/<v>/`. Unknown, pruned or not-a-directory: `not_found`; the current version: `current`; a bad word: usage (exit 2). Further back than the previous version, the kit keeps the last 64 switches with whether a migration or a down-migration crossed each, and walks them from the current version; a crossed migration, a gap or no record is refused as `migration` (a `Down` hook reverses one step only). The same live, fence, preflight and recovery rules as a plain rollback. `not_found` is exit 4 (`kit.ExitNotFound`, kit/exit.go:21; the RESULT line stays `outcome=refused reason=not_found`); every other refusal is exit 3. (Rev d first said the kit had no code for it: wrong, corrected after the council's zc-org882-v1.)
3. **Not in 3c:** the signed-release fetch and trust root (slices 4 and 5, q2), and anything with `modernc.org/sqlite` (slice 6, a separate request).
