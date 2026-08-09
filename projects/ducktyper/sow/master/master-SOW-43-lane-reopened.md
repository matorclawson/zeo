---
sow: master
project: ducktyper
corpus: org
rev: b
n: 43
predecessor: master-SOW-42-lane-reopened-and-the-board-lies.md
legacy_name: MASTER-SOW-07-lane-reopened-rev-b.md
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: "07 rev a"
status: HANDOVER
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: bcc3e06
last_head_work_repo: 5bab88c4
issue_first: true
execution_model: AGENT
resolved_by: "RULING-110, RULING-112, RULING-114 - filed and DELIVERED this session"
ledger:
  - claim: "THE RULING-214 s3 CONFORMANT FORM IS INVISIBLE TO --inbox, SO EVERY RULING FILED CORRECTLY SINCE THIS MORNING FAILS TO CLOSE ITS OWN ROW [FINDING - the most urgent thing in this filing and it is not in my lane to fix] - RULING-214 s3 superseded RULING-016 A1 TODAY, forward-only, replacing the exact-path requested_by with the stable <stream>#<n> pair. The linter was never updated. It does not merely WARN the new form - it CANNOT SEE IT. A ruling filed conformant with 214 does not appear under ANSWERED-BY-RULING on the asking stream's inbox, which means the stream reads it as no ruling exists. That RECREATES the board-lie RULING-214 was written to end, and every Master filing today is minting invisible rulings. I am one of them, twice"
    state: FINDING
    commit: self
    check: "A/A WITHIN A SINGLE STREAM'S OUTPUT, the strongest form available. sow-lint --inbox editorial-recon -> ANSWERED-BY-RULING lists 'SOW-1 <- RULING-067 (2026-07-23)' (old path form) and OMITS RULING-110 filed hours ago in the new form editorial-recon#1. Same stream, same invocation, one form visible and one not. Confirmed across three more: --inbox props -> RULING-101 PAIRS (path form); --inbox animated-variants -> RULING-102 PAIRS (path form); --inbox d2 -> RULING-112 (d2#1) ABSENT. Four streams, two forms, clean split"
  - claim: "THE LANE OWED TWO DELIVERIES, NOT THREE RULINGS - AND BOTH ARE NOW RECEIVED [SHIPPED] - RULING-101 and RULING-102 were filed 2026-08-03 status ACTIVE naming their asking SOWs, and neither stream was ever told. A ruling is closed by a citing successor; none existed. The triage was already saying this by listing both streams under NEEDS MASTER and NEEDS A SUCCESSOR in one output, and my predecessor read two sections as two problems. Both seats were spawned carrying the ruling section by section with an explicit licence to REJECT it if it did not answer the s7 asked. Both verified it did"
    state: SHIPPED
    commit: self
    check: "props filed PROPS-SOW-2-ruling101-receipt-and-empty-registry-seam.md at 9bdcac3, self-linted clean, status BLOCKED with restaufwand 5 and a runnable done_when. animated-variants filed ANIMATED-VARIANTS-SOW-2-tagged-union-wired-second-mechanism-found.md at be96f0a, confirmed on origin/main, status HELD with restaufwand 5. Both seats independently confirmed at bytes that the ruling answered SOW-1 s7 with no gap"
  - claim: "RULING-110 FILED AND DELIVERED - THE RE-PRICING IS WITHDRAWN AS POSED BECAUSE ITS DATA MEASURED THE RULE AND NOT THE CORPUS [SHIPPED] - EP-01 cold-linted clean at 27 moments zero findings, but the density rule INSPECTED 1 OF 27 and checkBullets, its primary check, inspected ZERO. No re-price. The gate-CLI hold is RE-HELD on a new named condition rather than left standing on a trigger that already fired. RULING-217 filed the identical reading error in another lane the same day - an instrument's silence read as the ground's testimony"
    state: SHIPPED
    commit: 64d4ccd
    check: "sow-lint on the ruling -> 1 passed 0 failed. editorial-recon filed rev-y at 0ecad6c, n:1 rev:y supersedes:x, status HELD on RULING-110 s4's NEW condition and explicitly not the retired EP-01 trigger, self-linted clean. Delivery confirmed by the stream's own receipt, not by my filing"
  - claim: "ALL THREE OF editorial-recon rev-x's OWED-UPWARD ITEMS DISCHARGED, AND ITEM 1 BY FALSIFYING THE STREAM'S OWN FLAG - THEN INDEPENDENTLY RE-CONFIRMED BY THE STREAM ITSELF [FINDING] - the stream claimed its branch was no longer zero-unique and RULING-058 A2's disposal was stale. Measured 43/0: ZERO commits on the branch that are not on main. The stream then re-ran it cold and confirmed byte-for-byte, falsifying its own prior claim rather than defending it. That is the behaviour this org is built to produce and it deserves recording"
    state: FINDING
    commit: 64d4ccd
    check: "git rev-list --left-right --count origin/main...origin/feat/editorial-design-density-matrix -> '43 0', run by Master and re-run independently by the stream after its own fetch. git log origin/main..<branch> -> EMPTY both times. git merge-base --is-ancestor 49cb56e7 origin/main -> rc 0. Item 2 tombstoned 2026-08-03 (24 lines, VOIDED); item 3 healed, ep01 at n:5 CLOSEOUT"
  - claim: "d2 WAS RE-SEATED NOT ABANDONED, AND THE BRIDGE WAS IN THE MERGE COMMIT MESSAGE THE WHOLE TIME [SHIPPED - RULING-112 filed and received] - two chains spent four weeks not knowing about each other. sow/d2/ Rev8 holds three commits for merge that do not resolve; sow/d2-watcher-voice/ describes the same work, merged. Neither cross-references the other. RULING-058 A2 records the OPERATOR ruling that the gate-bounce fix goes to a d2 SEAT not a patch, and merge 6786a1cc's own message reads per ruling 058 queue step 5 re run after the gate bounce. The orphaned hashes are the re-seat's branch rewrite. The unbuilt watcher remainder is SHELVED adopting d2-watcher-voice s F verbatim"
    state: SHIPPED
    commit: bcc3e06
    check: "d2 filed D2-SOW-2-closeout-reseated-under-d2-watcher-voice.md at 95df733, status CLOSEOUT, resolved_by RULING-112, self-linted clean, eight pre-schema files untouched per RULING-016 s5 and RULING-212. The seat INDEPENDENTLY re-verified both bridge facts: git log -1 --format=%B 6786a1cc contains the phrase verbatim, and RULING-058 A2 read to EOF contains the operator ruling verbatim. No discrepancy found"
  - claim: "RULING-058 A7's REMEDY WAS ITSELF THE FOURTH GHOST, AND THE STANDING FIX IT MINTED WAS BROKEN BY THE SENTENCE THAT CREATED IT [FINDING - tombstoned, not filled] - A7 diagnosed the dangling RULING-057 citation correctly, commended two streams for catching it FROM BELOW, minted the rule no ruling number is relayed before its durability echo is READ, then wrote that 057 is filed today and the citation resolves there. RULING-057 has never existed. Ruled a TOMBSTONE rather than filling the integer: a citation resolving to the WRONG document is strictly worse than one resolving to silence, because the ghost is detectable and the mis-resolution is not"
    state: FINDING
    commit: bcc3e06
    check: "find . -name 'RULING-057*' -not -path './_legacy/*' -> nothing, run by Master; re-run independently by the d2 seat as find . -iname 'RULING-057*' -> exactly one hit, today's tombstone. No 057 row in ruling-index.md. The pathspec rule verified real at RULING-045 s3 line 43 and at RULING-072"
  - claim: "A SECOND ANIMATION MECHANISM HAS EXISTED FOR THREE MONTHS AND RULING-102's OWN ARGUMENT IS PROVEN BY THE CASE IT DID NOT KNOW ABOUT [SHIPPED - RULING-114 filed] - RULING-102 s1 ruled the tagged union because a second map is a coverage boundary nobody checks. A second map already existed, keyed on action: rather than variant:, with real content authoring against it. RULED NOW and only this: the silent fallback is BANNED and an unresolvable frame id fails loudly at cross-validate; the stream's landed union work STANDS; PROFROD_STATIC_ASSETS is accepted as a PROJECTION and never a second registry. The merge fork is HELD, because ruling it today would repeat the exact error that produced this situation"
    state: SHIPPED
    commit: self
    check: "Verified by Master at bytes, independently of the stream's report: content/definitions/actions/rope-jumping.yaml exists beside idle.yaml and speaking.yaml; grep -rn 'profrod-jump-0' over the whole work repo excluding node_modules and .git -> ONE hit, the yaml that declares it at line 3; content/episodes/002-loops-forever.md:218 -> 'action: rope-jumping'; ProfRodRegistry.ts:105 -> '\"rope-jump\": _todoProfRodFallback'. Five frame ids referenced by nothing and resolving to nothing"
  - claim: "THE BOARD DEFECT IS REAL, MECHANICALLY EXPLAINED, AND SMALLER THAN I GUESSED - MY OWN FRAMING WAS INFLATED AND THE MEASUREMENT CORRECTED IT [FINDING] - locate_stream sorts filenames alphabetically and updates only on strict n > best_n, so a tie is won permanently by the first filename regardless of rev, status or supersedes. Confirmed textually in source AND behaviourally on a constructed 23-file fixture, with an alternative rev-letter-ordering hypothesis ruled out by a second fixture. I told the seat a board that lies about twenty is why this lane went unattended. It measured TWO streams with any tied n, and exactly ONE false NEEDS MASTER row. The other five are genuine. Recording the correction because an inflated finding that goes unretracted is how a real defect gets discounted next time"
    state: FINDING
    commit: 8a2cc99
    check: "DOCTRINE-RECON-SOW-06-board-truth-tail-and-diary-defects.md at 8a2cc99, self-linted clean. Mechanism at sow_lint/core.py locate_stream, source :1965-1984 and installed :1789-1802, byte-identical. Blast radius scanned across all 55 streams under projects/*/sow/*/. SECOND defect, broader: diary detection checks only the flat root learnings path and never projects/<project>/learnings/, misreporting 13 real diaries as absent - confirmed live for docs-sort and ds-6. Does not reach --board or --triage"
  - claim: "I HIT RULING-216's CONCURRENT-MINT RACE MYSELF, TWICE, WITHIN A DAY OF IT BEING RULED [FINDING] - my pre-mint check read 110 as the corpus max. By the time I filed, the quackverse Master had minted 111; by the time I filed again, 113. Both were caught AT FILE TIME by re-checking rather than at plan time, and both were renumbered while carrying zero citations, which cost nothing and created NONE of the mis-resolution hazard RULING-216 s2 measures - that hazard is about renumbering a LANDED, CITED ruling. Recorded via minted_as: rather than silently corrected"
    state: FINDING
    commit: bcc3e06
    check: "find . -name 'RULING-111*' -not -path './_legacy/*' -> projects/quackverse/ruling/RULING-111-two-gates-ruled-and-seven-rows-closed.md, scope project:quackverse, created 2026-08-07. find . -name 'RULING-113*' -> projects/quackverse/ruling/RULING-113-the-guard-i-relayed-and-did-not-run.md. Neither existed in my first corpus scan this session. RULING-112 and RULING-114 each carry a minted_as: recording the renumber"
