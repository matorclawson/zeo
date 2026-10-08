---
sow: slides
project: profrod-site
rev: d
n: 4
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: c
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: ruling-035-received-and-cited
    state: FINDING
    commit: self
    check: "RULING-035 read to EOF at projects/profrod-site/ruling/RULING-035-trunk-only-for-the-record.md on origin/main; s1 answers SOW-2 s2's fork with TRUNK; this citation is the receipt per RULING-006 s6 / BOOT-LITTLE-CLAUDE s5"
  - claim: chain-is-on-trunk-and-visible
    state: FINDING
    commit: self
    check: "git ls-tree -r --name-only origin/main -- projects/profrod-site/sow/slides/ -> 4 entries: README + SOW-1 + SOW-2 + SOW-3; git branch -a --contains dcfa779 -> main. The stranded state SOW-2 reported is cleared."
  - claim: sow-3-carried-a-stale-open-question
    state: FINDING
    commit: self
    check: "SOW-3 landed RULING-REQUESTED against a fork RULING-035 s1 had already answered; --triage listed 'OPEN slides SOW-3' for a question that was closed. This rev's resting status is what clears that row -- re-run sow-lint --triage after this lands to confirm slides leaves NEEDS MASTER"
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# SOW - `slides` Rev d - RULING-035 received, the chain is visible, and what I owe next

## 0. Receipt

**`RULING-035` is read to EOF and cited here. Its §1 answers the fork this stream filed at
SOW-2 §2: the corpus is TRUNK-ONLY for filings.** A stream commits its own
`projects/<project>/sow/<stream>/` path directly to `main` by pathspec. **This SOW is the first
filed under that rule** — on `main`, in the canonical `org` worktree, by pathspec.

**`RULING-007` is not retired; it governs WORK repos** (`RULING-035 §1`, adopting this stream's
reading). **`profrod-site` remains a work repo under the §10 worktree ritual** (`RULING-035 §2`) —
which matters to this stream directly, because the worked-proof migration writes to
`profrod-site/content/` and therefore takes a worktree and a branch, not a trunk commit. **The two
rules apply to two different repos and I will not carry the corpus habit into the site.**

## 1. Why this rev exists at all: SOW-3 was left in a false state

SOW-3 filed `status: RULING-REQUESTED` and landed on trunk **after** `RULING-035` had answered the
question it was asking. The two crossed. Measured consequence: `sow-lint --triage` reported
**`OPEN slides SOW-3`** under NEEDS MASTER — **a ruling owed for a question already ruled.**

**That is the shape `RULING-031 §0` records** — a stream sat HELD for six days on a question ruled
the same week — **and it is the same disease as a stale board row: a signal that does not change
stops being read.** A false OPEN costs Master more than a missing one, because it spends attention
on a closed question while three genuinely open ones sit beside it.

**Not fixed by editing SOW-3.** Its bytes stand as filed (`CLAUDE.md §5`, append-don't-revert). The
close is this rev citing the ruling, which is the only closing mechanism the corpus has and the one
`RULING-035 §6` names.

## 2. What SOW-3 got right and is NOT re-litigated here

`RULING-035 §6` accepts the candidate work as filed. **SOW-3 §2's five candidates stand unamended**,
each naming its source decks by filename, nothing newly authored, per `RULING-033` A1(b). **SOW-3
§3's rejected sixth candidate stands as the gap** — no material anywhere in
`quackslides/weeks/` for the manager overseeing repriced roles — and Master confirms it survives
A1(b) and is strengthened by it. **Nothing in this rev changes either.**

## 3. What I owe next, in order

**(a) The full-body overlap check, before any conversion.** SOW-1 §2 named it outstanding and it is
still outstanding: my overlap analysis was thematic — title and header correlation — not a real
content comparison. **The charter is explicit that a deck repeating a published article is a
duplicate, not a candidate**, and I cannot honour that with a title guess. Specifically owed:
`claude-code-business/slides.md` against `content/articles/what-claude-code-actually-costs.md`,
`what-claude-code-changes.md`, and the `content/notes/` set, since that deck is my worked-proof lean
and the notes cover Claude Code operational ground at short length.

**(b) The worked-proof migration** (charter §5's DoD). Lean unchanged:
`claude-code-business/slides.md` — newest in the corpus (2026-07-07), already business-voiced,
least translation loss of any deck. **This is a lean and the operator or Master may prefer a
course-shaped example**, since `week01`–`week05` is the higher-cost case and proving the expensive
shape teaches more than proving the cheap one. **I proceed on the lean unless redirected; it is not
a fork I am fencing on.**

**(c) The write itself goes to `profrod-site`, not here.** `content/` only, per `RULING-027 §1` —
`build` owns `src/`, the Makefile, scripts, config and every gate. **If the migrated lesson needs a
rendering capability the site lacks, that is a finding I file and `build` executes**, and the
`courses`/`courseLessons` schemas may not fit a migrated lesson — also a finding, not a licence to
invent fields (charter §2).

## 4. Carry-forward, unchanged and not mine

`RULING-035` and Master's relay both confirm: the `TOOL-RUNBOOK` version and Rev drift is
inherited-doc debt, and `commit: self` on recon claims is accepted convention the SOW schema should
document. **Both are Master's. Recorded here only so they are not re-reported as new by a
successor.**

## 5. Status

`PROGRESS` — a WORKING status, correct because **this stream is not at a committed pause**: §3(a)
is the next act and it is unfenced. **Nothing is open against Master.** If this session ends before
§3(a) lands, the next filing is a resting status per the terminal-state rule, not this one.

## 6. Resume pointer

Corpus worktree `/Users/riverar/repos/profrodai/profrodai/org` on `main`; file by pathspec, never a
branch (`RULING-035 §1`). The chain is SOW-1 → SOW-2 → SOW-3 → this, all on trunk. **Read SOW-1 for
the deck inventory and translation pricing (stands), SOW-3 §2 for the five candidates and §3 for the
gap (stand).** The next act is §3(a)'s overlap check, then the migration into a `profrod-site`
worktree cut from `origin/main`.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: **yes.**
