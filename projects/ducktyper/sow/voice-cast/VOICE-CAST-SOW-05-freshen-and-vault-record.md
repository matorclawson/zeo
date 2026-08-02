---
sow: voice-cast
project: ducktyper
rev: a
n: 05
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes:
status: HELD
lifecycle: DECISION-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-voice-cast
branch: feat/voice-cast
last_host: riverar
last_head_sow_repo: c84782a
last_head_work_repo: c77b4c38
freshened_base: b64cbac0
issue_first: true
held_on: "the baseline-persistence ruling requested in SOW-04 section C, still unanswered. This rev RECORDS (freshen discharge, the vault relocation, four findings, one self-correction) and opens NO new ruling-request. Rev 16 s5 terminal-state: HELD is the resting status for a pause on an open request."
ledger:
  - claim: freshen-directive-058-a3-discharged-steps-1-to-4
    state: SHIPPED
    commit: c77b4c38
    check: "make verify-full run to completion TWICE on the freshened tree, rc=0 both, zero variance, full depth (build stage ran: @sa/image cover-bundle.js emitted). git merge-base --is-ancestor b64cbac0 HEAD -> YES. Not 'it merged' - the gate run is the verdict (s6a)."
  - claim: merge-not-rebase-preserved-every-ledger-cited-sha
    state: SHIPPED
    commit: c77b4c38
    check: "git merge-base --is-ancestor <sha> origin/feat/voice-cast -> durable for bc2e6b34, 43ffc1e8, bb40ae91. Every check: in SOW-01 rev-d / SOW-02 / SOW-03 remains runnable by a fresh Claude against the remote. A rebase would have rewritten all three and silently voided those checks - which is WHY 058 A3 makes merge the default for SHA-citing chains."
  - claim: audition-media-relocated-to-vault-byte-identical-repo-clean
    state: SHIPPED
    commit: none-VC-34-untracked-files-leave-no-git-trace
    check: "shasum -c gate PASSED 3/3 BEFORE removal: ref-01 ab54f14f5a7b8b594d5914fa28f6e058ed73c63b, ref-02 7d378a02ff2575da46d6aa627e62c788399bb4ae, ref-03 84a20c9c8350f1f8e1c5553b977384834e83566b, now at $SA_MEDIA_ROOT/voice-cast-holding/profrod-voice-references-v1/. git status --short in the work repo shows NO content/ media (only package-lock.json, foreign). Re-runnable: shasum that dir and compare to the three SHAs above."
  - claim: ruling-055-s3-citation-does-not-resolve-to-bytes
    state: FINDING
    commit: 9c609de
    check: "[BYTES-READ] ruling/RULING-055-decouple-and-ds6.md read to EOF (81 lines): s3 is 'DS-6 EXISTS NOW - the directory, the charter, the queue reordered'; its ONLY 'untracked' occurrence is line 68, chartering DS-6 to BUILD an untracked-SOW check as queue item (3). Corpus grep for the authorship clause across ruling/ and */ruling/ returns matches only on the substring 'untracked pile' at RULING-039:43 and MASTER-TO-SPARRING-governance-bundle-round-2026-07-20:41, neither a rescue-and-cite procedure. The ACT (landing an untracked SOW for durability) is correct on standing law (RULING-007, s4 SOW-COMMIT); only its stated authority is unlocatable."
  - claim: sow-04-was-authored-by-this-stream-and-self-linted-before-landing
    state: FINDING
    commit: 9c609de
    check: "[BYTES-READ] git show 9c609de:<path> frontmatter = rev a / schema_rev 16 / status HELD / held_on present; git diff 9c609de -- <path> EMPTY (committed bytes identical to this stream's corrected version). sow-lint on that file before landing: '1 passed - 0 failed', rc=0, no STALE-SCHEMA. Authorship stated per the rescue commit's own instruction."
  - claim: sa-media-root-is-a-make-time-env-var-absent-from-the-interactive-shell
    state: FINDING
    commit: c77b4c38
    check: "[BYTES-READ] echo $SA_MEDIA_ROOT in the operator's interactive shell -> UNSET. Resolved from .env: SA_MEDIA_ROOT=/Users/riverar/Documents/SA_Media (EXISTS, WRITABLE). Makefile:141 'set SA_MEDIA_ROOT in .env'; guards at Makefile:461 and :1122 use test -n || exit 1. Bears on inc0: vault-resolving code must fail closed on absence, exactly as generate-from-ir.ts:68-70 already does - it cannot assume the shell exports it."
