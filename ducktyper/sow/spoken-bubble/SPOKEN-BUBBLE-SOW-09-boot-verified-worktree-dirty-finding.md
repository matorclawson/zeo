---
sow: spoken-bubble
project: ducktyper
rev: i
n: 9
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: h
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: fef5fde
last_head_work_repo: d9bcd22b
issue_first: true
ledger:
  - claim: sow-08s-work-repo-commit-is-durable-on-origin-verified-against-the-remote-not-a-local-ref
    state: FINDING
    commit: ducktyper@d9bcd22b
    check: >
      git -C /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
      ls-remote origin feat/spoken-bubble returns
      d9bcd22bdaa64de121b734cdb9d7e587cabe327a refs/heads/feat/spoken-bubble, byte-equal to
      git -C same rev-parse HEAD. The remote was queried live, not read off a local origin/ ref,
      which is the distinction the diary banked at a137d54 as a paid lesson. Base d9bcd22b is not
      merely an ancestor of HEAD, it IS HEAD, so nothing has landed on the branch since SOW-08.
      Blocks SB-BOOT-02 sections 4, 6 and 9.
  - claim: the-925-episode-cache-ir-is-a-TRACKED-source-file-so-its-modification-is-a-real-edit
    state: FINDING
    commit: ducktyper@902a4380
    check: >
      git -C <work_worktree> check-ignore -v .episode-cache/925-fixture-spoken-form-notation.ir.json
      prints nothing and exits rc=1, meaning NOT ignored. git -C <work_worktree> log --oneline -1
      on the same path returns 902a4380, the commit that tracked the episode cache per RULING-082
      because the compiled IR carries paid non-reproducible API results. Reproducible at any
      checkout of d9bcd22b. This falsifies the convenient reading that the dirty file is
      disposable regenerated cache. Block SB-BOOT-03 sections 4a and 6.
  - claim: the-working-tree-is-dirty-on-the-exact-file-this-streams-dod-checks-must-read
    state: FINDING
    commit: ducktyper@d9bcd22b
    check: >
      none - uncommitted working-tree state binds to no commit by construction and a fresh Claude
      cannot re-run it. Recorded here BECAUSE it is unreproducible. Observed once, 2026-08-01
      18:43 local, block SB-BOOT-03 section 3, git diff --numstat against HEAD d9bcd22b:
      212 insertions 208 deletions .episode-cache/925-fixture-spoken-form-notation.ir.json;
      8 and 8 .episode-cache/fixture-spoken-form-notation.audio-report.json;
      693 insertions 113 deletions packages/assets/public/episodes/925-fixture-spoken-form-notation.ir.json.
      Provenance UNKNOWN, not authored by this seat.
  - claim: an-untracked-midpoints-props-file-was-written-into-this-worktree-38-minutes-before-boot
    state: FINDING
    commit: ducktyper@d9bcd22b
    check: >
      none - mtime evidence, ephemeral. ls -l on
      .episode-cache/925-fixture-spoken-form-notation.9x16.midpoints.props.json shows 174 bytes
      dated Aug 1 17:44; this session booted 18:22. The path is untracked, absent from git log.
      Some seat or command ran in this worktree AFTER SOW-08 filed CLOSEOUT. Block SB-BOOT-03
      section 5. Reported, not diagnosed, and deliberately not opened before Master dispositions it.
  - claim: FOREIGN-the-assets-copy-of-the-925-ir-was-last-written-by-editorial-design-not-by-this-stream
    state: FINDING
    commit: ducktyper@49cb56e7
    check: >
      git -C <work_worktree> log --oneline -1 on
      packages/assets/public/episodes/925-fixture-spoken-form-notation.ir.json returns 49cb56e7,
      decorated origin/feat/editorial-design-density-matrix and feat/editorial-design-density-matrix
      - a foreign branch tip reachable from feat/spoken-bubble, i.e. it arrived by the partition
      merge SOW-08 rev h already reported at its voice-cache FINDING. Two copies of the same 925 IR
      now exist and are diverging asymmetrically: 212/208 on the episode-cache copy against 693/113
      on the assets copy. FOREIGN to this stream. Reported for the assets or materializer owner,
      not diagnosed here. Block SB-BOOT-03 sections 3 and 4b.
---

# SOW — Phase SPOKEN-BUBBLE · Rev I — boot verified, worktree dirty, DoD method changed before the first read

> **Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `FINDING`

This rev files nothing about the summation-beat pacing question. It exists because a boot
sequence turned up repo state that would have silently corrupted the first block of that work,
and because §CHANNEL-DISCIPLINE's crash test says an observation living only in a chat window
is not an observation the fleet has.

## A. What boot settled, and the one thing it broke

SOW-08 handed over a clean story and the bytes back it: worktree present at the stated path,
branch `feat/spoken-bubble`, HEAD exactly `d9bcd22b`, and — the fact that matters most — that
commit is on origin, confirmed by asking the remote rather than trusting a local ref.

