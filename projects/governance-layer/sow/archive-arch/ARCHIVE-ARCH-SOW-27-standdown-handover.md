---
sow: archive-arch
project: governance-layer
rev: 27
n: 27
schema_rev: 17
seat: AUTHOR
incarnation: bbe69fc5
created: 2026-08-07
updated: 2026-08-07
supersedes: 26
status: HANDOVER
lifecycle: HANDOVER
standdown_cause: RELIEVED
standdown_ground: "operator-directed stand-down for an environment migration, given at AA-FILE-82 immediately after SOW-26 landed at 0083eb0 and pushed. Not a blocker, not context degradation: the seat was mid-queue with 47 files unread and stopped on instruction."
next_three_acts: ["re-run the RULING-209 filing script — its requested_by now RESOLVES (SOW-26 tracked at 0083eb0), so the ghost that would have been #20 is gone", "read the 13 unread strictness-band files against the body-governs test and report whether the band is 19/19 false-positive", "check DS-6's ghost-gate hook and whether genre-visibility-probe.py has gone green — the unified write is theirs to unblock"]
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 0083eb0
last_head_work_repo: 0083eb0
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-26-discriminator-collision.md
ledger:
  - claim: EVERYTHING-THIS-SEAT-AUTHORED-IS-COMMITTED-AND-PUSHED
    state: FINDING
    commit: 0083eb0
    check: "`git status --short` shows only DS-6's work (` M tools/hooks/pre-commit`, `?? projects/governance-layer/sow/ds-6/ds-6-SOW-06-ghost-gate-wired-and-findings.md`) — NOT this seat's and never staged by it (every commit used explicit paths). `git rev-list --count origin/main..HEAD` -> 0 after the SOW-26 push (f0884f5..0083eb0). SOWs 21-26, three instruments, three census artifact sets and two eval manifests are all tracked."
  - claim: THE-PIPELINE-IS-BUILT-AND-VERDICT-STABLE
    state: FINDING
    commit: 0083eb0
    check: "`tools/stream-instruments/`: genre-classifier.py (span+expansion verbatim guard, two-pass, order-swap), migration-driver.py (declared 16-dir scope, per-mode artifacts, checkpoint-per-file, resume, composition line), genre-visibility-probe.py (RED, DS-6's acceptance test). Each carries the RULING-049 s1.3 header. Verdict stability: 202 classifications of the same 101 files, ZERO divergence (SOW-24)."
  - claim: THE-SPLIT-IS-42-AUTO-59-ESCALATED-AND-STABLE-ACROSS-BOTH-ORDERS
    state: FINDING
    commit: 0083eb0
    check: "migration-checkpoint-twopass.json and -twopass-swapped.json compare identical file-for-file (SOW-24 s1): MIGRATE 42 · NOT-A-SOW 38 · CANNOT-GRADE 19 · LOOP-FAILED 2. Queue = 59, at migration-escalations-twopass.json."
  - claim: THE-QUEUE-IS-12-of-59-DISPOSITIONED-and-HALTED-BY-A-RULING-NOT-BY-DOUBT
    state: FINDING
    commit: 0083eb0
    check: "SOW-26 s2/s3 carries all 12 with their proving sentences (6 band, 6 NOT-A-SOW). 47 unread. The halt was the discriminator collision; Master answered it in the RULING-209 draft (body governs) but THAT RULING NEVER LANDED — see the ledger entry below."
  - claim: RULING-209-WAS-DRAFTED-BUT-NOT-FILED-and-its-requested_by-WOULD-HAVE-BEEN-GHOST-20
    state: FINDING
    commit: 0083eb0
    check: "`ls ruling/RULING-209*` -> no matches at AA-RULE209-80. At that moment SOW-26 was ALSO unfiled (`git ls-files` -> 0), so 209's requested_by named a file that did not exist — the RULING-204 failure, from the seat that ruled it, for the twentieth time. SOW-26 has since landed at 0083eb0, so re-running the 209 script now files it clean. THE ANSWER IS NOT IN THE CORPUS UNTIL THAT RUNS."
  - claim: THE-CLASSIFIER-PROMPT-ALREADY-ENCODES-BODY-GOVERNS-so-209s-fold-is-near-a-no-op
    state: FINDING
    commit: 0083eb0
    check: "genre-classifier.py:168 — `A document that reports RECON RESULTS (what was found in real files, at real line numbers, at a real commit) HAS performed work and is MIGRATE.` Framing B declined those six files ANYWAY. So the band is framing SEVERITY, not a prompt-content gap that wording fixes (SOW-24 s2), and my earlier warning that the fold would invalidate the census was WRONG — the fold changes little and invalidates nothing."
  - claim: THE-UNIFIED-WRITE-IS-BLOCKED-ON-DS-6-and-the-5-migrated-files-lack-genre
    state: FINDING
    commit: 0083eb0
    check: "SOW-25: `grep -n genre migrate.py` -> no match; `_SKIP_GENRES = (\"learnings\",\"charter\",\"relay\")` at core.py:1267. A migrated `genre: reference` file reports byte-identically to a dark file (`1 skipped (no frontmatter)`). Also: `grep -rh '^genre:' projects/ducktyper/sow` shows the 5 batch-1 files carry NO genre — they predate RULING-203 s1 and need a second pass once the tool can emit it."
---

# ARCHIVE-ARCH SOW-27 — stand-down handover (operator-directed, environment migration)

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `HANDOVER` (RESTING, Rev 16)
> **Seat: AUTHOR / BUILDER.** This IS the chain's last word for this incarnation.

