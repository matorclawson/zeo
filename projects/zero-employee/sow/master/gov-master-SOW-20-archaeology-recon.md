---
sow: gov-master
project: zero-employee
n: 20
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 18
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: ruling/RULING-241-chain-archaeology-program.md
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: ccb1aa8e3a8ea502d93e8a1d4e083a4f84fc3a6f
last_head_work_repo: ccb1aa8e3a8ea502d93e8a1d4e083a4f84fc3a6f
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'THE RULING REQUESTED' projects/zero-employee/sow/master/GOV-MASTER-SOW-18-a-landed-ruling-cannot-be-amended.md → hit at line 79"
---
# gov-master SOW-20 — archaeology RECON (tier-2, RECON-ONLY; no stub, no status change)

> Per RULING-241 tier-2 posture: this filing records what the `gov-master` chain contains. It does
> not rule on SOW-18's open question, does not touch SOW-18's `status:` field, and files no stub.

## §0 — SHARED DIRECTORY, TWO STREAM IDENTITIES

`projects/zero-employee/sow/master/` holds 19 files, all named `GOV-MASTER-SOW-<NN>-*.md`. Files
SOW-01 through SOW-18 carry frontmatter `sow: gov-master` (lowercase); SOW-19 alone carries
`sow: GOV-MASTER` (uppercase) — GOV-MASTER-SOW-19-resync-charter.md:2. `zeo --locate` is
case-insensitive and dir-scoped: both `zeo --locate gov-master` and `zeo --locate GOV-MASTER`
report the same 19-file chain and `latest: GOV-MASTER-SOW-19...CLOSEOUT`. **But the board
(`STATE.md`) groups by the literal `sow:` string per file** — STATE.md:13 shows `GOV-MASTER | 19 |
CLOSEOUT`, STATE.md:42 shows `gov-master | 18 | RULING-REQUESTED`, and STATE.md:146 lists SOW-18 as
the fleet's one open `gov-master` question. **These are two distinct board rows in one physical
directory.** This RECON covers only the `gov-master` (lowercase) identity, files SOW-01–SOW-18, in
git birth order (confirmed via `git log --diff-filter=A --follow` per file, dates 2026-07-19 through
2026-08-07, matching filename order exactly — no reordering). A separate RECON
(`GOV-MASTER-SOW-21-archaeology-recon.md`) covers the `GOV-MASTER` (uppercase) identity, SOW-19
alone, and states this recon's finding on the relationship between the two.

## §1 — THE DoD, FIRST STATED AND AT THE TAIL

No `done_when:` field exists before SOW-14. The chain's earliest stated purpose is descriptive, not
predicate-form: SOW-01:39, "the seat's first session: booted, ruled, corrected, spawned" — the seat
is the GOVERNANCE Master, chartered to rule, sequence, and spawn streams (RULING-241 is a later
ruling this same seat's descendant filed; the seat's own founding act is RULING-027,
GOV-MASTER-SOW-01-seat-session-record.md:22-25).

The first machine-checkable `done_when:` appears at GOV-MASTER-SOW-14-relay-spawn-and-first-intake.md:23:
> "RULING-207/208/209 each carry a recorded delivery disposition naming the receiving seat and
> whether reception is OWED; DS-6 is spawned against a scope MEASURED against this host's tree...;
> and intake/2026-08-07-zeo-release.md reads CHARTERED..."
That predicate was met within the same SOW (ledger entries at lines 27-62).

**The chain's LAST word (SOW-18) carries a different, unmet `done_when`:**
GOV-MASTER-SOW-18-a-landed-ruling-cannot-be-amended.md:19, `"RULING-216 passes --commit-check
unmodified, so it can be amended again"`, and `status: RULING-REQUESTED` (line 9). This predicate is
UNMET as of this recon: `sow-lint --commit-check ruling/RULING-216-*.md` is cited in the chain
(SOW-18:22-25) as still failing on a byte-identical-to-origin file, and no later ruling in the corpus
(checked through RULING-222, the highest currently landed) touches `resolved_by` multiplicity — see
§4.

## §2 — IDEAS RAISED AND DROPPED (grepped against the whole corpus, not just this chain)

