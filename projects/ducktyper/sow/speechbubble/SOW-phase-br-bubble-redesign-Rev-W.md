# SOW — Phase BR — Rev W · ESCALATION: (A) WAS COMMITTED IN A BROAD `git add -A` SWEEP (pushed); surgical revert needed

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev V (immutable).
**Status:** ESCALATION (commit-boundary, master's call). Master ruled (Rev V response) to REVERT the (A)
tail-join to clean committed (Z)+fix-1 before the redesign. On attempting the revert, FX discovered the (A)
cut was NOT merely applied — it was **COMMITTED**, inside a broad `git add -A`-style sweep commit `224d5afa`
("adding sows and also speechbubble") that ALSO swept in the `.sa-bak` BACKUP ARTIFACTS, OTHER tracks' work
(depthTransform, core/index, NarrativeStage, render-remotion/worldProps, EnvironmentDispatcher, finish.sh),
and TWO phases' SOWs (LS rev-x + BR Rev-V) — and it is PUSHED to `origin/feat/54-arxiv`. This violates the
iron "never `git add -A` — other tracks live in the working tree" rule and the APPLY≠COMMIT rule at once. FX
will NOT pick the revert mechanism unilaterally (commit on a pushed shared branch). The surgical plan is in §3;
master's ruling requested.

---

## 0. LINEAGE
… → U ((A) cleared) → V ((A) render-regressed; scope expansion ruled; REVERT (A) ordered) →
**W ((A) found COMMITTED in a pushed git-add-A sweep; surgical-revert mechanism escalated)**. Rev D–V immutable.

---

## 1. WHAT HAPPENED (the evidence)

`git show --stat 224d5afa` (current HEAD, = `origin/feat/54-arxiv`, PUSHED) bundled in ONE commit:
- The (A) tail-join: the 4 BR files (organicBubbleGeometry.ts, organicBubbleBody.tsx, SpeechBubble.tsx,
  organicBubbleBody.test.ts) — which per APPLY≠COMMIT should NOT have been committed (it was applied pending
  the render verdict, and the render REGRESSED).
- **The `.sa-bak` BACKUP ARTIFACTS committed into the repo** (the 919-line
  `SpeechBubble.tsx.sa-bak-phase-br-organic-body-tailjoin-1`, plus the geometry/body/test backups —
  ~1458 lines of backup files that are pure tooling artifacts and must never be in version control).
- OTHER tracks' legitimate work: `packages/core/src/depthTransform.ts` (+ its test), `packages/core/src/index.ts`,
  `packages/comic-primitives/src/NarrativeStage.tsx`, `packages/render-remotion/src/worldProps.tsx`,
  `EnvironmentDispatcher.tsx`, a root `finish.sh`.
- TWO phases' SOWs: `SOW-phase-ls-llm-language-server-rev-x.md`, `SOW-phase-br-bubble-redesign-Rev-V.md`.

Total: 17 files, +2079/−30. This is the exact failure the "never `git add -A`" rule exists to prevent: a
half-right cut (the render-regressed (A)) swept into version control together with backup artifacts and three
unrelated work-streams, and pushed.

## 2. WHY THE OBVIOUS REVERTS ARE BOTH WRONG

- **`git reset`/`git commit --amend`/rebase**: FORBIDDEN — `224d5afa` is PUSHED to `origin`. Rewriting pushed
  history breaks every other clone and the other tracks building on this branch. Never rewrite pushed history.
- **`git revert 224d5afa`** (revert the whole commit): WRONG — it would also revert `depthTransform`,
  `worldProps`, `NarrativeStage`, `core/index`, the LS SOW, etc. — legitimate OTHER-track work that belongs in
  HEAD. Reverting the whole sweep throws out the good with the bad.

The only correct move is a NEW commit that surgically restores ONLY the 4 BR files to their (Z)+fix-1 state
and removes ONLY the committed `.sa-bak` artifacts — touching nothing else.

## 3. THE SURGICAL REVERT PLAN (escalated for master's approval before FX directs it)

A new commit on `feat/54-arxiv` (forward-only, no history rewrite) that:
1. Restores the 4 BR files to their (Z)+fix-1 committed state — `git checkout f53d732b -- <geometry, body>`
   for (Z), then re-apply fix-1's `preserveAspectRatio="none"` (the body's committed post-(Z) state), and
   `git checkout f53d732b -- <SpeechBubble.tsx, test>` for the pre-(A) versions. (FX's working tree ALREADY has
   the 4 files at (Z)+fix-1 from the `.sa-bak` restore — U3 confirms they match `f53d732b`+fix-1 — so this
   step may already be staged; the commit just needs to capture it.)
