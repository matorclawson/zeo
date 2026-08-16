---
sow: research
project: quackresearch
rev: b
n: 14
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: STALE
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 9de6329
last_head_work_repo: 9de6329
issue_first: true
carry_forward:
  - "The Path A / Path B Gmail acquire-shape decision (research-SOW-7-findings-lane-2-gmail.md:39-41, deferred at research-SOW-2-act1-findings-synthesis-and-unblock-path.md:54 'chooses once Blocker 4 is decided') was never made anywhere in this chain"
  - "ANTHROPIC_API_KEY was never confirmed provisioned (flagged as the last precondition at research-SOW-2-act1-findings-synthesis-and-unblock-path.md:74 and research-SOW-6-findings-lane-1-llms.md:92); no later file confirms a live LLM completion ever ran"
  - "The hand-authored first-HUD instance (research-SOW-5-quackresearch-build-and-investigation.md:104, restated research-SOW-4-...-rev2-...md:249, 'do not let building the tool displace shipping the first HUD by hand' research-SOW-2-act1-findings-synthesis-and-unblock-path.md:83) is never mentioned again after research-SOW-9; no file confirms it was ever produced"
  - "research-SOW-11-fs-refactor-intent-chad-interviews-rev1.md's three 'MASTER RULING' labels (R-1/R-2/R-3, lines 50/53/56) are informal in-document decision labels grounded in nine AI reconstructions of Chad's intent (line 9, 'EVERY respondent stated they had no original PR notes or December working memory'), not routed RULING-NNN documents — no ruling/ dir exists under projects/quackresearch/"
  - "_is_file_locked returning False (research-SOW-11-...md:57) is the one item the chain itself flags 'ASK MASTER before touching' and never resolves — the chain ends before that question is asked"
  - "The core/fs migration blocker this chain deferred (research-SOW-2-...md:26,70,73; research-SOW-8-findings-lane-3-pandoc.md:71) WAS picked up elsewhere: projects/quackverse/sow/track-a/SOW-TrackA-core-fs-completion-Rev1.md:8 names this stream's own quack_core-fs-Vision-Invariants-Brief.md (research-SOW-12) and Act1-Findings-Synthesis (research-SOW-2) as its BINDING BRIEF, and that Track-A chain plus successor quackverse fs streams show SHIPPED/HANDOVER on the board through 2026-08-16 — but this fact is never recorded anywhere inside this stream's own chain"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep research → expect a numeric LATEST and a RESTING status for the research stream, not absence from the board"
    gate: "none — board-visibility finding, not a code gate; verified by zeo --board, not make verify"
---

# STUB — research (quackresearch), board-visible (RULING-241)

The chain is a 12-file, pre-schema investigation arc: a two-rev build spec chartering five
parallel investigation lanes (LLMs, Gmail, Pandoc, tool-authoring/runner, install/packaging), a
synthesis that found four blockers collapsing to one shared `core/fs` migration seam, a guardrail
brief for finishing that migration, and a nine-interview reconstruction of the original engineer's
intent that banked three informal "rulings" for a different project's stream to execute. True
birth order (established from content cross-reference — 11 of 12 files share one bulk git
add-commit with no ordering signal) is **5, 4, 10, 1, 6, 7, 8, 9, 2, 12, 3, 11**.

Status is **STALE**, not CLOSEOUT or HELD: the chain's actual charter — build the QuackResearch
tool and ship one hand-authored `DailyHudContent` instance, explicitly designed to proceed in
*parallel with* the fs investigation so it would never be blocked by it — is never confirmed done,
never confirmed started, and simply stops being mentioned after the third lane-findings document.
The chain's last word (2026-07-09, over five weeks stale as of this recon) hands the *sub-problem*
it found (the `core/fs` migration) to a different project's stream, which the board confirms did
land the work — but this stream's chain never records that landing or resumes its own goal, so
whether continuing from here is still relevant or has been quietly superseded is not establishable
from this stream's own artifacts.

Full findings — the true birth order and its citations, every dropped item, every unchecked claim
(including the three "MASTER RULING" labels that are not routed rulings), and the one item the
chain itself flags unresolved — are in the recon: `research-SOW-13-archaeology-recon.md`.
