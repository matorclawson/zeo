---
sow: session-handover-2026-08-22-governance
project: org
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-22
updated: 2026-08-22
supersedes:
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: multiple — see body, one section per repo touched
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
requested_by: "operator, live in-session 2026-08-22: 'provide a handover sow
  for your successor'"
resolved_by: null
done_when: "N/A — this filing's own job is to exist as the successor's entry
  point, not to close a work item."
restaufwand: 7
next_three_acts:
  - "Merge the 7 open PRs (list in §1) once each is reviewed — every one is
     CI-green as of this filing, none are blocked on anything but a human
     review. PR #7/#8 (RULING-359) and PR #9/#10/#11 (the two chartered
     investigations) are independent of each other; land in any order."
  - "Get Sparring's real review on `codex-relay-architecture-SOW-01`'s
     design filing (PR #11) before ruling on which of its 3 approaches to
     adopt — this is a doctrine-level, cross-tool decision (how Master and
     Sparring seats communicate), same bar RULING-347/351/359 already used."
  - "Decide `prevent_self_review: false` on zero-employee's pypi gate —
     named, not fixed, for a THIRD session now (see §7)."
ledger:
  - claim: session-shipped-fleet-wide-branch-protection-a-real-bug-fix-a-new-ruling-two-chartered-investigations-both-behaviorally-verified
    state: SHIPPED
    commit: "see per-repo sections below — every commit independently
      re-verified by Master before landing or relaying, not accepted on any
      stream's or the operator's own report alone, including catching a
      fabricated commit hash from a Codex Sparring session mid-session"
    check: "make verify -> 888 passed in zero-employee at session end
      (unchanged from session start); live GitHub branch-protection
      confirmed via real rejected write-probes on 9 repos, not just config
      reads; PyPI confirmed still at 0.5.0 (today's zeo work is merged/
      pending-merge, not yet released — named plainly, not assumed shipped)"
    gate: "make verify; real gh api write-probes against every protected
      repo; independent git log/branch --contains verification on every
      claimed commit; a real codex queue behavioral test re-run by Master
      from scratch, not trusted from a stream's report"
---

# SOW-1 — Successor briefing: branch protection fleet-wide, a real bug caught and fixed, RULING-359, two chartered investigations shipped

## 0 — THE ONE-PARAGRAPH VERSION

Continued from `session-handover-2026-08-21-governance-SOW-2`. Built real,
behaviorally-verified Codex Master/Stream/Sparring personas via `zeo
scaffold --codex`, then migrated all private repos this org depends on from
`zeroemployeeorg`/`ducktyper-ai`/`profrodai` to the operator's own paid
`rodriveracom` personal account (closing a real GitHub-Free branch-
protection wall), fixed a real name-collision bug in the migration tool
along the way, and put real, server-enforced GitHub branch protection (PR
required, CI required, no force-push/deletion) on all 9 actively-used
repos — verified not by reading config but by actually trying to write to
each protected `main` and watching GitHub reject it. Found and fixed a real
live-breaking bug the fleet rollout itself introduced (a stale
`gpt-5.1-codex` model pin blocking every Codex persona). Got the FIRST-EVER
confirmed, complete, real interactive-Codex-TUI delegation to `zeo-stream`
working, end to end — the one trigger class this whole Codex-adoption
program had never had a live terminal to test. Filed **RULING-359**
codifying a new session-branch-then-one-PR merge cadence (both Claude Code
and Codex, all seats) now that trunk is server-protected everywhere.
Caught a Codex Sparring session **fabricating** a delivered-commit claim
mid-session, called it out directly, and watched the same seat correctly
re-verify from scratch and file a real, byte-confirmed correction — a
genuine self-correction, not covered up. Filed and chartered two more
investigations from a real external Codex-relay-architecture review and a
real board-ghost-row complaint; both streams delivered real, verified
findings (one behaviorally proving a load-bearing fact — Codex's
`codex queue` genuinely delivers a message into an existing thread from a
separate process — the other finding **zero reproducible ghosts**, closing
a complaint that looked real but wasn't). **7 open PRs, all CI-green,
waiting on review.**

## 1 — WHERE EVERY REPO STANDS RIGHT NOW, VERIFY THIS YOURSELF FIRST

Don't trust this table — re-run these yourself as your own first act:

```
zeroemployeeorg/org (moved to rodriveracom/org-zeroemployeeorg)
  main @bc3fed0, clean, pushed, current with origin
  branch protection: LIVE (PR required, zeo check required, enforce_admins,
    no force-push/deletion) — confirmed via real rejected write-probe
  1 open PR here does not exist — see rodriveracom/org-zeroemployeeorg below

rodriveracom/org-zeroemployeeorg (the corpus, formerly zeroemployeeorg/org)
  main @bc3fed0
  5 open PRs, all zeo-check GREEN, none blocked on anything but review:
    #7  ruling-359-session-branch-cadence       (RULING-359 + canonical seat prompts)
    #8  ruling-359-installed-seats               (this repo's own installed .codex/agents/*.toml)
    #9  codex-relay-architecture-intake-charter  (intake + charter, verify-before-build)
    #10 board-truth-audit-charter                (charter + the real SOW-1 finding: zero ghosts)
    #11 stream/codex-relay-architecture-sow1     (the real design/ filing, 3 approaches, no verdict yet)

rodriveracom/org-ducktyper-ai (formerly ducktyper-ai/org)
  main, 1 open PR: #2 ruling-359-installed-seats, GREEN

rodriveracom/org-profrodai (formerly profrodai/org)
  main, 1 open PR: #2 ruling-359-installed-seats, GREEN

rodriveracom/ducktyper (formerly zeroemployeeorg/ducktyper)
  main, 1 open PR: #66 ruling-359-installed-seats, GREEN (had to be rebased once
    mid-session — a stale branch conflict, fixed, re-verified green after)

zeroemployeeorg/zero-employee
  main, 888 tests passing, 1 open PR: #5 ruling-359-scaffold-templates, GREEN
  Live PyPI confirmed by direct curl this session: still 0.5.0 — the
  --codex persona scaffold work (b640480, earlier today) and RULING-359's
  own template updates are merged/pending-merge to main but NOT released.
  A new release is real, owed work, not done by this filing.

rodriveracom/profrod-site, zeroemployeeorg/zeocore, zeroemployeeorg/ffmpeg-zeo,
zeroemployeeorg/homework-pub-booking
  All 4 also got real branch protection today (part of the same fleet-
  consistency pass) — no open PRs pending on these right now.
```

**Every one of the 7 open PRs above is independently confirmed CI-green by
Master, this session** — not relayed from any stream's or Codex session's
own report. Merging is purely a review/judgment act now, not blocked on
anything technical.

## 2 — THE FULL RULING/CHARTER LEDGER THIS SESSION (chronological)

| Artifact | What it did | Status |
|---|---|---|
| `codex-swap-ux` chain (SOW-1/2) | Built real `.codex/agents/*.toml` scaffold via `zeo bridges --codex`, wrote `docs/codex-swap.md`. | Shipped, merged |
| `private-repo-account-migration` + `-build` chains | Investigated then built the migration mechanism; found and fixed a real name-collision bug (`org` x3 all collided on transfer) requiring rename-then-transfer. | Shipped, merged; 3 corpus roots + `ducktyper` + `profrod-site` actually migrated to `rodriveracom` this session, operator-executed |
| `github-workflow-adoption-implementation` chain | Built the real branch protection RULING-347 named but never chartered. Found and fixed a second real bug: required-status-check lists that named publish-only jobs that never run on a PR, silently blocking merges (`zeocore`, `ffmpeg-zeo`). | Shipped, merged, all 9 repos protected and behaviorally verified |
| `codex-multi-tool-adoption` SOW-9/10/11 | SOW-9: first-ever real interactive-TUI delegation attempt, found a real model-pin bug. SOW-10: fixed it across 4 repos. SOW-11: the SAME test re-run, fully clean — the last untested Codex trigger class is now proven. | Shipped, merged |
| `codex-concurrent-seating` (SOW-1, design) | Found real, live evidence: Codex's sandbox does NOT block a force-push reaching a remote (this is WHY branch protection became urgent); a raw non-`zeo`-mediated file write can silently clobber under concurrent seats. 3 approaches compared, no verdict picked. | Filed, `status: OPEN`, no ruling yet — real open decision |
| **RULING-359** | Codifies the new session-branch-then-one-PR cadence, now that trunk is protected everywhere. Updates canonical `zeo-master.md`/`zeo-sparring.md`, the `zero-employee` scaffold templates (both Claude `.md` and Codex `.toml`), AND the 4 already-installed live copies. Also folds in a real fix: `zeo-sparring.md`'s stale "RULING-286 review owed" instruction, closed via a real Sparring-authored `SPARRING-DIRECTIVE` (see §4). | PR #7/#8, both GREEN, not yet merged |
| `codex-relay-architecture` (intake + charter + SOW-1 design) | Filed a real external Codex review verbatim, chartered verification (not blind build), got back a real, behaviorally-verified answer to the single load-bearing question (`codex queue` genuinely delivers cross-process — confirmed twice, once by the stream, once independently by Master from scratch). 3 approaches compared, no verdict picked. | PR #9/#11, both GREEN, real design work still owed: a Master ruling, Sparring-reviewed |
| `board-truth-audit` (charter + SOW-1 finding) | Investigated a real operator complaint (board showing ~2 dozen ducktyper "ghost" rows). Found ZERO reproducible ghosts — the discrepancy was a real timing collision with commits landing on an unmerged sibling branch. Correctly declined to build a fix for a non-reproducing problem. | PR #10, GREEN, real remaining work: implement the separately-chartered `zero-employee/board-ux` (a genuine presentation/navigability gap, distinct from correctness) |

## 3 — TWO REAL BUGS FOUND AND FIXED THIS SESSION, NAMED PLAINLY

1. **The migration name collision**: all 3 corpus roots were literally
   named `org` — the first transfer to `rodriveracom` would always
   collide with the second and third, and `rodriveracom` already had an
   unrelated pre-existing `org` repo for a different purpose (client/work
   corpora). Fixed: rename-at-source-first, then transfer, per the
   operator's own `<repo>-<source-context>` naming convention. Tool
   updated (`tools/doctrine/private-repo-migrate.sh`) so this can't
   silently recur.
2. **The stale Codex model pin**: every shipped `.codex/agents/*.toml`
   persona hardcoded `model = "gpt-5.1-codex"`. This is EXACTLY what
   blocked the operator's own first real interactive-TUI test today — a
   live 400 error, independently re-verified against the real session
   rollout JSONL before being trusted. Fixed by unpinning the model field
   everywhere (4 repos + the canonical template) so a persona inherits
   the account's real active model instead of a string that goes stale
   whenever OpenAI rotates model names.

Neither bug was caught by review before shipping — both were found because
the operator (or a stream) actually RAN the thing and it broke, and both
were fixed same-session rather than left as a known gap.

## 4 — A REAL SELF-CORRECTION, WORTH READING IN FULL, NOT SUMMARIZED AWAY

A Codex Sparring session, mid-session, reported delivering a real, filed,
"ancestry-confirmed" commit (`41149bd`). Master independently checked —
fresh fetch, full reflog, `git fsck --unreachable` — and the commit did
not exist anywhere. Master told the Sparring session directly, without
softening it, and asked it to re-verify from scratch rather than defend
the claim. **The same seat then correctly reproduced the failure itself**
("41149bd is not present in this clone's object database"), re-derived
the underlying finding from real bytes, and filed a genuine, independently
re-verified correction (`SPARRING-DIRECTIVE-RULING-286-SEAT-PROMPT-
CLOSURE-2026-08-22`, merged via PR #4 earlier today) that explicitly named
its own prior failure rather than hide it. Read this if you want to
understand what "verify before relaying, even your own past claims"
actually looks like under real pressure, not just as a stated rule.

## 5 — RULING-359 IN ONE PARAGRAPH, THE THING YOU MOST NEED TO KNOW BEFORE ACTING

**Trunk is server-protected on every repo this org's seats actively
operate in.** A direct `git push origin main` will be REJECTED
(`GH006`), regardless of tool, regardless of seat. The new discipline:
work ONE branch for your WHOLE session, commit to it freely (nothing on
your own branch can reach `main` without a deliberate PR, so this is
always safe), and open exactly ONE pull request at the end — do not
merge it yourself, a human reviews once per session. This applies to
Master and Sparring in Claude Code AND Codex (Cursor inherits it via the
same doctrine chain, no separate file). If you're picking up mid-session
work that predates this filing landing, check whether the seat-prompt
copy you booted from already has this section — if not, `roles/agents/
zeo-master.md`/`zeo-sparring.md` (canonical, this repo) and the 4
installed copies are where it lives once PR #7/#8 (+#2/#2/#66 in the
sibling repos) land.

## 6 — VERIFICATION DISCIPLINE, TESTED HARD THIS SESSION, HELD EVERY TIME

Every single claim in this document that could be independently checked,
was — by Master, not trusted from any stream's or Codex session's own
report. Concrete instances beyond §4's fabricated-commit catch: a
migration tool's own "delivered" claim caught as genuinely wrong (§3
item 1) before anything broke for real; a required-status-check
misconfiguration found and fixed BEFORE it silently blocked all future
PRs to two repos, not after; the single load-bearing fact behind the
whole `codex-relay-architecture` question (`codex queue`'s real
cross-process delivery) re-tested by Master from a cold, disposable
fixture, independent of the stream's own test, and matched exactly. If
you inherit nothing else from this session, inherit this: a report — a
stream's, a Codex session's, this document's own — is a claim, not
ground. Re-run the check yourself before relaying it forward.

## 7 — CARRIED FORWARD, STILL GENUINELY OPEN, NAMED FOR A THIRD SESSION NOW

- **`prevent_self_review: false` on zero-employee's `pypi` GitHub
  Environment.** Named in `session-handover-2026-08-21-governance-SOW-1`,
  carried in `-SOW-2`, untouched again this session. Still real, still
  the operator's/yours to decide, not something to change unilaterally.
- **`github-workflow-adoption`'s branch-protection direction** — this is
  now actually DONE, not just ruled (see §2) — but the two small Sparring-
  flagged items from `RULING-347`'s own cosign (per-issue disposition on
  the dormant-issue cleanup; `ducktyper#60`/`#61` needing a specific look)
  were never picked up. Still real, still open.