---
# SOW - VOICE-CAST - SOW-05 rev a - the freshen discharged, the media vaulted, four findings and one self-correction recorded

> Created: 2026-07-23 - Last-updated: 2026-07-23 - Status: HELD (lifecycle DECISION-RECORD).
> This rev RECORDS work and observations; it opens no new ruling-request. The one live
> question remains SOW-04 section C (audition regression-baseline persistence), unanswered,
> and this stream stays HELD on it per Rev 16 s5 terminal-state. Cites ducktyper/RULING-037
> (Option B, the build), ducktyper/RULING-036 s1/s3/s6, RULING-058 A3 (the freshen directive),
> RULING-007 (push clearance/durability), RULING-011 R1/R2 (the slate and the sitting).
> Fresh n=05 per RULING-037 s5 - SOW-04 is filed and durable; it is not revised in place.

Receipt. RULING-058 Amendment A3 (the FRESHEN directive) named this stream explicitly:
"voice-cast executes at its SOW-02 committed pause." The stream was at exactly that pause -
SOW-04 filed, increment 0 fenced pending its ruling - so the directive was executed here,
in order, and this SOW is its step-4 record.

## A. THE FRESHEN, STEP BY STEP, WITH WHAT EACH STEP PROVED

The directive's four steps, discharged in order, each with its own evidence:

