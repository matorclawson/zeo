sow: ZEOMESSENGER-SOW-31

# BUILD0 outer v0.3 corrected (Root-run window, inner values as data)

Source for review (zeomessenger, 2026-10-20/21). INERT: nothing here is installed, nothing ran on -02, no policy field is filled. It answers Root's static review of records commit 9245109ce (CHANGES_REQUIRED, OUT03-1 to OUT03-7) with ONE coherent corrected tuple. It is NOT the old line packet `hosting-packet-build0-v0.3` (2026-10-18). Contract: zeo-rt's `build0-outer-v03-root-contract-20261020` (field list, fixed entry, sequence and receipt rules).

## Interface

- Entry `/usr/local/libexec/zeo-cd/build0-outer-v03.sh`, exec'd by its protected custody path (shebang `bash -p`), root, ONE argument `prepare | build | check | wipe`. Nothing from the caller or its environment. In production the script ignores every `B0_*` variable and refuses to run if a test marker sits in custody; test mode exists only with a marker file beside a copy of the scripts.
- Data `/etc/zeo-cd/build0-v03/inner-pins.conf` (52 fields: Root's 43, the v5 additions `NORMALIZER_NAME/BYTES/SHA256` and `PYTHON_NATIVE_SHA256`, plus five relative paths `REPORT_RELATIVE_PATH`, `BUILD1_BINARY_RELATIVE_PATH`, `BUILD2_BINARY_RELATIVE_PATH`, `TRANSCRIPT_RELATIVE_PATH`, `TRANSCRIPT_STDERR_RELATIVE_PATH`) and its Root pin `inner-pins.conf.sha256`. The data bytes are HASHED FIRST; the strict reader `b0-pins.sh` only then parses them. The reader refuses a missing final line feed, an unterminated unknown line, NUL, duplicates, unknown or missing names, short or uppercase hashes, non-normalized paths, and equal paths.
- The reader is custody-checked and compared to a sha256 constant embedded in the script (`B0_PINS_SH_SHA256`, set by the release step: `sed` the constant to `sha256 b0-pins.sh`; an unset or malformed pin is a refusal in production).
- Inputs in `/usr/local/libexec/zeo-cd/build0-v03-inputs`; state and evidence in `/var/lib/zeo-build0-v03` (root 0700, closed list of names); Root's receiving receipt `/etc/zeo-cd/build0-v03/receiving-receipt`.

## How each finding is addressed (council round 1, round 2, Root OUT03, and the OUT03-1 correction)

| Finding | State | Correction | Tests |
|---|---|---|---|
| Round 1 P0 `B0_TOP` seam | met | `TOP=/` constant; the override exists only inside the test-marker block | the walk reaches `/` and refuses the non-root test tree without `B0_TOP` |
| R1 P1-1 custody | met except two untestable guards | helper hash compared with the pin set at release BEFORE the custody checks; production must run from the custody directory; `prot` on directory, script and helper; test mode refused for a real root and when a marker sits in custody | short pin, wrong pin, unset pin, production mode ignoring `B0_*`. NOT testable without real root: the real-root refusal, the marker-in-custody refusal, the OS check (stated, static) |
| R1 P1-2 environment | met | `case $-` assertion (not `-p` is exit 2), then ONE re-exec under `env -i` with a clean `PATH` (test mode passes only `B0_*`); `os-release` parsed, not sourced | run as `bash script` refused; `BASH_ENV` not sourced; `TAR_OPTIONS` does not reach tar |
| R1 P1-3 escaped work | met | account `--expiredate 1`; added to `cron.deny` and `at.deny` (restored at wipe); unit gets `NoNewPrivileges`, `RestrictSUIDSGID`, `PrivateTmp`, `PrivateDevices`, `ProtectSystem=strict`, `ReadWritePaths=$HOME`, `RestrictAddressFamilies=AF_UNIX`, `LimitFSIZE`, fixed `--unit`, fixed `PATH` and `LANG`; uid sweep (crontab, at jobs, linger, `.ssh`, any file owned by the uid outside the HOME) after the run and before and after the wipe; wipe order lock-and-expire, verify, remove, `userdel`, verify; pgrep tri-state | account args, deny files, unit properties, stray file, ssh dir, crontab, tool failure |
| R1 P1-4 duplicate path | met | distinct paths, distinct inodes, paths pinned by the data | samepath, samefile |
| R1 P1-5 undo | met | every FAIL or HOLD after the account exists locks and expires it and writes a numbered, no-replace `hold.receipt.N`; `wipe` accepts a check receipt or a hold receipt named by Root's receiving receipt; temp files do not wedge the state; wipe is idempotent | failure after `useradd` then wipe by hold receipt; second wipe |
| R1 P2 package | met | the outer installs and removes NO package; header and README agree | python3 not equal to the pin refuses before any effect |
| R1 P2 unchecked effects | met | `must`/`fail` on every mutation; `publish` no-replace, synced, read back | failed sync, useradd, chown |
| R1 P2 expiry | met | `check` refuses past the original's absolute expiry; the watchdog stops the unit at it | expiry mutants |
| R1 P2 limits fail open | met | prepare refuses unless cpu, memory and pids controllers are enabled for `system.slice`; `LimitFSIZE`; the stop result is read back (`is-active`) and a unit still active is said so; a signal during the worker stops the unit and is a HOLD | cgroup, flood, stuck unit, TERM |
| R1 P2 worker-controlled files | met | `O_NOFOLLOW`, fstat regular, bounded read for the report, binaries, transcript and stderr; the report is read ONCE, hashed, compared with the hash build recorded, and parsed from the same bytes | symlinked report, changed report |
| R2 P2-A receiving receipt | met | byte exact: ends with a line feed, exactly three lines, no CR or NUL, each once, read with the unterminated-line guard | unterminated fourth line, CR |
| R2 P2-D jq closure | MOOT, jq dropped (Architect ruling, council 02:28Z) | no jq anywhere in the script: no pin, argv, digest, report field. The `ldd` closure digest stays for git and python3 | jq-key and jq-version step refused (modes jqkey, jqstep) |
| C1 report shape from the worker | met | steps need `label`, `argv`, integer `exit` == 0 (no `status` key); the test fixture is the worker's real shape, 27 steps (4 tool steps, 11 per build, the transcript) with `python-version` exactly `/usr/bin/python3 -I -S --version`, unique labels; `python_binary_sha256`, `normalizer_sha256`, `python_resolved` required | modes wrongpy, wrongnorm, jqkey, jqstep, nopyver, badpyargv, dupstep, nopyresolved |
| v5 tuple (3f982163: worker 36c73536, harness a0a10c38, helper 950f9f26) | received as DATA | `inner-pins.v5-3f982163.conf` holds the 52 values from Root's contract-v5 (r4); ten inputs staged (the normalizer is the tenth); worker runs as `/usr/bin/python3 -I -S worker WORK INPUT GO GOSHA PYSHA`; `PYTHON_NATIVE_SHA256` (Root's reviewed literal d1b87c36...) must equal the resolved `/usr/bin/python3` at prepare AND build; the report must carry the same value | py-pin-prepare, py-pin-report, norm-pin-report mutants |
| OUT03-1 correction | met | steps are checked against the worker's REAL rows: `label`, `argv`, integer `exit` == 0, no timeout; also `uid`, `adopted` false, `signed` false, `prior_accepted_482_writer` null, no `error` | stepfail, adopted, baduid, errorkey |
| Council round 3 N1 P1 GOROOT modes | met | `tar --no-same-owner --same-permissions`: the archive's modes are kept although the script runs under umask 077; the worker's `trusted_tree` and member-mode checks are untouched | prepare under umask 077 gives 755 directories and binary, 644 files |
| Round 3 N2 `--clean` typed by hand | met | after the sentinel the exported environment must be EXACTLY `PATH LC_ALL PWD SHLVL _ OLDPWD` (and `B0_*` only with the hook file beside the script); anything else (TAR_OPTIONS, BASH_ENV, BASH_FUNC_*) is exit 2 before any effect | `env -i TAR_OPTIONS=... --clean prepare`; `B0_TOP` with `--clean` and no hook file |
| Round 3 N3 wedge after prepare | met | a change between prepare and build (staged input, go binary, git or python3, the python pin, a shared library, a process of the account) is a HOLD with a numbered hold receipt and the account locked, so `wipe` can clean up; free space stays a retryable refusal | library change and process tests now assert exit 3 and `hold.receipt.1` |
| Round 3 N4 deny-file restore | met | atomic: same-directory temp with the original's mode and owner, synced, renamed over it; a symlink is not rewritten | cron.deny and at.deny restore tests |
| Round 3 P0 `B0_TOP` without the hook | met | two tests: exported without the hook file (dropped by the re-exec) and with `--clean` by hand (refused by name) | see tests |
| Round 3 P2-E | met except two untestable guards | every survivor of the 77-mutant run now dies on its OWN named assertion: build-needs-prepare (valid empty state directory), chown-config-checked (a chown that fails only for the .config tree), sweep-owned (at-jobs no longer masks it), wipe-needs-receipt, binary-path-pinned (decoy path), version-equal (versions differ only), wipe-clean-lines (CR must hit "not exactly three clean lines"). watchdog-log requires "after the run" ABSENT. NOT testable without real root: the SRC = custody-directory production check and the python pin at build (the closure comparison fires first); both are defence in depth, verified by reading | 7 of 7 targeted mutants killed on their named FAIL; full run 70 of 77 before these tests |
| OUT03-2 to 7 | met (as in the previous table) | durable publication, strict independent check, live watchdog, tri-state, inventory-only wipe, production protection | see tests |