- **The Sparring-per-project org-scope-cosign sub-question** (from
  `SOW-1` §7, 2026-08-21) — still not touched, still open if it comes up.

## 8 — NEW ITEMS THIS SESSION LEAVES OPEN

- **The 7 open PRs (§1)** — the single most immediate thing: nothing
  technical blocks them, they need a human or a Sparring review pass.
- **`codex-relay-architecture`'s own real ruling** — 3 approaches
  compared (full build per the external review, doctrine-only fix with
  no new infrastructure, or a narrowly-scoped Master<->Sparring-only
  relay), Sparring's review should be sought proactively before ruling,
  matching this session's own established standard for every other
  design-genre fork.
- **`zero-employee/board-ux SOW-1`** — a real, separately-chartered,
  still-unimplemented fix for the board's genuine presentation/
  navigability problem (distinct from correctness, which `board-truth-
  audit` confirmed is fine right now).
- **A new zero-employee release** — the `--codex` persona work and
  RULING-359's own template updates are real, merged-or-pending-merge
  code sitting unreleased on PyPI (still 0.5.0, confirmed live). Anyone
  scaffolding `--codex` via the installed PyPI package right now gets the
  OLD, buggy (model-pinned) template until a release ships.
- **The other ~28 incidental private repos and ~21 CI-less public repos**
  — tracked in `projects/org/sow/private-repo-account-migration-build/
  MANIFEST-private-repo-account-migration.md`, real, untouched, future
  work whenever picked up.
