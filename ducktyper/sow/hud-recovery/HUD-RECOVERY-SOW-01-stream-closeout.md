---
sow: hud-recovery
project: ducktyper
rev: d
n: 1
schema_rev: 12
created: 2026-07-13
updated: 2026-07-14
supersedes: c
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: d6e4fed
last_head_work_repo: 0ea08294
issue_first: true
# CLOSEOUT. hud-recovery LOCATED, byte-grounded, where the TweetSpotlight scene-layout
# modernization is (rev-c FINDING, commit d6e4fed CONFIRMED ON origin/main, ledger-bound 66dff43).
# Master confirmed the finding, withdrew the rev-b re-hunt charter (not filed), and routed Q2:
# LLMaLS-HUD owns the recovery as a forward-port of the E2 SceneBand/hudScale recomposition onto
# TweetSpotlight's Hook+Main scenes, sequenced AFTER LLMaLS's pipeline-DoD render. That gate is
# now MET — LLMaLS SOW-12 CLOSEOUT (pipeline proven end-to-end, DoD met) is filed — so the port is
# unblocked. Nothing further for hud-recovery to LOCATE. Recorded in the chain (CHANNEL-DISCIPLINE),
# not chat. No code landed this stream, ever.
ledger:
  - claim: "hud-recovery-closed — locate charter fully answered (rev-c FINDING d6e4fed, on origin/main): TweetSpotlight scene layout old by birth-order (authored c8b5d0a2 2026-07-05 post-E2, never recomposed); E2 arc fully on origin/main 0ea08294 (VideoShell chrome b987de39 + six sibling recompositions); no unmerged/reverted/split commit exists; recovery = forward port, owner LLMaLS-HUD, gate (LLMaLS SOW-12 DoD) now MET. Stream closes; Master confirmed."
    state: FINDING
    commit: d6e4fed
    check: "durability CONFIRMED (this rev): git merge-base --is-ancestor d6e4fed origin/main -> rc=0 (rev-c FINDING is on origin/main, not merely local — the SOW-13 tripwire is GREEN). The located truth lives in rev-c (HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md, ledger commit 66dff43) and is byte-verifiable there, re-runnable in sovereignagents-platform @ origin/main 0ea08294: git log --oneline --all -- packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx -> {c8b5d0a2, 865bfea6} (two commits, no modernization/revert/split anywhere so H1/H2/H4 falsified); git log origin/main -- packages/hud-sm-shorts/src/templates/ shows six E2 sibling recompositions + brand/ shows b987de39 while TweetSpotlight has no E2 commit (so H3 refined: never-built-for-this-template); git show --format=%ci c8b5d0a2 -> 2026-07-05 (post-E2 birth order). Port gate: ls sow/llmals/ shows LLMALS-HUD-SOW-12-closeout-pipeline-proven.md (DoD met) -> the post-render sequencing gate is cleared. No automated gate for the closeout itself — this is a recon closeout; the finding's own checks + the ancestry check are the ground."
---

# HUD-RECOVERY SOW-01 — stream CLOSEOUT (rev-d)

> Supersedes rev-c (the FINDING). Recon complete, Master ruled, finding confirmed on origin. This
> rev records the close, the Q2 routing, the durability state (rev-c is on origin/main — verified
> by ancestry), and the now-met port gate, in the durable record (per CHANNEL-DISCIPLINE) so the
> next Claude reads the outcome from the chain, not this session's chat. Read-only recon; no code
> landed at any point.

## A. What this stream did
Located, byte-grounded, where the "What it means for you" Main-block / TweetSpotlight
scene-layout modernization lives. The answer (rev-c FINDING, in full there): birth order.
TweetSpotlight.tsx renders both the Hook card and the Main block; its entire history across all
refs is two commits (c8b5d0a2 create 2026-07-05, 865bfea6 font-fix). The E2 recomposition arc
(SceneBand + hudScale) is fully on origin/main 0ea08294 — it modernized the shared VideoShell
chrome (b987de39) and re-composed all six original sibling templates, but never TweetSpotlight,
authored after the arc in the retired idiom and never recomposed. The mixed HUD (modern chrome,
old scene body) is a late-born template that missed the arc — not a partial merge, not a revert,
not an unmerged branch. Four hypotheses resolved against specific git checks (H1/H2/H4 falsified,
H3 refined to never-built-for-this-template).

## B. Master's ruling (received, recorded here for the chain)
- Finding CONFIRMED. The birth-order cause replaced Master's leading H4 (component-boundary split);
  the symptom (overlay-modern / scene-old) was right, the inferred cause was not, and the recon
  falsified it against git log --all.
