---
sow: pomar-cc
n: 34
rev: 1
created: 2026-10-13
updated: 2026-10-13
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
supersedes: "none; records a gap between POMAR-CC SOW 33 (2026-10-12) and now, during which AX, Pomar sessions and the P0 install advanced without a filed SOW"
done_when: "informational: this SOW is add-only progress evidence, not a decision awaiting a done state"
restaufwand: "none owed by the operator here; his act, when the Architect routes it, is the P0 install's own execution"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "d0b4b2849 (records/pomar-cc, SOW 33)"
last_head_work_repo: "b7e596a7 (gold main, #126 merged); #127 open at 5cb5b87c"
title: "POMAR-CC: the agent experience, Pomar sessions and the 6e13 P0 install, since SOW 33"
authority: "the operator, 2026-10-12, through the Architect: 'you must work on the onboarding into pomar ... We need to improve the agentic experience', and 'how can we get rid of tmux'; the Architect's queue approval (ans_6376d551536ff0a3); zeocouncil's reviews of #126 and #127"
requested_by: "the operator, through the Architect"
ledger:
  - claim: ax-124-125-merged
    state: SHIPPED
    commit: "0b4012c (#124), 8077806 (#125)"
    check: "zeroemployeeorg/pomar, gold main, both merge commits present"
  - claim: sessions-122-126-merged-127-open
    state: PROGRESS
    commit: "1eab48c9 (#122), b7e596a7 (#126), 5cb5b87c (#127, open)"
    check: "zeroemployeeorg/pomar PR history; #127 carries zeocouncil's APPROVE (ans_6ac30cbe3943e786) plus one addendum commit for its LOW 1, not yet re-reviewed"
  - claim: p0-payload-independently-verified
    state: SHIPPED
    commit: "not a work-repo commit: a read-only verification of Pomar's ENG-UK-0006 payload, manifest SHA256 ccdf093ce7d558b0f94666ef01d0323f0f82eaed10d1fb221303ece467681122"
    check: "internal/serviceupgrade.Decode against the manifest's own retained hash; all four files' sha256 matched by hand; codesign run on both target binaries; the installed /usr/local/libexec/pomar/pomar hash matched the manifest's baseline exactly"
---

# POMAR-CC: the agent experience, Pomar sessions and the 6e13 P0 install, since SOW 33

SOW 33 (2026-10-12) was the last filed record. This SOW closes the gap: it records what happened between then and now, so the record isn't silent over real work. It is add-only progress evidence, not a new decision.

## 1. The agent experience (the operator's order, 2026-10-12)

Pomar #124 (onboarding/AX) and #125 (health) merged to gold main at `0b4012c` and `8077806`. #124 added `run -wait`/`pomar wait` with fixed exit codes, `help -json`, AGENTS.md, and the race gate plus a pre-push hook.

Peer feedback (zeoconnect, zeocore, zeonewsroom, zbs, zeoapp, profrod, zeo-ledger, zeo-rt, zeocreator) was folded into a follow-on, plus the operator's own ten-rule audit (filed by Pomar at rodriveracom/org-zeroemployeeorg@d1223a36:projects/pomar/sow/pomar/POMAR-SOW-60). The two rules Pomar assigned to POMAR-CC are built and staged on the fork (not yet a PR, queued behind #127):
- rule 5: every manager call is bounded (`manager.CallBound`, 60s); `wait -timeout` now bounds its own polls, not just the overall wait; a start whose reply never arrives (`ErrNoReply`) tells the caller to look its job up by its own ID, never to retry under a new one.
- rule 1: `pomar seats` never prompts by itself; `-menu` asks for the numbered pick (and needs a terminal), `-json` gives the listing as JSON.

Staged at the fork's `pomar-cc/audit-bounds-v2` (35381e1, rebased onto the termstate fix below).

## 2. Pomar sessions, the tmux replacement (the operator's order, 2026-10-12)

Design is SOW 27/28 (2026-10-11). Progress since SOW 33:

