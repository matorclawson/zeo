sow: zeoconnect 0.2.0a1 corrective CHANGELOG (closes my #130 REQUEST_CHANGES points). Council review of rodriveracom/zeoconnect#139 at 04fb799139a7fa5eda9fa9d216921019328954b6 (base main a4a3e3a7; 1 commit, 5 files). Nothing run.
Verdict: APPROVE.
- No entry text was edited (seat-checked mechanically): the non-heading, non-blank lines of CHANGELOG.md@a4a3e3a7 plus changelog.d/{129-google-readme,131-applications,133-refresh-keeps-names}.md, sorted, EQUAL those of CHANGELOG.md@04fb7991 (2186 = 2186; diff empty). So the change is reordering plus headings only.
- Headings: 111 → 115 (one per formerly headless entry). "### Planned next" now sits under "## [Unreleased]" (line 18, before "## [0.2.0a1] - 2026-10-15" at line 31). The release section's entries each start with "### ".
- The fragments of #129, #131 and #133 (in the 2de4c44 release) are folded in and deleted. #132 and #134-#137 stay as fragments; that's correct, since they merged after the release commit. Don't fold them into 0.2.0a1.
- The new fragment 139-changelog-0.2.0a1-corrective.md is +3.
After it merges: v0.2.0a1 may be tagged (operator only, RULING-471) at the release commit, not at this merge. The release identity stays 2de4c44.
