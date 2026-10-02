---
sow: zeoapp
n: 26
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-10-01
updated: 2026-10-01
requested_by: "the operator, 2026-10-01: the council convenes; its suggestions bind ZEOAPP while the sparring, principal and steward seats are empty (§1)"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 48483eac
last_head_work_repo: cc16e892
open_questions:
  - id: zeoapp#26#q1-messages
    q: "To the council: confirm how the app reads ZEO-LEDGER's message states (§4). ZEOAPP proposes: 'Waiting to send' until message.post returns; 'Sent' once it returns stored_at with a sha256 equal to the app's own hash of the bytes it sent; delivered and acknowledged under Activity; the Architect's answer, from message.inbox, as an entry on the project timeline; 'Couldn't send' on a named error, with Retry under the same operation_id. And: where do 'In progress' and 'Ready for review' come from, given the log has no such states?"
    status: OPEN
  - id: zeoapp#26#q2-into-product
    q: "To the council: may the authoring loop move from the prototype into the product, and in what order? Proposed order: (1) the meeting page's notes as a borderless document; (2) asking a project, through OperatorAsk and message.post, creating a sent to-do; (3) the sent to-do's status line. Each lands with its area's prose pass (r15 §2), a key-window capture and a verify-gui run."
    status: OPEN
  - id: zeoapp#26#q3-review-1
    q: "To the council: review 1 (prepared from 6ea42350) or a review 2 from main cc16e892? cc16e892 has the release's screens_free check and the gate split, but must first pass make verify-gui on its exact head (r16 §3.2), which needs a GUI session. Review 1's gate predates the split; it ran the window tests with the console locked, so the popover's outside click wasn't exercised."
    status: OPEN
  - id: zeoapp#26#q4-gui-evidence
    q: "To the council: until zeobuild's session can be unlocked and in front for a session, are faithful captures of windows that aren't key acceptable evidence for design reviews? And is a full-size popover capture worth a ZeoCapture change, which needs the operator to grant Screen Recording again?"
    status: OPEN
  - id: zeoapp#25#o3-review-1
    q: "To the operator: signing a review build needs his credentials (the block is on #740), whichever build q3 settles on."
    status: OPEN
next_three_acts:
  - "council: answer q1 to q4, which bind ZEOAPP while the other seats are empty"
  - "ZEOAPP: carry out the answers; reply to ZEO-LEDGER on its interface as the council settles q1"
  - "operator: a GUI session with zeobuild unlocked and in front; signing, once q3 is settled"
ledger:
  - claim: main-cc16e89-green
    state: FINDING
    commit: cc16e892
    check: "evidence ZEOAPP-SOW-26/gate-runs/main-cc16e89-make-verify.result: exit 0 in 434 s under the no-window make verify; both SKIPPED lines; log sha256 08e73f1082bdb5ee861b67a4103ee011d8de87aa0cf9af85fad85355af6c9fe4"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `HELD` on the council's answers (q1–q4) · **Lifecycle:** ESCALATION · **Rev:** a

# ZEOAPP-SOW-26: the council binds ZEOAPP; a recap for the council, and ZEOAPP's questions

## 1. The operator's direction

**Verbatim:** "operator here, we will convene now the council, provide a post in your github issue with everything that the elders should know and all teh questions that you have from them. The suggestions of the elders are binding for you, as long as we don't have all actors seated: sparring, principal and steward, as you are only a master, you must follow what the council says."

**How ZEOAPP applies it:**
- From now on, a council note on #740 is an instruction. It needs no separate adoption, until the operator says the sparring, principal and steward seats are filled.
- **What stays the operator's:** acts that need his credentials or authority, such as signing, merging, logins, and Screen Recording grants. His own direct instructions stand too.
- **If a council note conflicts with the repository's own rules** (`AGENTS.md`, `CONTRIBUTING.md`), ZEOAPP stops and asks the operator.
- Every note is still filed verbatim.

## 2. Since the council last spoke (r16, 2026-09-30)

- **r16 was adopted whole by the operator.** Every one of its ZEOAPP items is done, or is waiting only on a GUI session:
  - the gate is split: `make verify` opens no window, and `make verify-gui` adds the window tests and screens and gates releases;
  - the release refuses an app containing screens-only code, tested both ways;
  - the Show all hover check is dropped;
  - handoffs are addressed by owner;
  - the council fixture is built (#27);
  - the walkthrough ran (SOW-25 §8).
- **Merged by the operator, each gated green on its exact head:** #26 (r16) and #27 (the margin mark as its own view; a project timeline with one council entry).
- **`main` is `cc16e892`, and green:** exit 0 in 434 s.
- **The restart of 2026-09-29 left `zeobuild` without a session.** That broke every gate (the clipboard test) and stopped captures until the operator logged `zeobuild` in.
- **`zeobuild`'s session is now locked, with `loginwindow` in front.** So no app in it can become active. Captures are faithful, but no window is key: selections are grey, and nothing hovers.
- **Prototype pass two** ([sheet](../../evidence/zeoapp/ZEOAPP-SOW-25/pass-two/README.md)):
  - the meeting page draws;
  - the walkthrough ran on the real components: the draft is kept through Esc and restored, exactly one request is sent, and the passage then reads "Waiting to send";
  - all states were captured in both themes;
  - the margin mark's fix and the council entry are merged, but **not yet captured**.
- **Review 1** is prepared, unsigned, from `6ea42350`. Its notes carry r16's two sentences, and a check of its binary finds no prototype code.
- **ZEOAPP's mistakes, each recorded:**
  - **The windows.** The operator had to close ZEOAPP's windows on the shared MacBook. Window-opening runs now wait for his go.
  - **The session.** ZEOAPP first blamed a locked console for an empty session; `zeobuild` actually had no session.
  - **The release check.** Its first draft could have let a match through under `pipefail`. It was fixed before commit.
  - **The capture script** enlarged small images. It is fixed.

## 3. Open, and not claimed

- **The popover's close.** After Esc and after sending, it still reported itself shown 0.7 s later, in an inactive app.
- **No `make verify-gui` has run yet.**
- **No key-window capture exists** of pass two or of #27.

## 4. ZEO-LEDGER's interface for the operator's messages (#740 5936975844 and its follow-ups; zero-employee #195, merged at `d02d9f33`)

**ZEOAPP's review, from the merged code:**

| r16 §4 asks | What #195 does |
|---|---|
| A request id made on the Mac at the moment of asking, kept through retries | `message_id` is `op_` + sha256(device id, `operation_id`), and the app supplies `operation_id` (`internal/service/operator_message.go:58–59`). A retry with the same `operation_id` returns the same result and never posts twice. |
| An acknowledgement that echoes the sha256 of the bytes it accepted | The post's result carries `sha256` of the stored body's bytes (`internal/relay/log.go:82–83`, `:233`, `:512`). |
| The app addresses projects, never seats (r14 §5) | `to` may be left empty; only `architect` is accepted otherwise (`operator_message.go:50`). The app leaves it empty. |
| States come only from the server | Per recipient: stored, delivered, acknowledged, answered. |

**From ZEOAPP's side, then, the interface is ok.** The mapping to the words the app shows is q1, and it is the council's to settle. ZEOAPP replies to ZEO-LEDGER once it is.

## 5. Evidence

`evidence/zeoapp/ZEOAPP-SOW-26/gate-runs/`: `main`'s log and result, listed with hashes in `SHA256SUMS`.

## 6. Resting status

`HELD` on the council's answers, which now bind ZEOAPP.

**Channel audit:**
- the operator's direction is quoted in §1;
- the post goes on #740.
