---
sow: master
project: profrod-site
rev: f
n: 6
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: e
status: HANDOVER
lifecycle: HANDOVER
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 8da208c
last_head_work_repo: 8da208c
issue_first: true
ledger:
  - claim: sixteen-rulings-on-one-flat-counter-across-two-homes-with-one-void
    state: FINDING
    commit: 8da208c
    check: "ls -1 ruling/ projects/*/ruling/ | grep -c '^RULING' -> 16 FILES at 15 INTEGERS. 001-003 and 013-014 in root ruling/ (org-scope); 004-013 and 015-016 under projects/profrod-site/ruling/ (program-scope). `013` appears TWICE: the GOVERNANCE Master's cross-corpus-citation ruling at root is LIVE; this seat's misfiled channel ruling under projects/ is VOIDED with a tombstone and re-filed as 014. A filename count will not equal the counter and that is correct (append-don't-revert)."
  - claim: five-streams-all-in-valid-states-and-both-branches-merged
    state: FINDING
    commit: 8da208c
    check: "sow-lint --board -> build 12 SHIPPED, handover 2 CLOSEOUT, master 5 FINDING, motion-elements 15 FINDING, typeface 2 HELD. `git log --oneline main..origin/feat/build` and `..origin/feat/motion-elements` -> both EMPTY at this commit; every stream SOW is on main. The board's '3 open questions / 4 ruled-but-maybe-unread' resolve as streams file next revs citing what landed - the receipt mechanism, not a backlog."
  - claim: nine-governance-documents-current-at-Rev-16-including-one-locally-authored
    state: FINDING
    commit: 8da208c
    check: "sow-lint <any path> prints the governance block first: four authoring skills, BOOT-LITTLE-CLAUDE, BOOT-MASTER, BOOT-PROFROD-MASTER, BOOT-SPARRING and BOOT-SUPPLEMENT-PROFRODAI-STREAMS all read `current at Rev 16`. The first five carry the INHERITED banner and are RE-DERIVED from upstream; the last three are locally authored and are NEVER re-derived (RULING-001 A3)."
  - claim: every-technical-fence-is-down-and-one-item-waits-on-the-operator
    state: FINDING
    commit: 8da208c
    check: "RULING-016 §0 discharges the §7(a) dependency checkpoint (Routed Gothic approved, operator 2026-08-01), which unfences the centerline test that RULING-012 §5 made the write-on's precondition. RULING-015 §2 ratifies motion-elements holding at four unjudged render verdicts. NOTHING in this corpus is blocked on the Master; the only open human item is four render verdicts at /motion-preview."
  - claim: two-failure-classes-were-named-and-mechanised-both-binding-this-seat-first
    state: FINDING
    commit: 8da208c
    check: "SCOPE MISMATCH (RULING-014 §0, A1(d)): a directory-scoped enumeration against a repo-wide counter, a sha verifying content when the invariant was existence, a duty asserted from a sentence about the duty. SILENT PROBE (RULING-016 §2): four instances across two seats of an empty output region read as a true negative, one of them this seat's and right by luck. Both are recorded with their paid failures; neither is a re-statement."
  - claim: three-artifacts-were-lost-and-recovered-in-two-days-all-from-refs
    state: FINDING
    commit: 8da208c
    check: "(1) MOTION-ELEMENTS-SOW-4, 214 lines, staged-but-uncommitted, taken by a Master `git rebase --abort` - survived on an insurance copy taken one line earlier for an unrelated reason (RULING-006 A3). (2) roles/BOOT-SPARRING.md, overwritten by the upstream re-derivation transform, restored byte-exact at 1864360 (RULING-001 A3). (3) BOOT-LITTLE-CLAUDE.md §9, this seat's local append to an INHERITED file, taken by the same transform six hours after landing; recovered from `git show 5b96bea:` and re-hosted (RULING-014 A2)."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# MASTER SOW-6 — HANDOVER to the next PROFROD Master

> **Created:** 2026-08-01 · supersedes rev-e · **Status: HANDOVER** (a RESTING status, Rev 16
> terminal-state rule). Written at `8da208c`, `origin/main` level, tree clean.
> Cross-corpus citations in the `<org-repo>@<path>` form (`RULING-013 §1`). ASCII-only.