STEP 1 - FETCH. `git fetch origin` in the engine worktree. The live trunk read, not the
remembered one. Engine origin/main resolved to b64cbac0 ("merge feat ep01 landing the golden
episode"), 11 commits ahead of this branch's base (5cfe8ea4, "restructuring repo"). The four
merges the directive named were all visible in the incoming range: sb bubble-motion 67a997d8,
llmals-hud 5ec9b72f, guide-sweep e3287b85, ep01 b64cbac0.

STEP 2 - MERGE, NOT REBASE. The directive's default applies to this stream *by its own stated
reason*: this chain cites branch SHAs by hash. SOW-01 rev-d, SOW-02 and SOW-03 carry
bc2e6b34 / 43ffc1e8 / bb40ae91 as ledger commits with runnable checks bound to them. A rebase
rewrites those hashes and every one of those checks silently becomes unrunnable - the record
would still LOOK green while pointing at commits that no longer exist. So: merge.

Pre-merge conflict-surface recon (read-only, before touching anything): `git diff --stat
HEAD...origin/main` showed 8 files, 2039 insertions - content/episodes/why-meetings.md,
docs/COMIC_SCRIPTING_GUIDE.md, docs/TEMPLATE-question-lane-episode.md, two root-level
guide-sweep-edit-v*.py, packages/assets/public/episodes/why-meetings.actions.json, and the
motion-cert instrument under packages/render-diagnostics/scripts/. NOTHING under
packages/voice. The incoming set and this stream's lane are disjoint, so the predicted
conflict surface was empty.

The merge then ran clean: ort strategy, rc=0, zero conflicts, no UU/AA in the tree.
New HEAD c77b4c38. Prediction and outcome agreed, which is the cheap check that the recon
was reading the right thing.

STEP 3 - RE-PROVE. `make verify-full`, full depth, run to completion, TWICE (s10: pin=ZERO,
certification is twice, zero variance is the norm). Run 1 rc=0, "verify-full complete: System
is healthy", build stage genuinely executed (@sa/image built dist/cover-bundle.js). Run 2 rc=0,
identical verdict. Zero variance. NO integration finding to file: nothing red appeared only
after freshening, and in particular the two foreign root-level .py files and the new .mjs that
arrived with the merge tripped no stage of this repo's gate.

STEP 4 - RECORD. This SOW. Frontmatter carries freshened_base: b64cbac0 and
last_head_work_repo: c77b4c38; the ledger carries the gate verdict as a re-runnable check.

DURABILITY, done at the same pause and not deferred: `git push origin feat/voice-cast`
(bb40ae91..c77b4c38, rc=0) - this stream's OWN branch under RULING-007 standing clearance,
never a trunk. The push-scope guard ran first (`git log --oneline @{u}..HEAD`) and showed only
this stream's four commits, no foreign work. Post-push, content-addressed: c77b4c38 is an
ancestor of origin/feat/voice-cast, and all three cited SHAs resolve there. The step-2 claim
is therefore not merely local - the preserved hashes are durable on the remote where a fresh
Claude will look for them.

## B. THE MEDIA RELOCATION - OPERATOR DIRECTIVE, EXECUTED, AND WHAT IT CLOSES

OPERATOR DIRECTIVE (2026-07-23, verbatim in substance): "mp3 files and media must be stored in
the media vault that we have, they don't belong in the monorepo." This is standing doctrine
(s10: artifacts live in the media vault, never the repo), restated directly to this stream.

EXECUTED: the three profrod v1 audition mp3s were COPIED to the vault, PROVEN byte-identical,
and only then removed from the repo. Copy-verify-then-remove, never a bare mv: a move is atomic
but unverifiable, and these were the only extant v1 audition audio. The shasum -c gate returned
OK 3/3 against the repo originals BEFORE the rm ran; had it failed, the && chain would have died
before the removal and the originals would have been untouched.

Landing zone: `$SA_MEDIA_ROOT/voice-cast-holding/profrod-voice-references-v1/`

A FOURTH FILE was present that prior SOWs did not name: a .DS_Store inside voice-references/
(shasum 3f6f2ee2674503101cf995fd64bba318690df88e). It is macOS cruft, not media; it was NOT
copied to the vault and was removed with the directory. Prior revs said "3 stray mp3s"; the
byte-level truth was four files, one of them junk. Recorded so the count in the record matches
the disk.

The holding path is deliberately NOT a code path and does not pre-decide anything: naming it
"voice-cast-holding" rather than a canonical references location keeps the section-C fork
below open for Master. The code still resolves referencesDir into the repo; that is the fix
inc0 makes once ruled.

WHAT THE DIRECTIVE CLOSES: SOW-04 section C offered four options; option (C) was "keep the
baseline in git, move only ephemeral scratch to the vault." THE OPERATOR HAS NOW RULED THAT OUT
BY DIRECTIVE - media does not live in the monorepo. Master's remaining question is therefore
NARROWER than SOW-04 posed it: not whether the vault is the home (it is), but WHICH vault
location the code should resolve to, and what that implies for the drift-detection baseline:

- (A) mirror the render path's .narrative-cache shape;
- (B) a stable purpose-named audition subdir under the vault;
- (D) Master's alternative.

The per-machine, git-ignored consequence identified in SOW-04 section A.2 SURVIVES under both
A and B: with media out of git, the regression baseline is per-machine, so cross-machine and
fresh-clone drift detection is lost unless something else carries it. That consequence is now a
CONSTRAINT to design under rather than an option to weigh - and it is the part of the fork
still worth Master's and Sparring's attention.

ONE HONEST GAP IN THIS ACT: because those files were untracked, their removal produces NO
COMMIT in the work repo. There is no git trace of the relocation - which is exactly why the
ledger entry cites the three shasums instead of a SHA, and why its commit field says so
plainly rather than borrowing an unrelated hash.

## C. FINDING - THE RULING-055 s3 CITATION DOES NOT RESOLVE TO BYTES

While this stream was mid-session, SOW-04 was landed by the operator as commit 9c609de, whose
message reads: "landing voice cast sow 04 for durability authored by the voice cast stream
rescued from the untracked pile per ruling 055 s3 the stream cites its own authorship at next
contact." That message instructs this stream to cite its authorship at next contact, on the
authority of RULING-055 s3.

RULING-055 was read to EOF (81 lines, ruling/RULING-055-decouple-and-ds6.md - note it lives at
the ORG-SCOPE ruling/ dir at the repo root, NOT under ducktyper/ruling/, which is where this
stream first looked and found nothing). Its s3 is "DS-6 EXISTS NOW: the directory, the
charter, the queue reordered." Its only mention of untracked SOWs is line 68, DS-6 queue item
(3): "OPEN-TAIL + untracked-SOW (one scan, two checks)" - a CHECK TO BE BUILT, not a rescue
procedure, and it carries no cite-your-authorship clause.

A corpus grep across ruling/ and */ruling/ for the authorship clause returned only two hits,
both on the bare substring "untracked pile": RULING-039:43 (describing a lane's untracked pile
as a recurring pattern, "fourth and fifth instances") and the Sparring governance bundle
round:41. Neither is a rescue-and-cite procedure.

STATED CAREFULLY: the ACT was right. An uncommitted SOW is one checkout from lost (s4
SOW-COMMIT, the SOW-13 loss); landing it for durability needs no new authority, RULING-007 and
standing law already carry it. What does not resolve is the CITED CLAUSE. This is filed because
a citation that cannot be walked to bytes is how ghost precedent forms - the RULING-012 class,
which this org has already paid for once (made, cited, co-signed, never filed). If someone
later builds on "055 s3 governs untracked rescues," they will be building on nothing. Cheap to
correct now; expensive after it is cited twice. Master's to dispose of; this stream records it
and claims nothing further.

## D. SELF-CORRECTION - A GUARD I WROTE THAT PRINTED "STOP" AND DID NOT STOP

This stream's own paid failure this session, recorded plainly rather than buried.

Attempting the vault move, this stream wrote a block whose section [1] tested SA_MEDIA_ROOT
and echoed "vault dir MISSING - STOP" on failure - but that echo was ADVISORY TEXT, not
control flow. The block continued. SA_MEDIA_ROOT was unset in the interactive shell, so
"$SA_MEDIA_ROOT/voice-cast-holding/..." expanded to "/voice-cast-holding/..." - an absolute
path at the filesystem ROOT - and mkdir was refused only because macOS mounts / read-only.
The && chain then short-circuited and the mv never ran. NOTHING WAS LOST, BY LUCK: a
read-only root volume, not by design. In a writable context that mv would have relocated the
only extant v1 audition audio to a garbage path.

THE AGGRAVATING DETAIL: nine blocks earlier this same stream criticized exactly this defect
in its own recon - an echoed verdict string decoupled from the command that was supposed to
produce it - and then reproduced it in a MUTATING block, which is the far more dangerous
place for it. Naming a failure class is not the same as having a mechanism against it.

THE FIX, MECHANICAL NOT RESOLUTIONARY: the gate and the act it gates live on ONE && chain, so
the guard cannot be bypassed by continuing execution. The re-written block chained
`test -n "$V" && test -d "$V" && test -w "$V" && mkdir && cp && shasum -c && rm` - every
destructive step downstream of a real gate. This is also the shape this repo's own Makefile
already uses (:461, :1122: test -n || exit 1). Diary entry filed separately (kind: gotcha);
this is the second presence-vs-behavior-class lesson in this stream's diary, the first being
the predecessor's YAML-parses-but-no-sound-changed entry. Same disease, different layer.

SECOND, SMALLER, SAME SESSION - THE DELIVERY CHANNEL PAID TWICE MORE. A raw paste of a SOW body
into zsh died on a bare `)` (prose is not shell input); later a ~180-line quoted heredoc CRASHED
the operator's terminal outright. Both are the s2 DELIVERY-CHANNEL rule being re-learned rather
than followed: multi-hundred-line bodies are delivered as sha-gated DOWNLOADS, never as pastes
or heredocs. This SOW itself was ultimately delivered as a downloaded file after the heredoc
crash. Counted here as ground; it belongs to the same diary entry.

## E. OBSERVATIONS NOT IN THIS STREAM'S LANE (recorded, not fixed - circle of control)

1. package-lock.json is modified in the engine worktree. It appeared during the merge / gate
   runs, not from any edit by this stream. Not staged, not touched, not reverted. Whoever owns
   dependency state should decide whether it is an intended lockfile update from the merge or
   noise; this stream will not stage a file it did not author.
2. The engine worktree's branch feat/voice-cast has its UPSTREAM SET TO origin/main, not
   origin/feat/voice-cast (git status: "Your branch is ahead of 'origin/main' by 4 commits").
   This stream's push-scope guard used @{u}..HEAD and therefore compared against origin/MAIN.
   It happened to return the correct answer here, but that was luck: on a busy trunk @{u}
   pointing at main can make a guard read foreign commits as one's own to push, or hide one's
   own. A stream-owned branch should track its own remote. Recorded for Master; not silently
   re-pointed, because changing a branch's upstream mid-session is exactly the kind of quiet
   environment mutation that makes a later failure unattributable.

## F. STATE, FENCE, AND WHAT IS STILL OPEN

DURABLE AND VERIFIED: engine feat/voice-cast at c77b4c38 (freshened onto b64cbac0, verify-full
green twice, pushed, ancestor-proven on origin). Increment-1 commits bc2e6b34 / 43ffc1e8 /
bb40ae91 intact and durable - still correct-as-written and still HOLLOW until SOW-02's rewire
lands (ducktyper/RULING-037 s4). SOW-04 durable at 9c609de. Media out of the repo, bytes in
the vault.

FENCED (not built while open): resolving referencesDir to its new location - increment 0's
code change. SOW-02 increments 1-6 sit downstream of it. This is stated as sequencing fact, not
as a manufactured idle: an open question fences a DIRECTION (s5/s7), and here that direction
happens to be first in the chain, so the honest report is that the correct next act is Master's
ruling rather than parallel work this stream does not have.

OPERATOR CHECKPOINT STILL OPEN (unchanged, does not block increments 0-1): the slate id
'pilaster' (mator's recast target) has not been verified against Rime's live catalog. Per
ducktyper/RULING-036 s1 the slate is an INSTRUMENT and the live catalog is the GROUND;
credentials never pass to this stream, so the catalog-list run is the operator's with their own
env. An absent id is a SUBSTITUTION at the R2 sitting, never a re-round. This stream will not
write an unverified voice id (the fabrication ban).

THE SITTING, BATCHED NOT PIECEMEAL: per Sparring's direction the RULING-011 R2 audition sitting
is to be batched with the gold-pairs sitting into one operator calendar block. This stream will
signal when its audition kit is ready and will NOT press for the sitting piecemeal.

## G. RESUME POINTER (for the next voice-cast Claude, or this one after a ruling)

1. Read this SOW, then SOW-04 (the open fork, section C as NARROWED by section B above), then
   ducktyper/RULING-037 and SOW-02 to EOF. Do not resume from a summary.
2. Verify durability first: origin/main contains this SOW's commit; origin/feat/voice-cast
   contains c77b4c38; the three increment SHAs resolve.
3. If the baseline ruling has landed: cite it, then execute SOW-02 increment 0 (resolve
   referencesDir per the ruling, with a fail-closed guard on SA_MEDIA_ROOT absence - see the
   ledger finding; the code cannot assume the shell exports it), then increments 1-6 IN ORDER,
   each gated to ducktyper/RULING-037 s2's five-part bar.
4. If it has not: the fence holds. Do not build the dir-resolution direction.
5. Standing: content-address every git fact; one work_repo; the gate and the act on one &&
   chain; media never in the repo; quackster stays astra (RULING-011 R1); episode-compiler
   only the single narratorMissing check (RULING-037 s3).

## H. CHANNEL AUDIT

All decisions, findings, and ruling-requests this session are filed in the SOW chain: YES, no
exceptions. Specifically: the baseline fork is in SOW-04 (filed, durable); the freshen
discharge, the vault relocation, the RULING-055 citation finding, the authorship statement, the
SA_MEDIA_ROOT finding, the self-correction, and the two out-of-lane observations are in THIS
SOW. Nothing decision-bearing was left in chat. Self-lint run on this file before commit (s5
SELF-LINT-BEFORE-YOU-FILE). Rulings cited PROJECT-QUALIFIED where the integer is multi-occupant
(ducktyper/RULING-036, ducktyper/RULING-037) per RULING-035 s4 and the A1 collision records on
both; org-scope rulings (007, 011, 055, 058) cited bare as they live at the org ruling/ root.

- VOICE-CAST, 2026-07-23. The trunk moved, the branch caught up and re-proved itself, the media
went where media goes, and the two things this stream got wrong are written down where the next
Claude will find them. The fork stays up; the stream stays HELD.
