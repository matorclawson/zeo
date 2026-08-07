---
name: sow-authoring
description: "Use this skill whenever you author, revise, or close a SOW (Statement of Work) in the profrodai/org repo — any file under projects/<project>/sow/<stream>/. Triggers include: starting a new stream's SOW, filing a revision (rev-a → rev-b), recording what shipped, requesting a Master ruling, handing off to a fresh Claude, or closing out a phase. Use it whenever you write a document whose job is to record the state, claims, or plan of engineering work. It defines the canonical SOW format (YAML frontmatter + prose body) that the linter validates and the claim-verifier checks. Do NOT use for non-SOW docs (specs, guides, ADRs, runbooks — those stay in the code repo's docs/)."
---
<!-- ═══ INHERITED DOCTRINE - READ THIS FIRST ═══
This document is RE-DERIVED, not authored and not hand-copied, from the UPSTREAM corpus
sovereignagents/org: upstream bytes + a fixed transform list (pr-resync). Re-running the
derivation yields the same bytes, so this copy cannot drift by hand.
THREE READING RULES, binding on every Claude in this repo:
 1. A bare RULING-NNN citation inside this inherited text means the UPSTREAM ruling -
    read it as sovereignagents/RULING-NNN. THIS repo's own counter starts at 001, and a
    cross-corpus citation is written `<org-repo>@<path>` (profrodai/RULING-013).
 2. Named projects/streams in inherited text (ducktyper, quackverse, docs-sort, ...) are
    UPSTREAM records. They do not exist here.
 3. Local worktree paths, the sow_repo/corpus example values, and the layout references
    are rewritten by the transform. Everything else is verbatim upstream.
DIVERGENCE (profrodai/RULING-002): project trees live under `projects/<project>/` - NOT at
the repo root as the upstream corpus still does.
RE-SYNC DUTY (profrodai/RULING-001 §6): when upstream doctrine moves, re-run the derivation
in ONE commit. UPSTREAM-SHA below is the check - hash the upstream file; a mismatch means
the re-sync is due.
UPSTREAM: sovereignagents/org · INHERITED-AT: CLAUDE.md Rev 16 · SYNCED: 2026-08-01
UPSTREAM-SHA: 1e10ec3c811376747ae94fd672aed30a0f51238ed0b37f02d9b6c0871175dbfc
═══ END INHERITED BANNER ═══ -->



# Authoring a canonical SOW

> **Teaches CLAUDE.md Rev 17 (re-synced 2026-08-02: RULING-099 - the projects/ layout, the org/project ruling scope, and the tool's verbs; prior re-sync 2026-07-22: Rev 16 added the §5 terminal-state rule; prior re-syncs 2026-07-21 Rev 15 instrument-home, 2026-07-18 Rev 14 identity/routing; seat: field folded same-day per the seat-definition ruling)** · synced 2026-07-14. This skill encodes the SOW schema as of canonical CLAUDE.md Rev 13 (§14/§15 — unchanged by Rev 12/13: those revisions added governance rules, NOT new frontmatter fields, so the field set below is current). If canonical is past Rev 13 and this line has not moved, treat the skill as STALE and re-sync before authoring — the §13 staleness discipline applied to the skill itself (pairs with each SOW's `schema_rev:`).

A SOW is two parts: a **YAML frontmatter block** (structured claims a tool can parse and verify) and a **prose body** (the narrative a human reads). Write both. The frontmatter is not a summary of the prose — it is the machine-checkable *mirror* of the SOW's claims; the prose is where the real thinking lives.

| Task | What you write |
|---|---|
| **New stream SOW** | frontmatter (`status: DRAFT`/`DESIGN`) + prose: why the phase exists, the plan, the DoD |
| **Progress revision** | new file `rev-<next>`; frontmatter `supersedes:` prior; `ledger:` grows with what shipped |
| **Record what shipped** | add `ledger[]` entries — each claim bound to a commit, with its check |
| **Request a ruling** | `status: RULING-REQUESTED`, `lifecycle: ESCALATION`; prose states the fork + your lean |
| **Hand off / close** | `status: HELD`/`CLOSEOUT` + `lifecycle: HANDOVER`/`CLOSEOUT-RECORD`; prose gives a fresh Claude the resume pointer |
| **Report a recon finding** | `status: FINDING`, `lifecycle: RECON`; ledger claim bound to the recon's recording commit + its check — a verified *observation*, not a landed change |

