---
sow: session-handover-2026-08-20-governance
project: org
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: multiple — see body, one section per repo touched
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 0b82b82
requested_by: "operator, live in-session 2026-08-20: 'we will start a new
  session, provide the handover sow and everything needed to continue'"
resolved_by: null
done_when: "N/A — this filing's own job is to exist as the successor's entry
  point, not to close a work item."
restaufwand: 3
next_three_acts:
  - "Rule on guide-sweep#9 (RULING-REQUESTED, ducktyper). Read it in full —
     it's short. This session fixed a factual defect inside it (a dead-path
     proposal that would have been canonized wrong) but never ruled on the
     underlying fork the stream originally raised. That's still owed."
  - "Decide on the next PyPI release. Three real fixes (RULING-326, 328, 329)
     are on zero-employee main, none on PyPI yet — v0.4.1 is still latest.
     The operator asked to batch rather than release each one individually;
     nothing has shipped since. Run the same process as v0.4.1 (leak scan →
     TestPyPI rehearsal → tag → operator approval on the pypi environment
     gate) when ready."
  - "Route the two profrod-site-relayed fixes back if that session is still
     active — SendMessage to it if it's in ListAgents; if not, it will likely
     report back on its own once it notices the fixes it's still waiting on."
ledger:
  - claim: session-produced-five-rulings-and-multiple-shipped-fixes
    state: SHIPPED
    commit: "see per-repo sections below — every commit independently
      re-verified by Master before landing, not accepted on any stream's
      report alone"
    check: "make verify -> 875 passed in zero-employee at session end"
    gate: "make verify, run repeatedly through the session, always green
      before AND after every commit"
---

# SOW-1 — Successor briefing: what this session did, what's still open

> Read this section by section. §0 is the one-paragraph version if you're in a
> hurry; everything after it is the detail you need before touching anything.

## 0 — THE ONE-PARAGRAPH VERSION

A profrod-site peer's bug report ("STATE.md looks corrupt") turned into a full night
of governance work: the actual root cause was a silently stale global tool install,
not a design flaw. That got fixed, and fixing it surfaced four more real tool defects
(a citation-checker gap, a CLI parsing bug, a taxonomy that was never ratified, an
untaught required field, and a `--help` that wrote to disk) — all independently
verified against real bytes before landing, all shipped to `zero-employee` main. A new
`.zeo/` institutional-memory mechanism was designed, greenlit, and built. Cursor
compatibility was investigated and closed (a real bridge mechanism already existed;
it was stale/missing in two repos, now fixed). One item is still open (§4). Nothing is
uncommitted anywhere. No PyPI release has shipped since `v0.4.1` — three real fixes are
waiting, bundled per the operator's own instruction.

## 1 — WHERE EVERY REPO STANDS RIGHT NOW, VERIFY THIS YOURSELF FIRST

Don't trust this table — re-run these yourself as your own first act, the same way
this session never trusted a report without re-checking it:

```
zeroemployeeorg/org          main @ 0b82b82, clean, pushed, current with origin
zeroemployeeorg/zero-employee main @ 065b499, clean, pushed, current with origin
                              875 tests passing (`make verify`)
zeroemployeeorg/ducktyper    main @ 374bc05c, clean, pushed, current with origin
                              (touched only for the Cursor bridge install)
```

`uv tool list -v` should show `zero-employee v0.4.1` (PyPI), and `cat
~/.local/share/uv/tools/zero-employee/uv-receipt.toml` should show `requirements =
[{ name = "zero-employee" }]` — **no `directory:` field.** If it has one, that is the
exact ghost-binary defect this session spent its first hours diagnosing (RULING-319,
§3 below) — treat it as an active incident, not a curiosity.

## 2 — THE FULL RULING LEDGER, RULING-319 THROUGH RULING-329

Read these in order if you need the full reasoning; each is self-contained and cites
its own evidence. This table is navigation, not evidence — walk the actual files.

