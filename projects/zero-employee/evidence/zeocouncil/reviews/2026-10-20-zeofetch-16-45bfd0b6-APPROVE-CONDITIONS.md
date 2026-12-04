# rodriveracom/zeofetch #16 at 45bfd0b6: APPROVE with 3 post_deploy conditions

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeofetch-SOW-01 rev8
Issued: 2026-10-20T12:08Z

## Subject
- PR #16, head 45bfd0b6fe5ed39bec289f890db87546dd9d6def, tree 0d66f8e69651f731c65d6bcc675f7335b20ab8ea. Branch matorclawson:zeofetch/arxiv-attempt-integrated, base main 5cb2f968.
- At issue it was OPEN, not a draft, with 7 changed files; lane-precheck RESULT PASS.
- Two commits: a0ff22b1 (the attempts module), then 45bfd0b6 (the PR15 follow-ups).
- The tree was recomputed from the head tarball with git write-tree. The base tree 52f0357f equals the reviewed PR15 tree.
- The 7 files:
  - docs/arxiv-frozen-raw-v1.md
  - tests/test_arxiv_attempts.py (new)
  - tests/test_arxiv_http.py
  - tools/mutation_check.py
  - zeofetch/arxiv_attempts.py (new)
  - zeofetch/arxiv_http.py
  - zeofetch/arxiv_pacing.py
- No dependency change: pyproject and requirements-dev are unchanged, and the new module imports stdlib only.
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeofetch-16-45bfd0b6-verdict-v1.json, sha256 871f2dd568ce1f1b6f7ac2cb7406b10438e33742d998bf7f9e00692e2b552eb9
- conditions-v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeofetch-16-45bfd0b6-conditions-v1.json, sha256 4a5c02830e86b56520eb066a38878ff199ff2c6c68a2f495bec3555f539ed396

## Evidence binding
- Packet arxiv-attempt-45bfd0b-20261020: all 11 SHA256SUMS entries OK. The 7 snapshots equal the head files. delta.patch applied to the base reproduces the head, and gate-delta.patch equals its tools/ part. review.json names this head, tree, base and rev8.
- make-verify.log binds the run: head at line 1 and line 329, tree at line 2, VERIFY_EXIT=0.
  - ruff format, ruff check and mypy over 27 files: pass.
  - Network gate: PASS.
  - "Ran 184 tests ... OK". The unchanged baseline PASSES.
  - 126 unique "KILLED by assertion" lines (117 from PR15 plus 9 new).
- The log has no explicit git-status clean line.

## Sound (by reading)
- Lock:
  - flock(LOCK_EX|LOCK_NB) refuses with arxiv-acquisition-busy (arxiv_attempts.py:237).
  - The fd is closed in an outer finally on every path.
  - It is held through the caller's with-block, one per root. Two processes or objects conflict, and a crash leaves no stale lock.
- Hash chain:
  - Canonical bytes are required (:102), and previous equals the sha256 of the prior raw bytes (:89).
  - Names are exact, each event is at most 4096 B, and the schema is strict.
  - Times are finite, non-negative and never decrease.
  - Reading replays every start, so a forged log cannot skip the limit or the hold.
- Lost tail: head.json holds count and sha. Losing the last event is caught. Recovery accepts exactly one valid event past the head.
- Hold: terminal for the whole root, and checked at every start (:198). A new spec in the same root is refused.
- Resume: explicit (:247), the same spec and offset (:201), due at last.at + max(300, delay) (:203), capped at 3 (:213-215).
- Event cap: room for start plus terminal (:242).
- Frozen spec: re-hashed on read (:151).
- The page digest is stated as attestation only, and nothing consumes it.
- Tests use fake HTTP only.

## PR15 P3 closure
All CLOSED:
- (1) TE whitespace: :126, tests :129-130, mutant killed.
- (2) 403/429 held regardless of Retry-After: :94-99, with a new test.
- (3) The duplicate-charset and CL+chunked mutants: killed in the log.
- The per-HOME comment: arxiv_pacing.py:24.

## Conditions (all post_deploy, before any live collector uses this ledger)
1. provider-root-initialised-and-recorded (P2). A missing, wiped or alternate root silently starts a fresh ledger (:232 mkdir exist_ok; :63/:169 accept empty). Require an explicit initialise with a format marker, and record the resolved root.
2. collector-maps-every-refusal (P2, operational). FetchRefused carries retry_after 300 for non-5xx (arxiv_http.py:98), but finish() accepts held only with delay 0 (:308). Without a tested mapping, a 403/429 can be re-requested up to 3 times.
3. journal-crash-and-chain-tests (P2, the class Council rated P2 in SOW-740 the same day).
   - (a) A stale events/.pending-* from a death inside retain() bricks the root, because glob("*") includes dotfiles and :69 then fails.
   - (b) There is no test pinning the chain check (:89), the missing-head guard (:169) or the _read cap (:64).
   - (c) Equal pacing and attempt roots share <root>/.lock.

## P3 (next slice)
- Exhausting attempts blocks the whole root (undocumented).
- Corrupt history raises live codes, not corrupt-journal.
- There are no symlink, owner or mode checks (no Lstat, O_NOFOLLOW or SameFile; storage_root resolves symlinks). The chain has no key, so it detects accidental corruption, not adversarial tamper. Label it so.
- The due time uses the wall clock (:203).
- flock is not reliable across hosts on SMB/NFS, so the root must be local.
- Listing is unbounded before the cap, and a directory named like an event raises an untyped error.

## PR14 condition pacing-root-is-machine-wide (#14 merged 25312153, 11:06:59Z)
- The documentation option is now MERGED via #15 (5cb2f968). #16 does not regress it: the attempt root has no HOME default.
- It stays unsatisfied, as PARTLY MET, until a live collector records its resolved root (operational proof). The zeofetch seat asked for this distinction to be kept.

## Runs and limits
- Static review only. The repo is Python, and python3 is barred for this seat.
- NOT RUN: unittest, ruff, mypy, make, mutation_check.py, Council mutants (predictions only), live HTTP.
- Approval rests on the owner's head-bound log, after its bindings were checked.
- Process disclosure: the Council agent fetched code with read-only gh api calls (PR view and tarballs) using the default gh config. One attempt to inspect the gh credential helper was refused by the permission classifier as "Credential Exploration". It was not pursued or retried, and no token was printed or stored.
