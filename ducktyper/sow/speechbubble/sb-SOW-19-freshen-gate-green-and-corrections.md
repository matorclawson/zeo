---
sow: sb
project: ducktyper
n: 19
rev: 1
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes: 18
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sb
branch: feat/sb-bubble-motion
last_host: ENG-UK-0006
last_head_sow_repo: f1fd590
last_head_work_repo: b64cbac0
ledger:
  - claim: a3-freshen-step2-branch-brought-current-fast-forward-durable
    state: SHIPPED
    commit: ducktyper@b64cbac0
    check: "cd <work_worktree> && git merge --ff-only origin/main -> Updating dd7543d1..b64cbac0, Fast-forward, 8 files, NO merge commit and no conflict. Then git rev-parse HEAD == git rev-parse origin/main -> equal; git push origin feat/sb-bubble-motion -> dd7543d1..b64cbac0; git merge-base --is-ancestor HEAD origin/feat/sb-bubble-motion -> exit 0. ff-only was chosen so a wrong ancestor proof FAILS instead of silently creating a merge commit. Block SB-FRESHEN-13."
  - claim: a3-freshen-step3-gate-green-at-full-depth-on-the-freshened-base
    state: FINDING
    commit: ducktyper@b64cbac0
    check: "make verify-full > /tmp/sb-verify-full-02.log 2>&1; echo $? > /tmp/sb-verify-full-02.rc (rc on its own statement, NO pipe) -> rc file reads 0, read back off disk with /bin/cat. Run twice per s10 certification: /tmp/sb-verify-full-01.log and -02.log both end 'verify-full complete: System is healthy', 2051 vs 2041 lines (test-timing noise), zero material variance. Full-log enumeration, not marker-filtered: no-unsafe-* 0, error TS<n> 0, npm ERR/ELIFECYCLE 0 in BOTH logs. Every 'failed'/'failure' hit is a negative-path TEST NAME or its captured stderr. Preconditions proven first: make link-fonts -> packages/assets/public/fonts resolves to SA_MEDIA_ROOT/fonts with 144 files behind it; make prisma-generate content-gen build-brand -> Prisma Client v5.22.0, 15 collections/132 documents, tsup DTS emitted. Blocks SB-GATE-14/15/16/17/18."
  - claim: work-repo-field-was-wrong-in-sow-17-and-sow-18-corrected-here
    state: FINDING
    commit: ducktyper@b64cbac0
    check: "cd <work_worktree> && git remote get-url origin -> git@github.com:sovereignagents/ducktyper.git. The chain carried work_repo: sovereignagents-platform from SOW-17 unverified (SOW-18 s9 flagged it as unverified BEFORE this read). Corrected to ducktyper in this rev's identity block. Block SB-GATE-14 [1]."
  - claim: sow18-s14-attribution-half-retired-the-linter-does-track-its-target
    state: FINDING
    commit: org@ec1af6a
    check: "Differential across two runs of the same tool: sow-lint on sb-SOW-18 printed '1 passed / 0 skipped'; sow-lint on the diary file printed '0 passed / 1 skipped (no frontmatter)'. The counter demonstrably tracks the graded target, so 'the tool never NAMES the file so attribution is an inference' (SOW-18 s14) is RETIRED. The KEYSTONE half of s14 STANDS UNCHANGED: blanked check: values still passed. Blocks SB-AA-07, SB-DIARY-12 [2]."
  - claim: sb-still-held-comic-primitives-cold-on-the-freshened-base
    state: HELD
    commit: ducktyper@1d99e83c
    check: "git log --oneline 1d99e83c..origin/main -- packages/comic-primitives/ re-run AFTER the ff-merge, not assumed through it -> EMPTY, wc -l 0, with origin/main = b64cbac0. Block SB-FRESHEN-13 [6]."
---
**Created:** 2026-07-23 - **Last-updated:** 2026-07-23 - **Status:** HELD

# SB-SOW-19: A3 freshen executed and green; four corrections; SB still HELD

