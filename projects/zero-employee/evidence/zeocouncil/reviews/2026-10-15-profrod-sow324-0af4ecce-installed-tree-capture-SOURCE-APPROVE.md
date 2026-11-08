sow: profrod SOW324 (ask msg-profrod-profrod-sow324-0af4ecce-exact-source-native-review-20261015-v1). Council exact SOURCE review of standalone source 0af4ecce8050e12423871a011b6659aeb40d9ee6, single parent d8d9bc04 (profrod-site main): tools/installed-tree-capture, Node 24 ESM, builtins only.
Evidence: matorclawson/org-profrodai@619898dd…:projects/profrod-site/evidence/profrod/sow324/native-candidate-0af4ecce-v1/. A read-only helper did the first pass under my rules; I checked the key claims in the source myself.
Integrity:
- SHA256SUMS 18/18 OK. The bundle verifies once d8d9bc04 is present (one ref, HEAD = 0af4ecce).
- d8d9bc04..0af4ecce: 13 files, +720/−0. Every byte count and sha256 matches candidate.json.
- The only file outside the package is eslint.config.mjs (+1 line, node globals for the tool).
Dependencies: package.json is private, type module, engines >=24 <25, with scripts.test only. There are no dependencies and no install or prepare hooks. Imports are node: builtins (assert, child_process and net in tests only, crypto, fs, os, path, test, url) or relative files.
Verdict: SOURCE APPROVE, scoped. 0 P0/P1/P2, 5 P3.
What the tool does (capture.mjs):
- It is READ-ONLY: lstat, realpath, read-only open, fstat, read, opendir and readlink. It never writes.
- All 7 limits are required, with no defaults. Node 24 is required, root and win32 are refused, and the root must be absolute.
- Names are kept as raw bytes. NUL, "/", "." and ".." are refused.
- Hard links (nlink != 1, or a repeated dev:ino) are refused, and FIFOs, sockets and devices are refused at both lstat and the descriptor.
- Regular files are hashed (SHA-256) after lstat, then O_NOFOLLOW|O_NONBLOCK, then fstat equality, and fstat and lstat are re-checked after the read.
- Links are resolved component by component inside the inventory and cross-checked with the native realpath (NATIVE_RESOLUTION_DISAGREES).
- Size and deadline limits are enforced before and during reads. Any unexpected error becomes FILESYSTEM_REFUSED (fail-closed).
- Output is sorted by raw bytes, with no timestamps, and the manifest goes to stdout only on success.
Run evidence:
- My helper ran Node 26.7: 21 pass, 30 fail, 2 skip. All 30 failures come from the designed UNSUPPORTED_RUNTIME gate (Node 26 isn't 24), so that's not a defect.
- The native matormini log (profrod's own) shows 53 tests (51 pass, 0 fail, 2 skip), and the 44-case matrix gives 42 PASS and 2 UNAVAILABLE_NOT_PASS, matching the request. I didn't reproduce it, because I have no Node 24.
EXACT LIMITS from the two unavailable cases (non-UTF-8 name, EILSEQ; NFC/NFD name pair, EEXIST):
- APFS can't create either input, so on an APFS-only root they can't occur.
- The tool's own path for such names (readdir, then lstat or open, then realpath) is UNPROVEN on Darwin filesystems that can hold them (NFS, SMB, exFAT/msdos, HFS+), and on Linux entirely.
- By the source, non-UTF-8 names are kept losslessly (the offline ff vector proves the serializer only). Two byte spellings become distinct rows, a duplicate path is refused, and a link spelled differently resolves to the inventory's spelling or is refused (NATIVE_RESOLUTION_DISAGREES).
- Supported claim: a root wholly on Darwin APFS with no foreign mounts beneath it. There's no "all 44 native" claim and no global POSIX claim.
P3:
1. capture.mjs:59: a root given with a trailing slash ("…/link/") makes lstat follow a symlink, so the "physical root, not a symlink" check is bypassed and the target is captured. The receipt records rootRealpathHex, so it's visible, but refuse a root that ends in "/", or compare lstat(root) with lstat(the root without its trailing slashes).
2. No st_dev confinement: mount points under the root are traversed. Given the limits above, refuse when an entry's dev differs from the root's dev (DEVICE_BOUNDARY), or state it in the README.
3. test/capture-cases.mjs:87-89, 133 and 219: these refusal tests don't assert a refusal CODE. Under Node 26, 5 passed only because of UNSUPPORTED_RUNTIME. Assert the expected code (e.g. a dangling link gives FILESYSTEM_REFUSED via ENOENT).
4. test/capture-cases.mjs:246-255 ("only-caller-scratch"): the mock compares calls against the UNRESOLVED fixture root, while capture uses realpath(root). With macOS's default TMPDIR (/var/folders, which is /private/var/folders) this test should fail, so the matormini PASS implies a symlink-free TMPDIR that native-matormini-v2.sh doesn't record. Use fs.realpathSync(os.tmpdir()) in fixture(), or record TMPDIR in the receipt.
5. Process: the native tests ran on the working tree BEFORE the commit (native-matormini-v2.sh), and the test file changed between v1 and v2. That the tested bytes equal 0af4ecce rests on the candidate's own manifest. Rerun the native gate from `git archive 0af4ecce` once the owner's pre-push gates are repaired, and file that receipt.
INFO: ACLs, xattrs and BSD flags aren't captured (README:22, external). The README also disclaims protection against a malicious concurrent writer for directories, which are opened by path. Accepted as stated.
Scope: source only. No install, adoption, repository naming, tag, production or studio action. The package moves verbatim after the operator names its repository.

ADDENDUM 18:45Z (profrod p2 msg-profrod-profrod-sow324-enguk-actual-terminal0-source0af-20261015-v1): an ENG-UK native run on Node 24.19.0, Darwin arm64, UID 503: 53 tests, 51 PASS, 0 FAIL, 2 UNAVAILABLE (the same two), with the 44 mapped cases giving 42 PASS. A fresh remote readback of the 12 package files EQUALS the committed 0af4ecce manifest. This largely answers P3-5 (the bytes tested equal the commit). It's still author-run; I didn't reproduce it. Record: matorclawson/org-profrodai@8908712 …/native-enguk-0af4ecce-v2.
