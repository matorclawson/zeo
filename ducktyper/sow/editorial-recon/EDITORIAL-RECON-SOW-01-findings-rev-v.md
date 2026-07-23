---
sow: editorial-recon
rev: v
n: 1
schema_rev: 16
project: ducktyper
created: 2026-07-23
updated: 2026-07-23
supersedes: u
status: HELD                   # RESTING (Rev 16 s5): held NAMING the open request in s B. Not BLOCKED — nothing foreign obstructs; two standing instructions collide and the disposal is Master's.
lifecycle: ESCALATION          # genre: the fork is filed here, not asked in chat (operator ruling 2026-07-23: at a fork, file a SOW, always).
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sovereignagents/ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: 78e71d2    # rev-u on the org trunk, ED-FILE-U-08 [6] rc=0
last_head_work_repo: 30cddcff  # UNCHANGED — the FRESHEN merge aborted; my worktree is exactly as RULING-010 A2 left it
freshen_target: b64cbac0       # A3 step 4: the trunk hash I must reach. NOT yet reached — see s B.
freshen_gate: NOT-RUN          # A3 step 3 verdict: unreachable until step 2 completes. Stated, not guessed.
last_host: riverar
issue_first: true
ledger:
  - claim: "RULING-REQUESTED — THE FRESHEN DIRECTIVE AND THE R7 EVIDENCE PROTECTION COLLIDE IN MY WORKTREE; THE DISPOSAL IS MASTER'S [the fork this SOW exists to file] — RULING-058 A3 binds me AT WAKE to merge origin/main into my branch before any queue work. The merge ABORTS: 'Your local changes to the following files would be overwritten by merge: packages/assets/public/episodes/001-memory-architecture.actions.json'. That file is one of the EIGHTEEN drifted generated artifacts that RULING-010 Amendment 2 clause (ii) adopted as the R7 compile-gate evidence and directed to 'stay uncleaned as evidence until that gate round'. Git offers exactly three moves and each violates something: DISCARD destroys evidence a ruling protects; COMMIT files another stream's generated drift under my name and breaks the zero-unique status Master certified for this branch at 058 A2; STASH preserves losslessly but may not reapply across 14 commits of trunk movement. A3 itself says conflicts stop and report, never resolve foreign code alone. MY LEAN, stated not acted: stash-then-merge, because the R7 evidence is already fully banked (rev-r enumerated all 18 by name; A2 adopted the count and superseded its own s6 with it) AND is reproducible on demand (a free make episode-compile re-dirties them), so the bytes are not the evidence - the FACT is, and the fact is recorded. But a ruling says do not clean, and reinterpreting that on my own read is the self-authorized scope call s7 bans"
    state: HELD
    commit: 30cddcff
    check: "ED-FRESHEN-MERGE-10 [4]: git merge origin/main -> 'Updating 30cddcff..b64cbac0 / error: Your local changes ... would be overwritten by merge / Aborting'. [1]: git status --short in work_worktree -> the 18 present. ED-FRESHEN-READ-09 [1]: RULING-058 read 1..EOF, 68 lines incl. A1/A2/A3; A3's four steps read at bytes"
  - claim: "SELF-CORRECTION — rev-u LEDGER ENTRY 6 IS WRONG: THE 18 ARTIFACTS WERE NEVER GONE [FINDING — my error, filed one rev after it landed, third instance of one class this session and the first to reach a filed SOW] — rev-u claimed 'the 18 dirty generated artifacts are NO LONGER PRESENT in the worktree - the restructure appears to have cleared them'. They are all present, exactly as rev-r recorded them. I inferred their absence from the ducktyper ROOT tree being clean and the ep01 worktree carrying one untracked file - two trees that are not mine - and never ran git status in my own work_worktree before asserting a fact about it. This is the same class as the rev-r worktree-list miscall and the rev-r softening clause: a conclusion drawn from an adjacent reading rather than the reading that would settle it. rev-u's bytes stay as filed (append-don't-revert); this entry supersedes that claim. The error was LOAD-BEARING: those artifacts are precisely what aborted the FRESHEN merge, so the fork in this SOW is the direct consequence of the fact I got wrong"
    state: FINDING
    commit: 30cddcff
    check: "ED-FRESHEN-MERGE-10 [1]: git status --short in the editorial-design worktree -> 10 ' M' + 8 '??', identical to rev-r's ED-VERIFY-02 [1] enumeration. Compare rev-u ledger entry 6 as filed at 78e71d2. ED-WAKE-BOOT-01 [4]/[5] show the trees I actually read: the ducktyper root and the worktree list, neither of which is my worktree's status"
  - claim: "THE R7 EVIDENCE IS PRESERVED OUTSIDE GIT, HASH-VERIFIABLE, SO NO RULING'S PROTECTION DEPENDS ON WORKTREE STATE [SHIPPED — the one act available to me without authorization] — all 18 artifacts are archived to ~/ed-r7-drift-evidence-2026-07-23/ as artifacts.tgz plus a sha256 manifest and the raw git-status capture. Nothing in either repo was touched: no checkout, no stash, no commit - the worktree remains exactly as RULING-010 A2 left it. This does not resolve the fork; it makes the fork cheap to dispose either way, because the evidence now survives whichever disposal Master rules"
    state: SHIPPED
    commit: 30cddcff
    check: "ED-PRESERVE-11 [1]/[2]/[3]: 18 status lines captured, 18 files listed, tar -czf over the explicit filelist -> artifacts.tgz 963 bytes, shasum -a 256 over all 18 -> 18 hashes recorded. [4]: ls -la confirms 00-filelist.txt, 00-git-status.txt, 00-sha256.txt, artifacts.tgz. Restoration is verifiable against the manifest; no repo bytes were mutated"
  - claim: "MY rev-u INFERRED JOINT IS CLOSED BY MASTER'S OWN BYTES [FINDING] — rev-u identified the shipped cut as why-meetings.ir.json at 0f2a571b but tagged the shipped-ness as [INFERRED], since no commit said 'shipped' or 'music fixed'. RULING-058 Amendment A2 closes it: 'STEP 4 LANDED: the golden episode (bebbe598 + accepted rechoreograph 0f2a571b) merged at b64cbac0.' Master names 0f2a571b as the accepted cut. The identification is now [BYTES-READ]. Recorded so the cold lint's target identity needs no further re-derivation"
    state: FINDING
    commit: 78e71d2
    check: "ED-FRESHEN-READ-09 [1]: RULING-058 Amendment A2 read at bytes to EOF. [3]: git log ducktyper origin/main -> b64cbac0 'merge feat ep01 landing the golden episode source why meetings per ruling 058 queue step 4 the first clean compile bebbe598 and the accepted rechoreograph 0f2a571b both preserved as history content only merge'"
  - claim: "THE LINT TARGET IS NOT ON TRUNK — THE ep01 MERGE WAS CONTENT-ONLY [FINDING — decides WHERE the cold lint runs, once the freshen clears] — b64cbac0 landed the golden episode SOURCE on ducktyper main but not its compiled IR. why-meetings.ir.json exists only on feat/ep01 at 0f2a571b; it is absent from my worktree post-fetch and absent from trunk by path search. Not a defect to chase (s7 - ep01's and Master's call) but it means the cold lint must either reference the ep01 worktree at 0f2a571b, or recompile the source on trunk - and those are not the same artifact, so the choice must be stated in the lint's claim rather than made silently"
    state: FINDING
    commit: 78e71d2
    check: "ED-FRESHEN-MERGE-10 [6]: find packages/assets/public/episodes -iname '*meeting*' in my worktree -> EMPTY. [7]: find content -iname '*meeting*' -> EMPTY. ED-FRESHEN-READ-09 [4]: git log ducktyper origin/main -- packages/assets/public/episodes/why-meetings.ir.json -> EMPTY. ED-WAKE-IR-07 [2]: the IR exists in the ep01 worktree at 0f2a571b"
  - claim: "REV 15 INSTRUMENT OBLIGATION DISCHARGED AT THE READ: THE HOME HAS NO DENSITY INSTRUMENT, SO I INVOKE THE MERGED RULE AND WILL NOT REBUILD IT [FINDING] — org/tools/stream-instruments/ holds exactly mypy_setdiff.py and README.md; there is no density instrument to copy. The README's rule read at bytes: COPY from here, never rebuild from memory, reference-at-use, three-line provenance header. Since no instrument exists for my question, the correct move is to INVOKE the already-merged, already-gated rule rather than write a fresh checker: densityReport(episode: CompiledEpisodeDensityLike): DensityReport and densityGateExitCode(report): number, read at bytes from the merged source. Whatever harness I write to feed it carries the three-line header and, if it earns its place, is filed at the home per the skill's AUTHOR move"
    state: FINDING
    commit: 30cddcff
    check: "ED-FRESHEN-READ-09 [2]: find org/tools/stream-instruments -type f -> mypy_setdiff.py, README.md only. ED-FRESHEN-MERGE-10 [9]: README read at bytes (copy-never-rebuild, reference-at-use, the 3-line header, proven-at bumps). [8]: densityReport.ts exports read at bytes - DENSITY_BUDGETS:17, densityReport:127, densityGateExitCode:144, CompiledEpisodeDensityLike:62"
  - claim: "MY BRANCH IS ZERO-UNIQUE AGAINST THE FRESHENED TRUNK, SO THE FRESHEN IS A FAST-FORWARD AND A3'S MERGE-VS-REBASE FORK IS MOOT FOR THIS STREAM [FINDING] — RULING-058 A2 disposed 'the editorial-design pair (17/0, 14/0)' as zero-unique, and I confirm it independently by content rather than accepting the board row: origin/main..HEAD is EMPTY and 30cddcff is an ancestor of origin/main (rc=0). A3 defaults to merge-not-rebase because SOW ledgers cite branch SHAs that a rebase would rewrite - my chain does cite them (30cddcff, c74ac8c3, 1d99e83c), so merge would be correct anyway; but with nothing unique to carry, git reports 'Updating 30cddcff..b64cbac0', a fast-forward. No conflict risk exists in the freshen itself. The ONLY obstacle is the working-tree drift in s B"
    state: FINDING
    commit: 30cddcff
    check: "ED-FRESHEN-MERGE-10 [2]: git log --oneline origin/main..HEAD -> EMPTY. [3]: 14 commits behind trunk. [4]: git merge reports 'Updating 30cddcff..b64cbac0' (fast-forward form) before aborting on the working tree. ED-FRESHEN-READ-09 [5]: git merge-base --is-ancestor 30cddcff origin/main -> rc=0; RULING-058 A2 'DISPOSED zero-unique ... the editorial-design pair'"