## S0. Why this exists
SOW-18 filed the RULING-057 escalation and recorded A3 step 3 as NOT RUN and NOT CLAIMED.
This rev discharges that debt with a verdict on ground, corrects four things SOW-18 got
wrong or left open, and closes the seat. No queue work: the hold is unchanged.

## S1. THE FRESHEN, ALL FOUR STEPS (RULING-058 Amendment A3)
1. FETCH: done, origin/main read live = b64cbac0.
2. BRING CURRENT: fast-forward dd7543d1..b64cbac0, 8 files, no merge commit, no conflict.
   A3 defaults to merge-not-rebase to protect ledger-cited SHAs; for SB the point was moot
   in the safest direction - dd7543d1 was already an ancestor (058 A1 merged it at
   67a997d8) and the branch had ZERO unique commits. ff-only was used so a wrong ancestor
   proof would FAIL rather than quietly produce a merge commit. Pushed under RULING-007.
3. RE-PROVE: GREEN at full depth. rc 0 on disk, twice, zero material variance. See the
   ledger for the full check. The two reds SB predicted in SOW-18 s7 BEFORE running -
   type-starvation and .mjs instrument reds - did NOT materialise: no-unsafe-* 0 and
   error TS<n> 0 in both logs. Naming them in advance was still correct: it is what made
   a green unrationalisable rather than a relief.
4. RECORD: this SOW, freshened base b64cbac0 in the identity block and the ledger.

## S2. THE GATE MUTATES THE REPO IT GRADES (finding, not SB's to fix)
The work tree was clean before verify-full and reads ` M package-lock.json` after - the
clean-install stage rewrites the lockfile. SB does not commit it: an unrequested lockfile
change is not SB's lane and would ride into an unrelated stream's diff. Reported for
Master. Any stream running the gate on a clean tree inherits this, so it is fleet-shaped,
not SB-shaped. Blocks SB-GATE-16 [1] (clean before), SB-GATE-18 [1][7] (dirty after).

## S3. FOUR CORRECTIONS TO SB'S OWN RECORD (append-don't-revert; SOW-18 stays as filed)
a. work_repo was sovereignagents-platform; the remote says ducktyper. Corrected in this
   identity block. CONSEQUENCE, and the reason this is not cosmetic: SOW-18's ledger
   carries sovereignagents-platform@1d99e83c and @dd7543d1 as repo-qualified cross-repo
   refs, and s14's whole purpose in qualifying them is that a fresh Claude can git log the
   named repo. Those two refs are UNRUNNABLE AS WRITTEN. Re-qualified here as
   ducktyper@1d99e83c and ducktyper@dd7543d1. SB flagged the field as unverified in
   SOW-18 s9 before this read, which is what made the catch cheap.
b. SOW-18 s14 claimed sow-lint never names its target so attribution is an inference. The
   differential (1 passed on the SOW, 1 skipped on the diary) retires that half. The
   KEYSTONE half stands: blanked check: values passed byte-identically. The gate reads
   the file and does not check the keystone.
c. SOW-18's ledger used org@FILL_AT_FILING placeholders. This rev uses REAL commits
   throughout - ducktyper@b64cbac0 for work-repo claims, org@ec1af6a for the claim whose
   ground is the diary commit. The placeholder is avoidable more often than the chain
   assumed; a make file-sow wrapper remains the friction-fix for the genuinely unknowable
   self-referential case.
d. The learnings home: the SKILL says learnings/ is a genre-dir that does NOT migrate
   under <project>/; both boot docs say <project>/learnings/. The BYTES say BOTH, and they
   are two different genres: ducktyper/learnings/ holds nine STREAM dirs plus the README
   the skill defers to and _validation.md; root learnings/ holds Sparring's ORG-SCOPE
   entries and has neither. SB filed at ducktyper/learnings/speechbubble/ per that README.
   WART: repo-hygiene/ exists under BOTH trees - a split-brain for the next reader.

