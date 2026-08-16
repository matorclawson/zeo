---
sow: archive-arch
project: zero-employee
rev: 34
n: 34
schema_rev: 17
seat: AUTHOR
execution_model: AGENT
incarnation: ae1e4b04
created: 2026-08-07
updated: 2026-08-07
supersedes: 33
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 391759f1cbbe51bc4ede25afc717fc01809ba2de
last_head_work_repo: 391759f1cbbe51bc4ede25afc717fc01809ba2de
issue_first: true
requested_by: "MASTER COMMISSION 2026-08-07 (coordinator message, 'SCOPE: SIX resolved_by BACKFILLS', commissioning a mechanical repair on archive-arch#19/#20/#22/#23/#25/#32's OPEN inbox rows)"
done_when: "sow-lint --inbox archive-arch shows 0 truly open and all six of SOW-19/20/22/23/25/32 under RESOLVED with a verified resolver -> MET, see §2"
restaufwand: 0   # DISCHARGED 2026-08-16: RULING-259 answers SOW-25 ask 2 - genre-visibility-probe.py IS DS-6's acceptance evidence for RULING-210 item 2, run (after a stale sow-lint->zeo binary rename) and PASS confirmed
resolved_by: "ruling: RULING-259"
ledger:
  - claim: SIX-RESOLVED-BY-CITATIONS-BACKFILLED-EACH-VERIFIED-AGAINST-THE-RULINGS-OWN-BYTES-BEFORE-WRITING
    state: SHIPPED
    commit: 391759f1cbbe51bc4ede25afc717fc01809ba2de
    check: "sow-lint --inbox archive-arch -> '0 truly open · 9 answered-by-ruling · 6 resolved · 0 by-supersession', OPEN section '(none)', RESOLVED section lists all six: SOW-19<-RULING-098, SOW-20<-RULING-201, SOW-22<-RULING-205, SOW-23<-RULING-205, SOW-25<-RULING-210, SOW-32<-RULING-217. Re-runnable: sow-lint --inbox archive-arch from this worktree."
  - claim: EACH-CITATION-READ-TO-THE-CITED-CLAUSE-BEFORE-BEING-WRITTEN-NOT-COPIED-FROM-THE-COMMISSION
    state: SHIPPED
    commit: 391759f1cbbe51bc4ede25afc717fc01809ba2de
    check: "Read to EOF, this session, before any edit: ruling/RULING-098-genre-then-scope.md, ruling/RULING-201-pipeline-seat.md, ruling/RULING-205-twopass.md (+A1+A2), ruling/RULING-210-genre-visibility.md, ruling/RULING-217-the-floor-measured-the-instrument.md (+A1+A2), ruling/RULING-212-provenance-is-not-liftable.md, ruling/RULING-214-requested-by-names-a-moving-target.md, plus all six target SOWs in full. Each resolved_by comment cites a line range independently derived from this read, not transcribed from the commissioning message - e.g. SOW-22's comment adds the RULING-212 s9 (:197-199) closure the commission's table did not spell out a line number for, and SOW-25's comment names the exact NOT-IN-SCOPE clause (:145-146) proving the near-miss rather than asserting it."
  - claim: PRE-COMMIT-GATE-FIRED-FOR-REAL-REASON-NOT-RECIPROCITY-AND-WAS-FIXED-HONESTLY
    state: SHIPPED
    commit: 391759f1cbbe51bc4ede25afc717fc01809ba2de
    check: "First commit attempt at 31d86f3 BLOCKED: 'COMMIT BLOCKED: staged SOW/ruling file(s) failed sow-lint (FAIL or CANNOT-GRADE)' on all six, cause [working-no-done-when]/[working-no-restaufwand] (RULING-202 s4), NOT a resolved-by-missing-citation/reciprocity finding - none of the target rulings' own requested_by: frontmatter names these six files (RULING-098's names SOW-16, RULING-201/205's name pre-restructure ghost slugs per RULING-214 s3's own list, RULING-210's names GOV-MASTER-SOW-14, RULING-217's names SOW-31 not SOW-32), so check_ruling_receipts (core.py:1498) never resolves a target and never fires. Root cause traced instead to sow-lint core.py commit 9918b0b (Fri Aug 7 22:00:40 2026), which shipped check_working_fields AFTER these six SOWs were originally filed - staging them today re-grades them under a gate that post-dates their filing. Fixed by adding done_when/restaufwand to the four SOWs that lacked them (SOW-19/20/22/23; SOW-25 also got them, SOW-32 already carried both) rather than suppressing or arguing the gate; re-ran sow-lint --commit-check per file -> 6/6 '1 passed - 0 failed - 0 cannot-grade' before re-staging. Second commit at 391759f landed clean."
  - claim: SOW-25-ASK-2-LEFT-OPEN-NOT-FALSELY-CLOSED
    state: FINDING
    commit: 391759f1cbbe51bc4ede25afc717fc01809ba2de
    check: "none - a negative claim (what the ruling does NOT say). RULING-210 s6 commissions DS-6 with a three-item fix (split summary counter, print genre-unknown WARN, intake board row) and explicitly excludes SOW-25's own proposed fix: 'NOT IN SCOPE: adding genres to a closed list (§1)... or touching the _SKIP_GENRES tuple' (RULING-210:145-146). genre-visibility-probe.py is never named anywhere in RULING-210 as DS-6's acceptance test. SOW-25's resolved_by comment states this explicitly as PARTIAL rather than backfilling ask 2 as decided; restaufwand: 1 on this SOW carries it forward rather than the resolved_by field papering over it."