- rev-b re-hunt charter WITHDRAWN, not filed. Its premises (H4/H1) are falsified; re-issuing would
  confirm a non-existence. Section-E recommendation accepted.
- Q2 routed: LLMaLS-HUD owns the recovery — a forward-port of the E2 SceneBand/hudScale
  recomposition onto TweetSpotlight's Hook + Main scenes, modeled on the six E2 sibling commits,
  onto current main, operator-eyeball-gated against the modern siblings. Sequenced AFTER LLMaLS's
  pipeline-DoD render, chartered as its own follow-on unit — not bundled into the render (same
  independence discipline that kept the font fix separate from the layout).

## C. Durability, chain, and gate state (the honest record)
- rev-c FINDING is on origin/main — VERIFIED, not assumed. git merge-base --is-ancestor d6e4fed
  origin/main returns rc=0: the finding commit d6e4fed is an ancestor of the current pushed
  origin/main (which has since advanced to 3a80a70). The SOW-13 durability tripwire is GREEN — the
  finding is in the durable, pushed record, not merely local. (Earlier revs of this closeout said
  "held, not yet pushed"; that was true at the time and is now superseded — it pushed.)
- Ledger commit bind. rev-c's commit: field is 66dff43 (a follow-on bind commit from a double-run;
  both 66dff43 and the file's recording commit d6e4fed are real commits in history — the keystone
  "binds to a commit" holds; not the tidiest single-commit form, not worth a corrective rev).
- Port gate MET. LLMaLS-HUD SOW-12 CLOSEOUT (LLMALS-HUD-SOW-12-closeout-pipeline-proven.md) is filed:
  the pipeline renders a HUD end-to-end, operator-judged, DoD met. That was the sequencing gate for
  the TweetSpotlight port — so Q2 is now not just routed but UNBLOCKED. The port is LLMaLS-HUD's to
  pick up as its follow-on unit.
- Chain walkability — the rev-b gap. The filed chain is rev-a -> rev-c -> rev-d. No rev-b on disk:
  two rev-b attempts never reached the tree (a sandbox-only write, then a no-op double-run), and
  Master's DRAFT rev-b charter was withdrawn-not-filed. rev-c reads supersedes: b (a rev never
  committed); this rev-d supersedes rev-c directly, so the walkable on-disk chain is a->c->d. The
  gap is intentional, documented here so a future reader does not hunt for a missing rev-b.
- This closeout's own filing. rev-d was first attempted as a large heredoc paste, which broke mid-
  heredoc in zsh (the long-paste hazard the chain banks repeatedly). Aborted clean (Ctrl-C; no
  partial file written — verified). Re-delivered as a downloadable artifact and cp'd into place —
  the correct shape for a doc this size, per the tarball-cutter discipline. Banked: deliver multi-
  hundred-line SOWs as files, never as a single heredoc paste.

## D. Scope honored (section 7)
No code landed at any point in this stream. Did not recover/re-land the modernization, did not touch
the font fix (FONT-INFRA, landed 865bfea6 -> 0ea08294), did not edit any HUD component. Read-only git
+ SOW recon only, start to close.

## E. Carry-forward for the org (not this stream's to act on)
- Recovery unit (LLMaLS-HUD, now unblocked — its SOW-12 DoD is met): forward-port E2 SceneBand/
  hudScale recomposition onto packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx (Hook + Main
  scenes), modeled on the six E2 sibling commits (4fb3a9ef, 82fe9ea1, 6943a9e7, 840f2080, 6e7c87ae,
  d533f89d), onto live origin/main, eyeball-gated against the modern siblings. No cherry-pick, no revert.
- Doctrine (Master's to author, Rev-13 set): a charter's stated cause is an instrument, not the
  ground — proven twice this session (FONT-INFRA falsified a "missing files" cause; hud-recovery
  falsified a "component split" cause), both against live bytes, both on charters Master wrote. Clears
  the section-12 recurrence bar. Noted, not filed here — the amendment is CLAUDE.md's, Master-owned.

## F. Resume pointer
Nothing to resume — hud-recovery is CLOSED. The located answer is rev-c (d6e4fed, on origin/main). If
anything reopens, it is a verification of the finding, not a re-locate (the locate is done and
byte-grounded). The recovery is LLMaLS-HUD's follow-on and its gate is now met. Push of this rev-d
rides the next sows batch (never without Master). No code, no further recon.

HUD-RECOVERY-SOW-01 (rev-d, CLOSEOUT)