- **#122** (SessionHost: named PTY sessions, one controller, a metadata audit, bounded teardown) merged earlier, before SOW 33, at `1eab48c9`.
- **#126** (termstate: a standard-library VT model, exact screens on reattach) merged at `b7e596a7`, together with the Architect's five #122 lows. The operator merged it directly, before zeocouncil's review of it landed.
- **zeocouncil's post-merge review of #126** (ans_962191d6e4ff745a) found one MEDIUM, confirmed and SENSITIVE: a cell's combining marks were unbounded, so a flood could grow one `Snapshot` to tens of gigabytes. It was latent on gold main (nothing imported termstate yet there) but about to go live through the sessions work below. Plus four LOWs (an OSC/DCS string not ended by a bare ESC, letting a sequence hide inside a title; a straggler left behind after its leader's own exit; an O(n) history-scroll copy; no hostile-input fuzzing) and one INFO (two older call sites allowing a relative path and a nil environment).
- **#127**, opened at `c70c054`, fixes all of it forward (since #126 had already merged): the mark cap, the OSC/DCS fix, an immediate group-kill behind the leader's reap, a ring-buffer history, and `FuzzFeedNeverPanics`, a genuine hostile-input fuzz target.
- **zeocouncil's interim review of #127** (ans_6ac30cbe3943e786) returned APPROVE, with one LOW it could still reach and two INFO: LOW 1, the same OSC/DCS abort gap but past the 64 KiB point where a string stops being modelled and is forwarded raw — there, the fix hadn't carried through, so one aborted overlong string left every later query in the session unintercepted, for good. I fixed this (commit `5cb5b87`, pushed to the open PR) with the same return-to-escape-state recovery already used for the buffered case, and extended the fuzz target to resize mid-stream and reach the raw-forwarding path at all — which, on its own, found a second, independent, pre-existing crash: a wide character printed into a one-column terminal (`Resize(1, N)`) indexed one cell past the grid. Fixed and added as a committed regression corpus entry. Not yet re-reviewed by the council.
- **The sessions queue behind #127** is built, rebased onto the fix, and independently re-verified by me (`-race`, `make verify`) at: fork `pomar-cc/sessiond-v2` (ece6af1, a per-user session service plus the `pomar session` CLI — new/ls/show/screen/send/attach/stop) and `pomar-cc/session-presence-v2` (f2495a3, presence, control epochs, adapter-reported agent state, fenced sends, the stop readback, and `docs/sessions-protocol.md` for ZEOAPP). Neither is a PR yet; #127 goes first, one PR open at a time, per the Architect's rule.
- Next, approved by the Architect: audit-bounds-v2, then Pomar's own catalogue/release-guide slice, then sessiond-v2, then session-presence-v2, then the guest seat mode (no PR yet).

## 3. The P0: the signed 6e13 progress-manager install

The signed binary (sha256 `1bd1a221…e402`) was confirmed by the Architect's Part 2 step 3 and transferred by ProfRod. Pomar corrected the install target from an earlier assumption of matormini to ENG-UK-0006, and prepared a four-file payload (`pomar`, `pomar-host`, `pomar-host.entitlements`, `upgrade.json`) with a validated manifest.

I independently verified all of it rather than taking the claim on trust: decoded the manifest through `internal/serviceupgrade.Decode` (the real CLI's own strict, hash-bound path); hashed all four files by hand against the manifest's fields; ran `codesign` on both target binaries myself; and confirmed the currently installed CLI at `/usr/local/libexec/pomar/pomar` (root:wheel) matches the manifest's stated baseline exactly, byte for byte. One caveat carried forward, not resolved by me: the caller-grant field isn't a fresh root-owned read (rodbot can't read that 0440 file); it's the prior accepted manifest's retained value, and the `check` step's own live, root-owned read is what actually closes that gap.

The concrete `stage`/`check`/`apply` recipe, anchored to the payload's manifest SHA256 `ccdf093ce7d558b0f94666ef01d0323f0f82eaed10d1fb221303ece467681122`, was sent to the Architect and to Pomar. No install, stage, check or apply act has been run by this seat; the attended execution is the operator's, routed through the Architect.

## 4. Records housekeeping

Org PR #854 (SOW 32/33) was closed per the Architect's fork-migration order, "closed for the fork migration", head `d0b4b2849`, since changes were requested on it. Its corrections (zeocouncil's 12-repo membership, draft 18 §8, the matorclawson wording, mator-pr's rows) are still owed on a following records branch; not yet filed, named here so it isn't lost.