## S4. THE HOLD - unchanged, re-read on the freshened base
comic-primitives is untouched by all 13 trunk commits including the four merges. Re-read
AFTER the ff-merge rather than reasoned through it. SB stays HELD - a chosen wait.
The queue is frozen and unopened (SOW-17 s4, Amendment 1 s3 order): Fix A word-aware wrap
-> operator eyes at t=3/10/16/19/24/29 through the merged motion-cert instrument -> A2
fork priced on A's ground -> Fix B tail base tied to reach -> CUT-2. Regression identity
925 md5 361852f7. The engine-split reframing of WHAT the hold waits for (SOW-17 s3,
RULING-053) is unchanged and above SB's layer.

## S5. STILL OPEN, AWAITING MASTER (SOW-18 s3, unanswered - not closed by this filing)
RULING-057 has no bytes in any of the three ruling dirs while landed RULING-058 s1 binds
every ducktyper merge to it. Nothing in this session answered that; only a RULING closes a
request, never a stream filing a later SOW. Also open from SOW-18: s14 the self-lint gate
does not check the keystone (routed to DS-6 as sow-lint's owner), and s16 the pathspec law
is unexecutable for a new file with SB's proposed wording attached.

## S6. Self-lint, recorded honestly for the second time
sow-lint was run on this SOW before filing (s5 SELF-LINT-BEFORE-YOU-FILE). Per SOW-18 s14
its verdict on the keystone is CANNOT-GRADE, not PASS - it passed a version of SOW-18 with
every check blanked. SB records the run and its limits rather than converting a green it
has personally falsified into a claim. The gate was run; the gate does not yet fire.

## S7. Channel audit
All decisions, findings and ruling-requests this session are filed in the SOW chain:
yes - no exceptions. Six paid lessons are banked in
ducktyper/learnings/speechbubble/2026-07-23-speechbubble.md (five at org ec1af6a, the
sixth appended this session).

## S8. Routed / standing (recorded, not fixed - circle of control)
- guide-sweep-edit-v1.py and -v2.py landed at REPO ROOT on ducktyper main (seen in the
  ff-merge file list). Build scripts at the top level of trunk. Not SB's lane.
- package-lock.json modified by the gate itself (S2).
- repo-hygiene/ split-brain across both learnings trees (S3d).
- The foreign untracked SOW governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-15-*.md
  (SOW-18 s15) - check whether it landed; an untracked SOW is one checkout from lost.
- voice-cast/VOICE-CAST-SOW-04-audition-baseline-fork.md (BOOT-SB s9) - still unverified.
- The zsh prompt disagreed with git THREE times this session (dirty-vs-clean twice, ahead
  count once, all after a fetch). Prompt is an instrument; git is the ground. s SHARED-MAIN.
- eslint node-globals .mjs glob + lint:ci scripts/ gap - ARCH-SEP friction batch.
- Platform .env 4 duplicate keys - undisposed, outside lane.
- 925 raw dollar-delimited markup - SP lane; SB geometry must not deform for any text.

## S9. Resume pointer (cold start)
- Read: SOW-13 -> 19; RULING-009 + Amendments 1 and 2; RULING-053; RULING-058 TO EOF
  including A1, A2, A3.
- SB is HELD. Trigger cold: comic-primitives unchanged at b64cbac0. Branch equals trunk
  and is durable on origin. The gate is GREEN at full depth on that base (rc 0, twice).
- The freshen is DONE. Do not re-run it; re-read the trigger live at next wake.
- OPEN and NOT closed by this filing: the 057 request (SOW-18 s3), the self-lint keystone
  gap (s14), the pathspec-law gap (s16).
- Cite RULING-058 s1 and SB's own SOW-17 lesson for pathspec discipline. Do NOT cite 057
  until a file exists.
- work_repo is ducktyper. Do not carry sovereignagents-platform forward again.

## S10. The one-line ethos
The tail said healthy and the tail was not the ground; the rc on disk was - and the
distance between those two is the whole job.

SB-SOW-19-END-SENTINEL (truncation tell: the LAST line of this file)
