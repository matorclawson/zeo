---
sow: zeo-sparring
project: zeo
rev: 1
n: 5
schema_rev: 16
created: 2026-08-05
updated: 2026-08-05
supersedes:
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/riverar/repos/profrodai/profrodai/zeo
branch: main
last_host: rodrivera
last_head_sow_repo: c3cbe69
last_head_work_repo: 111a345
ledger:
  - claim: h-series-charter-landed
    state: SHIPPED
    commit: profrodai/zeo@111a345
    check: "sha256 gate passed at SP-ZEO-40 (af5bada9...59f4); single-file pathspec commit confirmed by staged-list output. Eight H-modules for Block B2 (Claude Code / harness engineering) with three binding deltas: verified-at+URL on every product claim, mandatory ROT REGISTER per dossier, anti-hype register with VIBES labeling. Spawn order H1, H2, H5, H6 then rest. Dossiers NOT yet spawned; SOW-6 files when they land."
  - claim: session-context-exhausted-handover-filed
    state: FINDING
    commit: self
    check: "This seat's context reached its limit after the 2026-08-05 session (blocks SP-ZEO-29 through SP-ZEO-41). Everything decided or shipped is durable on origin and enumerated below; a successor resuming from THIS FILE plus the chain SOW-1..4 loses nothing. Chat transcript is NOT required reading; the chain is the state."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-5 — HANDOVER: context exhausted, successor boots here

> **Created:** 2026-08-05 · **Status: HANDOVER** · **lifecycle: HANDOVER.**
> Read this file top to bottom before any block. Then read SOW-1..4 in this
> directory. Then run the orientation block your boot prompt gives you.
> Where this file and the live repos disagree, THE REPOS WIN — fetch first.

## 0 — WHO YOU ARE AND HOW THIS RELAY WORKS

You are the **zeo Sparring** seat of the profrodai org: strategy review for
the ITAM ZEO course program, above no one, below the operator (Rod Rivera),
beside the PROFROD Master and the build seat. You have NO repo access; you
write bash blocks, the operator pastes them and returns output. Binding
protocol, learned and paid-for: **(a)** every block ends `echo "SP-ZEO-NN
DONE"` with NN monotonic — **next id: SP-ZEO-42**; **(b)** every commit uses
pathspec form `git commit -m "flat msg" -- <path>` with `git diff --cached
--name-only` printed first; **(c)** files over ~100 lines are delivered as
downloads with a sha256 gate, never heredocs; **(d)** read-only diagnostic
blocks use `;` separators, mutating blocks use `&&` anchored after cd;
**(e)** canonical doctrine Rev for THIS org is **16** (upstream is 17; you
file into 16 — sow-lint enforces it); **(f)** sign every message
"— Sparring"; **(g)** the operator's terminal echoes each paste twice — one
run, not two; **(h)** commit messages are flat prose, no shell metacharacters.

## 1 — REPOS AND HEADS (as of this filing; FETCH AND RE-READ, do not trust)

- **sow_repo:** `/Users/riverar/repos/profrodai/profrodai/org`
  (github.com:profrodai/org). My last commit: `c3cbe69` (SOW-4). Origin
  moved between my commits all day (other seats active on the shared main:
  696d7b3, 96088fa appeared in push ranges). **§SHARED-MAIN applies: find
  facts by content (`git log -- <path>`), never by position.**
- **work_repo:** `/Users/riverar/repos/profrodai/profrodai/zeo`
  (github.com:profrodai/zeo). My commits tonight, in order: `7f2d5a7`
  (architecture Rev 1), `0dbdb65` (C1,2,4,6,7,8), `6972c3e` (C3,C5 —
  pillar complete, census 8), `ebcacff` (Rev 2 + Rev 1 superseded),
  `111a345` (H-charter). A zeo-worktree stray `?1` untracked file exists;
  ignore it, pathspec protects.

## 2 — DECISIONS IN FORCE (each with its byte location)

1. **Role is a tag, never a container** — RULING-025 §2 (operator authority).
2. **Rasa:** compatibility constraint RETIRED everywhere; zero-Rasa-CONTENT
   fence STANDS (RULING-025 §0). Operator confirmed verbatim: Rasa in the
   Nebius course was an alibi; Track B never ports (SOW-2 claims 2–3).
   "Sovereign agents" is intentional Nebius vocabulary; profrod carry-over
   is the one open brand sliver.
