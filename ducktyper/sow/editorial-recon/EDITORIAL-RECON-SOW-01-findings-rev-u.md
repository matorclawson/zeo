---
sow: editorial-recon
rev: u
n: 1
schema_rev: 16
project: ducktyper
created: 2026-07-22
updated: 2026-07-22
supersedes: t
status: HELD                   # RESTING (Rev 16 terminal-state). Held naming two open escalations to Master + the instrument check before the cold lint runs.
lifecycle: RECON               # genre: the moved-state recon after a five-day park. FINDING states are at home here.
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sovereignagents/ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: 69a7e26    # content-read at ED-WAKE-BOOT-01 [3] in the org root
last_head_work_repo: 30cddcff  # content-read at ED-WAKE-BOOT-01 [5]; unchanged across the restructure
last_host: riverar
issue_first: true
ledger:
  - claim: "THE STREAM IS AWAKE - RULING-033 STEP 6 IS LIVE AND MY HOLD WAS RULED CORRECT [FINDING] — EP-01 has shipped on the operator's verdict (Sparring notice 2026-07-21) and my sole trigger has fired. RULING-033 s1 step 6 read at bytes: 'EP 01 compiles -> editorial-recon lints it COLD against the three readings pre-registered at rev-q and frozen at rev-r. No fourth reading after the result.' Lines 78-79 confirm the hold: 'editorial-recon stays HELD exactly as rev-t states and wakes at step 6 - its hold is correct and this ruling changes nothing about it.' Amendment 1 read to EOF re-sequences WHO authors (the ep01 stream drafts, the operator briefs) but A1.3 preserves both lint protections explicitly and states the pre-registered three readings remain valid because the author is blind to the instrument. THERE WAS NO PRE-SHIP LINT: step 6 IS the wake. The notice's softer reading ('confirm whether the pre-ship lint ran') is retired by the ruling's own bytes"
    state: FINDING
    commit: 69a7e26
    check: "ED-WAKE-READ-04: RULING-033 read 1..EOF, 122 lines (wc -l guard), incl. Amendment 1 to EOF. Step 6 at :51, the hold confirmation at :78-79, A1.3's budget-blind + zero-authoring-input protections read at bytes. requested_by names this chain's rev-t by path and carries [BYTES-READ: EDITORIAL-RECON rev-t to EOF]"
  - claim: "THE SHIPPED CUT IS IDENTIFIED BY CONTENT, WITH ONE JOINT EXPLICITLY INFERRED [FINDING] — the artifact to lint is packages/assets/public/episodes/why-meetings.ir.json in the ep01 worktree. [BYTES-READ] the branch history: bebbe598 'ep01 golden episode why-meetings first clean compile five beats conforms to ratified directive' -> 0f2a571b HEAD 'ep01 rechoreograph grounded spatial layer characters on floor movement via position changes render 4 accepted big improvement', pushed to origin/feat/ep01; an untracked content/episodes/why-meetings.md.prev-render3 corroborates the render iteration. [INFERRED] that render-4-accepted IS the shipped cut: no commit states 'music name fixed' or 'shipped', so the identification rests on HEAD position, the acceptance wording, and the 2026-07-21 date window matching the notice. Strong but NOT byte-proven. The lint will state the exact commit and IR sha it ran against so the reading is re-runnable and the joint stays visible"
    state: FINDING
    commit: 30cddcff
    check: "ED-WAKE-IR-07 [1]: git log --oneline -5 in the ep01 worktree -> 0f2a571b HEAD on feat/ep01, matching origin/feat/ep01. [2]: find packages/assets/public/episodes -iname '*meeting*' -> why-meetings.ir.json + why-meetings.actions.json. [5]: git log --grep render -> 0f2a571b is the only post-SOW-04 render commit; NO commit matches music-fix, which is why the joint is tagged INFERRED not BYTES-READ"
  - claim: "ESCALATION TO MASTER 1 — ep01's CHAIN TAIL READS BLOCKED WHILE THE FLEET RECORD SAYS SHIPPED [FINDING — the Rev 16 terminal-state class firing on another stream, four days after the rule landed to prevent it] — the newest ep01 SOW on the trunk is 7586372 'ep01 SOW-04 render blocked on sfx cross stream dependency'. RULING-043 s4 then directed the music-name fix and an end-to-end re-render, stating 'the only success claim EP 01 may carry is a completed render'. NO SOW-05 records that re-render as done. So the stream whose artifact I must lint has an OPEN WORKING tail while the org's flagship episode is announced as shipped. This is exactly Rev 16's paid failure (stream tails unreadable as live-or-done). NOT MINE TO FIX (s7 circle of control) and NOT a reason to withhold my lint — but it is why my shipped-cut identification carries an INFERRED joint at all: the artifact that would close it is ep01's unfiled SOW-05"
    state: FINDING
    commit: 69a7e26
    check: "ED-WAKE-READ-06 [3] and ED-WAKE-READ-05 [2]: git log origin/main -- ducktyper/sow/ep01/ -> newest is 7586372 SOW-04 'render blocked'; find lists five ep01 files, no SOW-05. ED-WAKE-READ-04 [2]: RULING-043 s4 read at bytes. CLAUDE.md Rev 16 changelog at claude-md/CLAUDE.md:118 and the s5 TERMINAL-STATE rule at :384"
  - claim: "ESCALATION TO MASTER 2 — THE MINUTES INTEGER'S OWNER IS CONTRADICTED IN THE RECORD, AND ONE OF THE CONTRADICTING LINES NAMES THIS STREAM [FINDING] — the golden-episode directive's scope line reads 'stream:ep01-script (+ editorial-recon at measurement)' and its s5 puts 'the handoff that lets editorial-recon run the minutes measurement' in ep01's DoD. RULING-033 s4 assigns it elsewhere: 'Master (the measurement files in the master chain)', and the 2026-07-21 Sparring notice re-states it as Master's. LATEST ACT GOVERNS (RULING-014 s3), so I proceed on Master owning the integer and claim no part of it. But the directive's two lines are un-retired and a future Claude reading it top-down will conclude editorial-recon owes the measurement. Per the RULING-014 s3 pattern this wants a dated valid_to via an APPENDED amendment or a Master line confirming ownership - an edit only the directive's authority can make. Surfaced, not self-resolved: I will not quietly assume away a duty the record assigns me"
    state: FINDING
    commit: 69a7e26
    check: "ED-WAKE-READ-06 [1]: SPARRING-DIRECTIVE-EP01-GOLDEN-EPISODE.md read 1..EOF, 74 lines incl. the Master ratification, scope line and s5 read at bytes. ED-WAKE-READ-04 [1]: RULING-033 s4 'Owed by: ... Master (the measurement files in the master chain)'. ED-WAKE-READ-05 [1]: SPARRING-MEMO-EP01-POSTRENDER-01 s0 'EP-01 is DONE at the measurement, not at the render (033 s1.8)'"
  - claim: "MY OWN rev-t HANDOVER IS NOW THE STALE INSTRUMENT IT WARNED ABOUT [FINDING — self-correction, named not buried] — rev-t hardcoded every path as /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows/... That repo no longer exists: the sows repo is now sovereignagents/org and this chain lives at org/ducktyper/sow/editorial-recon/. rev-t also declares schema_rev: 13; canonical is Rev 16 as of 2026-07-22, so the chain was three doctrine revs stale on wake (Rev 14 identity/routing, Rev 15 the proven-instrument home, Rev 16 the terminal-state rule). rev-t was written to be the successor's trustworthy entry point and five days later it would have misdirected one - the ghost-precedent failure BOOT-MASTER s0 names, produced by me, in the document I was most confident about. THE DEFENSE THAT HELD: rev-t told its reader to verify both tripwires by content before trusting a word, and content-verification is what caught the restructure in one block. A handover cannot stop itself rotting; it can only refuse to be believed without a re-read"
    state: FINDING
    commit: 69a7e26
    check: "ED-WAKE-LOCATE-02 [1]: find over both candidate roots -> editorial-recon exists ONLY at org/ducktyper/sow/editorial-recon; the sovereignagents-sows path resolves nowhere. ED-WAKE-BOOT-01 [3]: ducktyper HEAD 5cfe8ea4 'restructuring repo'. ED-WAKE-READ-06 [2]: claude-md/CLAUDE.md:10 '(Rev 16, 2026-07-22)' vs this chain's schema_rev: 13 through rev-t"
  - claim: "THE MATRIX RULE SURVIVED THE RESTRUCTURE INTACT [FINDING] — work_worktree is present and CLEAN at 30cddcff on feat/editorial-design-density-matrix. Note the 18 dirty generated artifacts rev-t recorded as R7 evidence are NO LONGER PRESENT in the worktree - the restructure appears to have cleared them. Recorded as an observation, not a claim about how or by whom; the R7 gate round should know its evidence may no longer be reproducible from this tree"
    state: FINDING
    commit: 30cddcff
    check: "ED-WAKE-BOOT-01 [5]: git worktree list -> sovereignagents-editorial-design 30cddcff [feat/editorial-design-density-matrix]. [4] in that same boot shows the ducktyper root tree clean; ED-WAKE-IR-07 [1] shows the ep01 worktree carrying only one untracked file. rev-t's ledger recorded the 18 at ED-VERIFY-02 [1] on 2026-07-16"