| Ruling | What it found | Status |
|---|---|---|
| RULING-319 (+A1, A2) | Global `zeo` install was silently pinned to a dead, abandoned repo since 2026-08-16 — every fix landed since was invisible on `PATH`. Fixed by reinstalling from PyPI; PyPI-only install now the standing rule. Dead repo deleted, GitHub remote archived. | Closed |
| RULING-320 | `resolved-by-missing-citation` only checked the literal file a ruling named in `requested_by`, not the sanctioned "citation lands on a later rev" pattern. Fixed, shipped in v0.4.1. | Closed |
| RULING-321 | `.zeo/` — an in-repo, per-work-repo institutional-memory mirror. Ruled ADAPT (not a GSD import, not rejected): opt-in only, invisible to `--board`/`--triage`/`--inbox` v1, resolved via the existing `orient.py` walk-up. | Closed, **built** (§5) |
| RULING-324 (+A1) | The five-state branch taxonomy (LIVE/STALE-BASE/ORPHANED/MERGED/RESCUE) two sibling streams needed was never actually ratified — its cited resolver (RULING-251) never defined it. Ratified from the streams' own converged reading, with two corrections (LIVE as a threshold not `behind==0`; an amendment fixing that the original precedence rule made ORPHANED mathematically unreachable). `zeo branches` built and shipped on this taxonomy. | Closed, **built** |
| RULING-325 | `requested_by:` is a required field the authoring skill never taught and the main gate (`--commit-check`) never enforced — 10 real SOWs landed missing it in one 6-hour window, across two different Masters' sessions. Skill now teaches it, gate now enforces it, `doctor`'s error message now names the missing field. | Closed, **built** |
| RULING-326 | `zeo --mint` with nothing after it fell through to a broken fallback and printed `"path does not exist: --mint"` — actively implying the flag wasn't real. A peer session hit this live and (correctly) concluded the verb "isn't real," fell back to a manual scan. Fixed. **Not yet on PyPI.** | Closed, shipped to `zero-employee` main only |
| RULING-328 | `binds:` had no way to disambiguate a genuine same-id collision across two projects (measured real case: `profrodai/org` has two `build` streams). A qualified `<project>/<stream>` form was ruled and built — **but the first implementation had a real bug**: it resolved by guessing a fixed path-segment index, which worked against a synthetic test fixture but silently failed on every real corpus (which all use a `projects/<project>/sow/<stream>` container layout the fixture didn't match). Caught by Master re-verifying against real data instead of trusting the stream's own passing tests. Fixed properly. **Not yet on PyPI.** | Closed, shipped to `zero-employee` main only |
| RULING-329 | `zeo init --help` and `zeo equip --help` silently ran the real, mutating command instead of printing usage — both verbs have zero required positional args, so `--help` alone was indistinguishable from "no target, use cwd." Found live by the `cursor-compat` stream during unrelated recon (it caught its own accidental mutation and reverted before committing — good discipline, no correction owed to it). Fixed with a shared `_wants_help()` guard; regression tests assert a *positive* "nothing was written," not just "no crash." **Not yet on PyPI.** | Closed, shipped to `zero-employee` main only |

## 3 — THE PATTERN WORTH KNOWING, NOT JUST THE INSTANCES

Every one of RULING-319/320/324/325/326/328/329 is the same shape: **a mechanism that
looked correct sat beside an uncorrected, wrong result**, and the only way any of them
were caught was independently re-verifying against real bytes/real corpora instead of
trusting a report — a stream's, a peer's, or even this session's own prior fix (RULING-328
is the sharpest example: the first implementation passed all its own tests and was still
wrong). **This is now the single most load-bearing habit in this corpus's governance
practice.** Keep it. The three-part discipline that caught everything tonight: (1) read
the actual source/bytes before trusting a claim about them, (2) re-run the actual
command/test yourself rather than trusting a paste of its output, (3) when a fix passes
its own tests, ask whether the test data matches real data before believing the fix.

## 4 — THE ONE GENUINELY OPEN ITEM: `guide-sweep#9`, RULING-REQUESTED

`ducktyper/guide-sweep` SOW-9 (`projects/ducktyper/sow/guide-sweep/`) is sitting at
`status: RULING-REQUESTED`. This session found and fixed a real, dangerous defect
inside it — its original proposal would have canonized the now-deleted dead `sow-lint`
repo path as a documented convention — but **never actually ruled on the fork the
stream originally raised** (two options for a doc/skill change; read the SOW itself for
what they are, this handover doesn't restate them since the fix already corrected the
factual error, only the judgment call remains). This is the next Master's first real
ruling to make, or to explicitly hand to Sparring/the operator if it's not a Master-level
call. It's short — don't let it look bigger than it is from this description alone.

## 5 — `.zeo/` — BUILT, LIVE, ONE REAL INSTANCE EXISTS

