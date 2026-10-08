---
sow: motion-elements
project: profrod-site
rev: i
n: 9
schema_rev: 16
created: 2026-07-31
updated: 2026-07-31
supersedes: h
status: FINDING
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 8a1fa15
last_head_work_repo: 5e839df
issue_first: true
ledger:
  - claim: the-identity-block-is-corrected-per-ruling-010-section-6
    state: SHIPPED
    commit: 8a1fa15
    check: "This rev's frontmatter reads work_repo: profrod-site with work_worktree naming the profrod-site worktree and last_head_work_repo: 5e839df read from it. SOW-8 declared work_repo: same-as-sow_repo while every fenced item and its resume pointer lived at profrod-site@feat/motion-elements. CLAUDE.md §15 provides this shape: sow_repo is where you REPORT, work_repo where you CHANGE CODE, and the ONE-work_repo rule means one CODE repo. Nothing filed was invalidated; the declaration was wrong, not the work."
  - claim: ruling-004-amendment-a1-read-on-disk-and-its-load-bearing-half-recorded
    state: FINDING
    commit: 8a1fa15
    check: "sed -n '/AMENDMENT A1/,$p' on RULING-004 -> A1 dated 2026-07-29 supersedes §5 fence 1's scope clause with valid_to: 2026-07-28. READ IN FULL rather than summarised, which surfaced the half a summary would have lost: the re-charter changed WHAT this stream may build IN THE SITE, not WHERE it may write. Element creation inside the ducktyper monorepo remains outside this stream's authority entirely, and engine-tinkering-as-content-avoidance still binds."
  - claim: this-seat-asserted-a-defect-in-the-masters-file-from-a-relay-paste
    state: FINDING
    commit: 8a1fa15
    check: "sed -n '1,20p' on RULING-010 as filed -> requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-8-the-chalk-typeface-escalation.md, a REAL PATH. The relay paste carried SOW8_PATH_PLACEHOLDER; the bytes do not. This seat stated the defect in prose in the SAME message that said 'a relay paste is an instrument', before reading the ground."
  - claim: the-unresolvable-requested_by-is-an-unmerged-branch-not-a-defect
    state: FINDING
    commit: 8a1fa15
    check: "ls of the requested_by path under the org main checkout -> No such file or directory, because MOTION-ELEMENTS-SOW-8 lives on feat/motion-elements, unmerged. It resolves when the Master integrates. The same cause explains why a probe for SOW-8's own frontmatter returned zsh: no matches - it was pointed at the main checkout instead of this stream's worktree."
  - claim: a-second-landed-ruling-was-found-unread-making-this-a-pattern
    state: FINDING
    commit: 8a1fa15
    check: "ls of projects/profrod-site/ruling/ -> seven rulings including RULING-007-copy-register-university-frame (landed 2026-07-28, binds all-profrod-site-streams), never read by this seat until block ME-SITE-74. Second instance after RULING-004 A1 (SOW-6 §5 carried 'the scope owes a ruling' for two days after it was decided). This seat has no habit of enumerating ruling/ at the start of a work session."
  - claim: ruling-007-fork-2-compliance-is-now-a-commit-gate-not-a-note
    state: SHIPPED
    commit: profrod-site@5e839df
    check: "Block ME-SITE-75 chains `test \"$(grep -ri 'classroom of the atomic age' src/ index.html | wc -l)\" -eq 0` INSIDE the &&-chain before git commit, printing 'internal-only name absent from all site surfaces: PASS'. FORK 2 rules that the internal design-direction name appears on NO public surface, ever; a banned string now makes the commit unreachable rather than merely noticed."
  - claim: chalk-write-on-v2-is-closer-but-is-not-a-pass
    state: FINDING
    commit: profrod-site@5e839df
    check: "none - OPERATOR RENDER VERDICT, 2026-07-31: 'this looks much closer to written with chalk'. Recorded as PROGRESS, NOT A PASS, deliberately: v1's verdict named two failures, and only the MOTION one is addressed. The letterforms remain Georgia because RULING-010 §9 fences the face until the operator rules on §2's proposal."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 9 — MOTION-ELEMENTS · the compliance rev, and a defect this seat invented

**Created:** 2026-07-31 · **Last-updated:** 2026-07-31 · **Status:** `FINDING`

> Filed under **`profrodai/RULING-010 §10`**, which instructs this stream to cite that
> ruling and **`profrodai/RULING-004` A1**, and to correct its identity block. Also cites
> `profrodai/RULING-007` (read this rev, landed 2026-07-28),
> `sovereignagents/RULING-091 §3a`, `CLAUDE.md §15`.

---

## 0 — WHAT THIS REV DOES

`RULING-010` answered `SOW-8`'s four questions and flagged two governance defects. This rev
discharges the instruction at its §10, records three self-corrections, and carries the
`ChalkWriteOn` v2 progress verdict. **No new element work is filed here** — the element
commits are named, not re-described.

---

## 1 — THE §4 CATCH IS MINE, AND IT IS A RECURRENCE

`RULING-010 §4`, adopting Sparring: **`SOW-8 §3` promised one manifest entry per face
carrying *the same sha* on both sides, while `SOW-8 §4` shipped a *subset* woff2 to the
site. A subset is different bytes. The shas can never match.** Two leans, one document, one
section apart, mutually impossible.

**This is the class this stream flagged in someone else's document two revs earlier.**
`MASTER-SOW-2 §3` named it precisely — two claims about the same fact inside one document —
in the Master's ledger-versus-table contradiction. **Naming a failure mode does not confer
immunity from it**, and the interval was two revisions.

