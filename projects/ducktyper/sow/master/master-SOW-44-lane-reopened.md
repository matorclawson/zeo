---
sow: master
project: ducktyper
corpus: org
rev: c
n: 44
predecessor: master-SOW-43-lane-reopened.md
legacy_name: MASTER-SOW-07-lane-reopened-rev-c.md
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: "07 rev b"
status: HANDOVER
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: 496e6d1
last_head_work_repo: 5bab88c4
issue_first: true
execution_model: AGENT
resolved_by: "RULING-110, RULING-112, RULING-114, RULING-115 - all filed AND delivered"
ledger:
  - claim: "MY RULING-214 FINDING WAS TOO BROAD AND IS SHARPENED, NOT RETRACTED - IT IS TWO CODE PATHS, NOT ONE BLIND TOOL [FINDING - supersedes rev-b ledger claim 1's wording] - I wrote that the linter CANNOT SEE the new <stream>#<n> form. Measurably imprecise. The LINT path parses it correctly: linting RULING-115 emitted 'RULING-115 names asking SOW animated-variants#3 in requested_by, but that SOW's resolved_by does not cite RULING-115 back' - it resolved the stream AND the n AND walked to that SOW to check reciprocity, which is more than the old form ever did. The --inbox path does NOT. So RULING-214 s3 landed in ONE of two consumers. The consequence rev-b named still holds exactly - a correctly-filed ruling does not appear on the asking stream's inbox - but the cause is a MISSED CONSUMER, not a blind tool, and that is a materially different fix for ds-6"
    state: FINDING
    commit: self
    check: "sow-lint <RULING-115> -> WARN resolved-by-missing-citation naming animated-variants#3, i.e. the new form PARSED. Then sow-lint --inbox animated-variants after SOW-4 landed citing RULING-115 -> ANSWERED-BY-RULING lists ONLY 'SOW-1 <- RULING-102' (old path form); RULING-114 and RULING-115 both absent. Same split re-confirmed on editorial-recon (RULING-067 present, RULING-110 absent) and d2 (empty). Four streams, two code paths, one updated and one not"
  - claim: "RULING-115 s4(a) WAS FACTUALLY WRONG AND THE STREAM FALSIFIED IT INSTEAD OF IMPLEMENTING IT [FINDING - amended at A1] - I wrote that the correct guard already existed one line below in the else-if branch and that the speaker branch simply forgot it. getBaseCharacters at 04-resolve.ts:498-518 defaults every character's action to idle BEFORE applyCharacterActions runs, so c.action === undefined is ALWAYS FALSE there. I pointed at DEAD CODE and called it the correct guard, inside a ruling whose s4(b) was about a dead function. The stream tested c.action === idle instead, which achieves the stated intent by the only reachable condition. A stream that had complied would have shipped a guard that never fires AND a green run, because the real fix and the wrong one sit in the same branch"
    state: FINDING
    commit: self
    check: "git show origin/main:packages/episode-compiler/src/stages/04-resolve.ts | sed -n '498,520p' -> 'action: (c.action as ActionName | undefined) ?? \"idle\"'. Verified by Master on origin/main BEFORE amending, not taken from the stream's report. RULING-115 Amendment A1 records it; only status and updated mutate per RULING-004"
  - claim: "RULING-115's SEQUENCE IS DISCHARGED IN FULL, EACH STEP PROVEN THE WAY THE RULING REQUIRED [SHIPPED] - defect (a) the resolve-stage override, fixed and proven by an A/B RUN not a diff: post-fix the compiled stageTimeline contains action rope-jumping at startMs 11660 in moment explain-01, and the same script stashed against pre-fix code fails the assertion. Defect (c) the fixture: established by git log --diff-filter=A as a NAMING COLLISION not a drift, the fixture predating the real episode by 11 days, so RENAMED to 926-fixture-loops-forever.md matching the directory's own convention rather than reconciled. Defect (b) ensureActionsLoaded: DELETED after a Chesterton check showed it could never have been wired, since it dynamic-imports node:fs which cannot run in the chromium render context. The stream STOPPED at s3's union extension exactly as RULING-115 s6 fenced it"
    state: SHIPPED
    commit: 69744b5
    check: "ANIMATED-VARIANTS-SOW-4-ruling115-receipt-and-three-defects-fixed.md at 69744b5, self-linted, explicit pathspec verified as one file. Work-repo commits on feat/animated-variants: 4487c509 (a), 782da32d (c), f32c1dbc (b). episode-compiler suite 117/117 green; comic-primitives 35/35 green with tsc and eslint clean across both real consumers. A pre-existing unrelated sfx-path snapshot drift was reproduced on unmodified HEAD and RECORDED not fixed, per circle-of-control"
  - claim: "A NEW HOLLOW-WIRING GAP IS RECORDED AND DELIBERATELY NOT CHASED [FINDING] - the browser-safe .actions.json sidecar is LOADED but never threaded into CharacterDispatcher. The artifact exists, the load runs, and the value reaches nothing - a Level-4 data-flow gap in the sense CLAUDE.md s6 defines, found by the stream while deleting the dead loader and correctly left alone as out of scope. It belongs to whoever takes RULING-115 s3's union extension"
    state: FINDING
    commit: self
    check: "Reported by the stream during defect (b); NOT independently re-verified by this seat and labelled accordingly. Recorded in RULING-115 Amendment A1 so it is carried rather than rediscovered a third time. The honest state is UNVERIFIED-BY-MASTER, and it is written down that way rather than inheriting the stream's confidence"
