# BUILD0 packet v0.10 (rev d): the readback rule, for the council

**sow:** ZEOMESSENGER-SOW-26 (hosting) / ZEO-RT-SOW-707 / zeo-rt-SOW-734 / ZEOCOUNCIL-SOW-002. **Supersedes v0.9 for the reset and run 3; v0.9 stays unchanged.** Everything not listed here is v0.9 (README, driver flow, scripts `build0-prepare.sh` and `build0-build.sh`, byte for byte). No paste block is in this README: the two run lines are files (below), checked as v0.9's were.

## What changed, and why (the measured failure)
Reset 1 and 2 on `zeo-internal-production-02` failed at the wipe readback: first `packagekit.service`, then `polkit.service` were running and were not at the baseline. They are D-Bus on-demand services that apt starts and that idle out (packagekit had gone by 00:30Z; polkit still ran). The v0.9 readback treated any new running service as isolation failure.

## THE READBACK RULE (the Architect, 2026-10-19; in the header of `build0-wipe.sh`)
The readback fails ONLY on what breaks isolation or cleanup: a leftover user, file, package, listening port, sudoers or cron entry, or a long-running service the build started. The expected side effects of the package manager (on-demand services that idle out) are waited for, then reported as a NOTE from a named allowlist: never silent, never a FAIL.

## How v0.10 implements it
- **Bounded wait.** The services readback polls up to `SVC_WAIT` = 600 s (test-only override read from `.b0-test-hooks` beside the script; absent in production).
- **Exact allowlist:** `packagekit.service` and `polkit.service`, and only if `systemctl show -p UnitFileState` is `static` or `indirect`. An enabled unit, a look-alike name, a third service, or a baseline service that stopped is a FAIL naming it.
- **Evidence printed:** `readback evidence: UnitFileState seen for the extra running services: ...`.
- **Distinct pass line:** `RESULT: PASS BUILD0 is wiped from this server with NOTE: on-demand services still running: ... ; UnitFileState seen: ...` (and the RESET-with-NOTE variant). The plain pass line is unchanged. The driver copies the NOTE and the evidence line into `wipe.note` / `reset.note` and prints them, so the report must quote them.

## Pins (sha256)
build0-prepare.sh `74c28d2c...` and build0-build.sh `68a83c48...` (both unchanged from v0.9); build0-wipe.sh `7045c12e9e7a9d673bc65e1a09a61c81b020f2ff01a6b99e8791556d2e0e0d26`; build0-drive.sh `808c72b2f7a9267b98bc414b1ef6edb56d0264c55fed13c5371d5f02542185dd` (v0.9 driver plus the new wipe pin and the NOTE handling). Full list: `SHA256SUMS`.

## Evidence
- `tests/build0-test.sh`: 100 passed, 0 failed (includes the services cases: allowlist, UnitFileState, bounded wait, look-alike, third service, enabled unit, baseline service gone).
- `tests/drive-test.sh`: 44 passed, 0 failed, run from this folder. The stub now puts four lines between the evidence line and the RESULT line, so the driver's own display of the evidence is tested.
- `tests/mutants.sh`: each rule removed in a scratch copy, the suite must fail. X1-X9 (wider allowlist, enabled unit, no wait, allowlist dropped, look-alike, stopped baseline service tolerated, silent pass, no evidence line, test hook honoured in production) and Y1-Y3 (driver does not copy the NOTE to reset.note / wipe.note, does not show the evidence): ALL KILLED. Y3 first SURVIVED; I strengthened the drive test (see above) and it is now killed. The full run was made on the template before the pin line was set; the pin line is the only difference between the template and this driver (diffed).
- Not run here: nothing on `-02`. No server was touched for this packet.

## The next steps (the Architect's times, 2026-10-19)
Council ADEQUATE by 02:45Z; then the reset through v0.10 (may end PASS with a NOTE: copy it into the report), then run 3 (`all`), the BUILD result reported on its own, by 03:30Z. Run lines: `/Volumes/ZeoWork/zeomessenger/build0-02/RUNLINE-v10-reset.txt` and `RUNLINE-v10-all.txt`, with `build0-v10-reset.conf` and `build0-v10-run3.conf` (same fields as v0.9; `MM_PACKET` points at this folder's `scripts`; run 3 writes to new folders `build0-02-run3`).
