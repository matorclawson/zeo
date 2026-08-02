# SOW — Phase BR — Rev X · (A) REVERT DONE in HEAD; residual .sa-bak cleanup + .gitignore; commit-rigor lesson banked

**Owner:** Phase FX · **Branch:** `feat/54-arxiv` · **Supersedes:** Rev W (immutable).
**Status:** The (A) tail-join REVERT is DONE in HEAD. Commit `8d024b4c` ("new sow") restored the 4 BR files to
clean (Z)+fix-1 (the (A) content is gone: geometry tailAttachX=0, SpeechBubble conditional=0, test (A)
goldens=0; body keeps fix-1's preserveAspectRatio), removed the tailjoin `.sa-bak` artifacts, removed the (A)
log line, and added the Rev-W SOW. HEAD is local-only (ahead 1 of origin, NOT pushed). TWO residual loose ends
remain (§2): 4 STALE `viewbox`/`viewbox-fix-1` `.sa-bak` files are still tracked in HEAD (the revert commit
removed only the tailjoin backups), and `.gitignore` for `*.sa-bak-*` — master's PRIMARY durable fix — was
NOT added. A small surgical cleanup commit closes both (§3). Master's deeper lesson — the commit step lacks
the apply step's structural rigor — is banked as the real durable fix (§4).

---

## 0. LINEAGE
… → V (scope ruled; REVERT (A) ordered) → W ((A) found committed in a pushed git-add-A sweep; surgical revert
escalated + approved) → **X ((A) revert DONE in HEAD via 8d024b4c; residual .sa-bak + .gitignore cleanup;
commit-rigor lesson banked)**. Rev D–W immutable.

---

## 1. THE REVERT IS DONE (verified in HEAD)

`git show HEAD` (`8d024b4c`) confirms the 4 BR files are clean (Z)+fix-1:
- geometry: `tailAttachX` count 0 (the (A) detour is gone) ✓
- SpeechBubble: `!(organicBubble` conditional count 0 (the (A) tail-suppression is gone) ✓
- test: `BR-02 (A)` golden count 0 (the two (A) goldens are gone — back to 19 tests) ✓
- body: `preserveAspectRatio="none"` present (fix-1 preserved) ✓

`8d024b4c` also removed the tailjoin `.sa-bak` artifacts (the 919/201/90/248-line backup files), removed the
(A) line from `.sa-applied-tarballs.log`, and removed a stray `finish.sh`. The operator executed the surgical
revert master approved (restore to (Z)+fix-1, evict tailjoin backups, de-log (A)) and committed it. HEAD is
**ahead 1 of origin (local-only, NOT pushed)** — so the residual cleanup goes in forward-only as its own
commit, no history rewrite.

## 2. TWO RESIDUAL LOOSE ENDS (the revert commit missed)

1. **4 STALE `.sa-bak` files still tracked in HEAD** — `organicBubbleBody.test.ts.sa-bak-...viewbox-1`,
   `organicBubbleBody.tsx.sa-bak-...viewbox-1`, `organicBubbleBody.tsx.sa-bak-...viewbox-fix-1`,
   `organicBubbleGeometry.ts.sa-bak-...viewbox-1`. These are backups from the (Z)/fix-1 era, committed back
   then, NOT removed by `8d024b4c` (which only removed the tailjoin backups). They must be `git rm`'d — backup
   artifacts must never be in version control.
2. **`.gitignore` for `*.sa-bak-*` was NOT added** — master's PRIMARY durable fix is still missing. Without
   it, the next `git add -A` re-commits backups. This is the load-bearing structural fix (§4).

Also noted (not BR, not touched): an untracked `gate2.sh` in the working tree (a stray debug script) — left
alone.

## 3. THE CLEANUP COMMIT (surgical, explicit-staged, master's precondition applied)

Forward-only commit on `feat/54-arxiv` (HEAD is unpushed; even so, no rewrite — a new commit):
1. `git rm` the 4 stale tracked `.sa-bak` files BY EXPLICIT PATH.
2. Append `*.sa-bak-*` to `.gitignore` (the structural fix), `git add .gitignore`.
3. **VERIFY staging set:** `git diff --cached --name-only` must show EXACTLY the 4 `.sa-bak` removals + the
   `.gitignore` — nothing else. (The remedy verifies its own staging set before it lands — master's iron
   precondition that the fix for an over-broad commit must not itself risk being over-broad.)
4. Commit ONLY after the staged-set check passes: "BR: remove stale committed .sa-bak artifacts; gitignore
   *.sa-bak-* (Rev W structural fix)". NEVER `git add -A`/`add .`/`add packages/` — explicit paths only.
5. `gate2.sh` stays untracked (not staged); other tracks untouched.

## 4. THE BANKED LESSONS (master, the rev's payload)

**(a) `.gitignore` is the PRIMARY durable fix, not a step.** Steps 1 (restore BR files) and the `git rm` (evict
backups) fix THIS incident. `.gitignore *.sa-bak-*` makes the incident UNREPEATABLE — git refuses the pattern
even under `git add -A`. That is the structural-over-behavioral move the whole program runs on. The
"never `git add -A`" prose rule is the RESIDUAL behavioral guard for the part that CAN'T be made structural
(you can't `.gitignore` other tracks' real work). So: the backup-artifact contamination is killed by
construction; the other-tracks-swept-in contamination stays disciplinary.

**(b) THE DEEPER GAP — the commit step has none of the apply step's rigor (the real durable fix).** The
asymmetry is the lesson: the APPLY step is bulletproof — installers stage SPECIFIC files, leave `.sa-bak` for
uninstall, idempotent, atomic, uniquely named. Enormous structural rigor on the REVERSIBLE, SAFE step. And the
COMMIT step — which writes to shared pushed history, the highest-stakes operation in the workflow — is just
"the operator runs git, please remember to name specific files." All the rigor is on the safe step; NONE on the
dangerous one. That is backwards. `.gitignore` fixes the backup-leak SYMPTOM; the deeper fix is that the commit
step should be as structurally guarded as apply. **The structural version (master): drive the commit from the
installer's exact file-hint.** Each installer already emits a precise commit-hint naming exactly the files it
touched — so the commit should be a RUNNABLE command derived from that hint (`git add <exact files this cut
touched>; git commit -m "<message>"`) that the operator runs INSTEAD of a freehand `git add -A`. Then the
commit-set is derived from what the cut actually changed, not recalled by a human under deadline — and
"other tracks live in the working tree" can't bite because the commit never reaches for them. This stops ALL
THREE failure modes (backup-leak, half-right-cut-commit, other-track-sweep) where `.gitignore` stops only the
first. **FX action (future, not this turn):** installers emit a runnable, path-explicit commit command, not a
prose hint — the apply-step rigor finally applied to the commit step.

## 5. AFTER CLEANUP — the build sequence resumes (master's Rev V ruling, unchanged)

Once the cleanup commits and HEAD is clean: **(V-0) shadow fix alone** (the organic spline carries its own SVG
drop-shadow; the div's boxShadow suppressed when organic — kills the gray stub, independent of edge/tail) →
(V-a) `edgeStyle` foundation, smooth body clean → (V-b) tail-join rebuilt on the foundation → (V-c)
spiky-shout + tailless → (V-d) variable tail length → (V-e) cloud-thought + stacked-oval tail. Body before
tail; foundation before variants; each render-verified; the deferred 1600-case continuity sweep on the
finalized tail; enclosure sweep run PER edge-style (spiky is genuinely different geometry). All new seed terms
(edgeStyle, tailLength, clamped tailAttachX) hashed as their geometry-consumed values, each with a sibling
golden.

---

**For master, in one line:** the (A) revert is DONE in HEAD (`8d024b4c` restored the 4 BR files to clean
(Z)+fix-1, removed the tailjoin backups and the (A) log line; HEAD is unpushed, ahead 1) — two residual loose
ends remain (4 stale `viewbox` `.sa-bak` files still tracked; `.gitignore *.sa-bak-*` not yet added), closed by
one surgical explicit-staged forward-commit whose staging set is verified by `git diff --cached --name-only`
before it lands; and both banked lessons are recorded — `.gitignore` is the PRIMARY structural fix that makes
backup-leak unconstructable (discipline is the residual guard for the un-structurable other-track half), and
the DEEPER fix is that the commit step needs the apply step's rigor via a runnable commit-from-installer-hint
so the commit-set is derived from what the cut touched, not recalled by a human; (V-0) the shadow fix waits
until HEAD is clean.
