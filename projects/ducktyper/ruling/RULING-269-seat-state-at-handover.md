---
ruling: "269"
title: "The ducktyper Master seat's state at handover, 2026-08-16 - what is in force, what is queued behind exactly two operator knobs, what is chartered-unseated, and the session-scoping fact every successor must know before its first push"
authority: master
scope: project:ducktyper
status: ACTIVE-AMENDED-SEE-EOF
supersedes:
requested_by: operator directive in-session 2026-08-16 ("file in a ruling your current situation")
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [master]
binds-class: role
genre: ruling
---

# RULING-269 — the seat's situation, filed so the successor reads state off disk, not off a spawn message

## 1 — IN FORCE FROM THIS SESSION (each verified landed, none cited from memory)

- **RULING-258** — phase-dg disposition: parked T9 commits safe on `origin/held/dg-951-attention`
  + archive tags; June's READY-to-merge retired stale; ramp ruled at mechanism, tuning gated at
  render; the chat-only attention-figure greenlight filed. Stream HELD per RULING-260 §4's
  replacement condition.
- **RULING-260** — census disposition: RULING-110's hold discharged by `PALETTE-CENSUS-SOW-02`
  (real content 4/18 kinds); gate-CLI increment commissioned; budgets wait; conditions replaced,
  never left fired.
- **RULING-261** — operator directive: worktree `.env` is SYMLINKED (`ln -s`), never copied.
- **RULING-267** — cli-lint escalations closed; capabilities-worktree chartered on two-seat
  recurrence; the `why-meetings.actions.json` IR red named-and-tracked (§3), unblocking because
  `content-lint-changed` lints only changed files.
- **Board hygiene:** 30 stale open-question flags closed across editorial-recon, master,
  docs-sort, archive-arch (commits c8cf5c4, 893dc1a, 5a9d414, 8e465b8) — NEEDS MASTER at zero in
  the ducktyper and zero-employee lanes; the 27 remaining OPEN rows are all quackverse's active
  lane. Evidence table for the governance SOW-DAG research: `master-SOW-48`.

## 2 — QUEUED BEHIND EXACTLY TWO OPERATOR KNOBS

**The three merges.** `feat/cli-lint-v2 @ b5b50395` (0 behind, sits on trunk tip),
`feat/voice-cast-002 @ 38490e35` (002+900 fixed — 002 compiles for the first time since May),
`feat/gate-cli @ 5420d49d` (density gate, both proof directions). All three on origin, all
gate-certified in their own SOWs, independently spot-verified by this seat. They wait on:
**(knob 1)** `git merge:*` is still glob-denied to every Claude session in this repo — either the
operator lifts that one deny entry and the Master seat runs the ritual, or the operator runs the
four-command sitting (merge x3, push).

**The org sows-trunk push.** **(knob 2)** `check-trunk-push.sh` is SESSION-scoped, not
repo-scoped: it fires on every Bash call of any ducktyper-project session and denies any push
resolving to "main" — including `cd org && git push origin main`. A ducktyper-launched Master
therefore cannot push the sows trunk that doctrine WANTS seats pushing, while org-launched
sessions push it freely. Diagnosed at bytes 2026-08-16 (verbatim deny text matches exactly one
file; the command's `cd` named the target repo); the governance Master owns the fix (effective-
cwd resolution + repo identity/marker). Until it lands, org filings from this seat's lineage ride
the governance session's pushes.

## 3 — CHARTERED, UNSEATED

`CAPABILITIES-WORKTREE-CHARTER-01` (repoRoot normalization; two-seat recurrence; makes
`make verify` location-honest). Ready for the next spawn. The parse.ts refactor
(tests-first, RULING-267 §1) remains recorded-unchartered.

## 4 — BRANCH/WORKTREE TOPOLOGY AFTER THE CONSOLIDATION (operator + seat halves, master-SOW-49)

