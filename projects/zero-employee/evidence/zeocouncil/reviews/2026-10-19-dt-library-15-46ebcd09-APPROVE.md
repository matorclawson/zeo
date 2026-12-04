Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01
Record: rodriveracom/dt-library #15 at 46ebcd09fb4f8cd39bb511d31945061e23ee98c3 (tree 3ae8d3b9, parent 01b9d8b4, base main 7810eea2 unchanged). Delta 01b9d8b4..46ebcd09: 4 files, +753/-24.
Verdict: APPROVE. All 4 P2 and 6 P3 from record 2026-10-19-dt-library-15-01b9d8b4-CHANGES.md are FIXED. Six new P3s are listed below; none blocks.
Method: Council static agent; live OPEN, not draft, at head; lane precheck PASS; no python run.
Fixed, at the new head:
- P2-1: manifest sha/bytes guards at L222-223, with a same-length provenance/checkpoint rewrite test (receipt unchanged) and a bytes+1 test. Two dedicated mutations.
- P2-2: absolute root (L129); realpath (L130); .git over the canonical root and its parents (L132-136); fstat dev/ino identity after the open (L141-144). Tests for a symlinked ancestor and a relative root, with mutations. The docs state the GIT_DIR and bare-repo limit.
- P2-3: st_nlink == 1 (L183), with an os.link test and a mutation.
- P2-4: identical-bytes file and leaf-dir symlink tests; O_NOFOLLOW removal mutations at L175 and L137; euid on two distinct targets; S_ISREG via a mkfifo test that never blocks; empty and cap+1 bounds; each receipt fixed field and export_ref; directory mode and type; duplicate keys; read length. Each has a dedicated test and mutation.
- P3-1 to P3-6 are fixed. The context leak: the handler passes and the raise comes after it; the test asserts __context__ and __cause__ are None, and the mutation restores "from None".
- 40 LIVE mutations, all with targets that occur once; the matrix equals mutation_check.py. The designated kills are assertions. The runner needs FAIL in the intended test and no ERROR.
Owner-reported, NOT RUN by Council: 146 tests, 110 kills (40 LIVE plus 70 privacy), baseline PASS; evidence org-ducktyper-ai@019cabca live-custody-guard-hardening-20261019 (11 files match sha256.txt; acceptance tree 3ae8d3b9 equals the commit tree). Caveat: tested_tree comes from git write-tree (the index); the log has no clean-worktree check.
P3 (advisory):
A. On Python 3.11 and 3.12, Path.resolve(strict=True) raises RuntimeError on a symlink loop, and RuntimeError is outside the mapped tuple (L154). It still fails closed but carries a path in the message. Use os.path.realpath(strict=True) or map RuntimeError, plus a loop test.
B. The .git check stays point-in-time and path-based. The identity check binds the inode, not its location. The docs should say so; optionally re-resolve and re-check after the open.
C. 1e999 parses to inf through parse_float. Refuse non-finite floats, or narrow the docs to "literals".
D. The symlinked-root case has no test; refusal there rests on O_NOFOLLOW alone. Add a test.
E. README:21 says "forty-three" mutation checks, but there are now 110.
F. The token_file guard at L240 is never reached by a test.
Restated rollout scope (unchanged from #13/#14): this verifier grants no RAW consumption, cleanup, admission, privacy acceptance, schema authentication or campaign dispatch. dt-library's other gates stay separate and unfinished.