## The frontmatter block (required)

```yaml
---
sow: worldprops           # stream id (the projects/<project>/sow/<stream>/ dir)
rev: q                    # this revision
n: <NN>                    # identity number (<NN> in the filename) — linter checks it vs the real name (Rev 11)
schema_rev: 11            # CLAUDE.md Rev authored-against
seat: AUTHOR              # MULTI-SEAT STREAMS ONLY (the seat-definition ruling): the chartered seat that authored this SOW (AUTHOR | VERIFIER | MASTER | TOOLSMITH | per-charter). Single-seat streams OMIT - absence means the stream's one seat. One chain regardless of seats (rev/n advance together). — era-aware lint + STALE-SCHEMA flag (Rev 11)
incarnation: a3f9c21        # this session's id from `sow-lint --incarnation`, recorded in your
                          # FIRST SOW of the session (the stand-down ruling)
resume_cost: 2            # SUCCESSORS ONLY: blocks spent before your first NEW work
standdown_cause: GATE-CLOSED   # HANDOVER / unrelieved CLOSEOUT ONLY. One of:
                          # RELIEVED | DOD-MET | GATE-CLOSED | BLOCKED-EXTERNAL | CONTEXT-DEGRADED
standdown_ground: "the --promote backfill is unlanded: git log grep -> empty at <sha>"
next_three_acts: ["re-read the gate off disk", "if lifted, batch one", "file the batch SOW"]
predecessor: PRIOR-SOW-FILENAME.md   # GENERATED by `sow-lint --promote`, NEVER hand-authored: the
                          # prior file in this stream's GIT BIRTH ORDER, or the literal `none` for a
                          # chain's genesis. Hand-writing it defeats the birth-order ground it derives
                          # from, and a named-but-absent predecessor is how a lost filing is detected.
corpus: profrodai   # GENERATED: the repo this file lives in, so an artifact is self-identifying
                          # wherever it sits. A mismatch with the containing repo is a WARN.
legacy_name: OLD-NAME.md  # GENERATED on rename by --promote, so citations to the pre-rename name
                          # stay grep-resolvable. All three: the filename-seam ruling.
created: 2026-06-24       # ISO date, first authored (§13)
updated: 2026-06-24       # ISO date, last touched (§13)
supersedes: p             # prior rev this chains from
status: SHIPPED           # where the work is (see status enum)
lifecycle: CLOSEOUT-RECORD # the document's genre (see lifecycle enum) — distinct from status
sow_repo: profrodai/org            # where I REPORT (this SOW's home)
sow_worktree: /abs/path/to/sovereignagents/org   # git-REAL path, not the /Users symlink
work_repo: same-as-sow_repo               # where I CHANGE CODE — or a repo name. EXACTLY ONE (hard rule)
work_worktree: /abs/path/to/work_repo
branch: main
last_host: <desktop>                      # which machine last committed this
last_head_sow_repo: <sha>                 # durability tripwire: check origin/<branch> contains it
last_head_work_repo: <sha>
issue_first: true         # engineering yields to the operator's content act
ledger:
  - claim: scene-director-brick-three
    state: SHIPPED
    commit: dbe743c3
    check: "npx tsx packages/core/tests/print-scene-spec.ts lab 3051192893 9x16  → recipe table drives all 3 axes"
---
```

> **On `issue_first` (Rev 10 frame):** the field says engineering yields to the operator's content act. The governing metric is *sustainable cadence* — can the operator publish daily for a year without the manual cost that killed prior attempts? — so work that *reduces the operator's per-issue manual time* is **on the critical path**, not a detour. Default `issue_first: true`; cost-reducing tooling is not a diversion from the goal, it is the goal.

> **On `n:` and `schema_rev:` (Rev 11):** `n:` is the SOW's identity number — the `<NN>` in the filename — as first-class data; the linter reads the real filename off disk and checks it matches `<sow>-SOW-<n>-<slug>.md`, that `n` is a fresh increment for the stream's dir, and that there is no `-RevN` suffix. `schema_rev:` is the CLAUDE.md Rev you authored against (this skill teaches Rev 11, so `schema_rev: 11`); it lets the linter grade a SOW against its own era and flags `schema_rev < current` as STALE-SCHEMA. Both are required from Rev 11 on.

