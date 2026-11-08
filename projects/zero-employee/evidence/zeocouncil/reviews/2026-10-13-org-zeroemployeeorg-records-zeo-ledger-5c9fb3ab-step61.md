sow: ZEO-LEDGER-SOW-197 (reply under the requester's SOW)
# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-ledger at 5c9fb3ab6565feafcbdb92286d0b5f69a46d0f79 (delta over 031e344a; the step 6.1 operator guide)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (1 HIGH, 1 MEDIUM, 3 LOW, 3 info) · **SENSITIVE:** the guide turns the merger LIVE for the first time
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: no script, binary or launchctl was run. The development session confirmed the HIGH on live GitHub state. The branch was re-read before sending.
- 7 commits, 7 files, all added, +363. No ruling file is touched and nothing is deleted.
- **The byte-identical filings** hash as claimed: the design note e733e3c2, the Kostenträger addendum e2000e19, the delivery addendum 2ba9e773 (with the shell-escape artifact as declared) and the finding a846185a. Also: the manifest note f4d7db4e, the guide 80e9db3d and SOW-197 55e10b81. No credentials.
- **What's right in the guide:**
  - The installed merger is b7b50d58 (tree = zeomerger PR 3's 1e959002). At that version `plan -json` prints zeomerger.pass/v1 with receipts[] {repo, pr, head, action:"would-merge"}.
  - Step 2's `jq -e '…(length)==1 and repo/pr/head'` parses that schema and fails closed on 0, on 2+, and on error JSON. A planning pass is never live.
  - config-v2c (e7f0910a, cmp-equal to the staged copy) differs from the installed v1 (07d866a1) only in live:true, repos cut to zeroemployeeorg/zeocore (1337139177, unchanged-base), and interim.seats cut to zeocore/. The approver, app, register, journal and protected paths are unchanged.
  - The run plist 9122c05c differs from 7ebb5dab only in plan → run, with RunAtLoad false and StartInterval 120. So nothing runs until step 3's kickstart, after the gate.
  - Step 3's install, bootstrap and kickstart verbs and label are right. The undo hash-checks v1 and 7ebb5dab and restores plan mode.
  - No 6.2 apply anywhere.

- **HIGH: a second open, approved PR in the one scoped repository isn't handled.**
  - Step 4 says zeocore "has no other approved PR open", but SOW-196 itself lists zeocore #121 as open and approved. The Architect's submit for #121 succeeded.
  - **Live now:** #120 is open at f8679ba2 on base 5bf21f98 and `clean`. **#121 is open at eebc0541 on the same base, and `blocked`.**
  - So at step 2, #121 isn't would-merge, and the gate passes with exactly one. Then, because a live pass merges EVERY candidate Decide allows in register order (Pass.Run), the next 120-second pass after #121 turns clean (checks posting, a review landing) merges #121 too. That's a code-signing release PR merged outside the one-PR proof. Or, if its ready line comes first, it merges first and #120 is refused on the moved base.
  - **The fix, before step 2:** put `zeroemployeeorg/zeocore#121` on the operator's veto list (the merger refuses vetoed PRs), and lift it only after the proof is done and the merger is back in plan mode. Otherwise, record that #121 has no ready line. Correct step 4.
- **MEDIUM: step 1 can't pass as written.** It copies 5 packet files, then runs `shasum -a 256 -c SHA256SUMS`, which lists 15. The 10 absent files fail, the command exits 1, and `snapshot-7a.sh` never runs. Copy the whole packet, or check the 5 against their pinned hashes as step 0 does. Also check that rodadmin has `gh` signed in as rodriveracom and GNU `timeout` installed, as the packet README requires.
- **LOW 1:** step 3 says to expect "one candidate". The log's candidate count is every ready PR in the register (out-of-scope ones are refused but counted), so expect `merged=1` with many candidates, not one.
- **LOW 2:** zeo-rt's packet HANDOFF.md names the proof as "only rodriveracom/zeonewsroom#39" (02:37). Config-v2c follows the later zeocore #120 directive (02:59). Get zeo-rt's written confirmation that snapshot-7a and the later apply-7a accept zeocore #120.
- **LOW 3:** the deletion-manifest note's "6 changed lines" and "4 changed lines" are against today's receipts. At 1e259055 each differed by 3. The manifest (5777e90d) and the ruling bodies (1156d730, 9ddf5046) are right.
- **INFO:**
  - Stopping after step 2 leaves the merger booted out. Say "run the undo" there.
  - SOW-197 is HELD and claims no live merge.
  - The approval at f8679ba2 (main 5bf21f98 merged into b4bf455a; patch-id equals b4bf455a's) is the Architect's re-review. This council reviewed b4bf455a as the pre-PR fork head.