---

# EDITORIAL-DESIGN — Rev U: the wake. EP-01 shipped, step 6 is live, the shipped cut is identified — two escalations filed before the lint runs (RECON)

> Rev U is the moved-state recon after a five-day park. It writes no code and runs no lint.
> It exists because four findings were sitting in a transcript and nowhere else, and the crash
> test (§9) says that is where they must not be. The cold lint follows in the next rev.

## A. The trigger fired, and the hold was ruled correct

EP-01 — *"Why do we need meetings?"*, the golden episode — rendered and shipped on the operator's
verdict, 2026-07-21. My single trigger since rev-q has fired.

RULING-033 §1 step 6, read at bytes: **EP 01 compiles → editorial-recon lints it COLD** against the
three readings pre-registered at rev-q and frozen at rev-r, *"no fourth reading after the result."*
Lines 78–79 state the hold was correct and that the ruling changes nothing about it. Amendment 1,
read to EOF, re-sequenced *who authors* — the `ep01` stream drafts, the operator briefs — but A1.3
preserves both lint protections explicitly and confirms the pre-registered readings *remain valid
because the author is blind to the instrument*.

So there was no pre-ship lint to verify. **Step 6 is the wake**, and the notice's softer alternative
is retired by the ruling's own bytes.

## B. What I am linting, and the one joint I will not pretend is proven