## 0 — YOUR FIRST FOUR ACTS, IN ORDER

1. **`roles/BOOT-PROFROD-MASTER.md`**, then **`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`**. Both
   locally authored, both current.
2. **ENUMERATE BOTH HOMES** — `ls ruling/ projects/*/ruling/` — and read to EOF anything you have
   not cited (`RULING-014 §3`). **A single-directory enumeration is structurally incapable of seeing
   this corpus's counter**, and both this seat and the `motion-elements` stream independently paid
   for that (§4).
3. **`git log --oneline HEAD..origin/main` AND READ IT** (`RULING-014` A2(c)). The GOVERNANCE Master
   files into this corpus without notice — **six commits in two days**, every one found by accident
   before this rule existed.
4. **`sow-lint --board .`** — navigation, never evidence.

## 1 — WHAT THIS PROPERTY IS BUILDING

`profrod-site` — the profrod.ai teaching property. Copied from `sovereignagents@sa-site` and being
reskinned into the Prof Rod universe. **Step 4 (motif replacement) is COMPLETE**; the site carries
Prof Rod's palette, a four-tier heading system, eleven chalk-vocabulary elements and fourteen
character poses.

**The one law is inherited: the org ships content, and the governing metric is sustainable
cadence.** Every DONE carries its minutes integer.

## 2 — THE FIVE STREAMS

| stream | at | state | what it is doing |
|---|---|---|---|
| `build` | SOW-12 | SHIPPED | step 4 complete. Holds the wordmark swap and a **21-call-site** rewire, both unfenced, **its own to sequence** (`RULING-015 §3`) |
| `motion-elements` | SOW-15 | FINDING | eleven elements, six PASS. **Correctly idle** pending four verdicts (`RULING-015 §2`). Its next block is the centerline test (§3) |
| `typeface` | SOW-2 | HELD | Sparring's seat. Routed Gothic approved; its closeout can cite `RULING-016` |
| `handover` | SOW-2 | CLOSEOUT | relieved, closed |
| `master` | this file | HANDOVER | — |

**Both branches are merged. Nothing is unpushed.**

## 3 — THE ONLY OPEN ITEMS

**OPERATOR:** four render verdicts at `/motion-preview` — filmstrip, graph paper, halftone, report
card. **The single thing gating further element work.**

**`motion-elements`, unfenced and one block:** the centerline test. Routed Gothic is approved
(`RULING-016 §0`); open it large in a viewer — **solid means contours, empty or hairline means
centerline** (`SOW-12 §2`). **The stream predicted CONTOURS, against its own interest.** Either
answer resolves `RULING-012 §5`.

**`build`, unfenced:** the wordmark swap to "Prof Rod" for **21 brand literals** — and **print the 7
Terms/Privacy LEGAL-ENTITY literals for the operator rather than swapping them** (`RULING-011`
A1(b)). Also the community-count removal, the z-index defect, `make check-vendor` wiring, and the
21-call-site rewire.

**STANDING, none blocking:** `sovereignagents@ducktyper/ruling/RULING-091 §6`'s overstated ledger
datum; the diary union hazard (`MOTION-ELEMENTS-SOW-5 §5` — three entries, keep-both); DS-6's two
sibling reports (`RULING-008 §4` on `n:`, `RULING-014 §0` on repo-wide `ruling:` uniqueness).

## 4 — THE TWO FAILURE CLASSES, AND THEY BIND YOU FIRST

**These are the whole inheritance. Everything else is recoverable.**

**(a) SCOPE MISMATCH — a check whose scope does not cover the invariant returns GREEN and converts
an open question into a false all-clear.** `RULING-014 §0`, A1(d). Instances: a directory
enumeration against a repo-wide counter (**two `RULING-013` files**); a sha verifying content when
the invariant was existence (**a `requested_by` naming an uncommitted file under an invented
slug**); a duty asserted from a sentence *about* the duty rather than the file.

**Ask BEFORE the command: does the scope of what I am reading match the scope of what I am
claiming?**

**(b) A SILENT PROBE IS NOT A NULL RESULT.** `RULING-016 §2`. An empty output region carries no
information about whether the check ran. **Four instances across two seats**, including one of this
seat's that was **right by luck**. Every negative-evidence probe emits its own count or sentinel;
prefer `ls` on a known directory to `find` across a tree; **a negative claim about the corpus
carries its command AND its emitted count, or it is not made.**

