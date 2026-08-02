---
sow: sb
project: ducktyper
n: 18
rev: 1
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes: 17
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sb
branch: feat/sb-bubble-motion
last_host: ENG-UK-0006
last_head_sow_repo: 2de0c12
last_head_work_repo: dd7543d1
ledger:
  - claim: ruling-057-has-no-file-yet-058-binds-every-merge-on-it
    state: FINDING
    commit: org@FILL_AT_FILING
    check: "/usr/bin/find <org> -name '*057*' -not -path './.git/*' -> EMPTY (no file, any dir). grep -rl 'RULING-057' <org> --include='*.md' -> EXACTLY ONE hit, ducktyper/ruling/RULING-058-merge-session-opens.md, which is the CITATION in its s1, not the ruling. All three ruling dirs enumerated by ls: ducktyper (043 044 045 050 051 053 054 058), governance-layer (032 037 040 041 060 061), quackverse (001 002 025 034 041 042 050) -> no 057 anywhere. Blocks SB-ORIENT-03 [1][2][3], SB-ORIENT-04 [1][2][3], SB-FRESHEN-05 [0]."
  - claim: sb-hold-trigger-cold-comic-primitives-untouched-by-the-four-merges
    state: HELD
    commit: sovereignagents-platform@1d99e83c
    check: "cd <work_worktree> && git fetch origin && git log --oneline 1d99e83c..origin/main -- packages/comic-primitives/ -> EMPTY, wc -l 0, with origin/main = b64cbac0 and 13 commits in the range. The RULING-058 merge session moved the trunk and did NOT touch SB's surface. Block SB-ORIENT-03 [6][7]."
  - claim: a3-freshen-step-2-is-a-fast-forward-no-cited-sha-at-risk
    state: FINDING
    commit: sovereignagents-platform@dd7543d1
    check: "git merge-base --is-ancestor dd7543d1 origin/main -> exit 0. git log --oneline origin/main..HEAD -> EMPTY, zero unique commits on feat/sb-bubble-motion. git diff --stat dd7543d1..origin/main -- package-lock.json package.json Makefile -> EMPTY, so no dep or gate move and no npm ci owed. git ls-tree -r --name-only origin/main -- packages/render-diagnostics/scripts/motion-cert/ -> README.md and motion-sheet.mjs present, corroborating 058 A1's merge 67a997d8 from the trunk itself. Block SB-FRESHEN-05 [2][3][5][6]."
---
**Created:** 2026-07-23 - **Last-updated:** 2026-07-23 - **Status:** HELD

# SB-SOW-18: RULING-057 does not exist as bytes - escalation, plus the A3 freshen recon

## S0. Why this exists (operator-directed, 2026-07-23)
Operator directive this session: if a ruling does not exist in bytes, urgently raise a
SOW and request it. SB hit exactly that condition while orienting at wake. Two acts, no
build: (1) escalate the missing RULING-057, which a LANDED ruling cites as binding on
every ducktyper merge; (2) record the RULING-058 Amendment A3 freshen honestly,
including the step SB has NOT run. SB stays HELD on its own gate (S6); no queue work.

## S1. THE FINDING - RULING-057 has no file, in any ruling dir
[BYTES-READ]
- /usr/bin/find over the whole org checkout for any name containing 057: EMPTY.
- grep -rl for the string RULING-057 across all .md in the org checkout: ONE hit,
  ducktyper/ruling/RULING-058-merge-session-opens.md. That hit is a CITATION, in 058 s1,
  binding every queued merge to 'commits by pathspec per ducktyper/RULING-057'.
- All three ruling dirs enumerated off disk: ducktyper/ruling (043 044 045 050 051 053
  054 058), governance-layer/ruling (032 037 040 041 060 061), quackverse/ruling (001
  002 025 034 041 042 050). No 057.