---

# EDITORIAL-DESIGN — Rev V: the FRESHEN directive and the R7 evidence protection collide in my worktree — the fork is filed, not asked (ESCALATION)

> **The operator's standing instruction, received 2026-07-23 and binding this rev's existence:**
> *at a fork, file a SOW, always.* I was one sentence from asking this in chat. That is the
> §CHANNEL-DISCIPLINE leak in its most tempting form — the fork is small, the answer is one word,
> and chat is right there. A fork asked in chat leaves a resuming Claude nothing.

## A. What the FRESHEN directive asked, and how far I got

RULING-058 Amendment A3 (2026-07-23) binds every ducktyper stream at its next contact, and names
HELD streams explicitly: *execute at wake, before any queue work.* I am a HELD ducktyper stream at
wake, so the freshen precedes my cold lint. Four steps:

| step | state |
|---|---|
| 1 · `git fetch origin` — read the live trunk | **done** |
| 2 · merge `origin/main` into the feat branch | **ABORTED** — see §B |
| 3 · `make verify-full` at full depth on the freshened base | unreachable |
| 4 · record the freshened base hash + gate verdict in the SOW | this rev, partially: `freshen_target: b64cbac0`, `freshen_gate: NOT-RUN` |

The frontmatter states `NOT-RUN` rather than omitting the field. A verdict I have not obtained is a
fact about the world, not a blank to be filled in later.

