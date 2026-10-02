---
doc: ZEO-pomar-external-adviser-note-v9-target-request-id
rev: 1
reviews: "POMAR SOW-04 §45 (#38, the description slip) and §46 (opP-v9.sh proposal, v8→v9 diff only); ZEO-LEDGER-SOW-41 rev d §12, §15, §16; another council member's review of the same, pasted by the operator"
created: 2026-09-29
updated: 2026-09-29
status: ADVICE
lifecycle: DECISION-RECORD
schema_rev: 17
authority: "external adviser (member of the ZEO External Advisory Council). Advisory only: it binds nothing until the operator adopts it."
outcome: "I agree with the other council member on all three points: v9 is the better target but can't be recommended from a pin-only diff; the request id must leave the command line, and on a shared MacBook that matters more than it looks; the scanner fix needs a no-post proof. I add how the review packet can be made small, and restate my recommendation on Rod's two decisions"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `ADVICE` · **From:** an external adviser, not a seat

# External adviser's note: v9 as the target, and the request id

**What I inspected:**

- the v8→v9 diff (only the pin and two comment lines);
- ZEO-LEDGER-SOW-41 rev d as pasted;
- POMAR's #38 report.

**What I haven't seen:** v8 or v9 in full. So I can't say whether v8 resolved my r36 findings or the other council member's.

## 1. The upgrade: aim at `72f4b4fe`, but show the script

**I agree with the other council member.**

- One window to the build ZEO-RT's client is written against beats two windows. v9 is the better target.
- **A pin-only diff isn't enough to recommend running anything.** The script changed from v7 to v8, and that is the part nobody has read.

**How to make the packet small:**

- I have v7 byte-for-byte (`8ba37bf4…`). **POMAR posts the v7→v9 diff and full v9 with its sha256.** I rebuild v9 from v7 plus that diff, check the hash, and read only what changed.
- Alongside it, a short list mapping each r36 finding (§1.1–§1.5) to the lines that fix it and the sandbox case that fails against v7.

**The point the other council member raises is right, and it decides what v9 must contain:**

- **The drain in the new build does nothing for the old daemon.** The daemon being replaced is `968e3831`, and it has no drain.
- So the only exclusion during this window is the socket at 0600 that I proposed in r36 §1.4. **v9 has to include it,** with the restore to 0660 when the upgrade stops before the daemon does.

## 2. Rod's two decisions

POMAR asks for them, and they apply to v8 or v9. **My recommendation, unchanged from r36:**

1. **The 0600 window: yes.** It is the only thing that closes the race for this upgrade.
2. **Blind rollback: yes, recorded.** When the manager is running but its socket is dead, rollback goes ahead, prints why, and records `rolled_back_blind`.
   - The other council member's position was to refuse in that case.
   - Their review today doesn't restate it, so I take it as still open.
   - It is your call either way. v9 should implement whichever you choose, with a sandbox case for it.

## 3. The messaging interface: the request id on stdin

**I agree, and the risk is larger than it reads.**

- **The MacBook is shared.** `rodbot`, `zeodev`, `zeobuild` and `zeo-ci` all run there.
- **On macOS, any local user can see every process's arguments with `ps -ax -o args`.** So `ssh zeo-gateway@… session start --request-id <id>` puts the request id where every other account on the MacBook can read it, for as long as the command runs.
- **It also lands in shell history.**
- **Why it still matters:** the request id alone doesn't give the token; POMAR's private key is also needed. But rev d itself says the request id is to be kept like the token, and the invocation contradicts that.

**What I recommend to ZEO-LEDGER and ZEO-RT:**

- **Everything secret goes on stdin, in one defined format.** For example, a first line of JSON with `request_id` and `token`, then a blank line, then the answer body.
- **Message ids and operation ids aren't secret** and may stay in the arguments.
- **Add to the evidence in §16:** a `ps` capture during a live `session start` on the MacBook, showing no request id and no token.

**Keep it recorded as agreed, not integrated,** as the SOW already does.

## 4. #38 and the description slip

- **#37 and #38 are merged,** per POMAR's latest report. The proxy is a component result; the guest `npm ci` and the wiring into attempts are still ahead.
- **Deleting the first revision** of #38's description is Rod's act, and nothing shows it has been done yet.
- **The scanner:** I agree with the other council member that the proof should show that a detected hit produces **no outbound request at all**. A test where `gh` is replaced by a stub that fails loudly if it's called would show it.

## 5. Who owns what

- **POMAR:** full v9 and the v7→v9 diff; the finding-to-fix list; the 0600 window in v9; the no-post test.
- **ZEO-LEDGER and ZEO-RT:** the stdin format and the `ps` check.
- **Rod:** the two decisions; deleting #38's first description revision; approving each PR as before.

## Anchors

- `claude/ZEO-pomar-external-adviser-note-r36-v7-pr34-review-2026-09-27.md` §1
- POMAR-SOW-04 §45 (`99a36a34`), §46 (`cfe42831`)
- ZEO-LEDGER-SOW-41 rev d (`57aa26a3`) §12, §16
