---
sow: audience-eval
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: AUDIENCE-EVAL-SOW-2-archaeology-recon.md
status: HELD
lifecycle: HANDOVER
held_on: "unchanged from the chain's own tail. SOW-01's held_on (SOW-01:12) is still the live
  reason: the operator's word. SOW-02 (RECON-ONLY) did not touch SOW-01's status and raised no
  new hold or lift. Master's own program-tracking (master-SOW-42 line 192, master-SOW-43 line
  164, master-SOW-44 line 122) independently and repeatedly records this stream HELD pending a
  spawn word across three separate ducktyper Master sessions -  corroboration, not a new ground."
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: 7867714
last_head_work_repo: ea8eeeb0
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "no operator/intake charter for new capability work in this scope exists
  distinct from the RULING-241 archaeology recon itself (checked this session: no
  projects/ducktyper/ruling/*.md or intake/ file charters audience-eval build work; the only
  hits are the stream's own chain and Master's repeated HELD notations). RULING-241 s3 states
  explicitly that whether a recovered idea is PURSUED is 'a charter question, priced by the
  ratchet, opened by intake' - this program does not authorize building it, and none has opened."
next_three_acts: ["wait for an operator/Master spawn word naming audience-eval a live charter",
  "on spawn: read SOW-01 s F's five corpus documents to EOF FIRST (worldprops rev-a, master
  SOW-36/37/38, llmals rev-k, editorial-recon rev-e) before any build, per SOW-01's own
  instruction", "on spawn: first act is SOW-01 s E's data-collection act (save YouTube retention
  CSV next to the episode IR in .episode-cache/) - cheapest, non-recoverable-if-skipped, and
  the stated bottleneck ahead of any panel engineering"]
carry_forward:
  - "the retention-CSV collection act named in SOW-01 s E (SOW-01:89-94) is still, as of this
    filing, not started - confirmed live and unchanged from SOW-02's own finding
    (AUDIENCE-EVAL-SOW-2-archaeology-recon.md:114-127): no file under
    /Users/rodbot/code/zeroemployeeorg/ducktyper/.episode-cache/ carries a CSV extension or a
    retention-shaped name. This is the chain's own named bottleneck and remains actionable
    independent of any panel build."
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "AUDIENCE-EVAL-SOW-2-archaeology-recon.md, 128 lines, read to EOF this session -
      RULING-241 imperative 2's RECON half of this stream's pair. This filing (n:3) is
      imperative 3's missing stub half: sow-lint --locate audience-eval, before this filing,
      showed latest n:2 status:FINDING with no board-visible RESTING stub following it -
      exactly the gap RULING-241 s3 requires closed."
    gate: "none — recon citation re-grep, not a project verify gate"
  - claim: no-standing-ruling-forbids-or-answers-this-streams-topic
    state: FINDING
    commit: self
    check: "grep -rli 'audience-eval|audience eval|synthetic panel|retention curve|drop-off
      profile|scene optimizer|scene-optimizer' projects/ducktyper/ruling/*.md (run this
      session, from /Users/rodbot/code/zeroemployeeorg/org) -> zero hits on the stream's actual
      topic keywords. RULING-271 (T-6, a sibling stream's same-day forbidding ruling, the
      precedent that prompted this check) does not mention audience-eval, persona, or panel in
      its body - grep confirmed. RULING-082/024/053/062 (the four rulings SOW-01 itself cites as
      grounding) are all pre-existing landed doctrine used as design support, not open
      requests - none forbids or already answers this stream's proposal."
    gate: "none — ruling-corpus grep sweep, not a project verify gate"
---

# AUDIENCE-EVAL — RULING-241 archaeology stub (the missing board-visible half of the SOW-2 pair)

> **Status:** HELD. This is a STUB filing per RULING-241 imperative 3, not new engineering. It
> makes the stream's RESTING status board-visible where SOW-02 (a RECON, correctly filed
> `status: FINDING, lifecycle: RECON` per RULING-241 imperative 2) left it un-paired.

## What happened this session, and the correction that shaped it

This seat was spawned with a brief to do new engineering (a synthetic-panel report package,
a new fixture episode, a real render) and was mid-recon into the codebase — ollama confirmed
reachable locally, the `@sa/llm` port and `pacingReport`/`densityReport` patterns surveyed as
build templates, a package/CLI shape drafted — when the coordinator sent two corrections in
sequence. The first asked for a ruling sweep (done: **s2 below**, clean). The second, reading
`RULING-241-chain-archaeology-program.md` in full, identified that `AUDIENCE-EVAL-SOW-2` is a
RULING-241 RECON filing, and a RECON's board status (`FINDING`) is **expected**, not a blocked
build waiting on unblocking — the actual next step the program requires is a **separate stub
rev** carrying a RESTING status drawn from the chain's own tail, not new capability work. This
filing is that stub, filed instead of the originally-briefed build.

## 1 — RULING-241 conformance (imperative 3, applied)

- `lifecycle: RECON`, `status: FINDING` on SOW-02 — already correct, untouched by this filing.
- **This filing (n:3):** fresh `schema_rev: 17`, `n: 3`, `supersedes: AUDIENCE-EVAL-SOW-2-
  archaeology-recon.md`, `status:` a RESTING value (`HELD`) derived from the chain's own tail
  (below), never a WORKING status, never `SHIPPED` — this stub ships nothing.
- Ledger carries exactly the one required entry, `claim: chain-archaeology-recorded`, `state:
  FINDING`, commit `self`, `check:` naming the recon's path + line count — plus one additional
  finding entry recording this session's ruling-sweep (s2 below), since that check was
  performed and is falsifiable, and the authoring skill's `check:` discipline applies to any
  ledger claim, not only the mandated one.
- `carry_forward:` — one recovered idea, the retention-CSV gap SOW-02 already surfaced,
  restated here per imperative 4 so a later distiller pass finds it without a second
  archaeology.

## 2 — Why `HELD` is the correct RESTING value (not CLOSEOUT / BLOCKED / STALE)

The chain's own tail is `AUDIENCE-EVAL-SOW-01` (SOW-02, the recon, is additive and does not
alter SOW-01's status). SOW-01's frontmatter states `status: HELD`, `held_on: "the operator's
word... Nothing built, nothing chartered."` (`SOW-01:10,12`). Its resume pointer restates the
identical terminal claim: *"Nothing built, nothing chartered. On the operator's word this
becomes a charter..."* (`SOW-01:107-111`). That is a **chosen wait on sequencing** — the
authoring skill's own distinction (`HELD` is chosen, healthy; `BLOCKED` is external
obstruction) — so `HELD`, not `BLOCKED`, is correct. Not `CLOSEOUT`: nothing shipped, no
relieving ruling exists. Not `STALE`: the chain's `schema_rev` (17, matching current) and its
content are current as of this session's own re-verification (s2's checks, and SOW-02's own
re-checks at `SOW-02:78-88`, both still hold true).

**Independent corroboration, not a new ground:** three separate ducktyper Master sessions
record this stream HELD awaiting a spawn word — `master-SOW-42-lane-reopened-and-the-board-
lies.md:192` ("`acting`, `audience-eval`, `dep-lint` stay HELD... I am not giving four seats a
fifth, sixth and seventh sibling before the first four report"), `master-SOW-43-lane-
reopened.md:163-165`, and `master-SOW-44-lane-reopened.md:122-123` (same three streams, same
wording, same reason). This is Master's own repeated determination, found this session by grep
for `audience-eval` outside the stream's own SOW dir — it confirms rather than originates the
`HELD` disposition.

## 3 — Ruling sweep performed this session (clean)

Per the coordinator's first correction, before any build was to proceed: `grep -rli` across
every file in `projects/ducktyper/ruling/*.md` for this stream's actual topic keywords —
`audience-eval`, `audience eval`, `synthetic panel`, `retention curve`, `drop-off profile`,
`scene optimizer`/`scene-optimizer`, `persona`, `ollama`, `consistency instrument`, `panel-
only`, `pin the model`, `loopy louie` — plus an eyeball pass over every ruling filename in the
directory (full list captured this session, ~150 files). **Zero hits on this stream's actual
topic.** The keyword hits that did surface (`retention`, `persona`, `ollama`, `panel`) were all
incidental — different streams' unrelated usages (voice casting rounds, engagement-arc pacing
prose, etc.), confirmed by reading context around each hit. `RULING-271` (the T-6 sibling-
stream ruling that prompted the coordinator's caution, having forbidden a build its own SOW
chain pointed at) does not mention audience-eval, persona, or panel anywhere in its body.
**Conclusion: no standing ruling forbids or already answers this stream's proposal.** The gap
is not a ruling gap — it is the un-spawned charter RULING-241 s3 names as a separate question.

## 4 — What this stub explicitly does NOT do

Per RULING-241 imperative 6 and s3: this seat did not edit SOW-01 or SOW-02, did not rename any
file, did not build the synthetic-panel package, fixture episode, or render that the original
spawn brief asked for, and does not claim any recovered idea as chartered. RULING-241 s3 is
explicit that whether a recovered idea is *pursued* is "a charter question, priced by the
ratchet, opened by intake" — separate from this archaeology. No such charter has opened for
audience-eval; this filing does not manufacture one.

## Resume pointer

Unchanged in substance from SOW-01's own resume pointer, restated here so a fresh Claude does
not need to walk the chain to find it: **on a genuine operator/Master spawn word**, the first
act is reading SOW-01 section F's five corpus documents to EOF (worldprops rev-a, master SOW-
36/37/38, llmals rev-k, editorial-recon rev-e — SOW-01 itself never read these to EOF and says
so), then SOW-01 section E's data-collection act (the retention-CSV save, restated in
`carry_forward:` above), then a consistency-only panel per SOW-01 section C's fences. Until
that spawn word, this stream stays `HELD` — board-visible now, per RULING-241, where it
previously rendered as a `FINDING`-only recon with no paired RESTING stub.

- Filed by the audience-eval stream seat, 2026-08-17, per RULING-241 imperative 3 and the
  coordinator's on-session correction against building unchartered new capability work.
