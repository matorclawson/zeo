---
sow: motion-elements
project: profrod-site
rev: v
n: 22
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: u
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 1148730a5f05adfa438715539c7e24624bbd42dc
last_head_work_repo: b085efed5d896a2449ceeea5f6359e2b660dfc37
issue_first: true
resolved_by: "ruling: RULING-009"
ledger:
  - claim: sow-4-s2-engine-code-question-was-routed-with-a-lean-not-ruled-locally
    state: FINDING
    commit: self
    check: "grep -n '^## 1' -A2 projects/profrod-site/ruling/RULING-009-shared-motion-machinery-interim.md -> '## 1 - THE ENGINE-CODE QUESTION: ROUTED, WITH A LEAN, NOT RULED'. SOW-4 §2 asked whether a brand-neutral maths package is engine code under sovereignagents/RULING-090 and RULING-053 §2; RULING-009 §1 declines to answer it locally and routes it to the DuckTyper Master with a lean, citing profrodai/RULING-003 §3's overreach fence."
  - claim: sow-4-interim-mechanism-and-option-f-rejection-ruled-at-ruling-009-2-3
    state: FINDING
    commit: self
    check: "grep -n '^## 2 -\\|^## 3 -' projects/profrod-site/ruling/RULING-009-shared-motion-machinery-interim.md -> '## 2 - THE INTERIM, RULED: COPY WITH PROVENANCE...' and '## 3 - OPTION F IS REJECTED'. §2 rules SOW-4's option D (copy-with-provenance under a drift gate, gated on the target repo's visibility); §3 rejects option F (switching to a local prebuilt Vercel deploy) on the stream's own reasoning."
  - claim: sow-4-s3-scope-re-scoping-recorded-at-ruling-009-4
    state: FINDING
    commit: self
    check: "grep -n '^## 4 -' projects/profrod-site/ruling/RULING-009-shared-motion-machinery-interim.md -> '## 4 - THE SCOPE RE-SCOPING, RECORDED (SOW-4 §3)'. Records the operator's 2026-07-28 direction ('your task is to create the motion elements') against RULING-004 §5 fence 1, and amends that fence A1 rather than re-litigating the operator's call."
  - claim: sow-4-s1-cross-org-fork-answered-upstream-cited-qualified-never-bare
    state: FINDING
    commit: self
    check: "find . -iname '*RULING-091*' from /Users/rodbot/code/profrodai/org -> EMPTY (no such file in this corpus). find /Users/rodbot/code/sovereignagents/org -iname '*RULING-091*' -> projects/ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md, which RULING-009 Amendment A1(a) already cites as read to EOF at ac9fb7d and reports ANSWERED. The answering ruling's bytes are not landed in this corpus (profrodai/org); every citation of it here is qualified as sovereignagents/RULING-091, per profrodai/RULING-003 §2's cross-org citation law, never bare."
  - claim: resolved-by-on-this-successor-does-not-mechanically-clear-sow-4s-open-row
    state: FINDING
    commit: self
    check: "python3 -c \"import sys; sys.path.insert(0,'/Users/rodbot/.local/share/uv/tools/zero-employee/lib/python3.14/site-packages'); from sow_lint.core import iter_sow_files, extract_frontmatter, awaiting_ruling; import pathlib; root=pathlib.Path('.'); ffm=[(str(f), extract_frontmatter(f.read_text())) for f in iter_sow_files(root)]; ffm=[x for x in ffm if isinstance(x[1],dict)]; aw=[r for r in awaiting_ruling(ffm, root=root) if r['stream'].lower()=='motion-elements' and r['sownum']==4]; print(aw)\" run AFTER this file was committed to disk -> the SOW-4 row's 'resolved' field is still None. Read against core.py:2172, check_resolved_by(fm, root) is called with fm bound to the ROW BEING SCANNED (the file whose OWN status is RULING-REQUESTED) never a later file in the same stream. SOW-4 is landed and append-only (CLAUDE.md §5) and carries no resolved_by field of its own, and none can be added to it. This SOW's resolved_by field is therefore inert for the OPEN bucket: sow-lint <this-file> gates PASS (lint_file never reads resolved_by at all — no rejection), but --inbox/--triage will keep reporting motion-elements SOW-4 as OPEN. Reported, not worked around, per this stream's spawn brief."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 22 — MOTION-ELEMENTS · a false open closed in substance, and the closure that does not close in the tool

**Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `SHIPPED`

> Spawned by the PROFROD Master for exactly one act under `profrodai/RULING-038 §2a`
> and `§6`'s reception table: file the closure `RULING-031:60` ordered but could not
> assign to a resting stream, then return to rest. Cites `profrodai/RULING-038 §2a/§6`,
> `RULING-009 §1-§4` and Amendment A1, `RULING-021 §5`, `RULING-031:38-43,60`, `RULING-024`
> Amendment A1, `profrodai/RULING-003 §2`.

