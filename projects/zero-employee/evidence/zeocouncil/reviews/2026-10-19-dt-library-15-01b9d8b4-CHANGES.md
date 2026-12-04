Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01
Record: rodriveracom/dt-library #15 at 01b9d8b4e1ae33a65492a79f394e74765f056e28 (tree 79b33c2a, base 7810eea2), the LIVE custody verifier, five files +814/-0. C1 custody.
Verdict: CHANGES (4 P2, 6 P3, no P1). Every guard is fail-closed: each check goes through _require, and verify_live_export maps OSError, ValueError, TypeError, KeyError, OverflowError and RecursionError to the one message invalid_live_custody (L134-135). The gaps are kill coverage on the core binding, and two custody guards that are weaker than the docs say.
Method: Council static review agent, plus Council's own spot checks (L121, L148-160, L186-200; nlink count 0). No python run; lane precheck PASS. The docs cite the five-file export schema as mail ans_9097192a02819bbd, so it is UNVERIFIABLE here (not in zeofetch@502f63b).
Verified sound:
- The root and leaf directories are opened fd-relative with O_NOFOLLOW|O_DIRECTORY, and checked with fstat on the open fd: exactly 0700, a directory, owned by the uid.
- Files are opened fd-relative with O_NOFOLLOW|O_NONBLOCK, then checked on the fd: a regular file, exactly 0600, owned by the uid, 0 < size <= cap. The read is bounded at read(cap+1) and must equal st_size.
- The leaf listing is taken on the same verified fd and must be the exact set, dotfiles included.
- The receipt is capped at 64 KiB and its exact-byte SHA must equal the caller's value.
- Duplicate keys are refused at every level.
- Each file's length and sha256 must match its manifest entry, compared as full strings.
- The raw, acquisition and frozen ids are SHAs of the exact bytes. The binding and checkpoint re-serialization is byte-identical to producer zeofetch raw.py encoded() at 502f63b.
- The window is half-open, membership is sorted and unique, and the single-member, cursor and provenance contracts hold.
- Each of the 9 LIVE mutants has a designated kill that is a real assertion ("CustodyError not raised"), and the runner requires FAIL with no ERROR.
Class named in round one: EVERY custody guard in live_custody.py needs an isolated kill: a test where only that guard refuses, plus a mutation. EVERY path-based check must be bound to the opened fd. P2-1 to P2-4 list them all.
P2-1 The per-file binding at L194-197 has no isolated test and no mutation. For provenance.json and page-checkpoint.json the manifest digest is their ONLY binding: the checkpoint wrapper SHA is self-contained, and nothing else hashes provenance. The existing tamper test changes original.eml, which L201-203 also catch.
Fix:
- Same-length rewrite tests for provenance.json and page-checkpoint.json, with the receipt left unchanged.
- Mutations: _sha(entry["sha256"]) == _digest(body) -> True, and _integer(entry["bytes"], 7_000_000) == len(body) -> True, each with a dedicated intended test.
P2-2 The .git check at L121 is lexical and runs on the path, before the open.
- A relative root inside a worktree passes ("exports".parents is just ".").
- A symlinked ancestor hides the repo.
- There is a race window to the open at L123, and no mutation.
Fix:
- Require an absolute root.
- Check .git over realpath(root) and its parents.
- After the open, require fstat(root_fd) (st_dev, st_ino) to equal stat(realpath).
- Tests: relative-in-worktree and a symlinked ancestor. Add a mutation.
- Docs: say that GIT_DIR and bare repos are not detected.
P2-3 Hard links are not refused (L153-158; no st_nlink anywhere). A 0600 export file can be a second name for a durable inode, so deleting the temporary export does not remove the RAW, contrary to docs L44-46.
Fix: add st_nlink == 1, an os.link test and a mutation. If the producer hard-links its store on purpose, say so in the docs instead.
P2-4 The headline custody guards have no isolated kill.
- The symlink test (tests L270-274) points at provenance.json, whose bytes differ. A mutant dropping O_NOFOLLOW is still refused by size and digest, so it survives. Point the link at an identical-bytes 0600 copy outside the leaf, do the same for a leaf-directory symlink, and add O_NOFOLLOW-removal mutations at L149 and L122.
- No test and no mutation: st_uid at L143 and L156 (patch getuid; the two lines read the same text, so give them distinct mutation targets); S_ISREG/FIFO at L154 (mkfifo test, S_ISREG mutation, never a mutant whose kill is a timeout); the size bounds at L157 and L159 (empty, and cap+1); the receipt fixed fields at L169-184 and export_ref equality at L170.
- A test but no mutation: directory mode 0700 (L142), the duplicate-key hook (L86), and .git (L121).
P3:
1. Use geteuid, not getuid (L143, L156).
2. "raise ... from None" (L135) still leaves __context__ set. A JSONDecodeError keeps .doc (the full private text), and the frame locals hold raw and files. Set a flag in the except and raise outside it.
3. json.loads(bytes) accepts a BOM, UTF-16/32, NaN and Infinity. Decode strict UTF-8, refuse constants, and optionally require value == _encoded(decoded) for producer-encoded files.
4. Docs claim more than the code delivers. "no-follow" covers only from the root's last component down; mode 0700/0600 does not cover macOS ACLs; the no-source-values claim carries the P3-2 caveat.
5. A str root raises AttributeError at L121, which is outside the except list (the message is still fixed). Coerce it with Path(root).
6. Doc typos (missing spaces): "be0700", "files0600", "bounded64KiB", "RAW7MB", "files1MB", "source502f63b".
Owner-reported results (123 tests, 79 kills) NOT RUN by Council. They need a fresh head-bound receipt at the corrected head.
Next: one corrected head. Council reviews the delta and re-checks every new mutation's designated kill.