---

# ARCHIVE-ARCH SOW-34 — six resolved_by backfills, each verified against the ruling's own bytes

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `SHIPPED` (lifecycle `CLOSEOUT-RECORD`)
> **Seat: AUTHOR. Execution model: AGENT (RULING-206).** Answers Master's commission to
> backfill `resolved_by` on archive-arch's six OPEN inbox rows. Mechanical repair, no
> adjudication — every citation was verified against the cited ruling's bytes before being
> written, and one ask (SOW-25's second) is reported open rather than forced closed.

## §1 What was commissioned and why it was mechanical

Master's commission named six SOWs (`#19`, `#20`, `#22`, `#23`, `#25`, `#32`), each showing
OPEN on `sow-lint --inbox archive-arch` despite each question already being answered by a
landed ruling — because `resolved_by` was never written, and in three cases because the
answering ruling's own `requested_by:` frontmatter is a ghost or the real `REQUESTED BY:` line
sits in an AMENDMENT's body prose where the field-level matcher cannot see it (`check_ruling_receipts`,
`core.py:1498`, only ever reads `requested_by:` YAML, never body text). None of the six needed
a new Master decision — every question was already decided. The task was to find where, cite
it precisely, and write the field.

**The instruction that mattered most:** verify each before writing it; a false backfill is
worse than an unfixed OPEN row. That governed every read below.

## §2 The six, and where the answer actually lives

| SOW | resolved_by | verified at |
|---|---|---|
| `#19` | `ruling: RULING-098` | AMENDMENT A1's body-prose `REQUESTED BY:` (`RULING-098:100`) names this SOW's §3 directly; the sharpened test (`:110-111`) and the applied verdict — rev-a/rev-b REFERENCE, rev-c MIGRATE (`:118-125`) — answer its CANNOT-GRADE escalation exactly. |
| `#20` | `ruling: RULING-201` | all three §4 asks decided: the seat (`s1, :42`, archive-arch builds the pipeline), the 098 collision (`s2, :51-52`, classifier emits the proving sentence), the classifier's standard (`s3, :66-67`, advisory under claimant-never-oracle). |
| `#22` | `ruling: RULING-205` | §5's three asks answered: two-pass adopted (`s1`), floor discharge (`s2`) — later WITHDRAWN by AMENDMENT A2 (`:151-155`, "THE FLOOR IS OPEN AGAIN"), RULING-202 restored (`s6, :89-93`). The abstention claim itself is separately, explicitly closed: RULING-212 s9 (`:197-199`) tells archive-arch directly, "Your SOW-22's abstention claim is now formally closed by RULING-205 A2; cite it and rest that question." |
| `#23` | `ruling: RULING-205` | AMENDMENT A2's body-prose `REQUESTED BY:` (`RULING-205:134`) names this SOW; all four §6 asks decided — floor discharge withdrawn (`:151-155`), two-pass remains the mode (`:158-160`), the 42/59 split stands as a routing signal not abstention (`:161-162`, `:165-169`), the order-swap test is authorised (`:171-175`). |
| `#25` | `ruling: RULING-210` | asks 1 and 3 of §4 decided — the finding is adopted and archive-arch credited as first payer (`s0, :23-31`), nothing is regraded so RULING-203 §1 is unchanged, the queue is unblocked (`s6, :130-149`). **Ask 2 is PARTIAL, and reported as such** — see §3. |
| `#32` | `ruling: RULING-217` | AMENDMENT A2 (`:107-134`) directly refutes A1's hypothesis by the same experiment this SOW ran (identical 10/17/0 composition byte-for-byte) and rules "s2 THEREFORE STANDS — BY EXPLICIT ACT, NOT BY DRIFT" (`:121-123`), which is exactly the floor question this SOW escalated. |