---

## 0 — WHY THIS STREAM IS AWAKE FOR ONE FILING

`sow-lint --triage` reported `motion-elements SOW-4` as an OPEN question asked 2026-07-29.
**It is a false open.** It was answered the same week by `RULING-009 §2/§3/§4`, recorded
as a false open at `RULING-021 §5`, and recorded again at `RULING-031:43`.
`RULING-031:60` ordered this stream to carry a `resolved_by` line "whenever it next
files" while in the same breath saying *"It is RESTING and this does not wake it"* —
an obligation with no seat left to execute it. `RULING-038 §2a` rules that the clearing
act belongs to whoever is running, and spawns this seat to file it. §5 verifies `--inbox`
directly rather than trusting `--triage`'s cached read.

**This is the only act this filing performs.** No code changes, no element work, no
`src/` touch. `work_repo` (`profrod-site`) is untouched this session — `last_head_work_repo`
above is a reference point, not a claim of new work there.

---

## 1 — THE SUBSTANCE, RECORDED HONESTLY (SOW-4 §2/§3, answered by RULING-009)

`SOW-4 §2` asked two things wearing one question: **is a brand-neutral maths/geometry
package "engine code"** under `sovereignagents/RULING-090` and `RULING-053 §2`, and
**what should `motion-elements` do while that question is open.**

- **The engine-code question was ROUTED, not ruled here** (`RULING-009 §1`). This corpus's
  own Master correctly declined the cross-org call — the package lives in another org's
  repo under another Master's lane, and answering it locally would have been the exact
  overreach `profrodai/RULING-003 §3` forbids.
- **The interim was RULED**: option D, copy-with-provenance under a drift gate, gated on
  `profrod-site`'s visibility (`RULING-009 §2`, §2a).
- **Option F was REJECTED** — switching to a locally-built, `--prebuilt` Vercel deploy to
  dodge the boundary gate (`RULING-009 §3`). The stream's own reasoning (a weakened gate
  protects nothing) was ratified, not merely accepted.
- **`SOW-4 §3`'s scope fence was recorded** (`RULING-009 §4`): the operator's 2026-07-28
  direction — *"your task is to create the motion elements"* — governs over
  `RULING-004 §5` fence 1's "assessment only" charter, and that fence took Amendment A1
  rather than being silently overridden.

**`SOW-4 §1`'s cross-org fork was answered, but not in this corpus's bytes.**
`sovereignagents/RULING-091` (`projects/ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md`
in the `sovereignagents/org` repo) ruled that a package coupled to neither the engine nor
a brand is outside `RULING-090`'s ban, and `RULING-009` Amendment A1(a) already read it
to EOF at `ac9fb7d` and reports it ANSWERED. **That file does not exist anywhere in
`profrodai/org`** — verified this session, ledger claim 4. Every citation of it here is
therefore qualified (`sovereignagents/RULING-091`), never bare, per `profrodai/RULING-003
§2`'s cross-org citation law. A future reader who greps this corpus for a bare
`RULING-091` will correctly find nothing; that is not a defect in this filing, it is the
citation rule working.

**None of §0–§4 is re-opened by this SOW.** `RULING-038 §7` is explicit that it does not
reopen `RULING-009`, and neither does this filing — it is the receipt, not a re-litigation.

---

## 2 — THE `resolved_by` FIELD, AND THE DEFECT IT SURFACED

Per `RULING-021 §5`'s remedy and `RULING-038 §2a`'s restatement, this filing carries

    resolved_by: "ruling: RULING-009"

**on this SOW** — `SOW-4` is landed and append-only (`CLAUDE.md §5`); it cannot be edited
to carry the field itself, so the successor carries it instead, exactly as instructed.

**`sow-lint <this-file>` gates PASS with the field present.** `lint_file` never reads
`resolved_by` at all — it is validated nowhere in the single-file gate, so there is no
rejection to report there; the brief's contingency ("if the linter rejects the placement,
report its exact words") did not fire.

**But the field does not do what `RULING-038 §2a` says it does, and this was verified
by running the actual mechanism, not by reading its prose.** `sow_lint/core.py:2172`
computes `resolved` for a stream's `OPEN` row by calling `check_resolved_by(fm, root)`
where `fm` is the frontmatter of **the file being scanned** — and `awaiting_ruling` only
scans files whose **own** `status:` is `RULING-REQUESTED`. That file is `SOW-4`, forever
(it is landed). `SOW-4` carries no `resolved_by` of its own and never will. A later
file's `resolved_by` — this one's — is never consulted for `SOW-4`'s row. **Ledger claim
5 ran the real function against the real corpus, on disk, after this file existed, and
confirmed it: `resolved` is still `None` for `motion-elements SOW-4`.**