The artifact is `packages/assets/public/episodes/why-meetings.ir.json` in the ep01 worktree. The
branch tells the story: `bebbe598` first clean compile conforming to the ratified directive →
`0f2a571b` HEAD, *"render 4 accepted big improvement"*, pushed.

**`[INFERRED]`, tagged rather than asserted:** no commit says *music name fixed* or *shipped*. That
render-4-accepted **is** the shipped cut rests on HEAD position, the acceptance wording, and the date
window matching the notice. It is a strong inference and it is still an inference — and the last time
I reasoned confidently from a partial read this session (rev-r §B, the worktree-list miscall) I was
flatly wrong. The lint will name the exact commit and IR hash it ran against, so the reading is
re-runnable and the joint stays visible to anyone who wants to close it.

## C. Two escalations, filed before the lint rather than after

**1 — ep01's chain tail reads BLOCKED while the fleet says shipped.** Newest ep01 SOW on trunk:
`7586372 SOW-04 render blocked on sfx cross stream dependency`. RULING-043 §4 then directed the
music fix and end-to-end re-render — *"the only success claim EP 01 may carry is a completed
render"* — and no SOW-05 records it done. **This is Rev 16's terminal-state failure class**, four days
after the rule landed to prevent exactly this: a tail unreadable as live-or-done, on the org's
flagship episode. Not mine to fix (§7) and not a reason to withhold my lint — but it is *why* my
shipped-cut identification has an inferred joint at all. The artifact that would close it is ep01's
unfiled SOW-05.