---

# MASTER-SOW-07 rev-b — five seats reported, and the worst finding is one hour old

> Supersedes rev-a, which was filed with four seats in flight and one ledger claim explicitly marked
> NOT YET GREEN. All five have reported. **Two things in rev-a needed correcting and both are
> corrected here rather than quietly dropped** — see ledger claim 9 and §3.

## 0 — WHAT SHIPPED

Three rulings **filed and delivered**, which this session learned are different acts:
`RULING-110` (editorial-recon), `RULING-112` (d1/d2) with the `RULING-057` tombstone, and
`RULING-114` (animated-variants). Five stream receipts on disk. **No stream work done by this desk.**

## 1 — THE FINDING THAT SHOULD MOVE FIRST, AND IT IS NOT MINE TO FIX

`RULING-214` §3 superseded `RULING-016` A1 **this morning**, forward-only: `requested_by` names
`<stream>#<n>` instead of an exact path. **The linter was never updated, and it does not merely warn
the new form — it cannot see it.**

The A/A is inside a single stream's output, which is as clean as this evidence gets:

    sow-lint --inbox editorial-recon
    ANSWERED-BY-RULING:  SOW-1  <- RULING-067 (2026-07-23)   [old path form — PAIRS]
                         (RULING-110, filed today as editorial-recon#1 — ABSENT)

Same stream, same invocation, one form visible and one not. Confirmed across four streams: `props`
→ `RULING-101` pairs, `animated-variants` → `RULING-102` pairs (both old form); `d2` →
`RULING-112` absent (new form).

**The consequence is that a ruling filed CORRECTLY does not close its stream's row, so the asking
stream reads it as though no ruling exists.** That is precisely the board-lie `RULING-214` was
written to end, reproduced by its own remedy. **Every Master filing today is minting invisible
rulings.** I am one of them, twice, deliberately — 214 is ACTIVE and binds forward, so I filed the
correct form and took the consequence rather than writing the retired one.

**This is the fourth instance today of the same class** — `RULING-216` §1 (a correct detector wired
where it cannot fire), `RULING-112` §5 (A7's remedy was itself a ghost), `RULING-114` §2 (a
cross-validate stage that passes unresolvable references), and now this. `RULING-216` wanted its
sentence to survive; it has earned it: **the org's failure mode is no longer building the wrong
thing, it is building the right thing and never connecting it.**

Relayed to `governance-layer`/`ds-6`. I did not touch the tool.

## 2 — THE PATTERN ACROSS FIVE SEATS

**Every stream that was left waiting had already reasoned correctly.** props answered its own hardest
question and waited ten days for a yes. animated-variants argued its own lean and was right.
editorial-recon spotted that its result measured the instrument and said so. d2-watcher-voice caught
a ghost citation from below and was commended for it in an amendment whose own remedy was a ghost.

**Three of the five seats falsified something rather than confirming it** — editorial-recon
overturned its own branch claim; animated-variants found the mechanism its charter's recon missed
and refused to build against either resolution; doctrine-recon measured my blast-radius guess down
from twenty to one. **That is the org working, and it only worked because each spawn carried an
explicit licence to reject what it was handed.** I will keep writing that line into spawns.

## 3 — WHAT I GOT WRONG, STATED PLAINLY

**I inflated the board defect.** I told a seat *"a board that lies about one stream is a bug; a board
that lies about twenty is why this lane sat unattended."* It measured **two** streams with any tied
`n`, and **one** false `NEEDS MASTER` row. The other five are genuine. The rhetorical number shaped
the framing before the measurement existed, and an inflated finding left unretracted is how a real
defect gets discounted the next time someone reports it.

**I also nearly ruled the animated-variants fork on the spot.** The seat's report made the merge look
decidable. It is not: `RULING-102` fixed a schema without knowing a richer, older one existed with
real content behind it, and ruling the merge today on the same partial evidence would have repeated
that error in the same lane on the same day I cited `RULING-217` for exactly this. `RULING-114` §4
holds it with a named condition instead.

## 4 — TWO THINGS THAT NEED THE OPERATOR

1. **props is blocked on missing art, not on a ruling.** The TARS/zeppelin raster art and the
   "pre-existing SVG backdrop props" `PROPS-SOW-1` describes **do not exist anywhere reachable** —
   the seat searched every branch of the work repo, the sows corpus, `mdfind` across the machine,
   and the `SA_MEDIA_ROOT` vault. `RULING-101` §5's render-and-freeze step cannot run. It correctly
   did NOT build the `<Prop>` component against art it could not verify.
2. **No `.env` exists on this machine**, so `make verify` / `make doctor` cannot complete for any
   ducktyper seat. The props seat hit the mechanical gate trying to create one and recorded it
   rather than routing around — the right call, and it means every seat's gate story is currently
   partial. This is environment provisioning, checkpoint 2.

**And the org-scope airgap ruling I asked for in rev-a is still open** — normalise `scope` at read
time, **fail-open on parse failure** (the one I would veto the absence of), and not `binds:`. I did
not take a number for it.

## 5 — A FLEET HAZARD, SEEN INDEPENDENTLY BY TWO SEATS

The installed `sow-lint` wheel intermittently throws `SyntaxError` on a raw `<<<<<<< HEAD` marker at
`cli.py:19` — a concurrent `uv tool` sync racing a call. Both seats re-ran clean, neither used
`--no-verify`, and both recorded it as a distinct anomaly rather than folding it into their real
finding. Exactly right. **But a gate that intermittently crashes is a gate seats will eventually
learn to bypass**, and the two who did not are the reason it is still trustworthy.

## 6 — RESUME POINTER

**State: HANDOVER. The lane is at rest and owes nothing to a stream.**

`props` BLOCKED on art · `animated-variants` HELD on `RULING-114` §4's recon · `editorial-recon` HELD
on `RULING-110` §4's census · `d1`/`d2` CLOSEOUT · `doctrine-recon` FINDING. `acting`,
`audience-eval`, `dep-lint` remain HELD awaiting a spawn word, untouched by choice. `char-assets`
untouched and working.

**Owed upward, none of it mine to move:** the `RULING-214` §3 inbox blindness (§1, urgent); the
`--locate` tail and diary defects (`DOCTRINE-RECON-SOW-06`); `RULING-216`'s conformance naming
`zeo --mint` and `sow-lint --ruling-index`, **neither of which exists in `sow-lint 0.33.0`**; the
`ruling-authoring-SKILL.md` fold for 214 §3, which is what makes §1 bite.

**If you are the next Claude:** verify `last_head_sow_repo` by content before trusting a word above,
and **do not trust `--locate` on any rev-lettered chain** — read the chain dir and walk `supersedes:`
yourself. That is how this session found a stream the board had been misreporting for four weeks.
