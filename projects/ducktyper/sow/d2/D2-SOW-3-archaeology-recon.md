---
sow: d2
rev: c
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: b
status: FINDING
lifecycle: RECON
project: ducktyper
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01.local
last_head_sow_repo: 6797d211
last_head_work_repo: 65e5f31e
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'The chokidar watcher wrapper and the PostizScheduler port + stub were designed in the' projects/ducktyper/sow/d2-watcher-voice/D2-WATCHER-VOICE-SOW-02-closeout.md -> hit at L75, confirming c3b/c4 (the DoD's live-scheduler half) were never built by either chain and were shelved by RULING-112 s3, not completed by d2's own chain."
    gate: "none — recon citation re-grep, not a project verify gate"
---

# D2-SOW-3 — chain archaeology recon: RULING-241 pass over `sow/d2/` (10 files, already board-visible RESTING/CLOSEOUT)

## 0. Scope of this filing (per RULING-241 spawn variant)
This stream is **not dark**. `zeo --locate d2` already shows `n:2 rev:b status:CLOSEOUT`,
answered by `RULING-112`, receipted by `D2-SOW-2`. This filing does **no disposition work** and
changes no status — it is a RECON-ONLY read of the whole ten-file chain to EOF, extracting the
sections RULING-241 asks every stream to extract (3a-3e), citing `file:line`. No stub is filed;
`D2-SOW-2`'s `CLOSEOUT` stands unchanged.

## 1. Birth order (git-verified, not filename-assumed)
`git log --diff-filter=A --format='%h %ad %s' --date=short` lies here exactly as RULING-241
warns: all eight `SOW-phase-d2b-watcher-Rev-*.md` files show first-add at the SAME bulk-import
commit `8293445` (2026-07-09, msg "adding new sows") when read without `--follow` on the
post-restructure path — a mass `projects/` move. `--follow` traces them to their true origin: seven
landed together in `8293445` (16:47:22) in filename order (`git show 8293445 --stat`, Rev-1
through Rev-7), and `Rev-7` was touched again + `Rev-8` added 32 minutes later in `4242092`
(17:19:41) — that second commit's diff on `Rev-7` is exactly one line, its `Status:` field
flipping from `ACTIVE` to `SUPERSEDED-BY SOW-phase-d2b-watcher-Rev-8.md`, mechanically confirming
Rev-8 postdates Rev-7. Verified birth order: **Rev-1 → Rev-2 → Rev-3 → Rev-4 → Rev-5 → Rev-6 →
Rev-7 → Rev-8**, then `D2-SOW-1` (`261fbea`, 2026-08-07), then `D2-SOW-2` (`95df733`, same day).
10 files, all read to EOF this session; none truncated.

## 2. 3a — DoD: first stated vs. last-rev claim
**First stated**, `SOW-phase-d2b-watcher-Rev-1.md:63-67` (§6): operator drops a real day's folder
→ schedules itself on the 2h cadence, confirmed in Postiz; re-drop of a processed folder REFUSES
(idempotency, "In the DoD, not just design"); malformed manifest fails closed; manifest carries
`brand`. This is a FIVE-STAGE DoD: watch → validate → idempotency → **schedule via live Postiz** →
atomic move — the live-scheduling stage is explicitly part of the stated goal from Rev-1 onward.

**Every later rev repeats the same DoD text verbatim-in-spirit**, last at
`SOW-phase-d2b-watcher-Rev-8.md:32-33` (§6): "Drop a real day's folder → schedules on 2h cadence
(**stub logs**; live confirms in Postiz)... Re-drop → REFUSE... DEMONSTRATED." Note the DoD's own
wording already concedes the live half is a stub substitute, not the live thing. Rev-8's resume
pointer (`:38-39`) still frames c3b+c4 as immediate next work.

**What the chain's actual last word claims**, `D2-SOW-2:98-105` (§D): the chokidar wrapper (c3b)
and the `PostizScheduler` port/stub (c4) — i.e. the trigger and the live-schedule/stub-log half of
the DoD — "were never built by either chain," were "designed in the pre-schema era," and are
explicitly SHELVED, not completed: "If a watcher is wanted, it is a new charter... not a
resumption of this one." Only the validate/idempotency/completeness THIRD of the pipeline
(`D2-SOW-2:41-53`, §A) shipped, under a different stream's hashes (`6786a1cc`). **The DoD as
first stated in Rev-1 was never fully met by this chain or its re-seat; the closeout's `SHIPPED`
claim covers less than half the pipeline named in §2 of every rev.**

## 3. 3b — dropped ideas (raised in some rev, absent from the next and every later rev)
**(i) D2-A (voice materializer recon + duration-policy fork).** Last appears
`SOW-phase-d2b-watcher-Rev-2.md:18` ("§7 Font-vault gap PROMOTED... `@sa/voice` CHANGES D2-A
recon scope") and `Rev-1.md:76` ("D2-A recon... ships as its own SOW rev"). `grep -n "D2-A"
SOW-phase-d2b-watcher-Rev-{3,4,5,6,7,8}.md` → **empty**; also empty against both `D2-SOW-1` and
`D2-SOW-2`. No reason stated for the drop anywhere in the chain; no D2-A SOW rev exists anywhere
under `projects/ducktyper/sow/`.

**(ii) `fonts-restore`.** Raised `Rev-1.md:70` (residual, "Recommend a separate `fonts-restore`
task"), promoted to a Master ASK at `Rev-4.md:15`, RULED "CHARTERED as a named Wave-1
prerequisite" at `Rev-5.md:15`, carried through `Rev-6/7/8` and cited in `D2-SOW-1`'s prose
(`D2-SOW-1:70`). `find . -iname "*fonts-restore*"` across the whole org repo → **zero hits**. The
charter is asserted three times across the chain; no stream, dir, or ruling instantiating it
exists anywhere in the corpus as of this read.

**(iii) Vault-symlink username drift.** Raised `Rev-3.md:30`, QUEUE-dispositioned at
`Rev-5.md:16` (ASK4c), carried `Rev-6.md`/`Rev-7.md`/`Rev-8.md` (all under §residual/§4). `grep -n
"vault-symlink" D2-SOW-1.md D2-SOW-2.md` → **empty**. Queued four times in the build revs, then
silently absent from both closeout-track filings — never carried to a disposition beyond QUEUE,
never picked up by `d2-watcher-voice` either (`grep -rl vault-symlink projects/ducktyper/` shows
only the eight D2-B revs).

**(iv) EXDEV cross-device rename (behavioral).** Raised `Rev-3.md:29` (`PRESENT_BEHAVIOR_UNVERIFIED`),
QUEUE-dispositioned `Rev-5.md:16` (ASK4b: "needs a real two-volume fixture... do NOT build a
circular mock"), carried through `Rev-8`. Appears only *descriptively* (not as an open item) at
`D2-SOW-1:97` and `d2-watcher-voice/D2-WATCHER-VOICE-SOW-01-gate-fix-and-freshen.md:53`. Neither
chain ever built the two-volume fixture; the behavior remains unverified today, with no open
tracking item in either closeout.

**(v) c3b (chokidar trigger) + c4 (`PostizScheduler` port/stub/crash-recovery-markers).** Present
in the "REMAINING COMMITS" section of every rev from Rev-3 onward as the immediate next work
(`Rev-3.md:20-21`, `Rev-8.md:26-27`) — never built by either chain. Explicitly shelved,
`D2-SOW-2:99-104`, adopting `d2-watcher-voice`'s own SOW-02 disclaimer verbatim (ledger check
citation above).

**(vi) D1-C owed interface contract (5.a-5.f: base URL, auth+.env key, schedule endpoint+payload,
channel identity mapping, idempotency-key support, 2h-cadence anchor).** Present in every rev
from `Rev-2.md:40-41` through `Rev-8.md:36`, always "gates LIVE scheduler only." Never delivered
by D1-C to either chain (no grep hit for any of 5.a-5.f being satisfied anywhere in
`projects/ducktyper/`); mooted rather than resolved when c4 was shelved.

## 4. 3c — claims asserted without a check
- `SOW-phase-d2b-watcher-Rev-5.md:15` — "fonts-restore CHARTERED as a named Wave-1 prerequisite" —
  asserted by the D2 chain itself as a ruling-received fact; no chartering artifact (ruling, SOW,
  or dir) resolves anywhere in the corpus (§3b-ii above). SHIPPED/CHARTERED-class claim, zero
  locatable check.
- `SOW-phase-d2b-watcher-Rev-8.md:10` — "Merge-readiness CONFIRMED by orientation... No orientation
  surprises expected; the tree is ready." Falsified in fact: `D2-SOW-1:83-87` found the exact
  three commits Rev-8 describes as merge-ready (`857ec556`/`bdccaba2`/`35f5b71b`) **do not resolve
  at all** in the work repo after `git fetch origin --prune` — the branch carrying them was
  rewritten under the same name before the confirmed-ready merge ever executed.
- The "Full studio suite: 85 green, typecheck clean, at each commit" claim, repeated identically
  at `Rev-3.md:17`, `Rev-4.md:25`, `Rev-5.md:22`, `Rev-6.md:18`, `Rev-7.md:25`, `Rev-8.md:23`, is
  bound to the same three now-unresolvable commit objects — the check that would re-run it no
  longer has a target. `D2-SOW-1:26-29` independently re-ran `git cat-file -e` on all three and
  got FAIL on all three.
- The identification that `6786a1cc`'s three constituent commits are the SAME content as
  `d2`'s c1/c2/c3a — the load-bearing fact `D2-SOW-2`'s `CLOSEOUT` rests on — is explicitly named
  by its own author as circumstantial: `D2-SOW-1:177-188` (§H), "I did not diff file contents
  byte-for-byte... very strong circumstantial identification, not a byte-proof." `D2-SOW-2`'s
  ledger (`:24-35`) re-verifies the RULING-112 *bridge-fact* commit-message phrases but does
  **not** re-verify byte-identity of the shipped content — the CLOSEOUT status rests, at the
  chain's own admission, on an un-upgraded circumstantial claim.

## 5. 3d — open questions answered in prose (inline, not via a separate ruling doc)
- Q at `SOW-phase-d2b-watcher-Rev-4.md:11` (ASK 1, "c3b watcher trigger shape... Blocks: c3b
  build") → A at `SOW-phase-d2b-watcher-Rev-5.md:13` ("(A) CONFIRMED, with rider").
- Q at `Rev-4.md:13` (ASK 2, "CLEARANCE: merge to main") → A at `Rev-5.md:14` ("CLEARED
  (scoped-green)").
- Q at `Rev-4.md:17` (ASK 4, "DISPOSITION: three residual findings... ACCEPT/FIX-NOW/QUEUE") → A
  at `Rev-5.md:16`, per-item a/b/c dispositions.
- Q and A in the SAME file, `SOW-phase-d2b-watcher-Rev-7.md:8-13` (§0): "Is D2-B cleared to move
  main now, or does D1/SEAM-2 sequence ahead?" answered two lines later, "RULING — sequence is
  D1 → D2-B; SEAM-2 is NOT a peer" — a full ruling written inline in the SOW body rather than as a
  separate ruling document, per CLAUDE.md §CHANNEL-DISCIPLINE's crash test (this one passes it —
  it IS in the chain).

## 6. 3e — blocked/deferred items, and whether a ruling landed
- `D2-SOW-1`'s three-part ruling request (`:137-159`, §F) → **`RULING-112` landed**
  (`projects/ducktyper/ruling/RULING-112-d2-was-reseated-not-abandoned.md`, confirmed on disk,
  re-verified independently by `D2-SOW-2:24-27,55-77`). Parts 1 (split/supersede/reseat →
  RE-SEATED) and 2 (reception obligation → CLOSED) are answered definitively. **Part 3
  (cross-link the two chains) is explicitly NOT decided** — `RULING-112` §7
  ("Whether the two chains should be mechanically cross-linked... `ds-6`'s, and I will not mint a
  second mechanism") routes it to `RULING-208`. `RULING-208` (`ruling/RULING-208-stream-identity.md`)
  is a general org-scope stream-identity mechanism ruling, not a d2-specific cross-link action; I
  checked the artifact it charters — `stream-index.md:25-26` — today: `d2` and `d2-watcher-voice`
  are two separate rows, both with an empty `Note` column. **This deferred item is still open as
  of this read (2026-08-16), nine days after `RULING-112`.**
- `d2-watcher-voice`'s own ASK2 (dangling `RULING-058`/"057" citation) — resolved: `RULING-057`
  confirmed to have never existed as a real ruling (`D2-SOW-2:28-31`, ledger claim 2); a tombstone
  (`ruling/RULING-057-tombstone.md` under the project ruling dir) was filed the same day as
  `D2-SOW-2`.
- `d2-watcher-voice`'s own ASK1 (commit granularity) — named by `D2-SOW-1:173-174` (§G) as routed
  to Master, not resolved within this chain; no evidence found in `sow/d2-watcher-voice/` or
  `sow/master/` of it being taken up (outside this stream's circle of control to chase further).
- Rev-1's D1-C owed interface contract (5.a-5.f, §3b-vi above) — never delivered; effectively
  mooted rather than resolved when c4 was shelved by `RULING-112` §3.

## 7. Self-check note
Every citation above was re-grepped in this session immediately before filing (the greps are
pasted inline as the ledger check and throughout §§3-6, not paraphrased from memory). `zeo
--inbox d2` shows 0 open/answered/resolved items outstanding beyond what `D2-SOW-2` already
closed — consistent with §6's finding that the one remaining open thread (cross-linking) was
*named* deferred, not silently dropped, and simply has not moved since.
