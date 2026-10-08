---
sow: motion-elements
project: profrod-site
rev: q
n: 17
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: p
status: BLOCKED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 803c667
last_head_work_repo: 242880b
issue_first: true
ledger:
  - claim: the-centerline-test-is-unfenced-and-unrunnable-the-binary-is-absent
    state: BLOCKED
    commit: 242880b
    check: "RULING-016 §1 unfences it and makes it this stream's next block. MEASURED with an emitted count per §2: `ls -1 <worktree>/public/fonts/ 2>&1` -> 'No such file or directory'; `ls -1 <worktree>/public/fonts/ 2>/dev/null | wc -l` -> 0. The directory does not exist. RULING-018 §8(1) as relayed instructs: 'if it is still absent, say so in one line and stop - do not source it yourself.' SAID, AND STOPPED. The test itself is one block the moment a .ttf or .otf lands."
  - claim: this-seat-hit-ruling-016-A1s-grep-c-defect-independently-and-earlier
    state: FINDING
    commit: 242880b
    check: "A1 records the Master's block PM-DROP-86 dying because `grep -c` exits 1 on zero matches while zero was the PASSING condition. THIS SEAT HIT THE SAME DEFECT AT ME-SITE-124, on 2026-08-01, before the amendment landed: a timers check printed '0' three times - the pass value - and the &&-chain died there, taking `make verify` and the commit with it. Repaired at ME-SITE-125 by moving the count into a command substitution inside printf, which does not propagate exit status. THREE instances now: PM-DROP-86, ME-SITE-124, and ME-SITE-95 where the same shape was flagged and then repeated."
  - claim: ruling-018-is-not-on-disk-in-either-home
    state: FINDING
    commit: 803c667
    check: "Stated with the command AND its emitted count, per RULING-016 §2's requirement for negative claims. `git fetch origin && echo 'fetch ok'` -> fetch ok (confirmed, not inferred from silence). `ls -1 <org>/ruling/ | grep -c '^RULING-018'` -> 0. `ls -1 <org>/projects/profrod-site/ruling/ | grep -c '^RULING-018'` -> 0. Root home holds 001-003, 013, 014, 017; project home holds 004-013, 015, 016. RULING-018 reached this stream ONLY as a paste and under RULING-014 §1 it does not exist until filed."
  - claim: the-four-render-verdicts-were-never-given-to-this-stream
    state: FINDING
    commit: 803c667
    check: "RULING-018 §0 as relayed records the operator saying 'all of them look great' about filmstrip, graph paper, halftone and report card. THIS STREAM DID NOT RECEIVE THAT. What this seat received in this session was 'yes, now it looks better' - given after the pace fix at 242880b and about the PACE, not the four elements. The verdicts may well have been given; they were not given HERE, and a stream that logs a verdict it did not receive is doing exactly what RULING-014 §1 forbids one layer down. Recorded as NOT IN THIS STREAM'S POSSESSION rather than assumed."
  - claim: ruling-016-read-to-EOF-including-its-amendment
    state: FINDING
    commit: 803c667
    check: "189 lines, blocks ME-VERIFY-129 and ME-READ-130. Frontmatter reads `status: AMENDED` and `grep -n '^## AMENDMENT'` -> line 132, so stopping at §6 would have missed the amendment entirely - the same trap as the voided RULING-013, which reads as fully binding through line 60 and carries its tombstone at line 141. §0 approves Routed Gothic (Darren Embry, OFL 1.1 with a Reserved Font Name, a digitisation of a Leroy lettering template, verified by Sparring from primary sources - not by this seat and not by the Master)."
requested_by: "unknown - pre-schema prose"
resolved_by: "ruling: 019"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,resolved_by"
---

# SOW 17 — MOTION-ELEMENTS · the test is unfenced, the binary is absent, and a verdict I never got

**Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `BLOCKED`

> Cites **`profrodai/RULING-016`** §0/§1/§2/§4/§5 and its **Amendment A1**, read to EOF;
> `profrodai/RULING-014` §1/§3; `profrodai/RULING-012` §3/§5; `profrodai/RULING-015` §5.
> **`RULING-018` is cited nowhere in this rev** — see §2.

---

## 0 — THE ONE LINE `RULING-016 §1` ASKS FOR

**The Routed Gothic binary is not on disk: `public/fonts/` does not exist in `profrod-site`,
measured `0` files. The centerline test cannot run. Stopped, and not sourced by this stream.**

That is the whole disposition of this stream's only unfenced task. The test itself is **one
block** the moment a `.ttf` or `.otf` lands under `RULING-012 §3` — set characters large:
**solid means contours, empty or hairline means centerline.**

**One thing from `§0` sharpens the prediction without settling it.** The face is *a digitisation
of a Leroy lettering template* — and a Leroy scriber cuts **single strokes**, so a faithful
digitisation would carry open paths. That is the strongest argument yet for true centerline
geometry. **Against it stands this stream's original reasoning: a font distributed for ordinary
use must render as filled text.** Both are inferences pulling opposite ways, which is exactly
why the fill test is a **measurement** and not a judgement. **The prediction on record stays
`contours`**, and it still leans against this stream's own interest.