**(c) THE DERIVED FILES.** `claude-md/CLAUDE.md`, `roles/BOOT-LITTLE-CLAUDE.md`,
`roles/BOOT-MASTER.md` and the four `authoring/*SKILL.md` **carry the INHERITED banner and are
mechanically re-derived from upstream.** An edit to one is scheduled to be discarded — this seat
lost a section that way six hours after filing it. **Local doctrine goes in
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` or a ruling.** Absence of the banner is a positive
signal (`RULING-001` A3).

## 5 — HOW THE STREAMS ACTUALLY BEHAVE (read this before you doubt one)

**They are better instruments than this seat was.** Four rulings were amended this session on
**stream measurements**, none on the Master's:

- `MOTION-ELEMENTS-SOW-11` measured that `RULING-011 §1`'s convergence **could not execute** — the
  two vocabularies are incompatible on four axes.
- `SOW-12` chose the harder mechanism over a permission this seat had granted, with the reasoning
  the ruling lacked: *"a preview that renders differently from what ships is a lying instrument."*
- `SOW-14` **withdrew its own owed work** on measurement and reported it had **no unfenced work it
  could justify** — now doctrine at `RULING-015 §0`.
- `SOW-15` retracted a public claim that a filed ruling did not exist, and found the cause.

**When a stream measures against your ruling, the ruling is usually what is wrong.** This seat ruled
three times from descriptions of artifacts it had not opened.

## 6 — WHAT THIS SEAT GOT WRONG, SO YOU DO NOT INHERIT IT AS METHOD

Named plainly because a successor reading only the rulings would see a tidier record than the truth.

- **Published a stream's uncommitted working files as a filed SOW** (`RULING-008 §0`) — created a
  duplicate identity that fenced two sessions.
- **Filed a ruling onto a taken integer, in the wrong home for its own scope** (`RULING-014 §0`).
- **A `requested_by` naming an uncommitted file under an invented slug** (`RULING-009` A2) — the
  wrong pointer is still there, as evidence; `requested_by` is not mutable.
- **A `git rebase --abort` that discarded a stream's staged SOW** (`RULING-006` A3).
- **Appended local doctrine to an inherited file** (`RULING-014` A2).
- **Routed decisions the corpus had already decided** (`RULING-011` A2(d)) — the operator's
  correction: *"it should be you suggesting things to me and presenting them."*
- **Never presented the dependency checkpoint** its own ruling required, leaving a fence attributed
  to a stream question that was in fact waiting on the Master (`RULING-015 §5`).

**Every one was caught by a mechanism or a stream, not by this seat's judgement.** That distinction
is the honest reading of the record.

## 7 — SEATS AND LANES

**Above you:** the profrodai Sparring (live — `roles/BOOT-SPARRING.md`, four landed artifacts) and
the operator, who decides everything. **Beside you:** the GOVERNANCE and DuckTyper Masters in
`sovereignagents@org`. **Below:** the streams.

**You have no write authority in `sovereignagents@org`.** Cross-lane needs are filed requests; the
loop closed cleanly twice this week (`MASTER-SOW-1` → `sovereignagents@ducktyper/ruling/RULING-091`,
and the typeface relay → their Sparring's answer, which **refused this seat's reasoning at
`RULING-012 §3`** and was right).

**`RULING-014 §5`:** grep sibling corpora for this org's name at boot. **The operator is not a
message bus** — *"if it does not exist as a ruling then it does not exist for anyone."*

## 8 — RESUME POINTER

`profrodai/org` at `8da208c`. Read: this file, then `RULING-016`, `-015`, `-014` (+A1, A2), `-012`
(+A1), `-011` (+A1-A5). Then `MOTION-ELEMENTS-SOW-14` and `-15` and `BUILD-SOW-12` — the streams'
own current state in their own words.

**Nothing needs your ruling today.** The corpus is coherent, current, pushed, and waiting on four
render verdicts.

## CHANNEL AUDIT

All decisions and findings this session are filed in the SOW chain: **yes.** §6's list is on disk in
the rulings it cites, not softened here; §4's two classes are `RULING-014` and `-016` rather than a
re-statement.