## Reception

Cites **RULING-207** (mechanism closed, proceed to the queue), **RULING-205 + A2** (two-pass is the
mode; the strictness-band label; the floor withdrawn), **RULING-203** (unification; the write
authorised), **RULING-204** (the ghost gate — see §3), **RULING-201** (the seat), **RULING-098 +
A1** (the work-state test), **RULING-049** (the instrument home).

## §1 WHAT EXISTS, AND WHERE

**Three instruments** at `tools/stream-instruments/`, each with its provenance header:
`genre-classifier.py` · `migration-driver.py` · `genre-visibility-probe.py` (red, DS-6's).

**Three census artifact sets**, separately named so no run destroyed another's evidence:
`migration-checkpoint{,-twopass,-twopass-swapped}.json` + the matching escalation queues.

**Two eval manifests:** `eval-manifest-batch2.json` (the nine, tuning) and `heldout-manifest.json`
(the ten, cold gate).

**The measured split: 42 automatable / 59 escalated**, identical in both pass orders.

## §2 WHAT IS TRUE, AND HOW SURE

**Solid.** Verdict stability at n=101 with zero divergence. Framing B's NOT-A-SOW calls, 6/6
correct against my reads. The split, reproduced across two full censuses.

**Open, honestly.** The abstention floor (RULING-203 §2) — the band is a strictness artifact, not
demonstrated abstention, and RULING-205 A2 withdrew the discharge. Abstention precision is
unmeasured at n=1. The band's false-positive rate is 6/6 on what I read but **13 files remain
unread** and that is the cheapest outstanding measurement in this program.

**Wrong, and corrected in the chain.** SOW-22's symmetry claim (SOW-23 §1 — I proved textual and
reported behavioural). SOW-24 §3's over-correction on n=1. SOW-20 §2's evidence (SOW-21 §1 — I
cited RULING-023 seven times unread). This block's own claim that the prompt fold would invalidate
the census — refuted by reading line 168.

## §3 THE ONE THING THAT MUST HAPPEN FIRST

**RULING-209 does not exist.** Master's answer to the discriminator collision — *the body governs,
not the job* — was drafted and its filing script produced no output. At that moment SOW-26 was also
unfiled, so 209's `requested_by` named a nonexistent file: **ghost twenty, from the seat that filed
RULING-204 about ghosts.**

**SOW-26 has now landed at `0083eb0`.** Re-running the 209 script files it clean. Until that runs,
the answer that unblocks 47 files is not in the corpus — and a successor reading only the corpus
will hit the same collision I did.

## §4 WHAT I WOULD DO NEXT, AND WHY

1. **File 209** (`next_three_acts[0]`). One command, and it is the only reason the queue is stopped.
2. **Read the 13 unread band files** (`[1]`). With body-governs ruled these are fast reads against
   one clear test. **If they come back 19/19 MIGRATE, the band carries no signal at all** — and
   routing it to a human costs ~19 wasted reads every pass. That is a real recommendation to
   Master and it is 13 files away.
3. **Check DS-6** (`[2]`). Their ghost-gate hook was mid-flight in this tree; `genre-visibility-
   probe.py` going green is what unblocks the unified write.

**What I would NOT do:** change the classifier prompt (§ledger — it already says the right thing),
run another framing experiment (RULING-207 forbids it), or write frontmatter to the 59 before
`--migrate` can emit `genre:` — that produces exactly the invisible state SOW-25 proved.

## §5 THE OPEN INBOX, AND WHY IT IS LONG

Six rows render OPEN: SOW-19, 20, 22, 23, 25, 26. **Most are answered.** SOW-19 by an amendment
(invisible to the matcher, RULING-203 §6); SOW-20 by RULING-201 whose `requested_by` is a ghost;
SOW-22 by RULING-205 whose `requested_by` is a ghost; SOW-26 by a ruling that never landed. **The
board cannot see answers whose pointers are broken** — which is RULING-204 §4's thesis, reproduced
in one stream's inbox.

## §6 Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes.** Diary entries owed
and not yet written, named here so they are not lost: *(a)* proving two prompts textually identical
does not prove they ask the same question; *(b)* a test whose outcome the architecture already
determines is not a falsifier — read the code path before spending machine time; *(c)* when a new
n=1 contradicts an n=101 already in hand, doubt the n=1; *(d)* a write that lands correctly can
still fail to deliver what it was traded for — check the layer that REPORTS the change.

## §7 Durability

`last_head_sow_repo: 0083eb0`, in `origin/main`. **Nothing of this seat's is uncommitted.**
`git status` shows only DS-6's in-flight hook and SOW — never staged here; every commit in this
session used explicit paths.

## §8 Resume pointer (one line)

archive-arch, stood down RELIEVED at operator direction for an environment migration. **Pipeline
BUILT and committed; split 42 auto / 59 escalated, stable across both pass orders; queue 12 of 59
dispositioned (SOW-26 §2/§3), 47 unread.** FIRST ACT: **re-run the RULING-209 filing script — its
`requested_by` now resolves at `0083eb0`** and until it lands the body-governs answer is not in the
corpus. THEN: the 13 unread band files (is the band 19/19 false-positive?). The unified write waits
on DS-6's two sow-lint changes with `genre-visibility-probe.py` as their red acceptance test; the 5
batch-1 files still lack `genre:`. Abstention floor OPEN. 5 of 106 migrated, 101 remain, the 29
flat files are not mine.

ARCHIVE-ARCH-SOW-27-STANDDOWN-HANDOVER-AA-AUTH-83