RULING-058 is landed, status AMENDED, binds [master, all-ducktyper-streams]. A live
binding ruling rests part of its merge discipline on a ground that is not on disk here.
This is the RULING-012 class recurring: made, cited, never filed. 012 is now a tombstone
(VOIDED-AS-LOST) and BOOT-MASTER s0 records a Master citing its SUMMARY twice as settled
precedent. SB will not do the same with 057.

**What SB did NOT verify, so nobody over-reads this.** SB sees one checkout on one host.
A 057 that exists unpushed, on the second desktop, or in a repo SB cannot reach is
invisible from here. The finding is 'no bytes at the org worktree at 2de0c12', NOT 'no
bytes anywhere'. That distinction is Master's to close, not SB's to assume either way.

## S2. SELF-CORRECTION - SB softened this once and the bytes falsified the softening
First read (SB-ORIENT-03) found no 057 and SB called it serious. Second read found
ducktyper/ruling missing 046-049, 052, 055, 056, 057 and 059, while 052 and 059 appeared
as live citations in a neighbouring commit message - and SB reasoned toward 'probably a
LOCATION question under a flat counter across three dirs, not an existence one'. The
repo-wide find in SB-FRESHEN-05 [0] falsified that. The other integers are gaps in a
flat multi-dir counter (the known seam, BOOT-MASTER s11); 057 has no file ANYWHERE and
is the only one of them cited as binding by a landed ruling. Recorded plainly per s5
append-don't-revert: the first read was right, and the urge to smooth an alarming
finding into a tidy one is the confirmation reflex RULING-013 s2 catches, run backwards.

## S3. THE REQUEST TO MASTER (the fork SB does not resolve)
1. Does 057 exist off this host - unpushed, second desktop, another repo? Only Master
   can answer; SB has one checkout.
2. If LOST: does it take the 012 disposition - a tombstone RULING-057-void-lost-...md,
   status VOIDED-AS-LOST, content preserved by reference - AND a re-mint of the pathspec
   discipline under a live NNN, so 058 s1's binding clause has a citable ground?
3. Until then, what do streams CITE for commit-by-pathspec? S4 is SB's lean, not a rule.
4. Numbering: is the ducktyper sequence (046-049, 052, 055-057, 059 absent here while
   governance-layer holds 060/061) the known flat-counter-across-three-dirs seam, or
   does it hide further unfiled integers? SB flags it; auditing the counter is not SB's.

## S4. WHAT BINDS SB IN THE INTERIM (SB obeys the discipline regardless)
Commit-by-explicit-pathspec reaches SB through two grounds that do NOT depend on 057:
- RULING-058 s1, landed, binding on all-ducktyper-streams, stating the discipline in its
  own words.
- SB's own paid lesson: SOW-17 rev-2's commit 1119d1d swept two foreign SOWs off a dirty
  shared index. Bytes safe, provenance wrong, self-reported.
SB commits by explicit pathspec with git diff --cached --name-only as the belt, and
cites those two - never 057 - until Master rules. The DISCIPLINE is not in doubt here;
only its citation is. A rule SB cannot read is a rule SB cannot check, and pretending
otherwise is what manufactures ghost precedent.

## S5. THE COLLATERAL SB WILL NOT RECONSTRUCT
SB's spawn relay describes 057 as also carrying: the disposition of the predecessor's
index contamination (heal by citation, no history rewrite), a commendation of that
self-report into the record, and the rescue of an untracked voice-cast SOW. SB has those
ONLY as summary. Per BOOT-SB s0 and RULING-014 s3, SB does not write a summary into the
record as though it were the ruling. If those acts lived in 057 they are lost with it,
and reconstructing or re-ruling them is Master's. SB records only that they are claimed
and cannot be read. One sub-item IS checkable and worth Master's eye: whether
voice-cast/VOICE-CAST-SOW-04-audition-baseline-fork.md is now tracked (BOOT-SB s9
flagged it untracked; voice-cast is on a deadline).