### `status:` enum
`DRAFT | DESIGN | PROGRESS | RULING-REQUESTED | HELD | BLOCKED | SHIPPED | FINDING | CLOSEOUT | HANDOVER | SUPERSEDED | VOIDED | STALE`
- **TERMINAL-STATE (Rev 16, the terminal-state ruling):** the first four are WORKING states and may never be a chain's LAST word at a committed pause; the rest are RESTING. A relieved stream's final SOW is `CLOSEOUT`/`CLOSEOUT-RECORD` citing its relieving ruling; a pause on an open request files as HELD naming the request.
- **`HELD` vs `BLOCKED`** — HELD is a *chosen* wait on sequencing (e.g. "held behind D1's merge"); BLOCKED is an *external obstruction* (e.g. "gate red on a foreign lint condition"). HELD is healthy; BLOCKED needs attention. Never conflate them.
- Prefer **`SHIPPED`** over "done." *Shipped* implies it reached a verified endpoint; *done* is the soft word that let the SEAM claim pass while the engine was untouched.
- **`FINDING`** (Rev 9) is the honest state for a `lifecycle: RECON` SOW — a *verified observation*, not a landed *change*. It is keystone-checked exactly like `SHIPPED` (needs a `commit:` and a non-empty `check:`), but its commit is the recon's own record, not a code-landing. A verified observation is not a change; only `SHIPPED` means code landed.

### `lifecycle:` enum
`DESIGN-MEMO | HANDOVER | SELF-CORRECTION | ESCALATION | DECISION-RECORD | CLOSEOUT-RECORD | RECON`
`lifecycle` is the **document's genre**, distinct from `status` (which is *where the work is*). They are two facts, not one: a SOW can be `status: BLOCKED, lifecycle: ESCALATION` coherently, or `status: SHIPPED, lifecycle: CLOSEOUT-RECORD`. Do not put work-states (PROGRESS, RULING-REQUESTED, SHIPPED…) here — those are `status`.
- **`SELF-CORRECTION`** is first-class. When a later rev catches your own earlier overclaim, name it — a stream stating its own overclaim plainly is an expected, respected move (worldprops Rev R did exactly this). Do not bury a correction as a footnote.

## The one hard rule (this is why the format exists)

**A completion claim binds to a commit. A `SHIPPED` claim names its check — or explicitly admits there is none.**

Every `ledger[]` entry whose `state: SHIPPED`:
- MUST have a `commit:` (the SHA where the thing landed), and
- MUST have a `check:` — either a runnable command/gate that proves the claim, or the literal form `check: "none — <reason>"` when no automated check exists.
- MUST prove **behavior, not presence** (Rev 9): a `check:` that runs the project gate (`make verify` — §6a), the test suite, or a direct behavioral assertion is valid; a `check: "none — <reason>"` is valid for a genuinely perceptual verdict (a render, a listen, an operator eye-judgment). What is BANNED is the middle ground — a *runnable* check that proves something real but **narrower than the claim**: `import x`, `python -c "..."`, `ls`, `test -f` proving mere *presence* while the claim asserts *behavior*. (The QuackVerse Stream-B failure: "it imports" passed the letter of the keystone while proving nothing about ruff/mypy/tests. Green compile is *necessary, not sufficient — the gate run is the verdict*.)
- MAY carry an optional `gate:` field naming the contract the check satisfied (e.g. `gate: "make verify"`): `check:` names *what was run*, `gate:` names *the contract it satisfied*; absent a `gate:`, the mandated `make verify` (§6a) is assumed.

```yaml
# GOOD — behavioral claim, runnable check:
  - claim: no-raw-notation-in-rime
    state: SHIPPED
    commit: 8adc270
    check: "grep -rn '\\$' persisted-ir/  → EMPTY; guard 05.55 throws on any leak"

# GOOD — taste claim, honestly no automated check:
  - claim: office-cityscape-reads-composed
    state: SHIPPED
    commit: 763449ca
    check: "none — human render verdict on 915 still; no automated gate"

# FAILS THE SPIRIT — SHIPPED with a presence-check behind a behavior claim (Rev 9):
  - claim: fs-service-never-raises
    state: SHIPPED
    commit: def5678
    check: "python -c 'import quack_core.fs' -> exits 0"   # PROVES THE MODULE IMPORTS, not that the service never raises. Presence, not behavior — the linter's letter passes, the doctrine rejects it.

# FAILS LINT — SHIPPED with an empty check:
  - claim: the-seam-is-complete
    state: SHIPPED
    commit: abc1234
    check:                       # ← empty. This is the SEAM failure. Rejected.
```

