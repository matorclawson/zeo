---
sow: quackverse-test-fix-integrations-http
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: FINDING
lifecycle: RECON
issue_first: true
project: quackverse
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/test-fix-integrations-http
branch: quackverse-test-fix-integrations-http/main
last_host: rodbot
last_head_sow_repo: 7de3d28587f7d311c87edaae03e31a5366775211
last_head_work_repo: 9984fe1d
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'migrate-fs-result-consumers-to-ok' projects/quackverse/sow/test-fix-integrations-http/quackverse-test-fix-integrations-http-SOW-1-baseline-to-green.md -> hit at line 113, single occurrence in the chain"
genre: sow
---

# SOW — quackverse-test-fix-integrations-http — Rev b (n:2): archaeology recon of a single-file, already-CLOSEOUT chain

## Stream identity echo
**Stream:** `quackverse-test-fix-integrations-http` · **SOW:** this file, rev b (n:2) · **DoD:** RECON-ONLY per the chain-archaeology program (RULING-241) — read this stream's whole SOW chain to EOF and extract 3a-3e with `file:line` citations; this stream is already board-visible (`RESTING`, `SHIPPED`), so no stub is filed and no status changes.

**Chain shape:** ONE file exists — `quackverse-test-fix-integrations-http-SOW-1-baseline-to-green.md` (rev a, n:1, `b8e3f43`, 2026-08-16), a self-contained genesis-to-`CLOSEOUT-RECORD` filing. `zeo --inbox test-fix-integrations-http`: 0 open, 0 answered-by-ruling, 0 resolved, 0 by-supersession — nothing was ever asked of a ruling. No `learnings/test-fix-integrations-http/` dir existed pre-recon. Because there is only one rev, "raised in some rev, absent from the next" (3b) has no cross-rev pair to check against; where noted below, the drop is measured WITHIN the single document — raised in the diagnostic body (Section D) and absent from that same document's own disposition-for-Master section (Section H), which is the section chartered to carry forward exactly this kind of item.

## 3a. DoD as first stated vs. what the (only, last) rev claims

- **First stated**, SOW-1:73 — "drive `test_integrations/{pandoc,core,llms,google,github}`, `test_http`, and `test_integration` from their measured baseline failures toward 0, diagnosing test-vs-code per failure (not mass-applying one fix pattern), with zero regressions elsewhere in `make test`."
- **Terminal claim**, SOW-1:141-147 (Section H) and ledger SOW-1:57-61 — owned scope 101 -> 3 (all 3 the same named cross-boundary finding, on an unmerged sibling branch at filing time); repo-wide `make test` 135 failed -> 48 failed; "no test left red by force." No drift between the opening DoD and the closing claim inside this single-rev chain — the terminal claim is narrower and more specific than the DoD's "toward 0," which the ledger claim `full-suite-scope-clean-98-of-101-owned-failures-resolved` (SOW-1:57) states explicitly.
- **Post-filing ground-truth check (this recon, not the chain):** both this stream's branch and the sibling's branch are now ancestors of `origin/main` — `git merge-base --is-ancestor quackverse-test-fix-integrations-http/main origin/main` exits 0, and `git merge-base --is-ancestor quackverse-test-fix-paths-plugins/main origin/main` exits 0 (run from `/Users/rodbot/code/zeroemployeeorg/quackverse`, 2026-08-16). The merge commit `e15c3508` is titled "Merge quackverse-test-fix-integrations-http: 98 of 101 owned test failures fixed, all remaining resolved by Master during merge gating" — confirming the chain's own terminal claim held past filing.

## 3b. Ideas/directions raised and dropped

