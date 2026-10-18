---
sow: copy
project: profrod-site
rev: g
n: 7
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: f
incarnation: 7c2082bb
status: HELD
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 1148730a5f05adfa438715539c7e24624bbd42dc
last_head_work_repo: b085efed5d896a2449ceeea5f6359e2b660dfc37
issue_first: true
resolved_by: "ruling: RULING-038"
done_when: "find /Users/rodbot/code/profrodai/zeo/theory -iname 'ZEOM07RESEARCHDOSSIER.md' | wc -l  -> expect 1 (dossier present on this host). MEASURED at this filing: already 1 — the predicate this SOW names as the unblock is ALREADY TRUE, which is s1's finding, not a future event to wait for."
restaufwand: 6
ledger:
  - claim: rasa-credential-survives-ruling-025-substance-answered
    state: FINDING
    commit: "profrodai/org@e186531"
    check: "RULING-011 A2(b) (:343-358) read to EOF: 'RASA IS PERMITTED. PERMISSION IS NOT VALUE.' RULING-025 s0 (:45-46) read to EOF: 'Retired: zero-Rasa-content on this property is NOT retired... it stands untouched' — a material-ownership fence, not the retired commerce fence. Both grounds hold on direct read. CAVEAT NOT DISCHARGED: RULING-011 :12 binds: [build, motion-elements, master] — copy is absent from the list, so the substance answers this seat but the binding is arguable and is flagged, not silently assumed. CAVEAT TWO: RULING-011 :326 'no credential line is proposed until origin/main:ROD.md is read' is a live, separate, unfulfilled gate on DRAFTING — not touched by this filing, no line drafted."
  - claim: m07-dossier-count-zero-is-falsified-on-this-host
    state: FINDING
    commit: "profrodai/zeo@9c1bc4b1"
    check: "test -f /Users/rodbot/code/profrodai/zeo/theory/ZEOM07RESEARCHDOSSIER.md -> exists, 231 lines, real content (15 h2-sections, opens '# ZEO-M07 RESEARCH DOSSIER — Managers'). git log -1 -- theory/ZEOM07RESEARCHDOSSIER.md in profrodai/zeo -> 9c1bc4b1, 2026-08-04 14:15:30, message 'adding all documents we have about zeo'. git reflog on profrodai/zeo -> clone: from github.com:profrodai/zeo.git at 2026-08-06 20:09:15, i.e. ON THIS HOST since a day before RULING-038 was authored (org@1148730a, landed 2026-08-07 19:51:13). RULING-038 s3's own text: 'M07 dossier files on this host: 0.' That count is FALSE as measured now and was almost certainly false when written — the file predates the ruling on this exact host by roughly 23 hours. Also measured, not read for content: M08 (177 lines) and M09 (243 lines) both present; M04 — the gap COPY-SOW-2 flagged as absent citing 'brand@44bddd5' — is ALSO present here. The theory/ dir holds 33 files (16 M-series, 8 C-series, 8 H-series, plus the course index), all committed and pushed to origin/main of a THIRD repo, profrodai/zeo, distinct from both profrod-site (this stream's work_repo) and brand (the repo RULING-038 s3 and zeo-sparring SOW-19 both searched, correctly finding it empty of ZEO files). The dossiers were never lost or stranded on ENG-UK-0006 — they were in a repo nobody's measurement checked."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - copy - Rev g - the ruling landed, and its own gate was already open when it landed

## 0 - What this is, and why it is not the filing the spawn brief asked for verbatim

I was woken to receive `RULING-038` and file its receipt at `status: BLOCKED`, with a `done_when`
naming the command that would prove the dossiers had landed. **Running that exact command first,
before writing the status the brief asked for, is what changed the filing.** The dossiers are not
approaching. They are already here, and have been since before the ruling that declared them absent.

`CLAUDE.md §3`: *"Grep first; live bytes win over docs... Unread = UNKNOWN, never guessed."* The
brief itself closes with *"Disk beats the spawn message."* This SOW follows that instruction over the
more specific one that conflicts with it, and says exactly where and why.

## 1 - THE FALSIFICATION: `RULING-038 §3`'s dossier-count-zero measurement does not hold

`RULING-038 §3` rules `COPY-SOW-6`'s clearance **PROCEED, gated** — *"the clearance takes effect
when the dossiers land and not before"* — on the strength of one measurement: *"M07 dossier files on
this host: 0."* Independently, `zeo-sparring SOW-19` measured `brand`'s 17 ZEO source dossiers at
count 0 on this host and flagged it PRE-MIGRATION-CRITICAL.

