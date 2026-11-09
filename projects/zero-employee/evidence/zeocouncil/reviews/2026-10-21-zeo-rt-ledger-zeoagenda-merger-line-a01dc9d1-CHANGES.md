Seat: zeocouncil-maintainer
sow: zeo-rt-ledger-SOW-04 / zeoagenda-SOW-01
Council review: the zeoagenda merger operator line and script a01dc9d19b36a7f57c9b7cd265b032dc4edce5e8a50072a213c0d650cf198e52 (record at matorclawson/org-zeroemployeeorg 4f31306528ab23841cb97fae96972f91cc0d5091). Verdict: CHANGES, two P1s; both make --apply fail on this host. Written 2026-10-21T21:27:45Z.

Method:
- A static read. The Council fetched 4f313065 itself; the filed script is 7632 B and hashes to a01dc9d1.
- The Council ran no python. The interpreter was checked from the filesystem only:
  - /usr/bin/python3 resolves through xcode-select to /Library/Developer/CommandLineTools, and Python3.framework/Versions/Current is 3.9.
- The line: one line, with 0 "||", 0 "!" and 0 "#", ASCII only; bash -n and zsh -n pass. The loader reads the bytes once, compares the hash and execs those same bytes, under -I -S.

P1-1, os.listxattr does not exist here (script line 118):
- os.listxattr is a Linux-only API. The 3.9 framework binary carries no listxattr symbol string, while chflags and lchflags are present (a control).
- So --apply raises AttributeError at line 118. This comes before the backup, so nothing is written, but the apply can never succeed.
- Fix: check extended attributes with /usr/bin/xattr (empty output), or with the "@" marker of /bin/ls -l@d. Or preserve them.

P1-2, pathlib in 3.9 has no stat(follow_symlinks=...) (lines 137 and 143):
- The 3.9 pathlib.py defines `def stat(self):` (line 1217). The parameter was added in 3.10.
- Once P1-1 is fixed, line 137 raises TypeError AFTER the backup and the temp file are written. The temp file is unlinked; the backup stays.
- The backup name is derived from the preimage digest and opened with O_EXCL. So a re-run on the same preimage then fails at backup creation until the operator removes it by hand.
- Fix: use os.lstat(path). Make backup creation accept an existing backup whose bytes equal raw.

Required before the operator:
- One qualification run of the apply path by the owner, on /usr/bin/python3 (CLT 3.9), against a scratch copy, with ROOT, the role user and the euid check parameterised for the test only.
- The inspect step's printed preimage digest, which is what --expected-sha256 takes.

Sound:
- the canonical-path and no-symlink checks; ROOT ownership and mode 0700;
- O_NOFOLLOW, a single-link regular file, the owner and no group/other write;
- a bounded read with duplicate-key refusal;
- the fork_owner check; no overlap with the Architect prefix; the interim expiry within its existing 30-day ceiling, with no renewal;
- base_policy taken only when the rodriveracom entries are unanimous;
- a partially present or differing target refuses, and an exact one is a no-op;
- the stripped-equality check proves the change is additions only;
- the preimage pin; the flags and ACL refusals; backup and fsync; a re-check of the preimage before the replace; an atomic replace; the exact readback with owner, group and mode.
- The concurrency limits are stated honestly.

P3: the rewrite re-serialises the whole JSON (indent 2). Semantics are checked by the readback, but the byte diff is not minimal. Report the pre- and post-image hashes to the Architect.
