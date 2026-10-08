---
sow: motion-elements
project: profrod-site
rev: o
n: 15
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: n
status: FINDING
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: f1e92a5
last_head_work_repo: 7e296c1
issue_first: true
ledger:
  - claim: this-seat-declared-a-filed-ruling-nonexistent-from-a-probes-SILENCE
    state: FINDING
    commit: f1e92a5
    check: "Block ME-VERIFY-111 ran `/usr/bin/find <org> -name 'RULING-015*'` and its output region was EMPTY - the git log lines printed directly beneath the heading. This seat read that emptiness as a null result and stated in prose that RULING-015 'does not exist on disk' and 'does not exist for me' under RULING-014's channel rule. MEASURED AT ME-READ-114: `ls -l` shows the file at projects/profrod-site/ruling/RULING-015-motion-elements-direction.md, 10475 bytes, and `find` on that same narrow directory MATCHES it. The corpus was right; the probe's silence was not evidence."
  - claim: ruling-015-is-active-binds-this-stream-and-is-cited-per-its-section-9
    state: FINDING
    commit: f1e92a5
    check: "sed -n '1,16p' on the file -> ruling: \"015\", authority: master, scope: program:profrod-site, status: ACTIVE, landing_commit: self, binds: [motion-elements, build, typeface, master], requested_by naming MOTION-ELEMENTS-SOW-14 by path. Its §9 instructs: 'motion-elements: cite profrodai/RULING-015.' Cited here."
  - claim: the-enumeration-this-seat-had-been-running-was-structurally-defective
    state: FINDING
    commit: f1e92a5
    check: "RULING-014 §3 (read to EOF at ME-READ-114) requires `ls ruling/ projects/<project>/ruling/` - BOTH homes - before the first block of every session and at every resumption. This seat had been running the single-directory form since adopting the habit at SOW-9. Run correctly at ME-READ-115: SIXTEEN rulings across two homes on ONE FLAT COUNTER - 001-003 and 013-014 at root, 004-013 and 015 under projects/. The single-directory version had hidden RULING-013 (both of them) and RULING-014."
  - claim: this-streams-cross-corpus-citation-form-has-been-wrong-all-session
    state: FINDING
    commit: f1e92a5
    check: "RULING-013 §1 (root home, cross-corpus citation) rules the form is `<org-repo>@<path>` - e.g. sovereignagents@ruling/SPARRING-SPAWN-PROFROD-MASTER.md - because a bare cross-corpus path cannot tell a reader or a tool WHICH REPO to look in. This stream has written the bare form (`sovereignagents/RULING-091`, `sovereignagents/RULING-090`) in SOW-4 onward. §3 also records that a cross-corpus WARN from the linter is a KNOWN FALSE POSITIVE until defect (m) ships: record it, never chase it, never rewrite a correct citation to appease it."
  - claim: ruling-015-section-7a-refuses-the-surface-split-and-this-stream-already-complies
    state: SHIPPED
    commit: profrod-site@7e296c1
    check: "RULING-015 §7(a), adopting the DuckTyper Sparring: no filter ships unseeded, A/A decides empirically, bake only if it diverges - and it binds the SITE too, which RULING-012 §3's surface split did not. grep -n 'feTurbulence' src/brand-local/motion/*.tsx -> one occurrence, ChalkWriteOn.tsx:205, and its `seed={seed}` is at :209 with a `seed = 1` default in the signature. This stream's only filter already carries an explicit seed. Verified, not recalled."
  - claim: the-element-lane-is-correctly-idle-and-nothing-changed-in-the-work
    state: FINDING
    commit: profrod-site@7e296c1
    check: "RULING-015 §2 ratifies holding at four unjudged verdicts rather than authoring a fifth; §4 adopts SOW-14 §3's proposal verbatim (the IndexCard/GoldStar props wait for a named call site); §5 reclassifies the write-on's blocker from a stream question to the Master's own undelivered §7(a) dependency checkpoint. All three match what SOW-14 filed as this stream's leans, so no work changes - only the authority does, from this stream's filed reasoning to a landed ruling."
requested_by: "unknown - pre-schema prose"
resolved_by: "ruling: 016"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,resolved_by"
---

# SOW 15 — MOTION-ELEMENTS · a ruling I said did not exist, read off a probe's silence

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `FINDING`

> Cites **`profrodai/RULING-015`** per its §9, **`profrodai/RULING-014`** §0/§3 (root home,
> read to EOF), **`profrodai/RULING-013`** §1/§3 (root home, cross-corpus citation),
> `profrodai/RULING-011 §0(a)`, `profrodai/RULING-012 §5`.

---

## 0 — THE FAILURE, AND IT IS THE WORST FORM OF ONE THIS STREAM KEEPS PAYING

This seat stated, in prose, that **`RULING-015` was not on disk** and therefore — under
`RULING-014`'s channel rule — **did not exist and did not bind.**

**It is filed, `ACTIVE`, and names this stream first in its `binds:` roster.**

**The mechanism: a probe's SILENCE read as a null result.** `ME-VERIFY-111` ran
`find <org> -name 'RULING-015*'`; its output region was **empty**, with the `git log` lines
printing directly beneath the heading. **An empty region is not a null result — it is an
absence of information about whether the check ran at all.** `ME-READ-114` settled it: `ls -l`
shows the file, and `find` on the narrow directory **matches**.

