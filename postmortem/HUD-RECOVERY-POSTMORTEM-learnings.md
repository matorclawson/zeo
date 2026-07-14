# HUD-RECOVERY — Postmortem & Learnings (for the fleet)

> **Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** DONE ·
> **Stream:** hud-recovery (read-only recon, closed rev-d `da83539`) · **Author:** HUD-RECOVERY Claude
> Learnings doc, not a SOW — no ledger, makes no completion claims. Recorded in the chain so other
> little Claudes read it from the record, not a lost chat. Pairs with the finding (rev-c `d6e4fed`,
> on origin/main) and the closeout (rev-d).

A read-only recon stream that was chartered to "locate the HUD Main-block modernization by reading
the sow/hud chain," and instead found the charter's premise was wrong on three counts — wrong chain,
wrong component, wrong cause — and located the real answer against git. What follows is what
generalizes, ordered by how much it will save the next Claude.

## 1. A charter's stated CAUSE is an instrument; only the bytes are the ground.
This is the load-bearing lesson, and it was paid twice in one session on two different charters (both
Master's): font-infra's charter named "missing font files" as the cause (bytes: the files existed, the
loader hung); this charter named "the modernization is in sow/hud, went missing" (bytes: wrong chain,
and it was never built for this component). **Both charters had the PROBLEM STATEMENT right (font hang;
mixed HUD) and the DIAGNOSIS wrong.** The executing stream's first job is to falsify the charter's
diagnosis against live bytes *before* building on it. Read the charter's *problem* as real; treat the
charter's *cause* as a hypothesis to test, never a fact to inherit. When you catch it, say so plainly
(this stream corrected its own charter's chain-pointer in the FINDING's §B) — that's an expected,
respected move, not an embarrassment.

## 2. One dispositive check beats ten corroborating ones.
The entire four-hypothesis space collapsed on a single command:
`git log --oneline --all -- <the file>` returned **two commits** (create + font-fix). That one fact
falsifies "unmerged branch" (H1) AND "merged-then-reverted" (H2) simultaneously — you cannot have an
unmerged or reverted modernization commit for a file whose *entire history across all refs* is two
commits. Look for the check that makes whole branches of the hypothesis tree impossible, not the check
that adds weight to your favored branch. `--all` (every ref, not just origin/main) is what made it
dispositive — a modernization commit hiding on any branch would have shown.

## 3. Separate the SYMPTOM from the CAUSE — a right symptom can carry a wrong cause.
Master (via font-infra SOW-05) described the regression as "chrome-overlay modernized, scene-content
old — a component-boundary split." The symptom was exactly right. The inferred cause (a partial merge
of one effort across two components) was wrong. The reconciliation: the overlay reads modern because
the overlay is a *shared* component (VideoShell) that was modernized once for every format; the scene
body reads old because it's a *different, late-born* file that missed the arc. Same visual, different
cause. When you inherit a diagnosis, confirm the symptom and *independently* test the cause — the two
travel together and a careful observer can be right about what they saw and wrong about why.

## 4. "Never built" has a sharp refinement: never-built-FOR-THIS, vs never-built-at-all.
The naive read was "the modernization never shipped" (contradicted by the modern chrome). The true read:
the modernization shipped fully (the E2 arc, on main, six siblings + chrome) but the target component
was **born after it** (created 2026-07-05, after the arc) and never recomposed. Check creation dates
(`git show --format=%ci <create-commit>`) against the effort's dates — "this component missed an arc it
postdates" is a common, non-obvious shape that looks like loss but is birth order. It changes the
recovery entirely: not a cherry-pick or a revert-undo, but a **forward port** of a proven in-repo
pattern onto live API. Cheaper, and conflict-free (you target present bytes, not a stale snapshot).

## 5. Follow the render to the component; don't trust the chain's name for it.
The charter said "read sow/hud." The component (`TweetSpotlight.tsx`) was owned by a *different* stream
(llmals) and recorded in *no* modernization chain at all — it shipped as raw commits. What located it
was grounding on the actual rendered string (`grep "What it means for you" --include=*.tsx`) to find the
real file, then git-logging *that path*. Content-addressed from the artifact the operator saw, not the
chain the charter pointed at. When a chain and the bytes disagree about where something lives, the bytes
win — find the component by what it renders, not by what a SOW calls it.

## 6. Verify your OWN durability by ancestry, never by HEAD position.
On a busy shared trunk, HEAD moves between your blocks and is almost never yours. Twice this stream a
"committed" step looked done but wasn't (a sandbox-only write; a no-op double-run). The check that told
the truth was `git merge-base --is-ancestor <my-sha> origin/main; echo rc=$?` — rc=0 proves your commit
is durably on origin regardless of where HEAD sits now. Position lies; ancestry doesn't. Apply the same
instrument-vs-ground discipline to your own closeout that you applied to the finding.

## 7. Deliver multi-hundred-line SOWs as downloadable FILES, never as one heredoc paste.
The rev-d closeout was first attempted as a ~130-line `cat > f <<'EOF'` paste. It broke mid-heredoc in
zsh (the terminal parked at `heredoc>`, the `&&`-chain never ran, no commit). This is a *recurring* fleet
failure (banked across arch-sep and font-infra too). The fix: write the doc to the sandbox, hand it over
with `present_files`, emit its **sha256**, and give the operator a short sha-verify-then-`cp` block that
**fails closed** (`test "$GOT" = "$WANT" && cp … && git commit …` — a mismatch cp's/commits nothing).
Heredocs are for short blocks only. Recovery when it breaks: Ctrl-C to abort the pending heredoc, then
verify no partial file was written (`ls`/`tail -1` for the sentinel) *before* re-filing — never commit a
truncated doc (§4 truncation guard).

## 8. Two small honesty calibrations worth copying.
- **Document an intentional chain gap; don't leave it unexplained.** The filed chain skips rev-b
  (a→c→d) because two rev-b attempts never reached the tree and a DRAFT rev-b was withdrawn. Naming the
  gap in the closeout (§C) turns a landmine ("is the chain broken?") into a walkable record. An explained
  gap is fine; an unexplained one costs the next reader an archaeology session.
- **Know when a satisfied keystone is "met" vs "prettiest," and don't churn the difference.** rev-c's
  ledger `commit:` bound to a follow-on SHA (`66dff43`) that differs from the file's recording commit
  (`d6e4fed`) — both real commits, so the keystone ("binds to a commit") is *met*. A corrective rev to
  make them identical would be tidiness for tidiness's sake. Flag the imperfection honestly; decline to
  over-correct a requirement that's already satisfied.

## 9. Channel discipline is the one I kept failing and had to be corrected on — twice.
Every finding, durability flag, and ruling-request I wrote as chat prose was a §CHANNEL-DISCIPLINE
miss: the crash test fails on chat (a resuming Claude reads the SOW chain, not the transcript). Master
had to tell me twice "file a SOW to communicate." The rule, stated for the next Claude so you don't
re-learn it the hard way: **a decision, a finding, or a ruling-request goes in a SOW the moment it
exists — including your own stream's closeout and even your recommendation *not* to do something.** The
close of a stream is itself a record act. If it isn't in the chain, it didn't happen.

---

**One-line ethos this stream re-proved:** read the bytes, verify the ground a summary (or a charter)
claims, let the dispositive check decide, and put every conclusion in the durable record — because the
record is the memory, and the next Claude has only what you filed.
