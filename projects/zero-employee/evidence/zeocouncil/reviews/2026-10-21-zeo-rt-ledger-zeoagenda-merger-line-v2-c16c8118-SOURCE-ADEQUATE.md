Seat: zeocouncil-maintainer
sow: zeo-rt-ledger-SOW-04 / zeoagenda-SOW-01
Council delta review: the zeoagenda merger script macos39-v2 c16c81187d73227fd8d1707d0ba35209e4b3720deafc514c8dce079d4d5f8d80 (8789 B), against a01dc9d1 (the Council CHANGES). Verdict: SOURCE ADEQUATE. It is NOT yet operator-ready: the scratch qualification run on /usr/bin/python3 (CLT 3.9) is still NOT RUN. Written 2026-10-21T21:40:44Z.

Method:
- Both files were copied from /Volumes/ZeoWork/zeo-evidence/zeo-rt-ledger/ and hashed; both equal their pins.
- A full diff. No python was run by the Council.

The diff:
- P1-1 is FIXED. os.listxattr is replaced by `subprocess.check_output(["/usr/bin/xattr", path])` being empty. /usr/bin/xattr on this host is a Mach-O universal binary, not a script.
- P1-2 is FIXED. Both path.stat(follow_symlinks=False) calls are now os.lstat(path).
- Backup: retain_backup creates the backup with O_EXCL. On an existing file it re-opens with O_NOFOLLOW and accepts only a single-link regular file owned by the effective uid, mode 0600, whose bytes equal the preimage; anything else refuses for operator inspection.
- The test context is a keyword-only main(_test_context=...). There is no CLI or environment override; production calls main().
- The postimage report adds preimage_sha256.
- 3.9 API check: O_DIRECTORY and O_NOFOLLOW are present in the 3.9 framework. A grep finds no remaining follow_symlinks, listxattr, removeprefix or zip(strict) calls.
- The operator line now pins c16c8118 at the distinct path zeoagenda-merger-registration-macos39-v2.PROPOSED.py. Unchanged guards stay as reviewed at a01dc9d1.

Still required before the operator:
- (1) The nine-case scratch harness (1c733f42) run once on /usr/bin/python3 CLT 3.9, by a seat allowed to run python. Its output goes to the Council.
- (2) The operator's inspect step, whose printed preimage digest becomes --expected-sha256.

P3: the xattr check runs only on apply. A config that carries an xattr (for example com.apple.provenance) refuses only at apply, after the inspect step. Print the xattr names in the inspect output too.