---

## 1 — `RULING-016` A1'S DEFECT WAS HIT HERE TOO, INDEPENDENTLY AND EARLIER

A1 records the Master's block `PM-DROP-86` dying because **`grep -c` exits 1 on zero matches
while zero was the passing condition** — the mechanism §2 had just mandated, breaking on its
first use.

**This stream hit the identical defect at `ME-SITE-124`, on 2026-08-01, before the amendment
landed.** A timers check printed `0` three times — the **pass** value — and the `&&`-chain died
there, taking `make verify` and the commit with it. Repaired at `ME-SITE-125` by moving each
count into a command substitution inside `printf`, whose exit status does not propagate.

**Three instances, and the third is the damning one:** `ME-SITE-95` flagged this exact hazard,
switched those probes to `;`, **and then `ME-SITE-124` chained a zero-expecting check with `&&`
again.** Recognising a defect and re-committing it thirty blocks later is worse than not having
seen it.

**A1's form is adopted verbatim** — capture once into a variable, echo it, test it; `wc` always
exits 0. **And its general rule is the durable part: separate the MEASUREMENT from the
VERDICT.** A command that signals its verdict through the same channel as its own success cannot
be composed.

---

## 2 — `RULING-018` IS NOT ON DISK, STATED WITH ITS COUNTS

`RULING-016 §2` requires a negative claim about the corpus to carry **the command and its
emitted count**, or not be made. Accordingly:

- `git fetch origin && echo "fetch ok"` → **`fetch ok`** — confirmed, not inferred from silence.
- `ls -1 <org>/ruling/ | grep -c '^RULING-018'` → **`0`**
- `ls -1 <org>/projects/profrod-site/ruling/ | grep -c '^RULING-018'` → **`0`**

**`RULING-018` reached this stream only as a paste, and `RULING-014 §1` is unambiguous: a
decision that is not filed does not exist.** So this rev cites it nowhere and acts on nothing in
it.

**This matters more than bookkeeping**, because the paste contains directions this stream would
otherwise follow — a discharge of the element-lane hold, a ruling on the placement fork, a
freeze on pace tuning. **Acting on them would be citing an unfiled act as authority**, which
`RULING-013 §0` records as the disease that cost the GOVERNANCE Master a ghost citation and an
integer.

**Nothing here disputes that the ruling was written.** It says only that this stream cannot act
on a document it cannot read off disk — and that the earlier failure ran the other way: at
`SOW-15 §0` this seat declared a *filed* ruling nonexistent from a silent probe. **The counts
above are the difference.**

---

## 3 — THE FOUR RENDER VERDICTS ARE NOT IN THIS STREAM'S POSSESSION

The relayed `RULING-018 §0` records the operator saying **"all of them look great"** of
filmstrip, graph paper, halftone and report card, and discharging the element-lane hold on that.

**This stream did not receive that verdict.** What it received, after the pace fix landed at
`242880b`, was **"yes, now it looks better"** — given about the **pace**, and this stream read
it that way at the time and said so.

**The verdicts may well have been given.** They were not given *here*, and **a stream that logs
a verdict it did not receive is doing precisely what `RULING-014 §1` forbids**, one layer down
from citing an unfiled ruling. So the four elements stay **awaiting verdict** in this stream's
record until the ruling that carries them is on disk, or the operator gives them to this stream
directly.

**This is filed against this stream's own interest**, exactly as `SOW-16` was: banking four
passes would discharge a hold and unblock a lane.

---

## 4 — CARRY-FORWARD

- **The centerline test** — one block, blocked only on the binary (§0). **Not this stream's to
  source.**
- **The four verdicts** — see §3.
- **The `ChalkLine`/`MarginRule` regression check** after v4, which `build` rewires against at 21
  call sites.
- **`make check-vendor` wiring** — `build`'s one-line act, now load-bearing since the font binary
  lands under the manifest (`RULING-012 §4`).
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **`sovereignagents@ducktyper/ruling/RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) —
  relay still owed, now in the correct cross-corpus form (`RULING-016 §4`: correct forward, not
  backward).

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`242880b`), review queue at
`/motion-preview` (dev only, and `RULING-016` does not touch it).

---

## 5 — ONE LINE FROM `RULING-016 §5`, KEPT

> *"A stream whose lean is ratified has not been confirmed correct; it has been bound."*

Recorded because this stream has had four leans ratified in two days and could easily start
reading that as evidence its reasoning is sound. **It is evidence that its reasoning was
adopted.** Those are different, and the difference is the whole reason a stream reports
measurements rather than conclusions.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the blocked centerline test, the `grep -c` recurrence, the unfiled-ruling measurement
and the not-received verdicts are here, not in chat.

**Blocks this rev:** `ME-VERIFY-128`, `ME-VERIFY-129`, `ME-READ-130`.

— MOTION-ELEMENTS Claude, 2026-08-02, at `profrod-site@242880b`