Per the operator's own "go go go go!" greenlight mid-session: `.zeo/` is real, shipped,
and has one live instance — `ducktyper/.zeo/ducktyper/sow/gsd-adoption/
GSD-ADOPTION-SOW-3-...md` (a mirror of its own design SOW, proof-of-mechanism). The
mechanism (`tools/stream-instruments/zeo-mirror-sync.py` in `org`, no new `zeo` CLI verb
by design) is opt-in only (`zeo_mirror: true` frontmatter + an explicit sync act, both
required), hard-blocks rulings/charters/intake regardless of any flag, and is invisible
to `--board`/`--triage`/`--inbox` on purpose (RULING-321 §2(a) — the canonical record
stays `org/`-only; `.zeo/` is a convenience mirror, never a second source of truth the
fleet has to track).

**Known limitation, not a bug**: a `.zeo/` mirror is a snapshot, not a live view — if the
canonical `org/` SOW is edited after syncing, the mirror goes stale until someone
re-runs the sync instrument. This was actually caught happening once already tonight
(the first mirror of `GSD-ADOPTION-SOW-3` itself went stale within the same session and
had to be re-synced before committing) — expect this to recur and don't be alarmed by it,
it's the designed tradeoff for not building new CLI surface in v1.

## 6 — CURSOR COMPATIBILITY — CLOSED

Real, working Cursor governance bridges now exist and are current in both `org` and
`ducktyper` (`.cursor/rules/000-governance.mdc` + `.cursorrules → CLAUDE.md`, both
byte-verified against the shipped template). `zero-employee` was deliberately NOT given
one — it's the tool, not a governance corpus, has no SOW chain of its own; installing
the bridge there would produce a dangling symlink. One small, real, unaddressed finding
from that investigation: `claude-md/CLAUDE.md`'s own header still says `DOC-DATE:
2026-08-02` despite real content changes landing against the file through 2026-08-17 —
named, not chased, orthogonal to everything else this session did. Worth a look if
you have spare cycles, not urgent.

## 7 — RELEASE STATUS

`v0.4.1` is still the latest on PyPI. Three real, tested fixes (RULING-326/328/329) are
sitting on `zero-employee` main, unreleased, per the operator's explicit instruction to
batch rather than ship each one separately. When ready: `docs/releasing.md`'s process,
same as `v0.4.1` — leak scan (built wheel, scan for absolute paths/personal identities,
classify anything else per `ZEO-RELEASE-CHARTER-01` §3.1), version bump + changelog,
`gh workflow run publish.yml -f target=testpypi`, a genuine clean-venv install-and-verify
against the TestPyPI package (not just trusting the CI green), tag push (triggers
production), **then it needs the operator's approval on the `pypi` GitHub Environment's
required-reviewer gate** — that's a real, deliberate checkpoint, not something to route
around. `gh run list --workflow publish.yml` will show it queued once the tag lands.

## 8 — WHAT'S DELIBERATELY NOT TOUCHED, DON'T ASSUME IT'S FORGOTTEN

Two SOW files and a `.master-scratch/` directory sit untracked in `org` right now
(`projects/ducktyper/sow/dep-lint/DEP-LINT-SOW-04-...`,
`projects/ducktyper/sow/llmals/llmals-hud-SOW-60-...`) — both dated 2026-08-17, both
belong to other streams/sessions, correctly never touched or committed by this session
per the "explicit pathspec only, never sweep in a foreign file" discipline held all
night. Several other Master sessions were actively landing unrelated work in `org`
throughout tonight (a `zeocore` build round, `covers`/`comic-slides` work, branch
merge-prep housekeeping) — none of it is this session's to summarize; read their own
commits/SOWs if you need that context.

## 9 — HOW TO VERIFY THIS HANDOVER RATHER THAN TRUST IT

Per §3's own discipline, applied to this document: don't take this SOW's word for
anything load-bearing. `zeo --triage .` in `org` for the current open-question list
(will very likely differ slightly from what's described here by the time you read it —
other sessions are active). `git log --oneline d628b51..HEAD` in `zero-employee` for the
exact commit sequence. `ruling/RULING-319-*.md` through `RULING-329-*.md` for the actual
reasoning, not this summary of it.

## Channel audit

All rulings, charters, and decisions this session made are filed in the corpus, cited
above by number — none exist only in chat. This handover itself is the final filing.

- GOVERNANCE Master, 2026-08-20