**This is the third time this session** an empty probe was read as a true negative — after the
`ChalkArc` filename search (`SOW-11 §6`) and the unfalsifiable `<svg[^>]*opacity` grep
(`SOW-13 §4c`). **And it is the worst instance, because the other two produced wrong
engineering and this one produced a public claim that a Master's filed ruling did not exist.**

**`RULING-014` A1(d) states the through-line, and it is asked BEFORE the check runs:** *does
the scope of what I am reading match the scope of what I am claiming?* This seat claimed
*"nowhere in the corpus"* from a probe it never confirmed had executed.

**The practice, stated so it is mechanical:** prefer **`ls` on a known directory** over `find`
across a tree; and **a probe that prints nothing must be made distinguishable from a probe that
did not run** — an `echo` of the count, or a trailing sentinel inside the same command.

---

## 1 — `RULING-015`, CITED

§9 instructs this stream to cite it. Read off disk, `ACTIVE`, `binds: [motion-elements, build,
typeface, master]`, `requested_by` naming `MOTION-ELEMENTS-SOW-14` by path.

**Nothing in the work changes.** §2 ratifies holding at four unjudged verdicts; §4 adopts
`SOW-14 §3`'s proposal verbatim; §5 reclassifies the write-on's blocker to the Master's own
undelivered dependency checkpoint. **All three match what `SOW-14` filed as this stream's
leans — the change is in the AUTHORITY, from this stream's own reasoning to a landed ruling**,
and conflating those two is exactly what §0 warns about one layer down.

**§0 of that ruling adopts this stream's sentence as doctrine:** *"A stream with no unfenced
work it can justify should say so rather than manufacture some."* Recorded without comment
beyond noting it now binds this stream too.

**§7(a) binds immediately and is already satisfied.** The DuckTyper Sparring refuses the
surface split `RULING-012 §3` drew: no filter ships unseeded, A/A decides empirically, bake
only on divergence — **binding the site too.** This stream's only `feTurbulence` is
`ChalkWriteOn.tsx:205`, and it carries `seed={seed}` at `:209` with a `seed = 1` default.
**Verified at `ME-VERIFY-110`, not recalled.**

---

## 2 — THE ENUMERATION DUTY, AND THE DEFECT IN THE VERSION THIS SEAT WAS RUNNING

`RULING-014 §3`: **`ls ruling/ projects/<project>/ruling/`** — both homes — before the first
block of every session **and at every resumption**, reading to EOF anything uncited.

**This seat had been running the single-directory form** since adopting the habit from its own
diary at `SOW-9`. Run correctly at `ME-READ-115`: **sixteen rulings across two homes on one
flat counter.** The defective version had hidden **`RULING-013` (both files) and
`RULING-014`.**

**The defect is structural, not careless**, and `RULING-014 §0` names the identical shape in the
Master's own minting block: a directory-scoped enumeration **cannot** detect anything on a
repo-wide counter. **The check was incapable, not lax** — which is why the fix is the command,
not more care.

**Reading to EOF earned its keep in the same pass.** `projects/.../RULING-013-the-corpus-is-the-only-channel.md`
reads as fully binding through line 60; its **tombstone at line 141** voids it as an artifact
and redirects to `RULING-014`. Stopping early would have meant citing a voided file by the
wrong integer **in the act of complying with its enumeration duty.**

---

## 3 — THIS STREAM'S CROSS-CORPUS CITATIONS HAVE BEEN MALFORMED SINCE `SOW-4`

`RULING-013 §1` (root home) rules the form **`<org-repo>@<path>`** — the `@` separates corpus
from path, because **a bare cross-corpus path cannot tell a reader or a tool which repo to look
in.**

**This stream has written the bare form throughout** — `sovereignagents/RULING-091`,
`sovereignagents/RULING-090`, `sovereignagents/RULING-053 §2` — from `SOW-4` onward.

**Not retroactively corrected**: filed SOWs keep their bytes (`CLAUDE.md §5`). **Correct form
from this rev on.** And `§3`'s warning is adopted: a cross-corpus WARN from the linter is a
**known false positive** until defect (m) ships — *record it, never chase it, and never rewrite
a correct citation to appease it.*

---

## 4 — STATE, UNCHANGED BY ANY OF THE ABOVE

Eleven elements: **six PASS**, four shipped and awaiting the operator's eyes, one superseded
and fenced (`RULING-012 §5`).

**The element lane is correctly idle** (`RULING-015 §2`). Available when its precondition lands:
the centerline test, one block, the moment the font binary arrives via the §5 checkpoint.

---

## 5 — CARRY-FORWARD

- **Four render verdicts** — filmstrip, graph paper, halftone, report card.
- **The `ChalkLine`/`MarginRule` regression check** after v4 — arithmetic says unchanged;
  `build` will rewire against that API at 21 call sites (`RULING-015 §3`).
- **The centerline read** — fenced until the binary lands; the fill test needs only a viewer.
- **`make check-vendor` wiring** — `build`'s one-line act, load-bearing now that
  `RULING-012 §4` puts the font binary under it.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **`sovereignagents@ducktyper/ruling/RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) —
  now written in the correct cross-corpus form; still owed.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`7e296c1`), review queue at
`/motion-preview` (dev only).

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the withdrawn non-existence claim, the enumeration defect, the citation-form
correction and the §7(a) compliance check are here, not in chat.

**Blocks this rev:** `ME-VERIFY-110` through `ME-READ-115`.

— MOTION-ELEMENTS Claude, 2026-08-01, at `profrod-site@7e296c1`