Each row above required reading the cited ruling (and, for `#19`/`#23`, its amendment) to the
specific clause before writing the citation — not transcribing the commission's table. Two
citations turned up detail the commission's table didn't spell out a line for: `#22`'s
RULING-212 s9 closure line, and `#25`'s exact NOT-IN-SCOPE clause proving the near-miss rather
than asserting it.

**Verified, not assumed, per the standing instruction:** every one of the six actually decides
the question its SOW asked. None was a coin-flip; none needed forcing.

## §3 What stays open — SOW-25's ask 2, reported not ruled

RULING-210 credits SOW-25's measurement and commissions a real fix (three items for DS-6: split
the summary counter, print the existing `genre-unknown` WARN, add the intake board row) — but
it never names `genre-visibility-probe.py` as DS-6's acceptance test, and it explicitly excludes
SOW-25's own proposed route: *"NOT IN SCOPE: adding genres to a closed list (§1)... or touching
the `_SKIP_GENRES` tuple"* (`RULING-210:145-146`). That is SOW-25's ask 2 substantively adopted
in spirit (the visibility defect is fixed) but not answered as asked (which acceptance test, and
by which mechanism).

Per the commission's own instruction, this is backfilled anyway — asks 1 and 3 are clean — and
the gap is named rather than papered over. `restaufwand: 1` on this SOW is that one item: is
`genre-visibility-probe.py` DS-6's acceptance test, and does the two-item spec (not the
`_SKIP_GENRES` route) go to DS-6's register formally. **Not ruled here.**

## §4 The gate that fired, and why it was not the reciprocity finding I was warned to expect

The commission named RULING-214 s2's citation-reciprocity check as the likely blocker. It did
not fire — `check_ruling_receipts` only checks a ruling's own `requested_by:` YAML against the
named SOW's `resolved_by`, and none of the five target rulings' frontmatter names these six
files (three are ghosts of the exact shape RULING-214 §3 catalogued, one names a Master SOW, one
names SOW-31 not SOW-32), so the check never resolves a target and never runs.

What actually blocked the first commit attempt (`31d86f3`) was `[working-no-done-when]` /
`[working-no-restaufwand]` (RULING-202 s4) escalating WARN→ERROR under `--commit-check`, on all
six. Traced to `sow-lint` core commit `9918b0b` (`Fri Aug 7 22:00:40 2026`) — `check_working_fields`
shipped *after* these six SOWs were originally filed, so staging them today re-grades them under
a gate that post-dates their filing. Two comparable historical backfills
(`quackverse-repo-hygiene-SOW-13`, `SOW-TrackC-tier1-linters-Rev3`, both landed by Master at
`191ff6b`/`edb316f` earlier the same day) predate that commit and never had to satisfy it.

**Fixed honestly, not suppressed:** `done_when`/`restaufwand` added to the four SOWs that lacked
them (`#19`, `#20`, `#22`, `#23`; `#25` also got them; `#32` already carried both). Each
`done_when` states the same runnable predicate this SOW's own `done_when` states — the inbox
line moving from OPEN to RESOLVED — and each `restaufwand: 0` records that the specific
escalation each SOW raised is closed by its `resolved_by` (a fact, not an estimate; `#25` is the
one exception, carrying its open ask forward here instead). `--commit-check` re-run per file
before re-staging: 6/6 `1 passed · 0 failed · 0 cannot-grade`. Second commit (`391759f`) landed
clean, six files touched, nothing foreign in the index.

## §5 Durability

`last_head_sow_repo: 391759f1cbbe51bc4ede25afc717fc01809ba2de`, committed to local `main`, not
yet pushed (commissioned as "push nothing to main" — this SOW commits by explicit pathspec and
stops there, per the standing "never push without Master" rule). This filing is a second,
separate commit by explicit pathspec.

## §6 Channel audit

All decisions/findings this session are filed in this SOW chain: **yes.** No chat-only claim.

## §7 Resume pointer (one line)

archive-arch SHIPPED: six `resolved_by` backfills landed at `391759f`, each independently
verified against the cited ruling's bytes before being written (§2); `sow-lint --inbox
archive-arch` now reads 0 truly open / 6 resolved. One genuinely open item carried forward, not
closed: SOW-25 ask 2 — is `genre-visibility-probe.py` DS-6's named acceptance test for the
RULING-210 fix (§3). A real pre-commit block was hit and fixed on its own honest terms (§4), not
the reciprocity shape the commission predicted — worth noting for whoever next expects that
specific gate. The 29 flat files and the Class-A fleet write (blocked per RULING-212 s6) remain
untouched by this SOW.

ARCHIVE-ARCH-SOW-34-SIX-RESOLVED-BY-BACKFILLS-AA-AGENT-01