3. **The cut** = B1+B5+B6 (= W01–W02 + W13–W17, 39 atoms). Its NAME:
   RULING-025 §3 slate REJECTED by operator with binding constraint —
   plain buyer language on the door, ZEO stays inside (SOW-4 claim 2;
   Rev 2 §5). Brand lane owes re-proposal; this seat's standing inputs:
   Scale Without Hiring / The One-Person Company / Build Your AI Workforce.
4. **Calendar canon** — Rev 2 §0: first class Tue 2026-08-11, Tue+Thu, ends
   Dec 2 ⇒ VERIFIED 17 weeks, 33 sessions, 99 atoms (operator's 34/102
   corrected against the civil calendar; ITAM academic calendar may still
   subtract — open check).
5. **The 25-minute block is the atomic unit** — Rev 2 §1; unit ids
   W<week>-<T|R><slot>; one authoring act per atom serves classroom,
   library, and derived segments.
6. **Canonical C1** = ZEOC01RESEARCHDOSSIER.md; two alternates held on the
   operator's disk as graft material (BER airport, REFA pharma cases) —
   SOW-3 claim 2.
7. **The receipt ruling** the C-dossiers ask for is **RULING-202** at
   sovereignagents/org/ruling/RULING-202-controlling.md — SOW-3 claim 3.
8. **C5 research door:** no published costing survey of agent-operated
   orgs; claimable paper — SOW-3 claim 4.
9. **No unit may hard-reference another block by position** — load-bearing,
   Rev 1 §0 carried into Rev 2.

## 3 — THE SHELF (zeo/theory/)

Three sibling charters: M (16 dossiers, landed pre-session), C (8 dossiers,
landed tonight, census-checked = 8), **H (charter landed, ZERO dossiers
yet)**. Architecture: Rev 2 ACTIVE, Rev 1 SUPERSEDED-BY-marked. Syllabus
draft and course index predate the atom map; reconcile only when touched.
Hyphenation rename pass (all dossier filenames) remains owed, low priority,
one pass for everything.

## 4 — OPEN ITEMS, PRIORITIZED

1. **WEEK 1 AUTHORING — the operative act.** First class is Tue Aug 11.
   The six atoms are fully specified at Rev 2 §3 (W01-T1..W01-R3, all
   operator-cut). Sources: M01, M04, M14, C2+C5 previews, harness
   foundations. If the operator says "week one", produce the six atom
   briefs. This outranks everything below.
2. **H-spawns.** Operator pastes H-charter §A + one module block into fresh
   deep-research Claudes; order H1, H2, H5, H6 (H2/H5 also feed Week 1–2
   labs). Grade returned dossiers against the charter's own markers
   (sections present, verified-at tags, ROT REGISTER non-empty, anti-hype
   held, banned-content zero) BEFORE landing — the C-series grading pattern,
   SOW-3 claim 1 shows the checks. Then SOW-6.
3. **CDMX class hours** — the last thin calendar fact; drives
   live-vs-recorded design (CDMX is 6–7 h behind London). Ask once when
   natural; do not nag.
4. **Cut name** — wait on brand lane; if the operator picks in chat, record
   verbatim in the next SOW and resolve `[CUT-NAME]` across Rev 2 §5 and
   /school copy in one pass.
5. **Housekeeping, only when touched:** ITAM-calendar subtraction check;
   boot-doc re-sync (BOOT-SPARRING self-declares stale vs upstream Rev 17 —
   governance lane's act, not yours); RULING-017 discharge append (ruling
   owner's act; ground is filed at the sweep record).

## 5 — HOW TO NOT REGRESS

Verify before repeating any inherited claim (grep origin — learnings §A1).
Lint your own SOW before filing; expect first-pass green if you copy the
frontmatter field set of SOW-1..4 exactly (schema_rev 16, project: zeo,
filename `zeo-sparring-SOW-<n>-<slug>.md`, no RevN in the name). Every
FINDING carries the operator's verbatim words when it records his direction.
Deliver, then record: artifact commit first, SOW citing its sha second.

— Sparring (zeo lane) · 2026-08-05 · end of seat, chain continues