What it broke is narrower and worse than a housekeeping nit. This stream's DoD requires
reproducing SOW-08's six ledger checks with `jq` against
`.episode-cache/925-fixture-spoken-form-notation.ir.json`. **That file is dirty by 212/208, and
`check-ignore` proves it is tracked, not cache.** Had I run those checks against the working
tree, `jq` would have read uncommitted bytes while every ledger claim binds to `d9bcd22b`. A
green result would have proven something true about nobody's committed state and nothing about
the claim under audit — the instrument/ground gap (§6) reached through the front door, wearing
a passing verdict.

**Method change, binding on this stream from here:** every reproduction reads content-addressed —
`git show d9bcd22b:<path> | jq …` — never the working tree. This is the correct shape even on a
clean tree, because it survives the tree moving between blocks, which on a worktree that a
foreign seat touched 38 minutes ago is not hypothetical.

## B. What Master is asked to disposition (the reason this is filed, not said)

1. **The three modified tracked files and the untracked props file.** SOW-08 is a CLOSEOUT; this
   worktree should have been quiet. Three readings, and I cannot choose between them from here:
   (a) in-flight work by the operator or another seat, in which case I leave them untouched and
   my content-addressed method already handles it; (b) stale regeneration, discardable;
   (c) SOW-08 work that never got committed — which would make a CLOSEOUT'd SHIPPED claim
   partially unlanded, and that is a durability finding needing its own rev, not a cleanup.
   I have not run `git diff` on the content and will not until this is dispositioned: opening
   a foreign seat's in-flight bytes is outside my circle of control (§7).
2. **The two diverging copies of the 925 IR.** Ledger entry 5. Cross-stream, and neither copy is
   mine to reconcile.
3. **A doctrine seam, raised not resolved.** BOOT-LITTLE-CLAUDE §4 requires a stream to commit
   *and push* its own SOWs, citing RULING-007's standing clearance to push its own branch, and
   calls a committed pause with no push a filing violation. But this SOW's home is `org` on
   `main` — a shared trunk that the same document forbids a stream to push and BOOT-MASTER §8
   reserves to Master. Every stream filing a SOW meets this contradiction and resolves it
   silently, which means it has probably been resolved inconsistently. I am committing and
   leaving the push to the operator's judgement rather than picking a side of a rule I do not own.

## C. Carry-forward (explicitly unverified — do not read these as findings)

- **`last_head_sow_repo: ca57f77` from SOW-08 is NOT yet verified against `origin/main`.** The
  work-repo tripwire passed; the sow-repo one is unrun. Next block, content-addressed
  (`git -C org merge-base --is-ancestor ca57f77 origin/main`). Until then SOW-08's own record
  durability is UNKNOWN, not PASS.
- **SOW-08's prose body (lines ~90–158) is unread**, as are RULING-087, 088, 093 §4 and 094.
  Only its frontmatter has been read. Accordingly **this rev makes no causal claim whatsoever
  about what SOW-08 shipped or why** — the charter's summary of it remains an instrument, and
  the ghost of RULING-012 is what citing summaries produces.
- The `⇡2` in the operator's prompt at 18:22 versus a clean prompt at 18:40 on `org/main` is
  noted and *not* interpreted: §15 records that this repo's ahead/behind count lies. It is not
  evidence of anything and no claim rests on it.

## D. Self-correction

My Message-1 handshake declared `n: "09"`, quoted. This stream's own diary
(`learnings/spoken-bubble/2026-07-24-spoken-bubble.md`, SPKB-BOARD-34) records a quoted `n` as
the defect that rendered the whole stream `1 | DESIGN-MEMO` on STATE.md for an entire session —
hiding revs 02/03/04 including an open ruling-request — while sow-lint returned rc=0 on all
three. Three actors paid it in one day. SOW-08 carries `n: 8` unquoted; this SOW carries `n: 9`
unquoted. The charter handed me the broken shape and the stream's own paid lesson caught it
before filing, which is the diary doing exactly the job it is for.

## E. Resume pointer

A fresh Claude picks up here: the DoD is unchanged — decide from bytes whether the summation-beat
pacing drift is EDITORIAL (verbalization wordiness → operator taste fork, charter §F) or
TIMING/GEOMETRY (SB's, RULING-079), touching no geometry, no `speakMath`, no variant-coverage
gate. Before the first `jq`: read SOW-08 to EOF and the four rulings to EOF; verify `ca57f77`
on `origin/main`; and read the IR **only** via `git show d9bcd22b:<path>`, never the working
tree, until §B.1 is dispositioned.

**Channel audit:** all decisions, findings and ruling-requests this session are filed in the SOW
chain: **yes** — this rev is the filing, and it carries every observation made since boot. No
exceptions.