## S6. THE HOLD - unchanged, trigger still cold
git log 1d99e83c..origin/main -- packages/comic-primitives/ on the work repo after a
live fetch: EMPTY. origin/main is b64cbac0, 13 commits past SB's base, four of them the
RULING-058 merge session. None touched SB's surface. SB stays HELD - a chosen wait,
healthy. The queue (Fix A -> operator eyes -> A2 fork -> Fix B -> CUT-2, SOW-17 s4) is
unchanged and unopened; regression identity 925 md5 361852f7 stands. The engine-split
reframing of what SB waits FOR (SOW-17 s3, RULING-053) is unchanged and above SB's layer.

## S7. RULING-058 AMENDMENT A3 - the freshen, four steps, scored honestly
A3 binds every ducktyper stream at next contact and names SB: HELD streams execute at
wake, before any queue work. SB is at wake. Read to EOF off disk (A3 is the latest
appended act of 68 lines), never from the command that wrote it.
- Step 1 FETCH: DONE. Live trunk read: origin/main = b64cbac0.
- Step 2 BRING CURRENT: NOT YET RUN, and proven trivial before running it. dd7543d1 is
  an ancestor of origin/main and feat/sb-bubble-motion has ZERO unique commits, so the
  merge is a FAST-FORWARD: no rebase, no conflict, no ledger-cited SHA rewritten - the
  exact risk A3's merge-not-rebase default exists to prevent. It holds for SB by accident
  rather than by need, because 058 A1 already merged dd7543d1 to main at 67a997d8.
  Corroborated from the trunk itself: motion-cert README.md and motion-sheet.mjs are in
  origin/main's tree.
- Step 3 RE-PROVE (make verify-full, full depth): NOT RUN. NOT CLAIMED. This worktree
  has never run the gate - fonts and type-producers are recorded as deferred at SOW-13
  s4 (via BOOT-SB s3; SB did not re-read SOW-13 off disk this session, so that provenance
  is INFERRED). Step 3 is therefore CLAUDE.md s10's ritual steps 4-6, one step per block:
  make link-fonts, then make prisma-generate content-gen build-brand, then verify-full.
  npm ci is NOT owed: the diff of package-lock.json, package.json and Makefile across
  dd7543d1..origin/main is EMPTY and node_modules is present.
- Step 4 RECORD: this SOW records steps 1-2 and the preconditions; the gate verdict
  belongs to SB's NEXT SOW, as A3 says. A red appearing only after freshening is an
  integration finding, filed not fixed-around.
Two reds SB predicts and will NOT grind, named BEFORE the run so a red cannot be
rationalised after it: (a) no-unsafe-* flooding packages SB never touched at zero TS
errors is the type-starvation tell - producers first, and if it persists byte-identically
it is the lint-infra condition, escalate, do not touch foreign packages; (b) .mjs reds on
SB's own motion-cert instrument, whose ground is the node-globals glob reading ts,tsx and
lint:ci never reaching scripts/ - an instrument SB invented, not the repo's contract.
A/A-diagnose before believing it in either direction.

## S8. PROPOSAL (live, in its own callout so a distiller does not lose it)
> A CITATION-RESOLVES GATE. Twice now a ruling has been made, cited as binding, and never
> filed: RULING-012 (tombstoned) and now 057. Two instances, one class. The doctrine's own
> ladder says an adherence failure earns a GATE or a friction-fix, never a re-statement.
> The gate is cheap and mechanical: sow-lint already walks the corpus, so it can assert
> that every RULING-NNN cited by a landed ruling or a filed SOW resolves to a file on
> disk, reporting the misses as UNRESOLVED-CITATION - and CANNOT-GRADE where the counter
> legitimately spans three dirs, per RULING-024's uncertainty-is-a-verdict. SB proposes.
> SB does not rule, and SB does not own sow-lint.

## S9. ROUTED / STANDING (recorded, not fixed - circle of control)
- work_repo NAME carried from SOW-17 as sovereignagents-platform and NOT verified this
  session: SB read the worktree, never its remote. Verify with git remote get-url origin
  and correct in the next rev. The worktree PATH is verified and is the load-bearing part.