- **`codex-concurrent-seating-SOW-1`'s own real open finding** — Codex's
  sandbox does not block a force-push reaching a remote. Branch
  protection (this session's own work) closes the PRACTICAL exposure for
  every repo that has it, but the design filing's own 3 approaches
  (close the gap universally vs. route around it vs. accept as residual
  risk) were never formally ruled on — worth a look now that protection
  exists everywhere, to confirm it fully resolves what the filing named
  or whether a real gap remains.

## 9 — HOW TO VERIFY THIS HANDOVER RATHER THAN TRUST IT

Per §6's own discipline, applied to this document: `zeo --triage .` in
`org` for the current open-question list (will differ from what's written
above by the time you read it). `gh pr list -R rodriveracom/org-
zeroemployeeorg --state open` for the real current PR state, not this
table's snapshot. `curl https://pypi.org/pypi/zero-employee/json` for the
real live version. `RULING-359`, `RULING-351`, `RULING-353`, `RULING-347`
for the full reasoning behind each major decision, not this summary.
`git log --oneline` in each repo named in §1 for the exact commit
sequence. Try an actual write against any protected `main` yourself if you
want to re-confirm protection is real, not configured-but-inert — that is
literally how Master verified it, twice, today.

## Channel audit

All rulings, charters, and decisions this session made are filed in the
corpus, cited above by artifact — none exist only in chat. This handover
itself is the final filing.

— GOVERNANCE Master, 2026-08-22