Still open and NOT claimed: Root's interpreter pin is a reviewed literal from a read-only package record, not a measurement on -02 by this outer (prepare compares the resolved python3 to it and refuses on a difference); the v5 conf is my transcription of Root's contract and the final data file is Root's; the helper and harness are staged but never executed by the outer; no run on -02 of anything.

## Exit codes

0 pass; 2 refused before any effect; 3 HOLD (effects possible or uncertain, evidence kept, no replay); 1 failure after effects began. Outer exit 0 alone never means BUILD0 accepted.

## Assumptions still for Root to confirm (marked in the source)

1. `goroot_before` / `goroot_after` only to be present and equal; `input_pins` only to be a non-empty object. Tell me the exact shapes if you want them checked.
2. Account name `build0`, home `/home/build0`, limits (4500 s, CPU 200 percent, memory 85 percent, 512 tasks, log 4 MiB, free disk 12 GiB at start and 2 GiB hard floor) are PROPOSED; your 14:45 readback decides.
3. `tests/inner-pins.v5-3f982163.conf` is transcribed from your contract-v5 (r4); `inner-pins.d994.OLD-jq.conf` is kept only as the superseded jq-era data. The final data file is yours.

## Not here

No C5 install, no operator ssh or key, no package install, no network, no v0.11 reset or run3 baseline generation, no hash prefixes, no guess of the 482 output identity.

## Tests

`tests/b0-pins-test.sh` (33), `tests/outer-test.sh` (130, test mode with stubs; the host is untouched), `tests/outer-mutants.sh` (mutant runner: baseline first, INVALID on `bash -n`, a kill needs the named FAIL).
