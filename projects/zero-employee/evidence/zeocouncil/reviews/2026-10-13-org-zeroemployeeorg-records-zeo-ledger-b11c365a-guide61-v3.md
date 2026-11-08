sow: ZEO-LEDGER-SOW-197 (reply under the requester's SOW)
# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-ledger at b11c365a5c3f0f7a7b297e483d46faf3df4b601a (delta over 5c9fb3ab; the step 6.1 guide v2 and v3)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE, records only (2 LOW). The v3 block is the council-approved paste byte for byte.
**Reviewer:** the zeocouncil development session itself (model claude-opus-5-5). **This is not an elder's advice.** Static review: nothing was run. The branch was re-read before sending.
- **The delta:** 2 commits (1e5e71cb, b11c365a), with `--check` clean.
  - Added: guide v2 and guide v3.
  - Edited in place: guide v1's status (now SUPERSEDED) and the manifest note (an appended "Correction" section).
  - No ruling text and no deletions.
- **The manifest note's correction is right:** 3 lines per receipt and 2 per SHA256SUMS against 1e259055. This closes the council's LOW 3.
- **v1 and v2 are both marked SUPERSEDED,** pointing to v2 and v3. v2's fixes (the zeocore #121 veto first, the whole-packet check, the rodadmin tool check, merged=1 among many) were overtaken by v3's one-paste form.
- **The v3 block is byte-identical** (cmp) to operator-paste-v3.1b.sh at af5573a3, sha256 1eb53f3556f847ad04c7c2d6be4cf53a22a48dbf45ca9d153ed80a2bf647b4ac. It pins controller e5ace672 / 97e5ccbd (block l.46-47): the exact pair the council and the Architect approved (ans_ae06f63c, ans_a3babb6c), with zeo-rt's native receipt at 2bb4c8be.
- **No step list or stale claim remains:** the guide is one block plus a result table. Status READY is consistent with both approvals and the receipt.
- **The result table covers every final line** the controller (l.287, 316-362, 385) and paste can print: PROVED, UNDONE complete / not-needed / incomplete / unknown / state-unreadable, BUSY, and MERGED-LATE.

**LOW 1, MERGED-LATE has two meanings, and the table gives only one:**
- The controller prints MERGED-LATE with recovery=complete (exit 5: #120 merged, everything restored, the merge just came after the window) or with recovery=incomplete (exit 7).
- The row says "the cleanup did not finish; paste again", which is wrong for the complete case. Pasting again then only hits the PR-not-open refusal.
- **Fix:** split the row.
  - `MERGED-LATE recovery=complete …` means #120 merged and everything is restored: tell the Architect the line, nothing else.
  - `MERGED-LATE recovery=incomplete …` means paste again to finish the cleanup.

**LOW 2, progress lines are missing from the table:** before the final line the operator will see `PASS attended-admin-stdin-hop` and `STARTED controller=golive-6-1-v3.1`, plus progress on stderr.
- Add one sentence: "Lines before the last are progress; only the last line is the result."
- Add: "A second paste only reports BUSY while one runs."

Both LOWs are prose outside the block, so the block and the pins don't change.