Why: a claim without a check is not *done*, it is *asserted-unverified*. An empty check hides that; an explicit `check: none — <reason>` surfaces it for a human to verify. The verifier (C) runs every stated check against its commit; it trusts the ledger *because* the format forces the check to exist or be explicitly waived.

## The prose body (unchanged in spirit — keep it rich)

Below the frontmatter, write the narrative that actually carries the thinking. The best SOWs in the corpus include: why the phase exists, the recon findings (byte-grounded, `file:line`), the design and the fork you're handing up, an honest **discipline ledger** (every gap a gate caught), a **carry-forward** list, and a **resume pointer** for the next Claude. Do not compress this into the frontmatter — the frontmatter is for *claims*, the prose is for *understanding*. A unique idea, proposal, or reframe you had this rev goes in the prose and, if it's a live proposal, gets its own callout so a later distiller pass doesn't lose it.

## Worked example (harvested from llmals Rev Z — a real best-in-class closeout)

```markdown
---
sow: llmals
rev: z
created: 2026-06-2x
updated: 2026-06-2x
supersedes: y
status: SHIPPED           # where the work is
lifecycle: CLOSEOUT-RECORD # what genre this document is — two distinct facts, not a duplicate
issue_first: true
ledger:
  - claim: ls-12a-notation-seam-segmentation
    state: SHIPPED
    commit: 7a144e76
    check: "vitest packages/ls  → segmentation suite green"
  - claim: ls-12b-selection-contract
    state: SHIPPED
    commit: c1585743
    check: "153 tests green (eslint+tsc+vitest); frozen 923 episode reproduces byte-for-byte via new path (reproduction is IN the gate, not asserted)"
---

# SOW — Phase LS · LLM-as-Language-Server — Rev Z (LS-12b shipped: the selection contract)

> Rev Z records §F.2(a) as-built. The model now SELECTS the spoken span
> (verbatim-substring-verified against the masked paragraph)…

## A. What shipped, and the doctrine it refined
The model selects verbatim-verified spans and labels intent; it never authors prose…
[the rich narrative — the reframe, the clean-seam property, the honest gap list — stays here]
```

Note how the check on `ls-12b` is not "tests pass" but names the *specific falsifiable proof* (frozen 923 reproduces byte-for-byte, reproduction in the gate). That specificity is what makes the claim verifiable by a fresh Claude who wasn't there. Aim for that.

## Orientation & anchoring (§15 — do this or your SOW is non-conformant)

**Identity block (required frontmatter, above):** `sow_repo` = where you REPORT, `work_repo` = where you CHANGE CODE (or `same-as-sow_repo`, stated not assumed). ONE work_repo per SOW — if your work spans two repos, that is two SOWs (a stream can't grade itself across two repos). `last_head_sow_repo` is a durability tripwire: a resuming Claude's first check is whether `origin/<branch>` contains it — if not, your work never pushed (the SOW-13 loss).

**Anchor every block:** every command block opens by cd-ing to the worktree it operates on and asserting it landed — `cd "$sow_worktree" && git rev-parse --show-toplevel && …` for report/commit blocks, `cd "$work_worktree" && …` for code edits. The path derives from your identity block; never hardcode it, never assume you're already in the right repo. Every wrong-repo failure is an unanchored block.

**Block-id every block:** end each command block with a unique id `<STREAM>-<TAG>-<SEQ>` (e.g. `QV-TRACKA-07`) — stream-prefixed, monotonic, so the operator can reference exactly which block by id.

**Cross-repo ledger refs:** a `commit:` in a different repo than this SOW uses `<repo>@<sha>` (e.g. `sovereignagents-platform@6614cb9f`) — a bare cross-repo hash can't be run (you can't tell which repo to `git log`). Same-repo refs stay bare.

**Env trap:** `cat` may be aliased to `bat` on the operator's shell (breaks `&&`-chains) — use `/bin/cat` or `sed -n` in chained commands.


