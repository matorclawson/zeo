---
sow: contracts-typing
project: quackverse
rev: 2
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: f8b529d
last_head_work_repo: f8b529d
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'As of this filing that predicate is FALSE' projects/quackverse/ruling/RULING-109-the-charter-had-a-dod-in-its-body.md → hit at line 131"
---

# RECON — contracts-typing chain archaeology (RULING-241)

**Created:** 2026-08-16 · **Status:** FINDING · **Lifecycle:** RECON

This stream is board-visible (`zeo --locate contracts-typing`: latest `CONTRACTS-TYPING-CHARTER-01-held.md`,
n:2 rev:1 status:HELD). It is NOT dark and NOT stubbed here — this rev is RECON-ONLY per the
chain-archaeology program variant for already-visible streams. No stub filed, no status changed.

2 files read to EOF, birth order (via `git log --diff-filter=A`, cross-checked against
frontmatter `rev:`/`n:`/`created:` — no lie found, git order and frontmatter order agree):
1. `CONTRACTS-TYPING-CHARTER-00-spawn.md` (rev:0, n:1, created 2026-07-22; landed at this path in
   commit `9ea53bc` 2026-08-02, the projects/-restructure move — its `created:` field predates the
   move, consistent with authorship elsewhere before the restructure).
2. `CONTRACTS-TYPING-CHARTER-01-held.md` (rev:1, n:2, created 2026-08-07; commit `1e7d46f`).

Also read to EOF, cited extensively by rev 1: `projects/quackverse/ruling/RULING-109-the-charter-
had-a-dod-in-its-body.md` (status: ACTIVE-AMENDED-SEE-EOF, three amendments A1-A3, all dated
2026-08-07). `zeo --inbox contracts-typing` run this session: 0 open, 0 answered-by-ruling, 0
resolved, 0 by-supersession. No `learnings/contracts-typing/` exists yet (fleet root checked,
absent) and no `projects/quackverse/learnings/contracts-typing/` exists either.

## 3a — DoD: first stated, and what the last rev claims

**First stated**, `CONTRACTS-TYPING-CHARTER-00-spawn.md:57-60`:
> `mypy -p quack_core` clean over `contracts/`+`core/` construction sites with ZERO
> charter-pointing ignores remaining; `make verify` no worse anywhere else; every landed change
> tests-green.

**Last rev's claim**, `CONTRACTS-TYPING-CHARTER-01-held.md:22-48` (`done_when:` field, ordered
lifted-verbatim by RULING-109 s3, not re-derived): a three-clause AND predicate — mypy count → 0,
`grep -rc 'contracts-typing'` scoped-ignore count → 0, `make verify` → exit 0. The rev's own
frontmatter comments (lines 38-48) state the mypy clause is **UNVERIFIED as a live check**: `mypy`
is not on PATH in `work_worktree` and there is no provisioned `.venv`; the clause's target
directories were confirmed to exist (read-only), but the clause "has never been run to a verdict."
Line 47-48: "The first real run of the mypy clause is the spawning seat's job... per RULING-109 s4."
The other two clauses WERE run live this session (lines 28-36) and both returned true zero, with
the quoting defect that would have masked a false zero identified and fixed (see 3c).

## 3b — Dropped ideas (raised in one rev, absent from every later rev)

**The three named construction-design options** — `CONTRACTS-TYPING-CHARTER-00-spawn.md:43-44`:
> typed factory? TypedDict source? narrowed splat?

`grep -n "typed factory\|TypedDict source\|narrowed splat" CONTRACTS-TYPING-CHARTER-01-held.md` →
no hit (confirmed this session). **Not carried forward by text into rev 1.** This is NOT flagged
as a silent drop, however: rev 1 explicitly declines to redesign (`CONTRACTS-TYPING-CHARTER-01-
held.md:62-68`, "This rev... does not redesign, re-scope, or re-date the charter") and points at
CHARTER-00's own scope item 2 by reference rather than copy (`CLAUDE.md §5`, cross-reference not
duplicate, cited at line 74). The three options remain live only inside CHARTER-00's body; no
later artifact in this chain restates, narrows, or rules on them. Record: the DESIGN decision
between these three options is unmade anywhere in the chain and unmade by any ruling this stream's
inbox shows.

## 3c — Claims asserted without a check

**RULING-109 s3's own `done_when` predicate was a false-green instrument, self-caught in
Amendment A1** (`RULING-109-the-charter-had-a-dod-in-its-body.md:194-230`). The ruling's s3 filed
`--include=*.py` UNQUOTED in a `grep`/`awk` pipeline; under the executing seat's zsh, the unquoted
glob triggers `NOMATCH` and aborts the pipeline **before grep ever runs**, yet the `awk` sum from
an uninitialized accumulator prints `0` — byte-identical to the true-zero output of the corrected,
quoted form. Table at lines 208-210 shows both forms producing printed `0`. The ruling's own text
diagnoses this precisely: "a predicate whose failure path and success path print the same thing is
not a predicate" (line 229). This was caught only because the executing seat was instructed to RUN
the predicate rather than paste it on the ruling's authority (line 222-225) — the seat that filed
CHARTER-01 fixed the quoting before filing (`CONTRACTS-TYPING-CHARTER-01-held.md:26-36`).

