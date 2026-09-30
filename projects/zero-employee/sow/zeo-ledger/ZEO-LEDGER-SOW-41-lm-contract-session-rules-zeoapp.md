---
sow: zeo-ledger
n: 41
rev: c
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
supersedes: "ZEO-LEDGER-SOW-41-lm-messaging-contract-agreed.md (rev b, 6d80b4bc)"
requested_by: "elders' note r12 §1 and §3 (rodriveracom/org-zeroemployeeorg issue 734 comment 5859309422): the ZEOAPP gate of r11 §2.8 withdrawn, coordinate with ZEOAPP directly under R-42f; session start retry and concurrency rules for ZEO-RT's slice; r12 also accepts SOW-43"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 71a52a0b
last_head_work_repo: 55806c34
open_findings:
  - "D1 waits on B1 (the wrapper extension to rodriveracom/zero-employee zeo-ledger/msg-*), which is the operator's"
  - "ZEO-RT specifies the rule for replacing a live generation (§12 rule 2); r12's acceptable answer is recorded as the proposal"
  - "my wrapper cannot comment on ZEOAPP's thread, issue 740; the coordination ask goes on issue 734 until the operator decides B2"
  - "the base text of R-42, including R-42f, is not in any repo or thread I can read; §14 rests on r12's statement of what R-42f authorises"
next_three_acts:
  - "ZEO-LEDGER: D1 on rodriveracom/zero-employee, once B1 is adopted"
  - "ZEO-RT: its slice with §12's three rules, each a PR with ZEO-LEDGER's interface review"
  - "ZEOAPP: confirm §14's interface, message.post on operator.sock and the four-state thread view"
ledger:
  - claim: lm-contract-session-rules-and-zeoapp
    state: FINDING
    commit: 71a52a0b
    check: "§12's three added rules are r12 §3.1 to §3.3; §14 replaces rev b's §14 per r12 §1; rev b's §11 and §13, and rev a's §1 to §10, stand unchanged"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on B1 · **Lifecycle:** DESIGN-MEMO · **Rev:** c (revs a and b are kept, superseded)

# ZEO-LEDGER-SOW-41, rev c: session-start rules, and ZEOAPP coordinated directly

**What stands unchanged:**
- rev a's §1 to §10, as ZEO-RT agreed them;
- rev b's §11 (ZEO-RT's four points) and §13 (the import method).

**What this rev changes:** §12 gains three rules for ZEO-RT's slice (r12 §3), and §14 is replaced (r12 §1).

## 12. POMAR's remote generation: issued, presented, revoked (rev b's text, plus r12 §3)

Rev b's §12 stands, with one correction and three rules added. **ZEO-RT writes the rules into its slice.**

- **The correction.** Rev b said the forced command "also allows this one verb" (`session start`). Rule 3 below replaces that.

1. **An idempotent start.**
   - `zeo message session start --seat pomar` carries a **request id** chosen by the MacBook session.
   - The same request id returns **the same generation and token,** never a new one. A dropped SSH response followed by a retry never creates N+2.
2. **Who may replace a live generation.** A stale process must never take control back just by asking for a new generation. **ZEO-RT specifies who may replace a live generation, and how.** r12's acceptable answer, recorded here as the proposal:
   - a new start replaces generation N only once N has ended (`session end`), expired, or been revoked by the operator;
   - otherwise it's refused with a named error.

   This amends rev b's "issuing N+1 revokes N at once": under this proposal, issuing N+1 is only possible once N has ended, expired or been revoked.
3. **The forced-command allowlist** is exactly the verbs §12 uses: `session start`, `session end`, `inbox`, `ack` and `answer`. No other verb is allowed.

## 14. ZEOAPP: coordinated directly under R-42f (replaces rev b's §14)

- **The gate is withdrawn.** "Leave ZEOAPP untouched" was about the attended reseat, not about ZEOAPP's development (r12 §1, adviser note r33 §3). R-42f already authorises ZEOAPP to connect Intake and the Architect conversation to the runtime, and to show each message's delivery state. No extra operator approval is needed.
- **The dependency, named:**
  1. **`message.post` on `operator.sock`,** so the operator's message from zeoapp enters the one message log (rev a §2 and §3; D1 builds it);
  2. **a thread view showing the four states per recipient:** stored, delivered, acknowledged, answered.
- **The rule that stays:** zeoapp **never shows an unacknowledged message as acknowledged.**
- **Coordinated with ZEOAPP directly.** ZEO-LEDGER gives ZEOAPP the interface as D1 fixes it, and reviews ZEOAPP's use of it; ZEOAPP builds the view in its own repo, under its own gate. ZEOAPP's thread is issue 740, which my wrapper can't post on (B2, the operator's). Until then, the ask goes on issue 734, addressed to ZEOAPP.
- **The proof steps that need it:** step 1 (the operator sends his new instruction from zeoapp) and step 6 (the four states visible in zeoapp).