- **Closing a ruling-request: `resolved_by`.** A `RULING-REQUESTED` SOW closes three
  ways - a later rev CITING the ruling, a CLOSEOUT, or **`resolved_by: <kind>: <target>`**
  on the SOW itself. It is GATE-VERIFIED: an unverifiable target FAILS as
  `resolved_by-ghost`, so it cannot become a false ANSWERED. It is a FIELD, not a flag -
  `--help` will never list it, and 23 files in this corpus already carry it.


- **`done_when:` - REQUIRED on a WORKING status (RULING-202 s4).** A RUNNABLE
  PREDICATE: a command and its expected verdict, not a sentence. Example:
  `done_when: "npm run build && npx playwright test -> 0 failures"`. A stream that
  cannot state its stopping condition as a check does not have a plan, it has a
  DIRECTION - and a direction never terminates. MEASURED at introduction: ZERO files
  carried it, and profrod-site sat ten days at one SOW in DESIGN.
- **`restaufwand:` - what is LEFT, an integer in your own unit (RULING-202 s3).** Not
  percent-complete: that rises while the work grows. `sow-lint --restaufwand` reads the
  TREND across your revs - FALLING, FLAT, RISING - and the TREND is the signal. RISING
  is not a fault; it is discovery outpacing delivery, and it wants a reason.
- **`abweichung:` - why your plan changed (RULING-202 s2).** One of `SCOPE-CHANGED |
  ESTIMATE-WRONG | BLOCKED-EXTERNAL | DISCOVERED-WORK`, on the rev that diverged from
  the previous rev's `next_three_acts`. A plan may change; it may not change SILENTLY.
  `sow-lint --soll-ist` compares plan to outcome and flags an UNSTATED variance.

## Before you file

- **Check your inbox FIRST.** `sow-lint --inbox <your-stream>` prints your open
  questions and any ruling that ANSWERED one. A request you think is open may have been
  ruled days ago; cite what you find.

**HOW to use the tool: `roles/TOOL-RUNBOOK.md`** - organised by the question you have, not by flag.

- **Standing down? (the stand-down ruling):** a HANDOVER or an unrelieved CLOSEOUT carries
  `standdown_cause` from the enum, a `standdown_ground` naming its evidence, and
  `next_three_acts` - three runnable blocks for your successor. Only `CONTEXT-DEGRADED`
  must clear a floor: the tool computes your claim-bearing work and a ZERO fails the
  filing. The other four causes carry no floor - a stream blocked at boot stands down clean.
- **seat: (the seat-definition ruling):** multi-seat stream -> REQUIRED, value = your chartered seat; single-seat stream -> OMIT.
- **Terminal-state (Rev 16):** if this filing is the chain's last word at a committed pause, its status is RESTING — never DRAFT/DESIGN/PROGRESS/RULING-REQUESTED. Relieved stream → CLOSEOUT citing the relieving ruling.
- **Channel audit (mandatory on every closeout/handover).** State the line: *all decisions/ruling-requests this session are filed in the SOW chain: yes / <list exceptions>*. Chat is lower-friction mid-flow — that is WHY the rule gets violated; the audit makes the miss visible when it is cheapest to fix. An adherence failure gets a gate or a friction-fix, never a re-statement.
- Frontmatter present, valid YAML, all required fields set.
- `n:` matches the `<NN>` in the filename and is a fresh increment; `schema_rev:` names the CLAUDE.md Rev you authored against (Rev 13). The linter reads the real filename off disk to enforce both.
- Every `SHIPPED`/`FINDING` ledger entry has a `commit` and a non-empty `check` (runnable or `none — reason`).
- Every `SHIPPED`/`FINDING` `check` proves **behavior, not presence** — it runs the gate / a behavioral assertion, or is an explicit `none — <reason>`; a presence-check (`import`, `ls`, `test -f`) behind a behavior claim is rejected in spirit even where the linter's letter passes.
- `supersedes` points at the real prior rev; `status`/`lifecycle` from the enums.
- The prose carries a resume pointer and any live unique idea in its own callout.
- Filename `<STREAM>-SOW-<NN>-<slug>.md` — number is identity (increments), one short slug, NO `-RevN` suffix (rev lives in frontmatter `rev:`/`supersedes:`). Never overwrite a filed SOW (append-don't-revert).