- sow_repo corrected here from sovereignagents-sows to sovereignagents/org: the
  restructure renamed the reporting repo and SOW-17's field lagged its own s1 prose.
  Ground: this session's push output reads github.com:sovereignagents/org.git.
- last_head_sow_repo records 2de0c12, the org HEAD this SOW was WRITTEN AGAINST per s15's
  wording, rather than the chain's FILL_AT_FILING placeholder. Wart either way: the
  tripwire wants the SOW's OWN commit, unknowable before committing. A make file-sow
  wrapper backfilling it post-commit is a friction-fix candidate, not SB's to build.
- The org worktree is SHARED. Status was CLEAN before this write; pathspec is the belt.
- Two stashes live in the sb worktree, both foreign (feat/dg-diagrams, feat/wp-world-props)
  - the held-stream recovery payloads RULING-058 A2 records as KEPT and parked. Untouched,
  recorded only so a future SB does not mistake them for its own.
- The zsh prompt showed the sb worktree dirty at 2 files earlier this session while git
  status --short reads CLEAN. Prompt is an instrument, git is the ground; logged as an
  unexplained instrument disagreement rather than smoothed away.
- eslint node-globals .mjs glob and the lint:ci scripts/ gap (SOW-17 s5) - still routed to
  the ARCH-SEP friction batch, may be absorbed by the split.
- Platform .env 4 duplicate keys (SOW-13 s5) - still undisposed, outside SB's lane.
- 925 raw dollar-delimited bubble markup - SP lane; SB geometry must not deform for any
  text regardless.

## S10. Channel audit
All decisions, findings and ruling-requests this session are filed in this SOW chain:
yes - no exceptions. The 057 finding (S1), the self-correction (S2), the request (S3),
the interim citation lean (S4) and the A3 scoring (S7) are here, not in chat. Two diary
entries are OWED and not yet filed (S11).

## S11. Diary owed (learnings, next block - cheap, never a tax)
1. gotcha: an unquoted glob matching nothing makes zsh abort the ENTIRE and-chain, not
   just that command. Ground: block SB-ORIENT-02 died at RULING-057*.md and lost its
   sizing read; the finding survived only because a later block re-asked without a glob.
2. craft: a summary that corrects another summary is still a summary. Ground: S2 above.

## S12. Resume pointer (cold start)
- Read: SOW-13 -> 17 -> 18; RULING-009 plus Amendments 1 and 2; RULING-053; RULING-058
  TO EOF including A1, A2, A3.
- SB is HELD. Original gate cold: comic-primitives unchanged at b64cbac0.
- OPEN, awaiting Master: the 057 request (S3). An open question fences one direction and
  does not halt SB; SB has nothing else queued because the gate is shut.
- OWED, in order: A3 step 2 fast-forward, then s10 ritual steps 4-6 (link-fonts,
  type-producers, verify-full at full depth), then the gate verdict in SB-SOW-19.
- Cite RULING-058 s1 and SOW-17's own lesson for pathspec discipline. Do NOT cite 057
  until a file exists.

## S13. The one-line ethos
A rule you cannot read is a rule you cannot check - so obey the discipline, name the
missing ground, and let the layer that owns the counter say whether it was lost or
merely elsewhere.

## S14. THE SELF-LINT GATE DID NOT FIRE - A/A-proven, and it is S1's class one layer over
[BYTES-READ] Block SB-AA-07, three runs, one variable changed:
- AA1 nonexistent path -> RC=2. The tool DOES read its target, so a green is about this file.
- AA2 same file, same n, all three ledger check: values blanked to "" - the keystone's
  archetypal violation, and FINDING is keystone-checked exactly like SHIPPED -> "1 passed,
  0 failed", RC=0.
