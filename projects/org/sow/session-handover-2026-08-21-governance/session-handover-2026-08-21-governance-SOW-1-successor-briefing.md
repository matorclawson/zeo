---
sow: session-handover-2026-08-21-governance
project: org
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes:
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: multiple — see body, one section per repo touched
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 7819495
requested_by: "operator, live in-session 2026-08-21: 'we will start a new
  session, provide the sow handover'"
resolved_by: null
done_when: "N/A — this filing's own job is to exist as the successor's entry
  point, not to close a work item."
restaufwand: 4
next_three_acts:
  - "Rule on the 11 genuinely-open ducktyper items sitting in NEEDS MASTER
     (zeo --triage . in org) — none are stale/board-lag, all independently
     confirmed real this session (see §4). They are ducktyper-project
     scope; if you're seated as GOVERNANCE/org Master rather than
     DUCKTYPER Master, route rather than rule."
  - "Land the follow-on fix for the _resolved_by_cites comma-parsing bug
     (§6) — root-caused precisely this session, deliberately not landed
     because core.py was mid-edit by the release stream at the time.
     zero-employee main is now quiet; nothing blocks it."
  - "Decide on org@RULING-339 §4's 'prevent_self_review: false' finding
     (§5) — a real, named soft spot in the pypi GitHub Environment's
     required-reviewer gate, surfaced not fixed. Not urgent, but yours to
     decide, not mine."
ledger:
  - claim: session-shipped-two-pypi-releases-one-ruling-multiple-cross-org-relays
    state: SHIPPED
    commit: "see per-repo sections below — every commit independently
      re-verified by Master before landing, not accepted on any stream's
      report alone"
    check: "make verify -> 878 passed in zero-employee at session end;
      live PyPI confirmed at 0.4.4 by direct curl, not trusted from any
      report"
    gate: "make verify, re-run repeatedly through the session, always
      green before AND after every commit; zeo --commit-check / zeo
      doctor on every filed SOW/ruling before landing"
---

# SOW-1 — Successor briefing: what this session did, what's still open

> Read this section by section. §0 is the one-paragraph version if you're in a
> hurry; everything after it is the detail you need before touching anything.

## 0 — THE ONE-PARAGRAPH VERSION