---

# MASTER-SOW-07 rev-c — two of my own claims were wrong, and both were caught from below

> Supersedes rev-b. **This rev exists because two things I filed today were incorrect** — one a
> ruling's technical instruction, one this chain's own headline finding. Both are corrected here.
> `lifecycle: SELF-CORRECTION`, which `RULING-202` §6 says is never counted as waste and which
> `CLAUDE.md` §14 makes first-class precisely so a seat files it rather than lets it sit.

## 1 — THE RULING-214 FINDING: SHARPENED, NOT RETRACTED

rev-b said *"the linter cannot see the new form."* **Too broad.**

Linting `RULING-115` produced:

    ⚠ RULING-115 names asking SOW 'animated-variants#3' in requested_by, but that SOW's
      resolved_by does not cite RULING-115 back

**It parsed the stream, parsed the `n`, walked to that SOW, and checked reciprocity** — strictly
more than the old path form ever supported. The lint path implements `RULING-214` §3 well.

**`--inbox` does not.** Re-measured after the receipts landed: `animated-variants` shows only the
old-form `RULING-102`, with `RULING-114` and `RULING-115` absent; `editorial-recon` shows
`RULING-067` and not `RULING-110`; `d2` shows nothing.

**So the consequence rev-b named is intact — a correctly-filed ruling does not close its stream's
row — but the cause is a MISSED CONSUMER, not a blind tool.** `RULING-214` §3 landed in one of two
code paths. For `ds-6` that is a different and much smaller fix than the one rev-b implied, and
saying so is worth more than being right the first time.

## 2 — RULING-115 §4(a) WAS WRONG, AND A COMPLIANT STREAM WOULD HAVE SHIPPED A DEAD GUARD

I told the stream the correct guard already existed one line below and the speaker branch had merely
forgotten it. **It does not exist.** `getBaseCharacters()` defaults every character's action to
`"idle"` before `applyCharacterActions()` runs, so the `c.action === undefined` branch I pointed at
is unreachable. **I named dead code as the model fix inside a ruling whose own §4(b) was about a dead
function.**

**The part that matters is the failure mode, not the error.** Had the stream complied, it would have
written a guard that never fires — and **the run would still have passed**, because the correct fix
and the useless one live in the same branch and the test only asserts that `rope-jumping` survives.
**A wrong instruction whose failure is invisible in the green is the most expensive kind**, and the
only thing standing between it and the trunk was a stream that checked what it was handed.

Amended at `RULING-115` A1. Verified by me on `origin/main` before amending, not taken from the
report.

## 3 — THE SCOREBOARD ON FALSIFICATION, WHICH IS THE REAL RESULT OF THIS SESSION

Seven seats ran. **Five falsified something they were handed, twice against this seat directly:**

- `editorial-recon` overturned its own branch-uniqueness claim
- `animated-variants` found the mechanism its charter's recon missed, then **corrected my §4(a)**
- `doctrine-recon` measured my blast-radius guess down from twenty to one
- `d1`/`d2` refused to assert a byte-diff it could not run and named the guess instead
- `props` refused to build a component against art it could not find

**Every one of those spawns carried an explicit licence to reject what it was handed.** I will keep
writing that line, and rev-b's claim that it is why the org works is now evidenced rather than
asserted.

## 4 — WHAT STILL NEEDS THE OPERATOR (unchanged from rev-b, restated because a handover must stand alone)

1. **`git push` is denied to this seat.** Commits from `4107b0b` onward are local-only while
   `origin/main` moved ahead under the peer Master. **Durability tripwire firing** — `RULING-007`.
   The work-repo branches `feat/animated-variants`, `feat/props` are also unpushed by constraint.
2. **`RULING-214` §3's missed `--inbox` consumer** (§1) — `ds-6`.
3. **props is blocked on art that does not exist**, not on a ruling.
4. **No `.env` on this machine**, so no ducktyper seat can complete `make verify`.
5. **The org-scope airgap ruling** — normalise `scope` at read time, **fail-open on parse failure**,
   not `binds:`. Requested, never minted, as instructed.

## 5 — RESUME POINTER

**State: HANDOVER. Four rulings filed AND delivered** (110, 112 + the 057 tombstone, 114, 115 + A1).
**Eight stream receipts on disk. No stream work done by this desk.**

`props` BLOCKED on art · `animated-variants` HELD at `RULING-115` §3's union extension, which is a
DESIGN step nobody may build without a memo · `editorial-recon` HELD on `RULING-110` §4's census ·
`d1`/`d2` CLOSEOUT · `doctrine-recon` FINDING. `acting`, `audience-eval`, `dep-lint` still HELD
awaiting a spawn word, untouched by choice. `char-assets` untouched and working.

**If you are the next Claude:** verify `last_head_sow_repo` by content first. **Do not trust
`--locate` on any rev-lettered chain** — read the chain dir and walk `supersedes:`. And when you
hand a seat a specific line number and condition, expect it to check you; two of this session's
best outcomes came from seats that did.