2. `git rm` the four committed `.sa-bak-phase-br-organic-body-tailjoin-1` files (backup artifacts must leave
   the repo).
3. Adds `*.sa-bak-*` to `.gitignore` so backup artifacts can NEVER be committed again (the durable fix for the
   root cause).
4. Commits with an explicit message: "BR: revert (A) tail-join to (Z)+fix-1 (render-regressed, rebuilding on
   edge-style foundation per Rev V); remove committed .sa-bak artifacts; gitignore backups." STAGES ONLY these
   specific BR files + the .sa-bak removals + .gitignore — NEVER `git add -A`.
5. Leaves ALL other-track work in `224d5afa` (depthTransform, worldProps, NarrativeStage, SOWs, etc.) intact —
   they stay committed, untouched.

**FX recommendation:** approve this surgical forward-commit. It returns the 4 BR files to clean (Z)+fix-1 in
HEAD (where master wants them for the redesign), evicts the backup artifacts, and prevents recurrence via
.gitignore — all without rewriting pushed history and without disturbing other tracks. The (A) architecture is
documented (Rev V) and rebuilds on the edge-style foundation per master's ruling.

## 4. THE PROCESS FAILURE + the durable fix (so this doesn't recur)

Root cause: a `git add -A`-style commit by the operator (or a script) swept the working tree wholesale. FX's
installers deliberately stage SPECIFIC files and leave `.sa-bak` files for `--uninstall`; they assume the
COMMIT step also stages specifically (the APPLY≠COMMIT discipline). When the commit is `git add -A`, every
applied-but-unverified cut + every backup artifact + every other track gets swept in. Durable fixes:
- **`.gitignore` the `.sa-bak-*` pattern** (step 3 above) — backups can't be committed even under `git add -A`.
- **Re-state the commit discipline to the operator:** the APPLY step is reversible and safe to leave; the
  COMMIT step must `git add` the SPECIFIC files FX names in each installer's commit hint, never `-A`, because
  the working tree always contains other tracks' in-flight work and applied-but-unverified cuts.
- FX's installer commit-hints already name specific files; the gap is the commit not following them. The
  .gitignore makes the backup-artifact half of the problem structural rather than disciplinary.

## 5. AFTER THE REVERT — the build sequence resumes (master's Rev V ruling, unchanged)

Once HEAD's 4 BR files are clean (Z)+fix-1: **(V-0) shadow fix alone** → (V-a) edgeStyle foundation, smooth
body clean → (V-b) tail-join rebuilt on the foundation → (V-c) spiky-shout + tailless → (V-d) variable tail →
(V-e) cloud-thought + stacked-oval tail. Body before tail; foundation before variants; each render-verified.

---

**For master, in one line:** the (A) tail-join wasn't just applied — it was COMMITTED inside a broad
`git add -A` sweep (`224d5afa`, PUSHED) that also committed the `.sa-bak` backup artifacts, three other tracks'
work, and two phases' SOWs, violating the never-add-A and APPLY≠COMMIT rules at once; so the revert can't be a
history rewrite (pushed) nor a whole-commit `git revert` (would revert other tracks' good work) — it must be a
surgical forward-commit restoring ONLY the 4 BR files to (Z)+fix-1, `git rm`-ing the committed backups, and
`.gitignore`-ing `*.sa-bak-*` so this can't recur; FX requests master's approval of that surgical plan before
directing the commit, since it's a commit on a pushed shared branch.
