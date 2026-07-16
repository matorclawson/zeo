---
sow: editorial-recon
rev: s
n: 1
schema_rev: 13
project: editorial-recon
created: 2026-07-16
updated: 2026-07-16
supersedes: r
status: HELD                   # unchanged: the gate-CLI increment waits on EP 01's cold lint. Nothing obstructs.
lifecycle: DECISION-RECORD     # genre: records RULING-014 and RULING-010 Amendment 2, both read to EOF. No code this rev.
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: 0c4467c    # content-read at ED-COMMIT-07 [6]: rev-r on trunk, --is-ancestor rc=0
last_head_work_repo: 30cddcff  # unchanged from rev-r; no code written this rev
last_host: riverar
issue_first: true
ledger:
  - claim: "RULING-014 ACKNOWLEDGED, READ TO EOF [FINDING] — the ruling is IN FORCE: status ACTIVE, landing_commit aca5a2e filled by the ack-commit 6be4a29, binds all-streams. Read in full (50 lines), not grepped — the first act performed UNDER section 3's rule rather than merely agreeing with it. Section 3 now binds this stream: a ruling is read TO EOF before acting on it, and THE LATEST APPENDED ACT GOVERNS where earlier body text conflicts. RECORDED, not treated as a blocker: the Sparring cosign remains OPEN ('Sparring may veto or amend'). The ruling binds now; if Sparring amends, section 3's own rule sends this stream back to EOF before acting again"
    state: FINDING
    commit: 6be4a29
    check: "ED-READ-08 [3]: ruling/RULING-014-annotation-without-mutation.md read 1..EOF, 50 lines (wc -l [2]). [5]: status: ACTIVE (:6), landing_commit: aca5a2e (:11), cosign requested-from-Sparring still open (:14). [1]: both ruling files tracked and clean; 014 landed aca5a2e, ack-filled 6be4a29"
  - claim: "RULING-014 SECTION 4'S CORRECTION OF MY CHARACTERIZATION: ACCEPTED PLAINLY [FINDING — my error, named not softened] — rev-r section C wrote that the double-answer was 'the amendment pattern's blind spot, not this amendment's error'. Master half-rejects: the pattern had the blind spot AND the amendment had an error. The rejection is correct and the manner of my error is the instructive part — my clause was a COURTESY that softened a real finding into a structural observation, and softening it was itself a lapse of the evidence discipline I was invoking in the same paragraph. I had the bytes for 'the amendment reversed a standing instruction'; I did not have bytes for 'and this was nobody's error'. Asserting the exculpating half without evidence is the same class as asserting the accusing half without evidence. Section 4 binds Master first; it binds me too, and this is the acknowledgment"
    state: FINDING
    commit: 6be4a29
    check: "ED-READ-08 [3]: RULING-014 section 4 read at bytes — 'Half-accepted: the pattern had the blind spot, AND the amendment had an error'. Compare rev-r section C as filed at 0c4467c (unedited, consumed by the ruling's requested_by). The characterization is mine and stands in the record; this entry supersedes it"
  - claim: "AMENDMENT 2 DISPOSES rev-r SECTION C — AND THE MECHANISM I SAID WAS MISSING ALREADY EXISTED [FINDING] — I asked for a dated valid_to on the retired call-(b) lines and called the gap 'the amendment pattern's blind spot'. It was not a gap: RULING-004 had already made status: one of the mutable four, and RULING-014 section 3 applies it. The valid_to now sits in an APPENDED Amendment 2 (:123-124) pointing AT the retired lines (:3 title, :33-37 body), which stay byte-identical; the status flag ACTIVE-AMENDED-SEE-EOF (:6) does the warning job I wanted the title to do; the title stays as filed — history, not instruction. My ask would have MUTATED a landed ruling, the exact act RULING-014 exists to forbid. The record answered better than my request, by a mechanism I had not read"
    state: FINDING
    commit: 6be4a29
    check: "ED-READ-08 [4]: RULING-010 Amendment 2 read to EOF — the valid_to text at :123-124 ('valid_to: 2026-07-16, superseded by Amendment 1 section 2 as re-affirmed by this Amendment 2'). [6]: grep confirms :3 and :36 retired lines UNCHANGED byte-identical; the annotation is by pointer, not edit. Earlier grep at ED-READ-08 [6] was framed under the wrong mechanism — see prose section C"
  - claim: "AMENDMENT 2 ADOPTS THREE rev-r FINDINGS INTO THE RECORD [FINDING — the stream's work is now the org's answer, not this chain's claim] — (i) EP 01 is a FUTURE operator-briefed episode, not the existing 001-memory-architecture: rev-r's three-site byte proof plus the self-falsifying alternative is adopted as the record's answer 'so no future Claude re-derives it'. (ii) The census-compile drift is EIGHTEEN committed generated artifacts, not one — Amendment 1 section 6's count is SUPERSEDED; the R7 compile-gate case is an order of magnitude stronger than previously priced, and the dirt stays uncleaned as evidence until that gate round. (iii) ANSWERED-UNACKNOWLEDGED on this chain is CLOSED at rev-r. Also confirmed: this stream's compliance with the later act over its preferred reading was 'exactly the required behavior'"
    state: FINDING
    commit: 6be4a29
    check: "ED-READ-08 [4]: RULING-010 Amendment 2 'ALSO CONFIRMED FROM ED rev-r' clauses (i)/(ii)/(iii) read at bytes to EOF, plus the 'THE ERROR, OWNED [BYTES-READ - ED rev-r section C's line citations, verified]' paragraph confirming the conflict-surfacing behavior"
  - claim: "CALL (b) RE-AFFIRMED ON THE MERITS, KNOWINGLY — THE HOLD IS UNCHANGED AND NOW BETTER-GROUNDED [HELD] — Amendment 2 does not merely restate Amendment 1; it re-affirms HELD after acknowledging the reversal, with the reason stated: the as-issued PROCEEDS was written BEFORE the rev-q census existed, and the census (0.0% live surface, budgets 2.0x-4.4x above corpus maxima) is decisive — a gate green by construction is not bought. Master's named cause for the original error is that its author read the boot document's SUMMARY of the ruling, not the ruling — the INFERRED-cause failure at the ruling layer, the same class as my own worktree-list miscall at rev-r, one layer up. The increment stays HELD; it re-prices when EP 01 cold-lints against the three readings rev-q pre-registered and rev-r froze"
    state: HELD
    commit: 30cddcff
    check: "ED-READ-08 [4]: Amendment 2 'THE RULING, RE-AFFIRMED ON THE MERITS' paragraph read at bytes. No code written this rev; work_repo HEAD unchanged at 30cddcff, still contained in platform origin/main per ED-VERIFY-02 [8] rc=0"