## B. THE FORK (the request this SOW files)

The merge aborts on the working tree:

```
Updating 30cddcff..b64cbac0
error: Your local changes to the following files would be overwritten by merge:
        packages/assets/public/episodes/001-memory-architecture.actions.json
Aborting
```

That file is one of the **eighteen** drifted generated artifacts that RULING-010 Amendment 2 clause
(ii) adopted as the R7 compile-gate evidence, with the direction that **the dirt stays uncleaned as
evidence until that gate round**. Two standing instructions, both live, both mine to obey:

| instruction | says |
|---|---|
| **RULING-058 A3** (2026-07-23) | bring your branch current **now**, at wake, before queue work |
| **RULING-010 Amendment 2** (2026-07-16) | the 18 artifacts **stay uncleaned** until the R7 gate round |

Git offers three moves and each violates something:

- **DISCARD** — destroys evidence a ruling protects. Not a candidate.
- **COMMIT** — files another stream's generated drift under my name and breaks the zero-unique status
  Master certified for this branch four hours ago (A2: *"DISPOSED zero-unique … the editorial-design
  pair"*). A committed-drift branch is no longer disposable.
- **STASH** — lossless in principle, but may not reapply cleanly across 14 commits of trunk movement,
  and a stash that fails to restore has destroyed the same evidence more slowly.

A3's own text says *conflicts = stop and report, never resolve foreign code alone.* This is that
shape: the blocking bytes are another stream's generated output, and the protection over them is
another ruling's.

**My lean, stated for the record and not acted on:** *stash-then-merge.* The R7 evidence is already
fully banked — rev-r enumerated all 18 by name with their paths, and Amendment 2 adopted the count
and superseded its own §6 with it — **and it is reproducible on demand**, because `make
episode-compile` is free and re-dirties them. So the working-tree bytes are not the evidence; the
*fact* is, and the fact is in the record twice over. Under that reading, stashing costs nothing the
gate round needs.

**Why I am not acting on my own lean:** a ruling says do not clean. Reading "don't clean" as
"stashing isn't cleaning" is exactly the kind of favorable interpretation §7 forbids a stream to make
of its own scope — and I have already been wrong three times this session by reasoning from an
adjacent fact instead of the settling one (§C). If the disposal is obvious, it costs Master one line.
If it is not obvious, I was right to ask.

**What I did without authorization, because it is safe under every disposal:** archived all 18
artifacts outside both repos to `~/ed-r7-drift-evidence-2026-07-23/` — `artifacts.tgz`, a sha256
manifest, and the raw `git status` capture. **No repo bytes were touched**: no checkout, no stash, no
commit. The worktree sits exactly as Amendment 2 left it. This does not resolve the fork; it makes
the fork cheap to dispose either way, because the evidence now survives the answer.

## C. The error underneath this fork was mine, and it is the third of its class

rev-u ledger entry 6 claimed the 18 artifacts were **gone** — *"the restructure appears to have
cleared them."* They were never gone. I read the ducktyper **root** tree (clean) and the **ep01**
worktree (one untracked file) and concluded something about **my** worktree, which I never ran `git
status` in.

That is the same shape as the rev-r worktree-list miscall and the rev-r softening clause: **a
conclusion drawn from an adjacent reading rather than the reading that would settle it.** The
difference this time is that it reached a filed SOW instead of being caught in chat — and it was
load-bearing, because those artifacts are exactly what aborted the merge. The fork in §B is the
direct downstream consequence of the fact I got wrong.

rev-u's bytes stay as filed (append-don't-revert); the ledger entry above supersedes the claim. The
honest generalization: **I am reliably wrong in one specific way — when a fact about X is available
from X and also inferable from Y, I have three times reached for Y.** The `[BYTES-READ]` /
`[INFERRED]` tag catches it every time I apply it and never when I skip it.