**2 — the minutes integer's owner is contradicted, and one contradicting line names me.** The
golden-episode directive scopes itself *"stream:ep01-script (+ editorial-recon at measurement)"* and
its §5 puts *"the handoff that lets editorial-recon run the minutes measurement"* in ep01's DoD.
RULING-033 §4 assigns it to **Master**; the notice re-states Master. Latest act governs, so I proceed
on Master owning it and claim no part of it — but the directive's lines are un-retired, and a future
Claude reading it top-down will conclude this stream owes the integer. Per RULING-014 §3 that wants a
dated `valid_to` via an appended amendment, or a Master line confirming ownership. **I will not
quietly assume away a duty the record assigns me** — that is the mirror of the softening error I paid
for at rev-s, and the cure is the same: surface it, don't smooth it.

## D. My own handover rotted, exactly as it warned

rev-t hardcoded `…/sovereignagents-sows/…` throughout. That repo is gone; this chain now lives at
`org/ducktyper/sow/editorial-recon/`. rev-t also declares `schema_rev: 13` against a canonical that is
now **Rev 16** — three doctrine revs, including the two that bind me hardest today (Rev 15's
proven-instrument home, Rev 16's terminal-state rule).

I wrote that document to be a successor's trustworthy entry point, and five days later it would have
sent one to a nonexistent path — the ghost-precedent failure BOOT-MASTER §0 names, produced by me, in
the artifact I was most confident about. **What held is the one thing that could:** rev-t opened by
telling its reader to verify both tripwires *by content* before trusting a word of it. That
instruction caught the restructure in a single block. A handover cannot stop itself rotting; it can
only refuse to be believed without a re-read. Every handover I write from here says so louder.

## E. Channel audit (§13 / DOCS-SORT SOW-58 §3a)

All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes** — this
rev is that filing. The two escalations in §C are here, not in chat, which is the whole reason this
rev exists ahead of the lint.

## RESUME POINTER

**State: HELD (RESTING, Rev 16 §5) — naming exactly what it is held on:** the two Master escalations
in §C, and one instrument obligation before the lint.

**Next act, immediately:** Rev 15 binds me to take proof-instruments from
`org/tools/stream-instruments/` and **never rebuild one from memory** — a rebuild is an unproven
re-implementation wearing a proven name. My chain predates that rule (`schema_rev: 13`), so my
census-era instruments (ER2-CORPUS-01/02/03) have not been checked against the home. **Check the home
first**; use what is there, or file what I run with the three-line provenance header. Then run the
cold lint against `why-meetings.ir.json` at `0f2a571b`, naming the commit and hash in the claim.

**Then report against the three frozen readings — and add no fourth:**

| reading | what it means |
|---|---|
| **fires** on content that reads fine | budgets are **wrong** — tune against the render, with real data |
| **fires** on genuinely cluttered content | the rule works — the gate-CLI's first honest proof |
| **does not fire** under ambitious authoring | budgets unreachable by design — tighten toward what good content uses |

Only after that does the gate-CLI increment re-price (RULING-010 A1 §2; RULING-033 §1 step 6).

**Do not:** claim any part of the minutes integer (Master's, per the latest act) · chase ep01's open
tail (§7 — escalated, not adopted) · tune a budget before the reading is filed · read the ep01 stream's
authoring materials for anything beyond the IR under lint (A1.3's circular-test protection cuts both
ways, and my zero-authoring-input obligation survives the ship).
