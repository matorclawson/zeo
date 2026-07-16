# SOW — Phase BR — Rev Y · MIS-COMMIT: "(V-0)" commit contains other-track code + 0 of (V-0); recovery escalated

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev X (immutable).
**Status:** ESCALATION (commit-boundary). A commit `34422a2f` LABELED "BR (V-0): ...drop-shadow..." actually
contains NONE of (V-0)'s code and instead swept in OTHER-TRACK work: `render-remotion/worldProps.tsx` (+7/−1),
the LS `rev-y` SOW, and the BR Rev-X SOW. The (V-0) installer NEVER RAN (no backups, BR code files unmodified),
so (V-0)'s actual shadow fix is neither applied nor committed. Root cause is FX's own sequencing+gating error
(§2): FX put the commit command in the installer's OUTPUT (which prints only AFTER apply) but presented it
runnable before the apply, and wired the `git diff --cached --name-only` staging check as a `#`-COMMENT, not a
GATE — so the operator ran the commit before the apply, against a pre-dirty index, and the check printed
without stopping. HEAD is LOCAL-ONLY (ahead 1, NOT pushed), so recovery is clean (§3). FX escalates the
git-history recovery rather than running it unilaterally — having just been bitten by acting on
commit-sequencing, FX will not self-authorize a reset.

---

## 0. LINEAGE
… → W (revert escalated+approved) → X (revert done; .sa-bak cleanup; commit-rigor lesson banked) →
**Y (a mislabeled commit swept in other-track code + 0 of (V-0); recovery + hardened-installer escalated)**.
Rev D–X immutable.

---

## 1. WHAT THE MIS-COMMIT CONTAINS (evidence)

`git show --stat 34422a2f` (HEAD, label "BR (V-0): organic drop-shadow..."):
- `packages/render-remotion/src/worldProps.tsx` (+7/−1) — **OTHER TRACK (render-remotion), swept in**
- `sow/llmals/SOW-phase-ls-llm-language-server-rev-y.md` — other track's doc
- `sow/speechbubble/SOW-phase-br-bubble-redesign-Rev-X.md` — FX's doc
- **ZERO BR code.** The body has no drop-shadow filter; SpeechBubble has no boxShadow conditional. The (V-0)
  installer never ran (no `.sa-bak-phase-br-organic-shadow-1` backups). So the commit's LABEL is a lie: it
  describes (V-0) and contains none of it, while carrying other-track `worldProps` code.

HEAD `34422a2f` is **local-only, ahead 1 of origin (`39a8927e`), NOT pushed.**

## 2. ROOT CAUSE — FX's gating + sequencing error (owned)

This is FX's mistake, and it is instructive because it's the SAME class the whole saga has been about, now in
FX's own tooling:
- **The staging check was a comment, not a gate.** The installer printed `git diff --cached --name-only  # MUST
  show ONLY those 2 — if more, STOP` as text. A human running the three lines together executes the commit
  regardless; the check prints and does not stop. A verification step that is displayed but not ENFORCED is the
  "instrument that doesn't gate" failure — it existed and didn't catch the bad commit because it wasn't wired
  as a gate. (Same shape as the harness that measured but didn't fail-loud, one level over into git tooling.)
- **Commit-before-apply.** FX put the runnable commit command in the installer's OUTPUT — which only prints
  after the installer runs — but presented it as runnable standalone. The operator ran the commit BEFORE the
  apply, against a pre-dirty index (the 2 untracked SOWs + worldProps were already there), so the commit
  grabbed those and none of (V-0)'s not-yet-applied code.
- The Rev X §4 commit-from-hint fix was RIGHT in principle and WRONG in implementation: the hint must be gated
  behind the apply having happened, and the staging check must be a hard stop, not a printed comment.

## 3. THE RECOVERY (escalated; HEAD is unpushed so it's clean)

Because `34422a2f` is unpushed, the clean recovery is a SOFT reset that uncommits it while keeping every change
in the working tree, then correct re-sequencing:
1. `git reset --soft HEAD~1` — uncommit `34422a2f`; ALL its changes return to the index/working tree, nothing
   lost. (Safe: unpushed, not shared history; origin stays at `39a8927e`.)
2. `git restore --staged` the 3 mis-committed paths (worldProps, both SOWs) → they return to unstaged/untracked
   for their owners. (worldProps is render-remotion's; the SOWs are docs.)
3. Run the (V-0) installer (apply the shadow fix to the 2 BR files) — THE APPLY THAT NEVER HAPPENED.
4. tsc + eslint + harness render; eyeball the ON pngs (no gray stub) — the render verdict.
5. THEN the gated commit: `git add <the 2 BR files>`; verify `git diff --cached --name-only` shows EXACTLY
   those 2 (a real STOP if not); commit with the (V-0) message.
6. worldProps + SOWs left for their owners; nothing else swept.

**FX recommendation:** approve the soft-reset recovery (unpushed, lossless), with the apply-before-commit
ordering and the staging check as a hard gate this time.

## 4. THE HARDENED INSTALLER (the durable fix, applied to FX's own tooling)

Rev X §4 said "drive the commit from the installer's exact file-hint." The mis-commit proves the hint alone is
insufficient — it must be STRUCTURALLY gated. The hardened pattern (FX builds into every installer going
forward):
- **Apply and commit in ONE script path, in order** — the installer's `--commit` mode runs ONLY after the
  apply step has run in the same invocation (it checks its own backups exist before offering to commit), so
  commit-before-apply is impossible.
- **The staging check is a GATE, not a comment** — the script stages the exact files, runs
  `git diff --cached --name-only`, and ABORTS (non-zero exit, no commit) if the set is not exactly the intended
  files. The human can't run past it.
- **Never prints a commit command as copy-paste text** — it either runs the gated commit itself or refuses;
  there is no free-floating commit line to run out of order.

This is the apply-step rigor (atomic, gated, ordered) finally extended to the commit step — the structural fix
master named, now made un-bypassable rather than advisory.

## 5. AFTER RECOVERY — (V-0) lands, then the sequence resumes

Once (V-0)'s shadow fix is correctly applied + committed (2 BR files, render-verified, no gray stub): the Rev V
sequence continues — (V-a) edgeStyle foundation (clean smooth body) → (V-b) tail-join on the foundation →
(V-c) spiky-shout + tailless → (V-d) variable tail → (V-e) cloud-thought + stacked-oval tail.

---

**For master, in one line:** a commit `34422a2f` mislabeled "(V-0)" contains other-track `worldProps` code +
two SOWs and ZERO of (V-0)'s actual shadow fix (the installer never ran), caused by FX's own error — the
staging check was a printed COMMENT not an enforced GATE, and FX presented the commit command runnable before
the apply, so the operator committed a pre-dirty index; HEAD is unpushed so the clean recovery is
`git reset --soft HEAD~1` + unstage the 3 other-track paths + run the (V-0) installer (the apply that never
happened) + render-verify + a GATED commit of exactly the 2 BR files; FX escalates the reset rather than
self-authorizing it, recommends approval, and is hardening every installer so apply-before-commit and the
exact-staging gate are structural (the script aborts on a wrong staging set) — the apply-step rigor finally
made un-bypassable on the commit step.