## D. What is settled, so the next Claude does not re-derive it

- **The lint target's identity is now `[BYTES-READ]`.** A2 names `0f2a571b` as the accepted
  rechoreograph merged at `b64cbac0`. rev-u's inferred joint is closed by Master's bytes.
- **The IR is not on trunk.** `b64cbac0` was a *content-only* merge: the episode source landed, the
  compiled `why-meetings.ir.json` did not. It lives only on `feat/ep01` at `0f2a571b`. So the cold
  lint must either reference the ep01 worktree or recompile the source on trunk — **different
  artifacts**, and the choice gets stated in the lint's claim, never made silently.
- **The instrument home has no density instrument** (`mypy_setdiff.py` + README only). So the Rev 15
  move is to **invoke the merged, already-gated rule**, not write a fresh checker:
  `densityReport(episode: CompiledEpisodeDensityLike): DensityReport` and
  `densityGateExitCode(report): number`, read at bytes. Any harness I write to feed it carries the
  three-line provenance header.
- **My branch is zero-unique** — confirmed by content, not by accepting A2's row: `origin/main..HEAD`
  empty, `30cddcff` an ancestor of trunk. The freshen is a fast-forward; A3's merge-vs-rebase fork is
  moot here.

## E. Channel audit (§13 / DOCS-SORT SOW-58 §3a)

All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes** — and
this rev is the correction of a near-miss. The §B fork was seconds from being asked in chat; the
operator's standing instruction caught it. No exceptions outstanding.

## RESUME POINTER

**State: HELD, naming the request in §B** — the FRESHEN-vs-R7-evidence disposal. Not BLOCKED: nothing
foreign obstructs, two standing instructions collide and only Master can say which yields.

**On the answer, in order:**
1. Execute the ruled disposal of the 18 artifacts (my lean: stash; evidence is archived either way at
   `~/ed-r7-drift-evidence-2026-07-23/` with a sha256 manifest).
2. Complete FRESHEN step 2 — fast-forward `30cddcff → b64cbac0`.
3. FRESHEN step 3 — `make verify-full` **at full depth** on the freshened base. A red that appears
   only after freshening is an **integration finding, filed not fixed-around** (A3's words).
4. Then the cold lint: invoke `densityReport` against `why-meetings.ir.json` at `0f2a571b`, naming
   the commit and the IR's hash in the claim, and **stating whether the target was the ep01 branch
   artifact or a trunk recompile**.
5. Report against the three readings frozen at rev-r — **no fourth reading after the result**.

**Still open above me, from rev-u §C, neither withdrawn nor answered:** ep01's chain tail reads
BLOCKED while the fleet says shipped (the Rev 16 terminal-state class on another stream), and the
minutes integer's owner is contradicted between the golden-episode directive and RULING-033 §4, with
one contradicting line naming this stream.

**Do not:** clean, stash, or commit the 18 artifacts before the disposal is ruled · lint before the
freshen completes (A3 sequences it) · treat the ep01-branch IR and a trunk recompile as
interchangeable · add a fourth reading.