---

# EDITORIAL-DESIGN — Rev S: RULING-014 and RULING-010 Amendment 2 acknowledged, both read to EOF; Master's correction of my characterization accepted (DECISION-RECORD)

> Rev S writes no code, ships no rule, and asks Master for nothing. It closes the
> acknowledgment loop RULING-014 and Amendment 2 opened, records the correction of an
> error that was mine, and leaves the stream exactly where rev-r left it: HELD on EP 01.

## A. The reading rule, obeyed in the act of acknowledging it

RULING-014 §3 is standing and org-wide: **a ruling file is read TO EOF before acting on
it; the latest appended act governs where earlier body text conflicts.** I had seen §3
only as chat prose and two grep hits — a `status:` line and an amendment header. Drafting
an acknowledgment from that would have violated the rule in the act of accepting it, so
both files were read in full first (RULING-014, 50 lines; RULING-010 to EOF, 136).

It is in force: `status: ACTIVE`, `landing_commit: aca5a2e` filled by the ack-commit
`6be4a29`. The **Sparring cosign is open** — *"Sparring may veto or amend."* That is
recorded, not treated as a blocker: the ruling binds now, and if Sparring amends, §3's own
rule returns me to EOF before I act again. A stream waiting for unanimity before obeying an
ACTIVE ruling has invented a veto nobody granted it.

## B. The correction is mine, and softening was the failure

rev-r §C wrote that the double-answer was *"the amendment pattern's blind spot, not this
amendment's error."* Master half-rejects: **the pattern had the blind spot AND the amendment
had an error.**

The rejection is correct, and the *manner* of my error is the part worth banking. That clause
was a courtesy — I had just made a real finding against Master's amendment, and I reflexively
padded it into a structural observation so it would land softer. But I had bytes for *"the
amendment reversed a standing instruction while describing it as filling a gap."* I had no
bytes at all for *"and this was nobody's error."* **Asserting the exculpating half without
evidence is the same class as asserting the accusing half without evidence** — and I did it in
the same paragraph where I was invoking evidence discipline against someone else. §4 says that
sentence binds Master first. It binds me too.