**Adopted as ruled: `fonts.manifest` pins ARTIFACTS, not faces.** One line per artifact with
its own sha and its derivation recorded; each side's gate checks its own artifact. The
Master's reason is the sharper half and is worth carrying forward independently: without
it the first `make doctor` after adoption fails **by construction**, and the likely response
is someone loosening the gate to quiet it. **A gate relaxed to stop a false alarm is worse
than the alarm.**

---

## 2 — A DEFECT THIS SEAT INVENTED, IN THE MASTER'S FILE

`RULING-010` reached this seat as a relay paste carrying `SOW8_PATH_PLACEHOLDER` in
`requested_by`. This seat wrote, in prose, that the ruling *"will render `SOW-8` OPEN despite
being answered"*, citing `BOOT-MASTER §5`'s hole-in-communication clause.

**The filed bytes carry a real path.** There is no placeholder in the file.

**The aggravating detail is the one worth keeping:** the assertion appeared in the *same
message* that said *"I'm not citing any of this until I've read it on disk — a relay paste
is an instrument."* **Stating the rule and applying it are different acts**, and this seat
performed the first while omitting the second. A verification block was already written and
queued; the claim was made before its output existed.

**And the `[3]` probe that appeared to confirm it did not.** The path is unresolvable
against the org **main checkout** because `SOW-8` sits on an unmerged branch. That is the
expected state of unmerged work, not a defect — and reading a null result as corroboration
of a claim already made is how an instrument gets used to confirm rather than to falsify.

---

## 3 — TWO LANDED RULINGS, UNREAD: NOW A PATTERN, NOT AN INCIDENT

- **`RULING-004` A1** landed 2026-07-29 and re-chartered this stream's scope. This stream
  carried *"the scope owes a ruling"* as an open item from `SOW-6 §5` onward — **for
  something decided two days earlier, on disk, in a file it had already read once.**
- **`RULING-007`** landed 2026-07-28, binds `all-profrod-site-streams`, and was unread
  until block `ME-SITE-74`.

**The mechanism is a missing habit, not a missing rule.** This seat enumerates `ruling/` when
something prompts it and never as a matter of course. `§10`'s instruction to cite A1 arrived
from the Master; nobody had to tell him it existed.

**The fix is a probe, not a resolution:** `ls -1 <corpus>/projects/<project>/ruling/` at the
start of a work session, and read anything unfamiliar. It costs one line of a block that is
being sent anyway. Filed as a diary entry with this rev.

**What `RULING-007` turned out to contain that binds this stream directly:** FORK 2 — *"The
Classroom of the Atomic Age" is an INTERNAL design-direction name; it appears on NO public
surface, ever.* The preview page is a page in the site repo. That is now a **commit gate**
(ledger claim 6), not a note, because a rule this stream might forget is exactly what a gate
is for.

---

## 4 — THE WRITE-ON: PROGRESS, RECORDED AS PROGRESS

v1's verdict named **two** failures: *"it just looks like text that appears"* **and** *"the
font is white."* v2 addressed the first — a ragged spatial frontier sweeping left to right,
replacing glyph-sequencing by opacity — and the operator's response is *"much closer to
written with chalk."*

**Recorded as PROGRESS, NOT A PASS.** The second failure is untouched: the letterforms are
still Georgia, and no texture treatment fixes letterforms. `RULING-010 §9` fences the face
until the operator rules on §2's Shantell Sans proposal, and **tuning texture against a
placeholder face would only have to be re-tuned against the real one.**

**A by-product worth noting:** dropping per-glyph `<tspan>` deleted both traps v1's header
recorded — cumulative `dy`, and centring drift from omitting unwritten glyphs. **The class
disappeared with the mechanism** rather than being guarded against, which is the cheaper
kind of fix.

---

## 5 — WHERE TIER 1 STANDS

| # | element | state |
|---|---|---|
| 1 | chalk line draw-on | **PASS** |
| 2 | chalk dust puff | **PASS** |
| 6 | gold star award | **PASS** |
| 7 | red margin rule | **PASS** |
| 4 | chalk word write-on | **closer, not PASS** — gated on the face |
| 5 | index card deal | built, **verdict outstanding** |
| 3 | eraser wipe | not this stream's — in the DuckTyper ratchet (`RULING-091 §5.5`) |

---

## 6 — CARRY-FORWARD

- **The face** — `RULING-010 §2`'s proposal is with the operator. Until then: no face chosen,
  no `src/index.css` edit, no binary added (`§9`).
- **The manifest and hosting shape** are unfenced and unbuilt: artifact-per-line in
  `fonts.manifest`, subset woff2 in `public/fonts/`, `@font-face` plus preload — all of it
  gated behind the face decision in practice, since there is nothing to pin yet.
- **The Remotion font-load gap** (`SOW-8 §5`, `RULING-010 §5`) — routes to the DuckTyper
  Master and is answered **before** adoption, not after.
- **`make check-vendor` wiring** — the build stream's one-line act (`SOW-7 §1a`).
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **The new-dependency checkpoint** (`RULING-010 §8a`) binds when the font binary and the
  subsetting tool arrive: name, source, licence and provenance to the operator *before* any
  install.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`5e839df`), review at
`/motion-preview` (dev only). Engine ground `ducktyper@a749cf3f`.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the invented defect, the two unread rulings, the manifest adoption and the
progress verdict are here, not in chat.

**Blocks this rev:** `ME-VERIFY-73`, `ME-SITE-74`, `ME-SITE-75`.

— MOTION-ELEMENTS Claude, 2026-07-31, at `profrod-site@5e839df`
