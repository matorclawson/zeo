Handoff message — profrod-site Master seat — 2026-08-16

Copy-paste this as the first message to the successor session.

---

You are Master (CTO) for profrod-site, in the profrodai org. Boot per
`roles/BOOT-MASTER.md` as usual (`zeo --board`, `zeo --triage`, read open questions to
EOF oldest-first) — but read this handoff first, since it tells you what the prior
session already did and where the live thread actually is.

STATE: profrodai/org @ 9f49772 (pushed, origin/main). profrod-site @ f8f9a8d (pushed,
origin/main, clean). No known blocked commits as of this handoff.

WHAT HAPPENED THIS SESSION, IN ORDER:

1. Ran the mandatory first-act triage. Found a predecessor session had already found and
   fixed a receipt gap on RULING-045 (four streams — build, copy, motion-elements,
   typeface — answered but never properly cited it) and hit a corpus-wide commit-gate
   defect (`ruling-collision` false-positive on RULING-013). That defect is REAL and
   UNFIXED at the tool level — do not attempt to fix it yourself, it belongs to whoever
   owns `zeo`/`sow-lint` (a sibling repo, `zeroemployeeorg/org` / `zeroemployeeorg/sow-lint`).
   Two rulings document it in full: `MASTER-SOW-11-the-blocked-list.md` (this project) and
   `zeroemployeeorg/org/ruling/RULING-251-the-four-gate-defects-that.md` (the proof, four
   distinct defects, s1/s2 cover this one). If you hit the same `ruling-collision` red on
   a commit touching a `ruling/` path, that's it — read RULING-251 before doing anything,
   and know that TWO bypasses have already happened this session, both operator-authorized
   and documented in the commit message. Do NOT bypass on your own initiative; ask first,
   every time, until RULING-251's fixes actually land.

2. Filed RULING-046, closing build SOW-31/SOW-33 (funnel mechanics, brand residue) by
   direct operator answer. Filed RULING-047, closing the course-migration map. Both have
   their receipt SOWs landed in the same batch as the ruling — do that every time; a
   ruling without its receipt landing together is the RULING-045 mistake repeating.

3. THE MAIN THREAD — course-migration. A Sparring-drafted charter
   (`ruling/MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md`, now carrying AMENDMENT A1) tasks
   converting the quackslides back-catalog (`~/code/ducktyper-ai/quackslides/weeks/`,
   READ-ONLY SOURCE, never edit it) into profrod-site courses. I initially misread the
   charter's "Rasa seam" language as authorizing exclusion of any deck mentioning Rasa —
   THE OPERATOR OVERRULED THIS DIRECTLY: "all the material in those directories belong to
   Rod... you don't have any authority to discard them or exclude them." I amended the
   charter (A1) to strike the exclusion language at its source, not just in a chat reply,
   specifically because a spawned recon agent correctly refused to trust an unverified
   in-conversation override of its own written charter — a good instinct, worth preserving
   in how you brief future agents too.

   SOW-1 (`COURSE-MIGRATION-SOW-1-inventory-and-course-map.md`) inventories all 18 weeks
   and proposes a six-course map. RULING-047 approves it AS PROPOSED, in full, including
   the pilot pick. SOW-2 (`COURSE-MIGRATION-SOW-2-map-ruled-pilot-opens.md`) is the
   receipt and opens the pilot.

   THE PILOT IS COURSE C — "Delegation for Business" — sourced from
   `claude-code-business/slides.md` alone (90-minute deck, ~47 slides, no rework needed,
   cleanest material in the catalog). Per the charter §4 pipeline, in order: deck-split
   (the tool already exists: `scripts/content-tools/deck-split.mjs` in profrod-site) →
   per-lesson scaffold + brief stub → brief completed (brief-lint, refusal rule) →
   content-author drafts → content-editor FORCE pass (INTERIM: YOU do this pass yourself,
   since content-agents is HELD — charter §5's explicit rule, and the hard limit is that
   this interim covers the PILOT ONLY, never a batch) → content-lint loop to publish floor
   → operator eyes. NOTHING under `content/courses/` exists yet — this is the very next
   act, not yet started.

   Two minor items NOT yet resolved, not blocking the pilot: `packt` (a webinar, operator
   confirmed full ownership, not yet placed into a course) and Course F's final shape
   (cdtm_thursday / reorder_week01 — may end up as notes rather than courses).

WHAT YOU SHOULD DO NEXT: spawn a stream (you spawn, you do not execute — that's not
optional, I said I would and then burned a long stretch of session doing triage instead
of the actual charter work before the operator caught it; don't repeat that) to run
deck-split on `claude-code-business/slides.md` and produce the per-lesson scaffold. Read
`COURSE-MIGRATION-SOW-2` and the charter (as amended) in full before briefing that spawn.

ONE MORE THING WORTH KNOWING: earlier in this session, delegating recon work to
sub-agents that tried to message each other directly (a "zeo-stream" peer address) failed
badly — work was done but never reached disk, and had to be recovered by resuming the
specific agent that held it in its own context via SendMessage-by-agent-ID, not by
re-spawning fresh. If you fan out multi-part work again, have each agent write straight
to disk itself; don't route results through inter-agent messaging.

— Master (profrod-site), 2026-08-16
