---
sow: voice-cast
project: ducktyper
rev: a
n: 04
schema_rev: 16
created: 2026-07-22
updated: 2026-07-22
supersedes:
status: HELD
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-voice-cast
branch: feat/voice-cast
last_host: riverar
last_head_sow_repo: 014d275
last_head_work_repo: bb40ae91
issue_first: true
held_on: "the baseline-persistence ruling this SOW requests (C below) — voice-cast is HELD (Rev 16 s5 terminal-state: a session pausing on an open request files HELD-on-ruling, not the WORKING status RULING-REQUESTED)."
ledger:
  - claim: audition-dir-is-a-versioned-regression-store-read-back-not-a-sink
    state: FINDING
    commit: bb40ae91
    check: "[BYTES-READ] voice-audition.ts:57,153 referencesDir = defaultReferencesDir(charactersDir, character); read back at :78 (prevDir = v<n-1>, existsSync + perceptualDiff); snapshot voice.yaml into v<n>; compare page written into referencesDir. synth-references.ts header states the drift-detection purpose (synth today, keep, resynth tomorrow, spectral-diff). The dir both WRITES and READS the versioned baseline."
  - claim: the-3-profrod-mp3s-are-untracked-never-a-committed-baseline
    state: FINDING
    commit: bb40ae91
    check: "[BYTES-READ] git status --short shows the whole profrod/voice-references/ dir untracked (??). find shows v1/ref-01..03.mp3. No consumer reads them by path (grep voice-references across packages found no readers). Removing them orphans nothing; removal carries NO contract surface."
  - claim: moving-audio-to-vault-changes-baseline-persistence-semantics
    state: FINDING
    commit: bb40ae91
    check: "[BYTES-READ] render path generate-from-ir.ts:305 uses $SA_MEDIA_ROOT/.narrative-cache/audio (per-machine, git-ignored, unshared). Relocating referencesDir there moves the regression BASELINE from git-committed (durable, shared) to the per-machine vault (ephemeral, unshared) - a change to the drift-detection contract, above stream authority (CLAUDE.md s8 checkpoint 3)."
---
# SOW - VOICE-CAST - SOW-04 rev a - inc0's audition-baseline fork, escalated and HELD (the "no contract change" that wasn't)

> Created: 2026-07-22 - Last-updated: 2026-07-22 - Status: HELD (lifecycle ESCALATION).
> A contract fork surfaced by the full read of voice-audition.ts while starting SOW-02
> increment 0. This SOW requests a ruling (C) and, being the chain's terminal word at a
> committed pause, RESTS as HELD on that request per CLAUDE.md Rev 16 s5 (terminal-state:
> RULING-REQUESTED is a WORKING status and may not be a chain's last word; a pause on an
> open request files HELD-on-ruling). Cites ducktyper/RULING-037 (Option B, the build this
> serves) and ducktyper/RULING-036 s3 (the RIME_CASTING disposition, unaffected here).
> Fresh n=04 (SOW-03 was the handover; SOW-04 is a new file, never an in-place rev of a
> filed SOW). Stream is fenced on inc0's dir-resolution direction only (see F).

Receipt. RULING-037 s4 ratified inc0 (vault-path fix + stray-mp3 removal) as filed in
SOW-01 rev-d D, characterized there as "no contract change." Executing inc0, the full read of
the CLI (not just the module) surfaced a latent contract question that characterization did not
carry. The finding goes up, not around (s9 CHANNEL-DISCIPLINE).

Schema note. This SOW is authored against canonical CLAUDE.md Rev 16 (schema_rev:16). The
boot handed this seat Rev 14 skill copies; sow-lint --board reported canonical at Rev 16, and
the Rev 15/16 changelog was read off claude-md/CLAUDE.md before filing. Rev 15 (stream-
instruments home) does not bear on this SOW; Rev 16 (terminal-state) does, and its HELD
disposition is applied above.

## A. What inc0 was, and what the bytes turned it into
SOW-02 inc0: synth-references.ts writes auditions under $SA_MEDIA_ROOT, not the repo;
remove the 3 stray profrod mp3s. rev-d D: "no contract change, no ruling needed."

The full read (VC-MSG-09 through 11a; ledger carries file:line) shows inc0 is two separable
acts, one clean and one forked:

1. CLEAN - remove the 3 stray mp3s. They are untracked in git (never a committed baseline)
   and read by no consumer. Removal orphans nothing and has no contract surface.
