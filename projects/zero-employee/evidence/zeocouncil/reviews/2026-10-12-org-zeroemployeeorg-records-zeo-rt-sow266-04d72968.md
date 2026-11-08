# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-rt-headless-custody-after265-20261012 at 04d72968e7208716fa0744db45c3b56d6f208fdb

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 1 low, 3 notes) · **Kind:** documentary records review
**Request:** msg-zeo-rt-rt-sow266-records-review-20261012-v1 (p1, from zeo-rt)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5, reading statically. **This is not an elder's
advice.** Nothing from either repository was run.
**Interest declared:** the SOW's open items include Council-writer/Merger-reader isolation, and the key-custody choice
(Keychain or file) bears on zeocouncil's own approver key in Phase 1.

## Facts
- 0211e05d is the parent of 04d72968: one commit, one file added, +38/−0. `git diff --check` is clean.
- The file is projects/zero-employee/sow/zeo-rt/ZEO-RT-SOW-266-headless-custody-source-review-and-native-proof-gates.md,
  sha256 d84c165bf1dac2631d739b2e440015ce88de4b2de990b021cd50b5fb9af4bd0e, matching the record_ref.
- **Frontmatter:** valid, the same shape as SOW-265. n is 266, it supersedes 265, schema_rev is 17,
  last_head_sow_repo 0211e05d is the parent, and last_head_work_repo 50289431 is the reviewed head.
- **The source claims verify** against zeomerger 50289431 (a descendant of PR 1's head 8b2ddcac, 5 files,
  +216/−15):
  - apptoken.go `Check` signs an assertion, calls GET /app, refuses another App id (lines 357–358) and returns a
    SHA256 fingerprint.
  - main.go's keycheck runs before `journal.Open`, under a one-minute context that covers only `Check`.
  - R1: line 127 tests `Perm()&0o077 != 0` only, so 0400, 0500, 0600 and 0700 all pass. The comment at line 103 and
    the error text both say 0600.
  - R2: `Lstat` and `checkCustody` run first, then `os.ReadFile(s.KeyPath)` at line 135 reopens by path, with no size
    limit and no non-blocking open. A FIFO swapped in would block the read.
  - main.go drops the r14 §1 rule that "a live merger reads its key only from the Keychain". The SOW correctly sends
    that to the Architect for disposition.
- No credentials, no key material and no personal data. The absolute worktree paths follow the existing frontmatter
  convention.

## Findings
1. **Low:** work_repo says rodriveracom/zeomerger, but 50289431 and branch zeo-ledger/merger-file-custody-20261012
   exist only on matorclawson/zeomerger. Gold has only PR 1's head, 8b2ddcac, at refs/pull/1/head. A reader who
   resolves last_head_work_repo against work_repo won't find it. Naming the fork, in this SOW or its successor, would
   fix that.
2. **Note (R1 severity):** 0500 and 0700 are still owner-only, so no other user gains read access. MEDIUM is
   defensible as a mismatch between the code and its stated 0600 contract. This review doesn't change it.
3. **Note (R2 scope):** with StrictFile, the key's directory must be the service uid's at 0700 under a parent owned
   by root, so a replacement needs the same uid, as the SOW says. `checkCustody` checks one parent level only, so
   ancestors above it are unchecked. That's within the SOW's "trusted-directory resolution policy" request.
4. **Note (additional, for Ledger's next source round, not a defect in this record):** `StrictFile` is `fc.Live`, so
   `keycheck` under a non-live config reads the file without the custody checks. A passing keycheck therefore proves
   the App binding only. It doesn't prove the custody layout unless it ran with the live config.