- **`migrate-fs-result-consumers-to-ok` — a named future charter, raised once, never carried to the disposition.** SOW-1:113 (Section D, root cause #4): "`.success` is now a read-only `@computed_field` property (a documented \"Transitional R-1 alias... Do not add new readers,\" explicitly naming its own future charter `migrate-fs-result-consumers-to-ok`)." `grep -n "migrate-fs-result-consumers-to-ok" quackverse-test-fix-integrations-http-SOW-1-baseline-to-green.md` -> exactly ONE hit, line 113. Section E ("What was found but NOT fixed — named, not forced," SOW-1:123-127) names only the pandoc sandbox tension; Section H ("Disposition for Master," SOW-1:141-147) states "One live design question named, not resolved" and names only the same pandoc tension (SOW-1:146). The charter name that root-cause #4 says already exists elsewhere in the codebase's own docstring is never surfaced to Master in this chain — it is discovered, quoted, and then not carried forward, even though Section H is explicitly the section chartered to carry exactly this shape of item.
- **`quackverse-lint-ann-integrations` collision note — raised once in a section header, not referenced in the disposition.** SOW-1:137-139 (Section G): names a sibling lint stream, checked for branch divergence, found clean. `grep -n "quackverse-lint-ann-integrations"` -> one hit, the Section G header line 137. Section H's disposition (SOW-1:141-147) does not mention this collision check or its clean result, though it is exactly the kind of cross-stream coordination fact a resuming reader of Section H alone would want. Lower-stakes than the item above (a housekeeping confirmation, not an open design question), recorded for completeness.

## 3c. Claims asserted without a check

Every `ledger[]` entry in SOW-1 (lines 21-66) carries a `commit:` and either a runnable `check:` or the explicit `check: "none -- <reason>"` form (the FINDING claim, SOW-1:65) — the ledger itself is clean. The unchecked claims are in PROSE, outside the ledger:
- SOW-1:135 — "every finding my own new code introduced (two missing `ANN202` return-type annotations on helper functions I authored) was fixed." No `ruff check` output, before/after count, or ledger claim shown for this fix anywhere in the file; asserted only.
- SOW-1:139 — "no lines I touched were purely a missing-annotation gap." Asserted from a described-but-not-shown `git diff` review; no grep or diff output pasted.
- SOW-1:133 — "Coverage gate... still fails — confirmed pre-existing at baseline (72.54% at the very first `make test` run before any fix)... (72.54%->73.94%)." The 72.54% baseline figure and the 73.94% after figure are both stated as facts; no coverage-tool output line is quoted for either number (contrast with the ledger's `full-suite-scope-clean` claim, SOW-1:57-61, which does quote the actual `make test` summary line).

## 3d. Open questions answered in prose

`grep -n '?' quackverse-test-fix-integrations-http-SOW-1-baseline-to-green.md` -> zero hits; the file contains no literal question mark. The one question-shaped item in the chain — SOW-1:125, "the underlying \"should this validator ever accept absolute paths\" question" — is explicitly NOT answered in this document; it is handed to Master unresolved (see 3e). No instance of an open question being answered in prose was found in this chain.

## 3e. Blocked / held / deferred items, and ruling status

- **Pandoc `PandocConfig.output_dir` sandbox-vs-absolute-path tension** — SOW-1:62-66 (ledger, `state: FINDING`), SOW-1:123-127 (Section E), SOW-1:146 (Section H): "a candidate for its own scoped ruling if Master wants it picked up; not blocking, not forced." `zeo --inbox test-fix-integrations-http` (run this recon, 2026-08-16): 0 open, 0 answered-by-ruling — no ruling was ever requested for this item and none has landed. It remains exactly where SOW-1 left it: named, unfixed, un-ruled.
- **3 cross-boundary `test_paths`-shaped failures deferred to a sibling stream's merge** — SOW-1:127 (Section E): "already resolved by the sibling stream... not yet merged to `main`... should resolve automatically once Master merges both branches, no cross-stream action needed on either side." This one DID resolve: per 3a above, both `quackverse-test-fix-integrations-http/main` and `quackverse-test-fix-paths-plugins/main` are now ancestors of `origin/main` (merge commits `e15c3508` and `09387604` respectively, confirmed via `git merge-base --is-ancestor`, both exit 0). Not a ruling — a merge — but it is the one deferred item in this chain that has a confirmed, verifiable resolution as of this recon.
- SOW-1:151 (Section I, channel audit) states explicitly: "No ruling was requested." Consistent with the empty `--inbox` result above — nothing in this chain was ever blocked on a ruling that could have landed and didn't.

— archaeology recon, test-fix-integrations-http, 2026-08-16