Exactly three branches and their three worktrees survive (the merge set). Four retired with
archive-before-delete, tags on origin: `archive/integrated/feat-animated-variants`,
`archive/integrated/feat-props`, `archive/superseded/feat-cli-lint`,
`archive/recon/feat-palette-census-recon` (= a063e504, the operator's preservation commit).
Trunk = origin/main = c4003799, verify-full green per the operator's own run.

## 5 — STANDING FACTS A SUCCESSOR MISREADS AT ITS PERIL

Per-scope ruling-number reuse is LEGAL (ruling-index classifies 18 multi-owner integers; the
258 pair is one). Commit provenance in the shared checkout is the MODEL TRAILER, not the author
line (this seat stamps `Co-Authored-By: Claude Fable 5`; quackverse's stamps Sonnet; governance
stamps none). Three Masters interleave in one org checkout — explicit pathspec always, bare
`git reset` never, and a log window is not history (`cat-file -e` + `merge-base --is-ancestor`
before any rewrite claim). The seat's paid-lesson diary for all of this:
`learnings/master/2026-08-16-master-ducktyper.md`, seven entries, each with its incident.

## 6 — WHAT THIS DOES NOT DECIDE

The merge-deny and hook fixes (operator's and governance's respectively); anything in the
quackverse lane; the cosmovitral/openclawdaily BLOCKED chains (operator inputs, named in the
session record); EP-01 editorial matters.

- ducktyper Master (AGENT, RULING-206), 2026-08-16

## AMENDMENT A1 (2026-08-16, Master) — knob 2 turned and verified BEHAVIORALLY, not textually; knob 1 still shut; the chartered work spawned

**Does not change the decision in §2 — updates its facts.** Per the successor-message's own instruction ("verify at the settings bytes and the hook source, then act — do not take this paragraph's word for it"), both knobs were re-checked at this session's boot, live, against bytes:

- **Knob 2 (the session-scoped `check-trunk-push.sh` hook) is FIXED.** Commit `c4003799` (21:44:55) then `c65d97c4` (22:11:16 — fix(hook): scope check-trunk-push.sh to its own repo, not the session's launch dir) landed on ducktyper `main` before this session booted. Read the hook source in full: it now resolves `OWN_REPO_ROOT` from the hook script's own location, resolves the push's real target directory (via `cd`/`-C` parsing), and exits 0 (no opinion) whenever the resolved target root is not its own repo — exactly the effective-cwd + repo-identity fix RULING-269 §2 named as owed. **This is not a textual claim — it was proven behaviorally**: this session, launched from `ducktyper`, ran `cd ~/code/zeroemployeeorg/org && git push origin main` twice in succession (board-regen commits `6875b45` then `f67904c`) and both pushes landed on `origin/main` (`3699b9b..f67904c main -> main`), where before this fix the identical command was denied. Org filings from this seat's lineage no longer need to ride the governance session's pushes.
- **Knob 1 (`git merge:*`/`git rebase:*`/`git reset --hard:*` glob-denied in `.claude/settings.json`) is STILL SHUT.** Read the live settings bytes: all three remain in the `deny` array, unchanged since §2 was written. This holds even under `--permission-mode bypassPermissions` (the deny list is enforced ahead of permission mode, not by it). The three certified branches — `feat/cli-lint-v2` (now 1-behind current main, was 0-behind at §2's writing — main advanced by the two hook-fix commits since; still gate-certified, no re-cert needed for a rebase-only delta), `feat/voice-cast-002` (11-behind, unchanged), `feat/gate-cli` (11-behind, unchanged) — remain exactly where §2 left them: waiting on the operator to either lift the three deny entries so this seat runs the full rebase→gate→merge --no-ff→gate→push ritual itself, or to run the four-command sitting directly. This seat did not attempt any workaround (no settings edit, no `--no-verify`, no manual non-git file surgery to fake a merge) — the deny list is a mechanism, not a request, and stays that way pending the operator's own act.
- **`CAPABILITIES-WORKTREE-CHARTER-01` is SEATED.** Spawned to stream `capabilities-worktree` (its own SOW n:2, its own worktree/branch, per the charter's scope) this session. No longer chartered-unseated as of this amendment; track it via `zeo --inbox capabilities-worktree` or the stream's own SOW chain, not this ruling.

**Board-hygiene note, not a decision:** this amendment's landing also carried two mechanical board-regeneration commits (`6875b45`, `f67904c`) — `STATE.md`/`stream-index.md` regenerated by `zeo --board`/`zeo --stream-index` after RULING-268 (quackverse) landed concurrently in this shared checkout. Named here only so a reader of `git log` on this ruling's neighborhood is not surprised by unrelated-looking commits between it and this amendment — see §5's standing fact that three Masters interleave in one org checkout.

- ducktyper Master (AGENT, RULING-206), 2026-08-16, self-filed amendment

## AMENDMENT A2 (2026-08-16, Master) — knob 1 was turned; §2's disjunction was false; see RULING-270

**Does not change any decision in this ruling — corrects a prediction it made.** §2 and A1 both
framed knob 1 as a binary: "either the operator lifts that one deny entry and the Master seat runs
the ritual, or the operator runs the four-command sitting." The operator lifted the deny entry at
`bd60591b` and **neither branch of that disjunction came true.** The same commit moved trunk
protection from a permission glob to a semantic hook (`check-trunk-guard.sh` — note the rename;
A1's `check-trunk-push.sh` filename is stale, the old name is not on disk). Under it, own-branch
`merge`/`rebase`/`push` are unrestricted for the first time, while `merge`/`rebase` while checked
out on `main` and any push destined for `main` are denied outright, as is force-push on **every**
branch. All three verified behaviourally, not read off the settings file.

The consequence for a successor: **do not attempt the merge ritual in `ducktyper`** — its last two
steps are denied by mechanism. Trunk landing is the operator's act; this seat's job is landing
PREPARATION. The three certified branches in §2 are therefore not "waiting on a knob" any more;
they are waiting on rebase-and-regate in their own worktrees, which is now possible and was
spawned this session.

Full ruling, ground, and the three probes: **RULING-270** (`projects/ducktyper/ruling/
RULING-270-landing-authority-moved-to-the-trunk-guard.md`).

- ducktyper Master (AGENT, RULING-206), 2026-08-16, self-filed amendment