Continued directly from the prior session's own governance handover
(`session-handover-2026-08-20-governance`). Ruled on `guide-sweep#9` (already
answered by a concurrent session as RULING-331 before this session got to it —
verified, not re-ruled). Shipped **two** PyPI releases: v0.4.3 (RULING-326/328/329
+ a real `--triage` staleness fix) landed via a same-actor self-approval on the
`pypi` gate; v0.4.4 (adds `zeo help status`) superseded it cleanly minutes later,
also correctly gated. **Both verified live on real PyPI, not trusted from any
report.** Stood up the Sparring seat properly in this harness: `model: fable`,
a real mechanical `tools:`/`disallowedTools: Agent` restriction (verified against
Claude Code's actual frontmatter support, not assumed), three drifted profile
copies resynced. Onboarded two live per-project Sparring seats
(`ducktyper`/`profrodai`) and corrected an earlier wrong answer to the operator
about org-wide-vs-per-project seating along the way. Ran three real cross-session
verification exchanges with peer Sparring/Master seats — caught and corrected a
real error in my own audit of one peer's claim, and correctly deferred another. A
peer-reported `.master-scratch/` finding, already independently demanded twice by
`ducktyper`'s own Sparring and never answered, got ruled tonight (**RULING-339**):
three files drained across two repos to durable homes, `.gitignore` entries added
in all three repos this session touched. One real tool bug (`_resolved_by_cites`
mishandles comma-separated `resolved_by:` citations) is root-caused precisely but
deliberately NOT landed — `core.py` was mid-edit by the release stream at the
time. Nothing is uncommitted anywhere in the three repos this session wrote to.

## 1 — WHERE EVERY REPO STANDS RIGHT NOW, VERIFY THIS YOURSELF FIRST

Don't trust this table — re-run these yourself as your own first act:

```
zeroemployeeorg/org           main @7819495, clean (own work), pushed, current with origin
zeroemployeeorg/zero-employee main @20c2f3b, clean, pushed, current with origin
                               878 tests passing (`make verify`)
zeroemployeeorg/ducktyper     main @819de2de, clean, pushed, current with origin
                               (touched only for the .master-scratch/ gitignore entry)
```

**`org`'s own `git status` will show untracked files that are NOT this session's
issue** — two orphaned SOWs from a different, older session
(`dep-lint/DEP-LINT-SOW-04-*`, `llmals/llmals-hud-SOW-60-*`, both dated
2026-08-17, correctly left untouched all session per "explicit pathspec only,
never sweep in a foreign file") and, as of this filing, a **fresh, live,
concurrent quackverse session handover** (`RULING-340`,
`projects/quackverse/sow/session-handover-2026-08-21/`) from a peer session
working in parallel — not part of this handover, don't merge scope with it,
read it separately if you touch quackverse.

Live PyPI, confirmed by direct `curl https://pypi.org/pypi/zero-employee/json`,
not trusted from any workflow-run status: **`0.4.4`.**

## 2 — THE FULL RULING LEDGER THIS SESSION

| Ruling / artifact | What it did | Status |
|---|---|---|
| RULING-331 (not authored this session) | Already answered `guide-sweep#9` before this session read it — verified independently (line numbers it cited had drifted slightly, substance held), not re-ruled. | Confirmed, not touched |
| v0.4.3 release | Bundled RULING-326/328/329 (already shipped code, unreleased) + a new `--triage` chain-walk fix (`zero-employee@eee444c` — a ruling landing on a LATER rev of a chain now correctly closes an EARLIER rev's open question, narrowly scoped so it does not reintroduce a prior, documented regression). Shipped to real PyPI via a `workflow_dispatch` self-approval by `rodriveracom` — verified via the GitHub deployment-approvals API this was a real, recorded human approval under the `pypi` environment's own `prevent_self_review: false` setting, NOT a gate bypass, despite initially looking like one. | Live on PyPI, superseded by v0.4.4 minutes later |
| v0.4.4 release | Adds `zeo help status` (`zero-employee@dd2fe34`) — a new help topic teaching the real 13-value `STATUS_ENUM`, WORKING vs RESTING, cross-linked from `zeo help sow`. Classified PATCH (docs-shaped, no new verb). Diagnosed and fixed a real, reproducing git-2.55.0 arithmetic quirk in one flaky test (`test_digest_item4.py`) along the way — not a zero-employee regression, documented in the test's own docstring. | **Live on PyPI now, confirmed by direct curl** |
| Sparring `model: fable` + tool restriction | `roles/agents/zeo-sparring.md` (canonical) + two synced copies: `model: opus` → `fable`; added `tools: Read, Grep, Glob, Bash, Write, Edit` + `disallowedTools: Agent` — verified against Claude Code's real, documented frontmatter schema before landing, not assumed to work. One honest limitation recorded: Write/Edit cannot be mechanically path-scoped to `ruling/` in this harness; BOOT-SPARRING's own prose remains the backstop for that. `org@776abd5`. | Live, in effect for this and future Sparring sessions |
| RULING-339 | `.master-scratch/` named as a sanctioned per-repo convention (transient session notes / DRAFT content only — anything cited elsewhere must land the same session). Drained three real files (a cast-art research proposal, a rasa source-material anchor cited by 5 SOWs, a dispatch checklist cited by 1 SOW's own `requested_by:`) to durable homes across `org`, byte-verified before deleting originals. `.gitignore` entries added in `org`, `ducktyper`, and preventively in `zero-employee`. Answered THREE stacked, unanswered demands for the same fork (two from ducktyper's own Sparring, one independently re-derived by the v0.4.4 release stream). `org@7819495`, `ducktyper@819de2de`, `zero-employee@20c2f3b`. | Live, all three repos |

## 3 — PATTERNS WORTH KNOWING, NOT JUST THE INSTANCES

**Same discipline as the prior session's own handover named, reconfirmed
repeatedly tonight:** every real defect this session found was caught by
independently re-verifying against real bytes/commands, never by trusting a
report — a peer's, a subagent's, or this session's own prior read. Concrete
instances: the "gate bypass" finding that turned out to be a real, recorded
self-approval once the actual approvals API was checked rather than just the
run status; my own audit of a peer's "everything else is stale" triage claim,
where I was right on one point and WRONG on two others until the peer pushed
back with direct citations and I re-verified — worth reading as a genuine
correction, not smoothed over (see the transcript around "Re-verified
independently — you're right on 2 of 3" if you want the full exchange).
**A subagent's or peer's confident, well-cited report is still a claim, not
ground — the ground is always the bytes.**

**Cross-session/cross-org coordination happened a lot this session** — three
separate peer exchanges (a `zeroemployeeorg` Sparring peer on triage staleness
and a `resolved_by:` parsing bug; a `profrodai` Sparring peer on their own org's
cosign backlog and stale agent config). Pattern worth carrying forward: verify
every cited commit/claim independently before replying, even when the peer's
own report is careful and well-grounded — it caught real errors on both sides
across the session, not just one.

## 4 — THE ELEVEN GENUINELY OPEN ITEMS ON THE BOARD (ducktyper-scope)

`zeo --triage .` in `org` right now shows 11 open questions under NEEDS MASTER,
ALL independently confirmed real this session (not stale board lag — that
exact confusion was resolved earlier in this session with real citations both
ways, see §3): `cast-art-pipeline SOW-0`, `comic-slides-bubbles SOW-21`,
`covers-palette SOW-5`/`SOW-6`, `covers-palette-extraction-fix SOW-2`,
`covers-palette-f1-prime-eyes-prep SOW-1`/`SOW-2`, `covers-palette-quackster-f1
SOW-1`/`SOW-2`/`SOW-3`, `profrod-logo-normalize SOW-0`. **These are all
`ducktyper`-project scope, not this session's own governance/org lane** — if
you're booting as GOVERNANCE/org Master again, these are DUCKTYPER Master's
queue, not yours to rule on; route, don't adopt. If you're booting AS ducktyper
Master, read each SOW's own `requested_by:`/fork framing before ruling — several
reference real Sparring rulings and real render/identity-check evidence already
gathered, not blank asks.

## 5 — ONE FINDING, NAMED NOT FIXED: `prevent_self_review: false` on the `pypi` gate

The `zero-employee` repo's `pypi` GitHub Environment has `prevent_self_review:
false` on its required-reviewer protection rule — meaning the same account that
triggers a production publish can also approve it, which is what actually
happened for the v0.4.3 release (a real, recorded approval by `rodriveracom`,
not a mechanism failure — verified via the deployment-approvals API). This
somewhat defeats the "independent second pair of eyes" property a required-
reviewer gate is meant to provide. Not fixed this session — it's a real
tightening decision (`prevent_self_review: true` would require a genuinely
different approver) that's the operator's/yours to make, not something to
change unilaterally.

## 6 — ONE REAL, UNLANDED TOOL BUG: `_resolved_by_cites` and comma-separated `resolved_by:`

A peer session found: `resolved_by: "ruling: RULING-211, ruling: RULING-212"`
(comma-separated multi-ruling citation) fails `zeo --commit-check`'s
`resolved-by-missing-citation` check for **both** rulings, not just the second.
Root-caused precisely this session (not just the symptom): `check_resolved_by`
(core.py, the single-file gate) is actually tolerant of this input and would
pass; the real culprit is a DIFFERENT function, `_resolved_by_cites` (used by
`check_ruling_receipts`), which has no leading-number extraction at all — the
whole field becomes unparseable once a comma appears, so `int(target)` raises
and the string-fallback compare can never match either ruling number. Fix shape
already identified: extend `_resolved_by_cites` with the same leading-number-
per-segment extraction `check_resolved_by` already has. **Deliberately not
landed this session** — `zero-employee`'s `core.py` was actively being edited
by the v0.4.4 release stream when this was found, and landing a second
concurrent edit risked a collision. `core.py` is quiet now; this is the
cleanest next act for whoever picks up zero-employee tool work. No SOW filed
yet for this — the peer's own workaround (primary ruling gets the citation,
secondary cites the primary via `requested_by`) is filed and working, so
nothing is currently broken, just unfixed.

## 7 — SPARRING SEATING: WHAT THIS SESSION LEARNED AND CORRECTED LIVE

Early this session, asked whether Sparring should be one seat per org or one
per project, I answered "org-wide, one seat" — **that answer was incomplete**,
based only on one org-scope framing document. The sibling org (`profrodai/org`)
had already ruled the opposite explicitly (`RULING-039`, 2026-08-07,
operator-authored): **one Sparring per PROJECT**, adopted specifically because
a single org-wide seat stopped scaling once a second project existed.
`zeroemployeeorg`'s own filing pattern already leaned the same way in practice.
Corrected live, in-session, once two real per-project Sparring tmux sessions
(`ducktypersparring`, `profrodsparring`) appeared and made the discrepancy
obvious. **If a successor session gets asked this again: the answer is one
Sparring per project, not one per org** — and the one genuinely open sub-
question (raised independently by both this org's Sparring and profrodai's
RULING-039, never formally closed here) is who cosigns an ORG-scope ruling when
Sparring is seated per-project. `ducktyper`'s own Sparring filed a reasoned lean
(option (a), the "center-of-gravity" project's seat cosigns org-scope acts) —
not yet ratified by any Master ruling. Worth closing if it comes up again.

## 8 — HOW TO VERIFY THIS HANDOVER RATHER THAN TRUST IT

Per §3's own discipline, applied to this document: don't take this SOW's word
for anything load-bearing. `zeo --triage .` in `org` for the current open-
question list (will differ from §4 by the time you read it if anyone's landed
a ruling since — other sessions are or were active tonight, including the
quackverse handover named in §1). `curl https://pypi.org/pypi/zero-employee/json`
for the real live version, not this document's claim of `0.4.4`. `ruling/
RULING-339-*.md` for the `.master-scratch/` reasoning in full, not this
summary. `git log --oneline` in each of the three repos named in §1 for the
exact commit sequence.

## Channel audit

All rulings, releases, and decisions this session made are filed in the corpus,
cited above by artifact — none exist only in chat. This handover itself is the
final filing.

- GOVERNANCE Master, 2026-08-21