**(1) The Master trunk-permission design fork.** GOV-MASTER-SOW-16-the-donewhen-was-the-bug.md:114-119
names a real architectural fork left deliberately unruled: *"Either Master works from a
differently-configured checkout, or the deny moves to a seat-scoped file, or trunk operations are
permanently the operator's. That is a question for the operator and Sparring."* Grepped for its
identifying phrases (`differently-configured checkout`, `seat-scoped file`,
`trunk operations are permanently`) across every `.md` in the repo: the ONLY hit is SOW-16 itself.
It does not appear in SOW-17 or SOW-18, nor in any ruling. **Last appears SOW-16 (2026-08-07);
vanishes there; no stated reason for the drop — it is simply absent from every later filing.**

**(2) The resolver shape for the nine chat-delivered repo-hygiene rulings.** Raised
GOV-MASTER-SOW-16-the-donewhen-was-the-bug.md:59 (`next_three_acts`: "rule the missing resolver
shape for a chat-delivered ruling") and restated GOV-MASTER-SOW-17-keep-the-dot-and-gate-the-invariant.md:45
and :136 ("The resolver shape for the nine chat-delivered repo-hygiene rulings... still owed,
deliberately not designed at session end"). Grepped for `resolver shape for the nine` /
`chat-delivered repo-hygiene` across the corpus: hits ONLY in SOW-16 and SOW-17. **It is absent from
SOW-18 — the very next filing — and from every ruling since.** Unlike item (1), this one was twice
explicitly named as still-owed before it dropped, which makes its disappearance at SOW-18 the
sharper instance: two consecutive commitments to do it, then silence.

*(For contrast, checked and NOT dropped: the `stream-index.md` proposal from
GOV-MASTER-SOW-13-stream-identity-relay.md:41-43 was picked up — `stream-index.md` exists at the
repo root and is cited by RULING-208, RULING-214, RULING-216. The "RESERVED BAND, org-scope moves to
200+" proposal from GOV-MASTER-SOW-12-numbering-collision-relay.md:78-84 was picked up — landed as
`ruling/RULING-200-namespace-band.md`. Both are recorded here only to show the grep discipline was
applied symmetrically, not to pad this list.)*

## §3 — CLAIMS ASSERTED WITHOUT A CHECK

**(1)** GOV-MASTER-SOW-07-sweep-and-toolsmith.md:64-66: *"UNVERIFIED OBSERVATION, recorded not
asserted: the board's counts moved 33/25 to 26/32 across the 066 landing — seven rows flipped OPEN
to ANSWERED by a mechanism this seat did not verify. Check it before trusting it."* Self-flagged as
unverified; no later gov-master SOW records the check having been run.

**(2)** GOV-MASTER-SOW-08-profrodai-scaffold.md:35-38, ledger claim
`the-add-mode-overclaim-corrected-in-the-tool`, `check: "none — that commit's message says 'amend
the fact table in the same commit' while the TOPOLOGY writer sat inside the full-mode guard, so no
amendment ran: an overclaiming commit message, the f39d885 class."* A commit message asserted a
behavior (fact-table amendment) that the code did not perform; caught and named the same session, but
the original commit message itself is a claim-without-a-check example, preserved un-edited
(append-don't-revert).

**(3)** GOV-MASTER-SOW-15-item-1-verified-and-an-instrument-that-lied.md:130 asserted as fact:
*"Permissions load at session start, so it takes effect next session"* — a behavioral claim (that a
local `.claude/settings.local.json` permission lift would apply) stated from having written the file,
never run. GOV-MASTER-SOW-16-the-donewhen-was-the-bug.md:48-51 (ledger claim
`MY-OWN-PREVIOUS-SESSIONS-CLAIM-THAT-THE-MASTER-LIFT-APPLIES-IS-FALSIFIED`) later measures it FALSE:
*"I asserted a BEHAVIOURAL property... on TEXTUAL evidence... and never tested it — the exact
presence-versus-behaviour failure... Third instance in four days on the same axis."* This one has its
own correction filed in-chain; recorded here because it is the clearest instance of the pattern this
chain itself names three separate times.

## §4 — OPEN QUESTIONS: ONE ANSWERED IN PRIOR PROSE, ONE STILL GENUINELY OPEN

**Answered in prose, across two attempts:** GOV-MASTER-SOW-10-return-seam-and-a-ghost.md:81-91
(section C), the operator's question "should every document point at its predecessor" — the seat's
first prose answer addressed tampering (a question not asked); the operator corrected it; the second
answer landed the field's actual shape (GENERATED, not hand-written) at RULING-093 s6, cited
SOW-10:88.

**Still genuinely open — this is the load-bearing finding of this recon.** GOV-MASTER-SOW-18:79-88
states the question in full:
> "THE RULING REQUESTED: Can `resolved_by` name more than one ruling?... I am the blocked party and
> this is a schema change to a cosigned mechanism (RULING-020 s7: five forms, gate-verified,
> fail-closed). It goes to Sparring and the operator."

This has sat unruled since 2026-08-07 (9+ days as of this recon, 2026-08-16). What the chain's own
bytes show about why: it is not stalled by neglect inside this chain — SOW-18 itself correctly
declines to self-rule a cosigned schema mechanism, and no later `gov-master` filing exists to have
picked it up (SOW-18 is the chain's last word). Searched the wider corpus for any disposition:
`ruling/RULING-216-detect-and-survive-the-collision.md` (the ruling SOW-18 tried to amend) carries
`status: AMENDED` but its landed amendments (A1, A2, A2.4 — visible in the file's tail) address a
different defect (the collision-detector-exists-but-unreachable finding), not the multi-value
`resolved_by` question; `RULING-218-the-instrument-carries-doctrine-across-the-airgap.md` is the
sibling ruling that evicted RULING-216 from the scalar `resolved_by` field in the first place (SOW-18:51-56)
and does not address the fix either. Grepped `resolved_by.*scalar`, `can resolved_by name more than
one`, `multi-defect intake` across every `.md` in the repo: the only hits outside SOW-18 itself are
in this program's own prior batch — `projects/zero-employee/sow/archaeology/ARCHAEOLOGY-SOW-1-batch-1-proving-run.md:115-117,142-143`
— which independently read SOW-18 to EOF and recorded: *"GOV-MASTER SOW-18 carries a real open
question... that the SOW itself routes to Sparring + the operator, not to a Master alone... not
ruled on here, and not this program's [scope]."* No Sparring-genre file in the corpus
(`projects/zero-employee/sow/sparring/`, `ruling/SPARRING*.md`) mentions SOW-18 or the multi-value
question. **The honest state: correctly routed, never yet convened.**

## §5 — BLOCKED / HELD / DEFERRED ITEMS AND THEIR DISPOSITION

**(1) RESOLVED within the chain's own arc.** GOV-MASTER-SOW-16-the-donewhen-was-the-bug.md:44-47,
ledger claim `RULING-210-IS-BUILT-AND-GATED-GREEN-AND-I-CANNOT-MERGE-IT` — two sow-lint branches
gated green but mechanically unmergeable by this seat (deny-list blocks `git merge`/`rebase`).
GOV-MASTER-SOW-17-keep-the-dot-and-gate-the-invariant.md:36-39,101-112 disposes it:
`COMMIT-CHECK-FIXTURES-IS-CLEARED-TO-MERGE-CONFLICT-FREE-VERIFIED`, verified via
`git merge-tree --write-tree` (read-only, no tree mutated) and handed off as "MERGE IT." Downstream
`ds-6-SOW-06/07/08` (found via corpus grep for `commit-check-fixtures`) confirm it landed. Disposed.

**(2) DEFERRED to the operator, disposition NOT visible in this chain.**
GOV-MASTER-SOW-14-relay-spawn-and-first-intake.md:97-113: `RULING-209 (the body governs) →
archive-arch → DELIVERED, RECEPTION OWED, AND I CANNOT SPAWN THE RECEIVER` because archive-arch was
stood down by the operator directly, and "a Master who re-seats a stream the operator stood down has
set policy by fait accompli" (§2). The chain states plainly: "One word lifts the stand-down" — that
word is not recorded anywhere in gov-master SOW-15 through SOW-18. Whether archive-arch was
subsequently re-spawned is outside this chain's own bytes (archive-arch's own chain would show it;
out of scope for this recon per circle-of-control).

**(3) THE CHAIN'S OWN TERMINAL BLOCK.** SOW-18 itself, per §4 above — the central, still-open item.

## §6 — SELF-CHECK

Every citation above was re-grepped against the live files in this session before filing. Filenames,
line numbers, and quoted phrases match current disk contents.

GOV-MASTER-gov-master-SOW-20-ARCHAEOLOGY-RECON
