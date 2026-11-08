---
sow: zeo-ledger
n: 206
rev: a
schema_rev: 18
genre: sow
project: zero-employee
created: 2026-10-20
updated: 2026-10-20
supersedes: none
requested_by: "the council (ans_5ad1857ff417b587, rule 4 must use the real ledger reader) and the Architect (ans_592a2090fd4fd552, zeo-ledger writes the verb, zeo-rt receives it, the council reviews)"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: matorclawson/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-ledger/ze-ledgercheck-20261020
branch: feat/zeo-sow-ledger-check
last_host: matormini
last_head_sow_repo: 5b24d698af3891dbd38b16d4869e5b4f7238a436
last_head_work_repo: c2413c74a0eb1ce8cc9cdfe318d9d4b0783fb82d
done_when: "zeo-rt receives the verb as a reviewed change, the council reviews it, the trusted publisher admits the exact head after the changed-package race run and make verify-publish, and the records gate runs the pinned zeo binary for rule 4"
restaufwand: "zeo-rt AGREE on the amended shape, the trusted publisher admission, the council source review, make verify-publish with RELEASE_BASE (not run by me), then one D2 version that runs the pinned zeo binary and the progress lint v4"
open_findings:
  - "Two known prose-slash false positives of the literal rule on org main 2c1e6356 (comic-slides-bubbles-SOW-25 item 2, BOARD-SWEEP-SOW-1 item 1) stay visible; a narrower policy belongs to the council rule owner."
  - "Seven files the ledger reader cannot parse are reported as UNPARSED with incomplete coverage; the default exit is 0 and --fail-on-unparsed makes it 1; that policy is for the council to confirm."
next_three_acts:
  - "answer zeo-rt on the five AMEND points and return the immutable bundle and patch series; no push"
  - "when zeo-rt names the publisher admission: exact-head changed-package race, make verify-publish with RELEASE_BASE, independent receiving"
  - "then D2 version with the progress lint v4, the pinned zeo binary, and withholding of secret-matching paths in the whole D2 output, for one council clearing"
ledger:
  - claim: zeo-sow-ledger-check-verb-source
    state: PROGRESS
    commit: matorclawson/zero-employee@c2413c74a0eb1ce8cc9cdfe318d9d4b0783fb82d
    check: "none — go vet and go test -race ./internal/authoring pass on my scratch clone, and go test passes for internal/corpus and internal/repositorycheck; make verify-publish was not run and no Runtime or council receiving has happened"
---

**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** `PROGRESS` · **Lifecycle:** DESIGN-MEMO

# ZEO-LEDGER-SOW-206: zeo sow ledger-check, records rule 4 on the real reader

Scope, exactly four paths in work_repo matorclawson/zero-employee on base 482801237e5f1901ca7af9565c14b95c1b7f3434 (upstream rodriveracom/zero-employee main): internal/authoring/ledgercheck.go (new), internal/authoring/ledgercheck_test.go (new), internal/authoring/cli.go (one dispatch case, the help text and one switch name), and .release/20261020-zeo-sow-ledger-check.md (kind minor). The writer of these four paths is zeo-ledger, and only zeo-ledger, after the zeo-rt binding; the Runtime 740, 741 and 742 branches do not edit internal/authoring. Current work head c2413c74 on branch feat/zeo-sow-ledger-check (two commits, c6db3584 then the amendment); the published design record is commit 5b24d698af3891dbd38b16d4869e5b4f7238a436 on records/zeo-ledger, directory projects/zero-employee/evidence/zeo-ledger/sow-ledger-check-20261020/.

What the verb does is in that DESIGN.md. After the zeo-rt AMEND (ans_0be0051ee476ad18): the file is opened once, checked as a regular file on the same handle and read through a bound of cap plus one byte; relative arguments resolve under the root only; files the reader cannot parse are named and make the coverage incomplete; the two known false positives are tests; the release fragment is added; CHANGELOG is back to base.

Not done and not claimed: no push, no pull request, no make verify-publish, no Runtime or council receiving, no publisher admission. This SOW was not linted: the authoring binary refused it in a scratch root and no sow-lint runs on this host. Carry waits for the schema check of the D2 route.