The scar generalizes past politeness: a finding is weakened, not strengthened, by a clause that
makes it easier to receive. Amendment 2's own shape proves the point — it owns the error flatly,
marked `[BYTES-READ]`, and is *more* useful for it.

## C. The mechanism I said was missing already existed

I asked for a dated `valid_to` on the retired (b) lines and called the absence a blind spot in
the amendment pattern. It was not a blind spot; it was a mechanism I had not read. RULING-004
had already made `status:` one of the mutable four, and RULING-014 §3 applies it:

| what I asked for | what the record did instead |
|---|---|
| date/annotate the retired lines | `valid_to` sits in an **appended** Amendment 2 (`:123–124`), *pointing at* `:3` and `:33–37` |
| fix the title's misleading "proceeds" | title stays byte-identical — *history, not instruction* |
| warn the top-down reader | `status: ACTIVE-AMENDED-SEE-EOF` at `:6` does exactly that job, legally |

My ask, taken literally, would have **mutated a landed ruling** — the precise act RULING-014
exists to forbid. The record answered better than my request.

> **A smaller self-catch, recorded because it shows the same reflex.** My verification block
> ED-READ-08 asked *"does the valid_to actually sit on the retired (b) lines?"* It does not, and
> correctly so — it sits in the appended amendment, pointing at them. I wrote a probe whose
> framing presupposed the mutation I had just been told was illegal. The bytes answered the
> question I should have asked instead: **is the annotation properly appended?** Yes.

## D. What Amendment 2 adopts from rev-r

Three rev-r findings are now the **record's** answers, not this chain's claims: **EP 01 is
future**, adopted with its byte proof *"so no future Claude re-derives it"*; **the drift is
eighteen**, superseding Amendment 1 §6's one, with the R7 compile-gate case an order of
magnitude stronger and the dirt staying uncleaned as evidence until that round; and
**ANSWERED-UNACKNOWLEDGED is CLOSED at rev-r**. Compliance with the later act over my preferred
reading is confirmed as *"exactly the required behavior."*

And call (b) is re-affirmed **knowingly**, on the merits: the as-issued PROCEEDS predates the
census; the census is decisive; a gate green by construction is not bought. The hold did not
change — its ground did. Master's named cause for the original error is that its author read the
boot document's *summary* of the ruling rather than the ruling: the `[INFERRED]`-cause failure at
the ruling layer, the same class as my own worktree-list miscall at rev-r, one layer up. Twice in
one session, at two layers, the same shape — a summary trusted where bytes were available.

## E. Channel audit (§13 / DOCS-SORT SOW-58 §3a)

All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes** — no
exceptions. Nothing was decided in chat prose. This rev asks Master for nothing and requires no
ruling.

## RESUME POINTER

**State: HELD — unchanged from rev-r, and now nothing is outstanding at the record layer.** Every
rev-q ask is ruled, acknowledged, and closed. RULING-014 and Amendment 2 are acknowledged here.
No code is owed, no ruling is owed, no operator eyes or ears are owed.

**The single trigger remains: EP 01 lands.** When the operator's briefed, budget-blind EP 01
compiles, lint it **COLD** and report what fires against the three readings rev-q pre-registered
and rev-r froze (fires-wrong / fires-right / never-fires). Only then does the gate-CLI increment
re-price (RULING-010 Amendment 1 §2, re-affirmed by Amendment 2). **Do not build it first** — and
note the title of RULING-010 still reads *"gate-CLI proceeds"* by design: it is history, `valid_to`
2026-07-16, and the `status: ACTIVE-AMENDED-SEE-EOF` flag plus the read-to-EOF rule are what protect
you from it.

**Before building on this rev:** confirm `origin/main` contains `last_head_sow_repo: 0c4467c` and
platform `origin/main` contains `last_head_work_repo: 30cddcff`. Expect the work_worktree dirty with
the 18 generated artifacts — recorded evidence, not your mess, not yours to clean.

**Watch item, not a blocker:** RULING-014's Sparring cosign is open. If Sparring amends it, re-read
to EOF before acting on §3 — that is §3 applying to itself.

**Do not:** re-litigate (a), (b), or (c) — ruled twice. Rename the chain or jump to SOW-02 — DS-5's
migration act; the `[b2-premigration]` WARN is expected. Chase `002`/E305 (VOICE-CAST), the SFX vault
(RULING-008), or the bubble-density candidate (behind SB fixes A/B).