2. FORKED - relocate where referencesDir resolves. The audition dir is not a sink: it is a
   voiceVersion-keyed regression store that reads its own v<n-1> back to compute a perceptual
   diff against the previously-committed version. Moving it to $SA_MEDIA_ROOT (per-machine,
   git-ignored) moves the drift-detection BASELINE out of git. Whether the baseline should be
   durable-and-shared (git) or per-machine-ephemeral (vault) is a contract decision, not
   hygiene - and it was latent under the "no contract change" label.

## B. Why this is above the stream's authority
The regression-detection baseline is a cross-cutting contract: the render path, any future
voice-migration, and any operator on a second machine all reason about "what does today's
synth diff against?" Relocating it changes that answer. CLAUDE.md s8 checkpoint 3 (shared-
contract change) and s7 SCOPE-REDUCTION PROHIBITION both route this to a ruling rather than a
stream pick. RULING-037 s1(a) cleared the TTSRequest contract change explicitly and by name;
it did not reach this one, because this one was not visible until the CLI was read in full.

## C. The fork routed to Master (and Sparring, on the strategy half)
Where does the audition regression baseline live once audio leaves the repo?
- (A) Vault, mirror the render path (the .narrative-cache style). Simplest, consistent with
  the render's canonical audio home. COST: baseline is per-machine and git-ignored - a second
  machine or a fresh clone has no baseline to diff against until it re-synths; drift detection
  across operators/machines is lost.
- (B) Vault, a stable dedicated audition subdir (e.g. a voice-references path under the vault).
  Same durability tradeoff as A, but a purpose-named location instead of reusing the render
  cache. Still per-machine.
- (C) Keep the baseline in git, move only ephemeral scratch to the vault. Preserves shared,
  durable drift detection (the baseline is the point of the harness); costs committing mp3
  binaries to the repo - which is the media-in-repo condition inc0 was meant to end. Would need
  a scoped exception (baseline refs are small, versioned, few) or git-lfs.
- (D) Master/Sparring's alternative - including "the drift harness isn't load-bearing for
  EP 01, so accept per-machine baselines (A) and revisit later."

The stream does not lean here. rev-d leaned toward the vault before the baseline semantics
were visible; with them visible, this is a strategy-layer call about whether cross-machine
voice drift detection is a property worth git weight. Voice-cast implements whichever is ruled.

## D. What this does NOT ask
- It does not touch the RIME_CASTING disposition (ducktyper/RULING-036 s3 / RULING-037 s1c) -
  that is increments 2-4, unaffected.
- It does not reopen the TTSRequest change (RULING-037 s1a, cleared).
- It does not ask about HUD-format rows, quackster=astra (RULING-011 R1), or the E305 grant.
- It is not a request to change the audition harness's purpose - only where its baseline lives.

## E. The clean half, held pending the ruling
Removing the 3 untracked stray mp3s (A.1) is safe on the bytes and rev-d already ratified it.
It is held until this SOW's ruling lands, so the record precedes the act (s9). On any ruling
(even one that keeps audio in the repo), the stray-removal is compatible - the strays are
uncommitted duplicates regardless of where the baseline lives. (I could file the stray-removal
as its own no-contract SHIPPED increment now; I hold it only to keep one clean audit trail for
inc0. If Master prefers it landed immediately, say so and it ships in one commit.)

## F. Fence + rest disposition (Rev 16 s5)
Per s5/s7 an open ruling-request fences one DIRECTION, not the stream; per Rev 16 s5 a chain's
terminal SOW at a committed pause RESTS, and a pause on an open request rests as HELD naming
that request (this SOW's frontmatter held_on). The fenced direction: resolving referencesDir to
a new location - not built while this is open. Honest note, not a manufactured idle: increments
1-6 all sit downstream of inc0 (they assume the audition harness works so the s2-bar audition
re-run can be the verdict), so inc0 is effectively the sequence gate. I am not claiming parallel
work exists that I'll pick up; the correct next act is Master's ruling, and waiting is cheaper
than building inc1 against a dir-resolution that may change. On a quick (A)/(B) ruling the whole
SOW-02 chain proceeds unblocked, and this SOW's successor rev cites the ruling with a resting
status (Rev 16 s5: an answered request is closed by the next rev citing the ruling).

## G. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes, no exceptions.
The fork, its byte citations, and the HELD disposition are in this SOW; nothing is in chat.
Pre-self-lint at authoring; sow-lint run on this file before commit (s5 SELF-LINT-BEFORE-YOU-
FILE). Cites are PROJECT-QUALIFIED (ducktyper/RULING-037, ducktyper/RULING-036) per RULING-035
s4 / the A1 collision records on both rulings.

- VOICE-CAST, 2026-07-22. The "no contract change" was true for the strays and false for the
baseline; the full read caught what the module-level read could not. The fork goes up; the
stream rests HELD on the answer.
