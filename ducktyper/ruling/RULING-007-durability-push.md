---
ruling: 007
title: "Standing durability-push clearance - a stream's own branch goes to origin at every committed pause"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-07-15 (fleet work-loss risk; SOW-13 class, four instances in one day)
created: 2026-07-15
updated: 2026-07-15
landing_commit: f606cb7
binds: [all-streams, master]
genre: ruling
---

# RULING-007 — durability pushes are standing-cleared; merge pushes are not

**The problem (paid, four times in one session):** streams read §4's "never push without
Master" as covering their own feature branches, leaving committed work stranded on one
machine: the SOW-13 record loss; DOCS-SORT SOW-59 found untracked on disk (rescue-committed
5a823f0); platform main sitting at ⇡1 unpushed (the skill sync, F9); ARCH-SEP's branch at ⇡2+
through a full working day. A commit that exists on one laptop is one hardware failure from
gone. The org cannot afford losing work; ceremony that creates loss risk is a bug.

**The rule, split cleanly in two:**
1. **DURABILITY PUSH — standing clearance, and a duty.** Every stream pushes ITS OWN feature
   branch to origin at every committed pause: `git push -u origin <its-branch>` (plain push
   thereafter). No Master round-trip. This extends §SOW-COMMIT (Rev 11) from "commit your own
   SOWs immediately" to "and push them; and push your branch." A committed pause that ends
   without a push is a filing violation of the same class as an uncommitted SOW.
2. **MERGE / TRUNK PUSH — unchanged, Master-gated.** Merging to main, pushing main, rebasing
   a shared base, force-pushing anything: these still require Master's word. Force-with-lease
   on a stream's OWN branch after a Master-cleared rebase carries implicit clearance
   (RULING-006's batched-push shape is the worked example).

**Mechanics that ride along:**
- The §15 `last_head_*` tripwire remains the resume check; from this ruling on, a SOW filed at
  a pause states its branch's push state honestly (the tripwire verifies it).
- Worktree prompt-glyph tells (⇡N, untracked SOWs) are treated by every stream as a durability
  alarm, not decoration.
- Master runs a FLEET DURABILITY AUDIT at every session close: enumerate all branches' upstream
  drift, stashes, and untracked chain files across sows/platform/sow-lint; push or rescue
  anything stranded. The audit block is standing practice (first run: MASTER-DURAB-41).
- held/* branches are already origin-backed (verified 2026-07-15); the held-branch policy
  recorded in MASTER-SESSION-RECORD-2026-07-14b addendum 2 takes the next NNN when formalized.

**Why this is safe:** a pushed feature branch changes nothing about what lands on main — the
merge gate is untouched. It only changes where the work lives: on origin, where a dead laptop,
a wrong checkout, or a cleanup pass cannot erase the only copy.

---
**AMENDMENT 2026-07-15 (MASTER-DURAB-43 outcome — a correction and the proof):** the first fleet audit found held/ls-notation was NOT on origin — the SOLE CUSTODIAN of the notation-narrator work existed on one laptop, despite its own SOW recording the rename as pushed. Masters addendum-2 claim that held branches were origin-backed was a PARTIAL verification generalized (wp-pattern refs only) — owned as an instrument-vs-ground miss. Rescue executed: all held/ branches pushed with tracking, both stashes preserved as backup/ refs, all stranded feature commits pushed. Fleet state at close: zero stranded work, every branch tracked. This ruling paid for itself on its first audit.