- AA3 restored, cmp byte-identical against sha256 e65ec435... -> byte-identical output, RC=0.
The verdict is INSENSITIVE to the keystone field. SB therefore records the self-lint as
CANNOT-GRADE, not PASS (RULING-024: uncertainty is a verdict, silent downgrade banned).
SB ran the s5 gate; the gate did not fire. Claiming a clean self-lint off that green would
be the precise error S1 escalates - a citation standing in for a ground.
Two unattributed details, logged not smoothed: the tool never NAMES the graded file, so
"1 passed" being this SOW is an inference; and it banners v0.4 while BOOT-SB s3 and
BOOT-LITTLE-CLAUDE s1 both say v0.5.0 is on PATH (--version is not a flag, it is read as a
path). Which of those is stale is DS-6's and Master's, not SB's.
WHY IT MATTERS BEYOND SB: s5 SELF-LINT-BEFORE-YOU-FILE is binding on every stream and this
command is how every stream satisfies it. If the keystone check does not discriminate, the
fleet's filing gate is green-by-default and the SEAM class it exists to catch is unguarded.
Routed to Master and to DS-6 as sow-lint's owner. SB proposes no fix: SB owns neither the
tool nor the rule, and the A/A pair above is re-runnable by whoever does.
LEDGER FORM OWED: this finding is prose-only in rev 1. The frontmatter was written and
verified byte-clean before the A/A ran, and SB judged a sed-mutation of a completed
frontmatter mid-block a worse risk than a stated gap - a mangled frontmatter costs the whole
filing. Its machine-readable ledger entry rides SB-SOW-19, ground = block SB-AA-07.

## S15. FOREIGN UNTRACKED SOW IN THE SHARED CHECKOUT - reported, not touched
governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-15-held-on-ds6-migrate-plus-topology-gap.md
is UNTRACKED in the org worktree at 2de0c12 (block SB-AA-07 [6]). Not SB's lane: SB does not
add it, commit it, or move it. Reported because an untracked SOW in a shared worktree is one
checkout from lost - SOW-13's loss exactly, and the same shape as the voice-cast file
BOOT-SB s9 flagged. SB commits by explicit pathspec, so it cannot ride SB's commit.

SB-SOW-18-END-SENTINEL (truncation tell: if this line is absent, the file is short)

## S16. THE PATHSPEC RULE IS UNEXECUTABLE FOR A NEW FILE - found by obeying it
[BYTES-READ] Block SB-FILE-08 [4], filing THIS SOW:
    git commit ducktyper/sow/speechbubble/sb-SOW-18-...md -m "..."
    error: pathspec '...' did not match any file s known to git
git commit with a pathspec restricts to TRACKED paths. An untracked file is unknown to
git, so the pathspec matches nothing and the commit never runs. RULING-058 s1 states the
discipline as commit by pathspec, always, never add-then-bare-commit. As worded that
CANNOT be satisfied for a file's FIRST filing - and a first filing is every SOW, every
ruling, every diary entry. The rule is executable only for edits to already-tracked files.
THE EXECUTABLE FORM that keeps the protection intact:
    git add <explicit path> && git commit <explicit path> -m "flat message"
The banned act is the BARE commit sweeping a dirty index. An explicit add followed by an
explicit-pathspec commit is doubly scoped: the commit's own pathspec still fences the
commit even if the add misfired. Belt and braces - the thing SOW-17's contamination lacked.
SB followed this form, with git diff --cached --name-only asserted as exactly one path
before committing, and records it here so the next stream does not burn a block rediscovering
that the fleet law fails on the most common case.
FOR MASTER: 058 s1 cites RULING-057 as this discipline's ground, and 057 has no bytes (S1).
So nobody can check whether 057's original wording covered new files; the surviving
paraphrase does not. Whatever disposition 057 takes, its re-mint wants this clause. SB
proposes the wording and does not rule: commit by explicit pathspec, git add the explicit
path first when the file is new, never add-then-BARE-commit, with git diff --cached
--name-only asserted before every commit on a shared checkout.
THIRD INSTANCE OF ONE CLASS, this session: S1 a rule cited with no bytes; S14 a gate cited
that does not discriminate; S16 a rule with bytes that cannot be run as written. The
citation is not the ground - three shapes, one disease.

SB-SOW-18-END-SENTINEL-2 (truncation tell: the LAST line of this file)
