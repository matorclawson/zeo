---
created: "2026-10-01"
done_when: 'The open PRs #255, #256 and #257 are reviewed and merged under R-41, with make verify on each new main reported; Mator''s final faces and the cover speech state are wired as candidates; the balloon-text rule has landed; the k7 ports K4.4 and K2.2 follow; the operator''s and the elders'' open rulings are recorded'
genre: sow
lifecycle: BUILD
"n": 4
project: ducktyper
requested_by: 'operator 2026-10-01 ("we had to switch claude logins as we hit our weekly limits, continue where you left")'
restaufwand: 'Review and merge #255 (cat and monkey vocabulary), #256 (k7 K2.3 key boxes), #257 (halo front/back); the Mator registry and cover PR; the balloon-text rule PR; k7 K4.4 then K2.2 (with the 973 CTA and 976 S8 renders); the approvals update for #19 and #22; the costume layer'
schema_rev: 17
sow: profrod-comic-prc
sow_repo: rodriveracom/org-zeroemployeeorg
status: PROGRESS
updated: "2026-10-01"
work_repo: rodriveracom/ducktyper
---

# SOW-04: profrod.ai comic layer, after the 2026-10-01 login switch (PROGRESS)

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `PROGRESS` · **Lifecycle:** BUILD

It follows SOW-03 (`HELD`, 2026-09-27). Git came back the same day, and the seat built through 2026-09-30. On 2026-10-01 the operator switched Claude logins after hitting the weekly limit, and the session continued with its context. This SOW records the state since SOW-03, and the next act. Day-to-day progress is on org#730.

## What landed (ducktyper `main`, R-41 bridge)

**`main` is `4d95454e`.** `make verify` passed on it: exit 0, 356 s, macOS, 12 cores, quiet at start (load 1.62). That is a local pass, not the server pipeline. Every merge below was followed by `make verify` on the new main, reported on org#730.

| PRs | What |
|---|---|
| #224–#235 | The art bible; meshes; the emoji registry; page 976 on the rig; Mator and Quackster on the rig path; the CI image re-pin; cast data |
| #236, #237 | The character-doc lint kind (the overruled `prose` kind dropped); the pinned standing-cast profiles restored; Prof Rod's studying pose |
| #238–#240 | Batch-1 heads; expression independent of pose; the emoji's meaning, not the font's styling; one face per emoji |
| #241, #244 | Exact emoji coverage and the model's vocabulary; 🤬 🤮 💩 rare, comic relief only |
| #242, #247 | The devil tail as a body sign; head signs drawn whole (an unclipped overlay), protected from balloons |
| #243, #249, #250 | Prof Rod's unique faces; the A33 and round-2 revisions; **the elders' approvals bound to exact assets; default = gentle-smile** (976 publishes on heads) |
| #245, #248, #251 | The census timeout; **the host lock** for renders and verify; its signal race closed |
| #246 | Every approved head reachable by an emoji; 😤 = determined, no steam |
| #252, #253 | Speech-beat rules: **no character speaks with a busy jaw, tongue or lips** (the operator, 2026-09-30); 😤 and rare-emoji usage log |
| #254 | The compose-smoke flake fixed (a Vite cold-start reload; a ready state) |

## Open PRs, awaiting review

- **#255:** the cat and monkey faces as `faces-v2` (132 emoji). All 36 new cells are missing, and 😽 is refused while speaking.
- **#256:** k7 port 1 of 3, Am. 27 K2.3 key-box protection. No refusals change; 8 staged panels reframe at the same zoom.
- **#257:** a head sign can split into back and front parts (the halo). **The operator's look decision is pending:** a worn band, a floating ring, or in between.

## In flight at this writing (agents, vault or own worktree)

- **The Mator registry PR:** pass 2's faces as candidates, with the cover as a speech-state layer set from the balloon type (the operator's rule: the compartment opens to talk).
- **The balloon-text rule** (Advice 41 §9): emoji in balloon text are literal, and acting comes only from `expression`.

## Rulings recorded since SOW-03 (operator)

- **Mator:**
  - no mouth, only a compartment that opens to talk;
  - **option C** (closed = canonical, no display);
  - tape from behind the grille;
  - **no face sharing** (no aliases).
- **No character speaks with a busy mouth** (tongue, drool, yawn, vomit, zipped, pucker or whistle). 😗 means an innocent, non-romantic kiss, or a whistle.
- **The cat and monkey vocabulary is added,** missing until drawn.
- **The 10 non-face emoji are costumes.**
- **Prof Rod's approvals were delegated to the elders.** The ballots are recorded in #250. #22 is the operator's pick: the single drop.
- **#19 🤒** is reopened for a thermometer redraw; options A, B and C are on org#730.

## Waiting on the operator

- #19's thermometer: A, B or C.
- The devil tail on all four poses.
- Quackster's 😮 wider eyes.
- 🥳's horn as a busy mouth.
- The halo look.
- Reviews of #255, #256 and #257.

## Waiting on the council

- Mator pass 2: a blind read, and the remaining rig-work pairs.
- Costume approvals.
- Quackster's 😕 and 😌.

## Hygiene

- **Local layout** (the operator, 2026-09-30): only `main` (the primary checkout, converted from a stale bare state) and one session worktree, `.claude/worktrees/ducktyper-session`.
  - 50 worktrees were removed and 91 merged branches pruned.
  - The 13 unpushed branches are bundled at `reconciliation-backups/ducktyper-unpushed-branches-20260930.bundle` (sha256 `37633976…`) and classified on org#730.
  - One, `codex/k7-layout-rules`, is being ported as three PRs.
- **Render nondeterminism** is tracked as org#755.

## Next act

1. When #255, #256 or #257 merges: run `make verify` on the new main (R-41) and report it. Merge main into the in-flight branches.
2. Open the Mator registry and balloon-text PRs, with R-41 records.
3. The k7 ports K4.4, then K2.2. K2.2 needs the 973 CTA and 976 S8 renders for the operator's verdict.
4. After the operator picks #19: one approvals update for #19 and #22.
5. The costume layer on the body, for the approved costumes.