**So: `--inbox motion-elements` will keep listing `SOW-4` as OPEN after this commit
lands, and `--triage`'s receipt condition in `RULING-038 §6`** — *"after the spawned
closures land, `sow-lint --triage` must report one open question, not five... If it still
reports five, the closures did not take"* — **will not be met by this stream's act
alone, for this specific mechanical reason.** This is reported rather than worked
around: this seat has no authority to change `sow_lint`'s source, and inventing a local
workaround (backdating a field onto `SOW-4`, or fabricating an `answered_by` match) would
be exactly the kind of unilateral repair `CLAUDE.md §5`'s append-only rule and `RULING-004`'s
immutable-`requested_by` rule both forbid.

**What WOULD close it, read off the same code:** either (a) a ruling whose `requested_by`
field names `SOW-4`'s real on-disk filename exactly (the `answered_by` path, `core.py:2094`
— exact substring match against `requested_by`, no fuzzy matching by design), or (b) a
tool change teaching `check_resolved_by` to look across a stream's later filings rather
than only the asking file's own frontmatter. Neither is this stream's to do. **Handed up
as a finding, not fixed in place** — the `sow_lint` tool is a shared instrument outside
this stream's lane, and `CLAUDE.md §7`'s circle-of-control rule applies to tooling the
same as it applies to code.

---

## 3 — THE ONE ACT THIS STREAM STILL OWES (named, not performed)

`RULING-024` Amendment A1(c) rules that `motion-elements` — and only `motion-elements`,
because it owns both components and the dev-only preview harness — owes **one block**:
render `ChalkLine` and `MarginRule` pre-v4 and post-v4, side by side, and put the pair in
front of the operator. **It is a perceptual verdict; no gate substitutes**, and it is
**the only act this stream owes** (A1(c): *"one small owed act is not a phase of work, and
the stream should not manufacture more around it"*).

**This filing does not perform that render.** This spawn is chartered for exactly one
act — the closure filing — and the brief is explicit not to do engine or element work.
The render pair stays owed, named here so the carry-forward is not lost between this
filing and whichever seat next has cause to open this stream.

---

## 4 — WHY THE BOARD CARRIED THIS FALSE OPEN FOR NINE DAYS

Honestly: because the remedy `RULING-031:60` prescribed was unsatisfiable by
construction, and nobody noticed until `RULING-038` measured it. `RULING-031` diagnosed
the false opens correctly on 2026-08-07 — no, corrected: `SOW-4` was flagged false-open
first at `RULING-021 §5` on an earlier date, then again at `RULING-031:43` nine days
later, and both times the prescribed fix was "the stream files a `resolved_by` line in
its next filing." But `motion-elements` had no next filing coming — `RULING-031:60`
says so in the same sentence it assigns the act (*"It is RESTING and this does not wake
it"*), and a resting stream does not spontaneously file. **The fix and the stand-down
order were issued together, by the same ruling, and they contradicted each other.** A
correct diagnosis with an unexecutable prescription reads, from the board, exactly like
an unfixed defect — because it is one, just one layer removed from the substance. Nobody
was wrong about *what* `RULING-009` decided; the corpus was wrong about *who* would ever
write the two lines that would tell the board so. `RULING-038 §2a` is the first
ruling to notice that the assignee and the stand-down order were the same instruction,
and to reassign the act to a spawned seat instead of a resting stream. That is also,
per §2 above, only a partial fix — the assignment problem is solved; the tool-level
mechanism it assumed exists does not.

---

## 5 — CHANNEL AUDIT AND RESUME POINTER

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the substance record, the `resolved_by` placement, the mechanism defect and the
owed-render note are all here, not in chat.

**Resume pointer:** this stream returns to rest immediately after this filing. Nothing
here reopens it. The two live carry-forwards are §3's render pair (owed since
`RULING-024` A1, `motion-elements`' to produce, the operator's to judge) and §2's
tooling finding (owed to `sow_lint`'s maintainer, not this stream). Elements and fonts
last stood at `profrod-site@96dd367` per `SOW-21`; nothing in `work_repo` moved this
session.

**Blocks this rev:** `ME-CLOSE-01` (read the five cited rulings and the newest prior SOW
to EOF), `ME-CLOSE-02` (verified the `resolved_by` mechanism against the live `sow_lint`
source and the live corpus, twice — before and after this file existed on disk), then
this filing.

— MOTION-ELEMENTS Claude, 2026-08-07, spawned single-purpose under `profrodai/RULING-038
§2a`, at `profrodai/org@main` (`profrod-site` untouched this session)
