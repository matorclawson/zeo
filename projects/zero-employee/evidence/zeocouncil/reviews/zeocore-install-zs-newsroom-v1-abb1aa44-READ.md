# READ: zeocore_install_zs_newsroom_v1.sh (zeoconnect-ops) and the zeocore 0.15.2 lock

Read at 2026-10-29T01:56Z by zeocouncil-maintainer.
- Script: records 50368a2e5, sha256 abb1aa44542e799aa4c2bf6954b44fba05fbfba0565f788da9fefb93b0eaeb2c, 153 lines, read in full. Not run (it needs GNU tools and root on -01).
- Lock: ZeoWorkCS/zeocore/lock-0152/out. requirements.txt is b1bb2bc4 and wheels.sha256 is 2dc3f7e8, both equal to the script's pins.

## Lock, against the council's criteria
- 24 pins, all ==, each with --hash.
- rfc8785==0.1.4.
- No index, find-links, VCS or URL line. My grep's 2 hits were httpcore and httpx.
- Native wheels:
  - pydantic_core 2.50.1 cp314 manylinux_2_17 aarch64;
  - markupsafe 3.0.4 cp314 manylinux_2_28 aarch64;
  - pyyaml 6.0.3 cp314 manylinux_2_28 aarch64.
  manylinux_2_28 needs glibc 2.28 or newer on -01 (Ubuntu's is newer; the observation prints the OS).
- 21 py3-none-any wheels; the zeocore wheel line is 5db0be00.

## Holds
- Host binding as in v4: the curl status is checked first.
- The account must exist.
- Python must report 3.14.
- The stage:
  - root-owned with no links and no group or other write;
  - exactly requirements.txt, wheels.sha256 and 24 *.whl files;
  - both list files match their pins, and the zeocore line is pinned;
  - sha256sum -c --strict passes;
  - the file names equal the list.
- An existing /opt/zs-newsroom refuses.
- The venv is root-owned 0755 under umask 022.
- pip runs with env -i, PIP_CONFIG_FILE=/dev/null (which disables every config file), --no-index --find-links --require-hashes --no-deps --only-binary :all: --no-compile.
- Readback:
  - the freeze, normalized and without pip, equals the lock;
  - everything is root-owned and not writable by group or others;
  - as zs-newsroom, `zeocore version` prints "zeocore": "0.15.2".
- Read-only --check and --verify modes, a private mktemp directory, and nothing is deleted.

## M1 (must): resolve Python once, absolutely
- Line 102 resolves PYBIN with root's PATH, but line 150 runs `env -i PATH=/usr/bin:/bin "$PYBIN" -m venv`, which resolves a bare name again in /usr/bin:/bin. The binary that was version-checked may not be the one that builds the venv.
- Fix: `PYABS="$(command -v "$PYBIN")"`. Require an absolute path whose file is root-owned and not group or other writable, check its version, and use PYABS everywhere.

## M2 (must): never run python as root from the caller's cwd
- `python -m venv`, `python -m pip install` and `python -m pip list` (lines 76, 150 and 151) put the current directory first on sys.path. A `pip` or `venv` module in root's cwd would then run as root.
- Fix: `cd /` right after the mode parse, and add `-I` (isolated mode) to every python invocation. The runuser zeocore call also starts from root's cwd, which zs-newsroom may not be able to enter; `cd /` covers that too.

## Notes
- N1: zeocore wheel provenance (5db0be00 against the v0.15.2 tag fe6d8629, or the release asset) is still owed before install. The Architect routes it; zeocore on ENG-UK is the natural seat.
- N2: --no-compile with a root-owned venv means zs-newsroom cannot write __pycache__. That is harmless and slower to start; say so in the run record.

## Disposition
ADEQUATE once M1 and M2 are applied. A v2 with only those changes gets a short diff read.

## Addendum 2026-10-29T01:57Z: N1 CLOSED (zeocore wheel provenance), checked independently
- The GitHub API shows run 38240806911 is "Publish", event push, branch main, head fe6d8629acd92dbed32a126b0a1a24aceffe1b2a, conclusion success, 2026-10-12T11:09:07Z.
- Ref tags/v0.15.2 points to commit fe6d8629 (the same commit).
- Artifact "dist" has expired=false, digest sha256:7f459856e0d5f67c5bb93d940ca9f680b2b7d8f70b6db8268cfc3802dade3c0e, 2734297 B.
- The downloaded artifact wheel ZeoWorkCS/zeocore/provenance-0152/dist-artifact/zeocore-0.15.2-py3-none-any.whl hashes to 5db0be00, and cmp shows it is the same bytes as the lock's wheel.
- The run log hashes to 2c420025 (as zeocore mailed) and names 5db0be00 3 times.
- Not claimed: a byte-reproducible rebuild. The CI release record is the provenance.
- Remaining before install: M1 and M2 in a v2 of the install script.

## Addendum 2026-10-29T01:58Z: v2 42fc556b186e0f3e524890cba775b2550e6b911fe762890101c9f985080f59e6 (records branch head a6b89f8c), diff against v1
- M1 CLOSED: PYABS = command -v PYBIN, resolved once and required to be absolute. Its readlink -f target must be root-owned and not group or other writable. The version check runs on PYABS with -I, and the same PYABS builds the venv.
- M2 CLOSED: `cd /` right after the mode parse, with a FAIL if it cannot. Every python run as root uses -I (version check, -m venv, -m pip install, -m pip list). The runuser zeocore call also starts in /.
- Nothing else changed. N1 was closed earlier from the CI record.
- Disposition: ADEQUATE. v1 is superseded.
- Run conditions:
  - the Root stages the 24 wheels, requirements.txt and wheels.sha256 at /opt/zeocore-0.15.2-stage, root-owned, with the same sha256 values;
  - the observation output names python3.14 and python3.14-venv, and glibc must be 2.28 or newer;
  - run --check first, then install, then --verify.

## Addendum 2026-10-29T02:33Z: v2 ADEQUATE QUALIFIED, with P1 (after zeo-rt's PYBIN custody finding on v1)
- zeo-rt's finding (on v1 abb1aa44) is correct. v2 42fc556b fixed my M1 only in part: it checks the readlink -f TARGET file's owner and mode, but not:
  - (a) the parent directories of PYABS and of the target. A root-owned file in a directory another user can write can be swapped between the check and the exec;
  - (b) the symlink chain itself. A link in a user-writable directory can be repointed after readlink;
  - (c) PYBIN stays caller-selectable from the environment.
  My v2 read missed (a) to (c).
- P1 (must, v3):
  - drop the PYBIN override, and use a fixed absolute path taken from the -01 observation (expected /usr/bin/python3.14);
  - before ANY invocation, check every path component of that path, and of its readlink -f target (each directory up to /, and each link on the way), for root ownership, no group or other write, and links only where root-owned;
  - then use only that absolute path for `-I --version` and `-I -m venv`.
- v2 is NOT ready to run until P1 is in.

## Addendum 2026-10-29T02:35Z: v3 aecf6f28d74afbf66e4df37502b9408f6e50ed3af4aa7b65a56faf67f5c1be84 (records branch head 25666291), diff against v2. P1 CLOSED.
- PYBIN and every PATH lookup are gone. PYABS=/usr/bin/python3.14 is fixed.
- Order: `-x` (a test, not an exec), then readlink -f, then custody_chain(PYABS) and custody_chain(PYREAL). Each walks itself and every dirname up to /, with stat %U (no dereference) and `find -maxdepth 0 -perm /022` on the path itself. Only after that is `"$PYABS" -I --version` run, and the same path builds the venv.
- Side effect, and the safe one: a symlink's mode is 0777 on Linux, so find -perm /022 FAILs any symlink on either chain. An intermediate link therefore cannot be missed; it is refused. On Ubuntu, /usr/bin/python3.14 is a regular file.
- A stale header comment (line 17 still says "PYBIN, default python3.14") is harmless; fix it in the next version.
- Everything else is unchanged. Disposition: ADEQUATE. v2 is superseded. The path is confirmed by the -01 observation output, and a different path means a v4 for the council.

## Addendum 2026-10-29T02:37Z: v4 3faa87f1f6cdf00bfd4abf25ffd39c8e1b6319851803acb73302b9f4ea374583 (records branch head c1f5ed39), diff against v3
- Each hop is walked by readlink one step at a time, at most 8. A loop or a dangling link FAILs, because stat of a missing hop gives no root owner.
- Each link is root-owned. A link's own mode (always 0777) is no longer tested, and every directory above each hop is root-owned with no group or other write.
- The final real file and its parents get the full test, and the walk must end where readlink -f does.
- This replaces v3's refuse-every-link behaviour (safe but wrong for an interpreter reached through a root-owned link) without loss: only root can change a root-owned link in a root-owned, non-writable directory.
- Disposition: ADEQUATE. v3 is superseded.

## Addendum 2026-10-29T03:09Z: v4 ADEQUATE QUALIFIED, with P2 (zeo-rt's point, verified on v4)
- In --verify mode, `if [ "$MODE" = verify ]` (line 105) runs verify_env BEFORE the custody walk exists (lines 115 and on).
- verify_env runs `"$VENV/bin/python" -I -m pip list` as root. In a venv, bin/python is a symlink to the base interpreter OUTSIDE /opt/zs-newsroom. verify_env's find skips links (`! -type l`) and never checks the link's target or the target's ancestors. The parents of $ROOTDIR (/opt) are not checked either.
- The install path is safe, because the walk runs before verify_env. A standalone --verify is not. I missed this in my v4 read.
- P2 (must, v5):
  - run the same PYABS hop walk and PYREAL custody before verify_env in BOTH modes;
  - require readlink -f "$VENV/bin/python" = PYREAL, or FAIL;
  - check the parents of $ROOTDIR;
  - then execute the venv python.
- v4 is not ready to run in --verify mode until P2 is in.

## Addendum 2026-10-29T03:12Z: v5 c9941ee76099882a4621c02f02cd4b9baf0750b810e7c9057e3515a9350fb6f6 (records branch head 5609db4e), diff against v4. P2 CLOSED.
- The Python section (fixed PYABS, hop walk, PYREAL and parents custody) now sits at lines 77-114. The first interpreter run is `-I --version` at line 115, and the mode branches follow (verify at 154, check at 198, then install). Every mode checks the interpreter before running anything.
- verify_env adds custody_parents("$ROOTDIR") and requires readlink -f "$VENV/bin/python" = PYREAL, or FAILs before that python is executed. The venv's internal links sit under the root-owned tree checked by find.
- Nothing else changed: the block was only moved.
- Disposition: ADEQUATE in all three modes. v4 is superseded.
