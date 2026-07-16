# SOW — Phase BR — Rev Z · MIS-RESET RECOVERED; the shared-branch root cause + per-track-branch proposal escalated

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` (SHARED — the root cause, §2) · **Supersedes:** Rev Y (immutable).
**Status:** Recovered. FX's `reset --soft HEAD~1` (Rev Y recovery) hit the WRONG commit — the branch had moved
THREE commits forward under FX between turns (other Claudes committed WP-depth, "two new sows", LS-12b), so
`HEAD~1` uncommitted LS-12b (`d1e7c224`, another track's work) instead of the already-resolved (V-0) mislabel.
Recovered losslessly via `git reset --soft d1e7c224` (explicit SHA; the staged content was byte-identical to
the commit, so nothing was lost). The "index empty of ALL surprises" gate (master's Rev Y precondition) CAUGHT
the wrong-commit reset before any apply or commit — it worked. The deeper realization (§2): EVERY commit-hygiene
incident this session — the `git add -A` sweep (Rev W), the mislabeled "(V-0)" (Rev Y), and this mis-reset — has
ONE root cause: multiple Claudes committing to ONE shared branch. The operator proposed per-Claude branches; FX
escalates that as the STRUCTURAL fix (§3) and recommends adopting it.

---

## 0. LINEAGE
… → X (revert done; commit-rigor) → Y (mis-commit recovered; hardened installer + gate proven fail-closed) →
**Z (LS-12b mis-reset recovered via explicit SHA; shared-branch root cause named; per-track-branch escalated)**.
Rev D–Y immutable.

---

## 1. WHAT HAPPENED + THE RECOVERY (from the reflog)

Reflog trace:
- HEAD@{5} `34422a2f` — the mislabeled "(V-0)" commit.
- HEAD@{4} `reset → 39a8927e` — LAST TURN's recovery ALREADY undid the mislabel. (So the thing FX came into this
  turn intending to undo was already done.)
- HEAD@{3..1} — other Claudes committed `4168ba5d` (WP depth, now origin), `e6f9d124` ("two new sows"),
  `d1e7c224` (LS-12b). THE BRANCH MOVED THREE COMMITS under FX between turns.
- HEAD@{0} `reset → HEAD~1` — FX's reset THIS turn. Because HEAD was now `d1e7c224` (not `34422a2f`), `HEAD~1`
  uncommitted LS-12b — another track's work — dumping its 10 narrative-author files into the index.

The "index empty of ALL surprises" check (master's Rev Y precondition) showed 10 unexpected staged files →
STOPPED before any apply/commit. Recovery: `git reset --soft d1e7c224` (EXPLICIT SHA) restored LS-12b exactly;
`git diff --cached d1e7c224` was empty (staged content byte-identical to the commit), so the restore was
lossless. HEAD back at `d1e7c224`, index empty, BR files untouched/clean (Z)+fix-1.

## 2. THE ROOT CAUSE — one shared branch, four parallel writers (the real diagnosis)

Every commit-hygiene incident this session is the SAME failure, and it is NOT primarily a discipline failure —
it is a STRUCTURAL one:
- **Rev W:** `git add -A` swept other tracks' code + backups into a BR commit — because other tracks' work was
  in the shared working tree.
- **Rev Y:** a commit mislabeled "(V-0)" grabbed a pre-dirty index full of other tracks' staged work — because
  other tracks stage into the shared index.
- **Rev Z (this):** a relative reset hit another track's commit — because other tracks move the shared HEAD
  between FX's turns.

The common cause: **`feat/54-arxiv` is one branch shared by BR, LS, WP, and narrative-author Claudes all
committing in parallel.** A shared branch means every track's working tree contains every other track's
in-flight changes, every track's index can hold another track's staged work, and HEAD moves under each track
between its turns. So `git add -A` is unsafe (sweeps), relative resets are unsafe (wrong commit), and "HEAD is
X" is never stable across a turn. The `.gitignore` (Rev W) and the hardened gate (Rev Y) treat SYMPTOMS; the
shared branch is the DISEASE.

## 3. THE STRUCTURAL FIX — per-track branches (operator's instinct, escalated)

The operator proposed: each Claude on its own branch. This is the structural-over-behavioral fix the whole
saga has been circling, and it dissolves the root cause:
- Each track commits to its OWN branch (`feat/br-bubble-redesign`, `feat/ls-notation`, `feat/wp-depth`,
  `feat/narrative-author`), cut from the integration branch.
- A track's working tree + index contain ONLY its own changes → `git add -A` is SAFE again (nothing else to
  sweep); the pre-dirty-index problem vanishes (no other track stages there).
- A track is the ONLY writer of its branch → HEAD is stable across its turns; relative resets are safe again
  (though FX keeps explicit-SHA discipline regardless).
- Tracks integrate via deliberate merge/PR into `feat/54-arxiv` at controlled points, instead of colliding
  continuously in one working tree.
- The `.gitignore` + hardened gate remain as belt-and-suspenders ON TOP OF isolation, rather than being the
  only thing between four parallel writers and chaos.

**FX recommendation:** ADOPT per-track branches. BR work moves to `feat/br-bubble-redesign` cut from the
current clean tip; (V-0) and the whole V-sequence commit there, isolated; BR merges to `feat/54-arxiv` at
milestones. This is a cross-track workflow change (affects LS/WP/narrative-author too), so it is master's call
— FX escalates rather than restructuring unilaterally. **Note:** the operator says they've never run multiple
Claudes on different branches simultaneously — but they've also never had four tracks committing in parallel
until now; the shared branch was fine for one track and is actively harmful for four. The cost (branch
setup + merge discipline) is small against the recurring commit-hygiene incidents the shared branch generates.

## 4. FX DISCIPLINE (banked regardless of the branch decision)

Two rules FX adopts for this repo immediately, independent of §3:
- **Re-confirm HEAD at the start of EVERY git action.** The branch moves under FX between turns; FX never
  assumes HEAD is where it left it. First step of any git operation is `git log --oneline -3` / `status -sb`.
- **Resets target EXPLICIT SHAs confirmed in the same turn, NEVER relative refs (`HEAD~1`).** A relative ref on
  a branch moving underneath is a landmine — it meant `34422a2f` when written and `d1e7c224` when run. Explicit
  SHAs are stable; relative refs are not. (This is why the recovery used `reset --soft d1e7c224`, not `HEAD~1`.)

## 5. AFTER THE BRANCH DECISION — (V-0) lands, then the V-sequence

Once master rules on §3 and the branch base is clean (ideally a BR-specific branch): apply (V-0) via the
hardened installer (the gate proven fail-closed in Rev Y — it aborts on any stray staging set, refuses
commit-before-apply), render-verify the gray stub is gone, gated-commit exactly the 2 BR files. Then (V-a)
edgeStyle foundation → (V-b) tail-join on the foundation → (V-c) spiky-shout + tailless → (V-d) variable tail
→ (V-e) cloud-thought + stacked-oval tail.

---

**For master, in one line:** FX's Rev-Y-recovery `reset --soft HEAD~1` hit the WRONG commit because the shared
branch moved three commits forward under FX between turns (it uncommitted other Claude's LS-12b instead of the
already-resolved mislabel), recovered losslessly via explicit-SHA `reset --soft d1e7c224` (the "index empty of
all surprises" gate caught it before any damage) — and the real diagnosis is that EVERY commit-hygiene incident
this session (the add-A sweep, the mislabel, this mis-reset) traces to ONE shared branch with four parallel
Claude writers, so FX escalates the operator's per-track-branch instinct as the STRUCTURAL fix that makes
git-add-A safe and relative-resets safe by ISOLATION (the .gitignore + hardened gate were treating symptoms),
recommends adopting it (BR → `feat/br-bubble-redesign`), and adopts immediately — regardless — the discipline
of re-confirming HEAD every git action and resetting only to explicit SHAs never relative refs.