**RULING-109 s1 cited RULING-209 and RULING-211 for a "frontmatter vs. body" proposition neither
ruling contains**, self-caught in Amendment A3 (`RULING-109-the-charter-had-a-dod-in-its-body.md:
255-313`). The ruling's own diagnosis: "I reasoned from the FILENAME SLUG... The slug was the
summary that lied" (lines 283-286). The verdict was unaffected (line 288, re-grounded in
`CLAUDE.md §14` instead) but the citations were WITHDRAWN as unsupported (line 300).

**The `done_when` mypy clause itself remains an assertion without a check** (see 3a) — filed as
part of a `done_when:` field but explicitly marked never-run-to-a-verdict by its own author.

## 3d — Open questions answered in prose

**"Is CHARTER-00 declined / cut / superseded-for-emptiness?"** — the fork as RULING-109 received
it (`RULING-109-the-charter-had-a-dod-in-its-body.md:20-25`, "cut it, decline it, or supersede it").
Answered in prose at line 27: "I opened the file. **All three options were wrong, because the
premise was wrong.**" — followed by prose reasoning (§1), not a runnable check.

**"May contracts-typing start [spawn] today?"** — posed as CHARTER-00's own sequencing gate in
prose (`CONTRACTS-TYPING-CHARTER-00-spawn.md:63-64`, "Spawns at Master's discretion AFTER
repo-hygiene's green"). RULING-109 s4 restates it as a predicate and then answers it in prose:
`RULING-109-the-charter-had-a-dod-in-its-body.md:131`, "**As of this filing that predicate is
FALSE.**" — repo-hygiene's tail floor recorded as 314 at that filing. CHARTER-01 repeats the same
prose answer independently at `CONTRACTS-TYPING-CHARTER-01-held.md:77-90`, re-confirming 314 live
rather than trusting RULING-109's citation (its own stated method: "§SHARED-MAIN: read the live
chain, don't trust a remembered or cited number", line 79-80).

## 3e — Blocked / held / deferred, and whether a ruling landed

- **The whole charter is HELD on repo-hygiene's mypy-A floor reaching 0** (one-stream-until-green).
  Last measurement in this chain: floor **314**, repo-hygiene chain tail rev 32 `status: HELD`,
  work repo `chore/repo-hygiene`@`5c102f1b` (`CONTRACTS-TYPING-CHARTER-01-held.md:83-90`; ruling
  restatement `RULING-109-the-charter-had-a-dod-in-its-body.md:120-137`, Amendment A2 re-confirms
  314 independently at line 244-245). No ruling in this stream's inbox reopens or overrides this
  gate (`zeo --inbox contracts-typing`: 0 answered-by-ruling).
- **`restaufwand` (an estimate integer) was ordered by RULING-109 s3 and explicitly OMITTED** by
  CHARTER-01 rather than guessed (`CONTRACTS-TYPING-CHARTER-01-held.md:107-118`): "Filing an
  integer here... would be invented, not measured." Deferred to "the fresh, clustered `mypy -p
  quack_core` enumeration named in CHARTER-00 scope item 1, run once RULING-109 s4's predicate
  reads TRUE" (line 116-118). No later rev supplies it (chain ends here).
- **The 29-site count (`RH-RECON-68` at mypy=331) is declared stale by construction**, not
  carried forward as a working number: "must be re-enumerated fresh... never inherited"
  (`CONTRACTS-TYPING-CHARTER-01-held.md:99-105`). RULING-109 §6 independently makes the same
  point (line 176-178). No re-enumeration exists anywhere in this two-file chain.
- **The mypy `done_when` clause is deferred to "the spawning seat"** pending environment
  provisioning (`make setup`/`uv sync`), itself deferred by RULING-109 Amendment A2 to "whoever
  spawns contracts-typing" (`RULING-109-the-charter-had-a-dod-in-its-body.md:241-245`). Not yet
  done anywhere in this chain.
- **The construction-DESIGN decision (3b) is deferred to a future ruling-request**: CHARTER-00
  scope item 2, "DESIGN the typed construction path(s) — ruling-request to Master on any
  public-surface change" (`CONTRACTS-TYPING-CHARTER-00-spawn.md:52`). No such ruling-request has
  been filed in this chain or answered per the inbox.
- **The stated CAUSE ("construction paths are looser than the contracts they build") is twice
  explicitly held as an unfalsified hypothesis**, never blessed: CHARTER-00 line 38-40, restated
  and NOT blessed by RULING-109 itself at `RULING-109-the-charter-had-a-dod-in-its-body.md:92-97`
  and again at §6 line 173-175 ("It does not bless the charter's stated cause"). No falsification
  has run anywhere in this chain — the gate that would authorize it (repo-hygiene mypy-A → 0) has
  not opened per the last measurement recorded here.