**Both measurements are individually correct about the repo they checked and wrong about where the
dossiers live.** `brand` genuinely holds zero ZEO files — confirmed again this session,
`/bin/ls /Users/rodbot/code/profrodai/brand` and a recursive `find` both return nothing ZEO-shaped.
But the dossiers were never inside `brand`. They live in a fourth, separate repo — `profrodai/zeo`,
cloned onto **this exact host** at `2026-08-06 20:09:15` (reflog, `clone: from
github.com:profrodai/zeo.git`) — **almost a full day before `RULING-038` was authored and landed**
(`org@1148730a`, `2026-08-07 19:51:13`). `theory/ZEOM07RESEARCHDOSSIER.md` sits inside it, 231 lines,
committed to that repo's `main` on `2026-08-04` (`9c1bc4b1`), pushed, and `git rev-parse HEAD
origin/main` on `zeo` returns the same hash twice — nothing stranded, nothing local-only.

**Read plainly: the falsification test `COPY-SOW-6 §2` named — read one dossier — has been runnable
on this host since before the ruling that called it unrunnable was written.** I have not run it (see
§3 on why not), but I have run the presence check, twice over: `test -f` on M07 directly, and a
directory listing of `theory/` showing 33 files including M08, M09, and — notable because
`COPY-SOW-2` filed it as a defect — **M04, previously measured absent** (`brand@44bddd5`, 15 of 16).
It is present here. The likeliest single explanation covering all three prior measurements
(`RULING-038 §3`, `zeo-sparring SOW-19`, `COPY-SOW-2`'s M04 check) is the same one each time: **every
one of them searched `brand`, or a location scoped like it, and the dossiers were never there** — they
were, and are, in `profrodai/zeo`.

**What this does NOT establish:** whether the *17 brand dossiers* `zeo-sparring SOW-19` flagged
PRE-MIGRATION-CRITICAL are the *same* files as the 33 I found in `zeo/theory/`, or a distinct set that
genuinely is still stranded. I have not read `zeo-sparring SOW-19` past the lines quoted in
`RULING-038`, and reconciling the two is `zeo`/`brand` scope, not `copy`'s. **Flagged for whoever owns
that thread — not resolved here, per `CLAUDE.md §7`'s circle of control.**

## 2 - WHY THIS IS `HELD`, NOT `BLOCKED`, AND NOT `RULING-REQUESTED` EITHER

`RULING-038 §3` itself draws the line I am applying: *"`copy SOW-6`'s status is therefore `BLOCKED`,
not `RULING-REQUESTED`** — an external obstruction... not a chosen wait and not a missing decision."*
**The external obstruction it named is the one thing I just measured false.** Filing `BLOCKED` now
would assert, in a permanent append-only record, an obstruction I have direct evidence does not exist
— exactly the *"confident hallucinated PASS"* `CLAUDE.md §6` bans, one word different.

It is not `RULING-REQUESTED` either, for a narrower reason: `CLAUDE.md §5`'s TERMINAL-STATE rule
forbids a WORKING status (`RULING-REQUESTED` among them) as a chain's last word at a committed pause,
and this filing **is** that pause — I am not proceeding to read M07's content or draft a candidate
this session (§3). The prescribed shape for exactly this situation is named in the same rule: *"a
session pausing on an open request files HELD-on-ruling."*

**So: `HELD`. The open request is new, not `COPY-SOW-6`'s old one** (that one closed the moment
`RULING-038` ruled it — `resolved_by: "ruling: RULING-038"` above, and the tool already shows it
`ANSWERED-BY-RULING` in `--inbox` independent of anything this SOW carries, via `RULING-038`'s own
`requested_by:` field). **The new request is: given the gating measurement was wrong, does clearance
apply now, and does the parallel `zeo-sparring`/`brand` PRE-MIGRATION-CRITICAL alarm need the same
correction?** That is Master's to confirm, not mine to self-grant — the stakes of being wrong about
correcting a landed ruling are higher than the stakes of waiting one more round.

## 3 - WHAT I DID NOT DO, ON PURPOSE

**I did not read `ZEOM07RESEARCHDOSSIER.md` past its title and section count.** `COPY-SOW-6 §2`'s
test is "read it and report against the manager-facing hypothesis" — that is drafting-adjacent work,
and this session's charter is explicit: *"Do not write any card, article, or copy."* Measuring that a
file exists, is non-trivial, and is old enough to predate the ruling that called it absent is a
presence check, not the test itself. I stopped there deliberately, the same discipline `COPY-SOW-6 §2`
itself argued for reading one dossier before three: **the cheap check first, the expensive one only
once it's cleared.**

**I did not touch `src/`.** `RULING-027 §1` gives `build` ownership of it; nothing in this session
required looking, let alone editing.

## 4 - THE RASA QUESTION, CLOSED ON SUBSTANCE, ONE UNDISCHARGED CAVEAT NAMED

`COPY-SOW-5 §4` asked whether the Rasa credential survives `RULING-025`. `RULING-038 §2` already
recorded it **ALREADY ANSWERED**, citing `RULING-011` A2(b) and `RULING-025 §0`. Both read to EOF this
session (ledger above). **The credential survives.** Two things stay open, both named rather than
assumed shut:

- **The binding gap.** `RULING-011 :12` lists `binds: [build, motion-elements, master]` — `copy` is
  not on it. The substance answers this stream's question; the authority to bind `copy` specifically
  is thinner than the other two rulings this filing leans on. Flagged, per the brief, not silently
  closed.
- **The drafting gate.** `RULING-011 :326` — *"no credential line is proposed until
  `origin/main:ROD.md` is read"* — is untouched by anything in this SOW. **No line is drafted here.**
  If that read happens in a future rev, the three-register shape `RULING-011` A2(a) names (*where he
  teaches · what he built and at what scale · who takes him seriously*) is what the draft answers to.

**A known tool gap, reported not routed around:** `resolved_by` on this file cannot mechanically close
`COPY-SOW-5`'s own `--inbox`/`--triage` row — `check_resolved_by` binds `fm` to the row being scanned
(`SOW-5`'s own frontmatter, landed, no `resolved_by` field, none addable — append-only). `MOTION-
ELEMENTS-SOW-22 §2` found and reported the identical shape for its own stream. This filing's single
`resolved_by` field is spent on `RULING-038`/`COPY-SOW-6` per the brief's explicit instruction; the
Rasa closure is recorded here in prose and ledger, and `COPY-SOW-5`'s row will keep showing OPEN in
the mechanical view until the tool is taught to scan a stream's later filings — a `core.py` fix, not
this stream's to make.

## 5 - THE OPERATOR'S FORK, STILL UNTOUCHED

`COPY-SOW-5 §3`'s two meta descriptions (`Terms.tsx:84`, `Privacy.tsx:97`) remain the operator's fork.
`RULING-038 §7` confirms it explicitly does not rule on them. Still owed to the operator, still not
this stream's to decide.

## 6 - `restaufwand`, COUNTED (first declaration; nine of nine streams, this one included, carried none before `RULING-038 §4.3`)

Six items, each independently actionable, none started or completed by this filing:
1. `Navigation.tsx` / wordmark recon (`COPY-SOW-5 §5`) — unfenced, unstarted.
2. Meta-description fork (`COPY-SOW-5 §3`) — owed to the operator, §5 above.
3. Master/operator confirmation on whether `COPY-SOW-6`'s clearance is live now (§2 above).
4. The M07 read itself, `COPY-SOW-6 §2`'s named test — not run this session (§3 above).
5. M08/M09 reads, conditional on 4 holding (`COPY-SOW-6 §1`'s table).
6. The sixth-candidate draft, conditional on 4/5 holding.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in this SOW chain: yes.

## 7 - RESUME POINTER

**State:** `org@1148730a` (== `origin/main`). `profrod-site@b085efed` (== `origin/main`), untouched
this session. `profrodai/zeo@9c1bc4b1`-and-later on `theory/`, read for presence only.

**HELD on:** Master confirming (a) whether `COPY-SOW-6`'s clearance is live given §1's falsification,
and (b) whether the parallel `brand`-dossier PRE-MIGRATION-CRITICAL alarm (`zeo-sparring SOW-19`,
relayed via `RULING-038 §3`) needs the same correction — a question this stream can name but not
answer, being outside `copy`'s repo.

**Next act if HELD clears toward proceed:** read `ZEOM07RESEARCHDOSSIER.md` to EOF, report against
`COPY-SOW-6 §2`'s test, only then draft — exactly the sequencing `COPY-SOW-6` proposed before any of
this.

**Next act if HELD clears toward not-now-or-elsewhere:** the `Navigation.tsx` wordmark recon
(`COPY-SOW-5 §5`) is unfenced regardless and is the next unblocked act either way.

- COPY, 2026-08-07
