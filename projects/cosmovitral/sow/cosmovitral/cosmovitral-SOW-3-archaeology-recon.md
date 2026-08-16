---
sow: cosmovitral
project: cosmovitral
rev: a
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 8b0f0b3
last_head_work_repo: 8b0f0b3
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Document status:' projects/cosmovitral/sow/cosmovitral/cosmovitral-SOW-2-v2.md → hit at line 6; grep -n 'FRAGMENT' projects/cosmovitral/sow/cosmovitral/cosmovitral-SOW-1-addendum-newspaper-sowv2-recipe-reconciliation.md → hit at line 3"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
---

# RECON — cosmovitral chain archaeology (RULING-241)

**Chain read: 2 files, 1410 lines total, both to EOF this session.** No frontmatter in either
file — pre-schema. Genre-first (RULING-098): both bodies record work-state (a platform design
SOW and a reconciliation addendum), so both ARE SOWs and are cited identically to schema-era
files.

**Birth order.** `git log --diff-filter=A --follow` returns the identical single commit,
`9afe567` (2026-07-09, "adding sows for d1, arch-sep, tasks, cosmovitral and the claude.md
files"), for BOTH files — git offers no sub-commit ordering here. Content resolves the tie:
`cosmovitral-SOW-1-addendum-newspaper-sowv2-recipe-reconciliation.md` (32 lines, hereafter
SOW-1) explicitly treats `cosmovitral-SOW-2-v2.md` (1378 lines, hereafter SOW-2-v2) as "the
earlier 'Newspaper SOW v2'" (SOW-1:3) and reconciles against it. So despite the SOW-1/SOW-2
filename numbers implying SOW-1 came first, the content places SOW-2-v2 first and SOW-1
second — filenames lie about order exactly as the method warns; birth order taken from content,
not number.

**Inbox / diary.** `zeo --inbox cosmovitral`: 0 open, 0 answered-by-ruling, 0 resolved, 0
by-supersession — no ruling was ever requested or landed for this stream. `learnings/cosmovitral/`
does not exist on disk (checked, absent — this recon's diary companion creates it).

## 3a. DoD as first stated, and what the last rev claims

- SOW-2-v2 states its own document status as **"Draft v2 for review"** (SOW-2-v2:6) — never
  advanced past draft anywhere in this chain. DoD per its executive summary: build "a
  Spanish-language (es-MX) regional news publication" as a Ghost(Pro) theme + editorial
  platform for an Estado-de-México regional newspaper (the Cosmovitral namesake — the
  building is in Toluca), "not a WordPress blog with editorial styling, but a publication that
  reads as serious local media in 2026" (SOW-2-v2:12); realistic effort "7-10 weeks of
  dedicated developer time" (SOW-2-v2:22).
- SOW-1, the chain's last word, does not advance the DoD toward done — it is explicitly
  **"partial reconciliation from a FRAGMENT"** (SOW-1:3) and closes on an open-items list
  "needing the FULL v2 document" (SOW-1:29-32), including "True merge → Newspaper SOW v3" and
  "the handover date (still the missing input that sizes urgency)" (SOW-1:32). The chain ends
  there — no SOW-3 (pre-schema numbering) was ever filed, no v3 merge exists, no ruling was
  requested.
- **Contradiction found.** SOW-1's stated blocker — needing "the complete v2 document" (SOW-1:3,
  parenthetical: "visible: out-of-scope list, §21 risk table, changelog" only) — does not hold
  against the file sitting beside it: `cosmovitral-SOW-2-v2.md`, read to EOF this session,
  carries all 21 numbered sections (§0 through §21) plus the changelog, 1378 lines, no
  truncation, no elision markers. Whatever fragment SOW-1's author actually saw, the complete
  document was present in this same directory at the same commit (`9afe567`) SOW-1 itself was
  added in. SOW-1's own blocking premise is falsified by the file beside it.

## 3b. Ideas raised then dropped (grepped absent from every later rev)

Only 2 files exist and the chain terminates at SOW-1, so "dropped" here means: raised once and
never resurfacing in the one file that follows it, or (for SOW-2-v2's own internal open list)
never resolved because no later rev exists.

- SOW-2-v2's own changelog (SOW-2-v2:1378) states it superseded an unrecovered v1: "wallpaper
  promoted from §3.5.bis to §3.8," LFDA legal framework "fixed" in §10.2, model-string pinning
  "fixed" in §8.4, PDF storage longevity "fixed" in §3.6, mobile sticky banner UX "fixed" in
  §3.7. **v1 itself is not in this chain or this repo** — `grep -rl` for `cosmovitral` v1-style
  filenames under `projects/cosmovitral/` finds only these two files. What v1 said before these
  fixes is unrecoverable from disk; only the changelog's self-report exists as ground.
- SOW-2-v2 §19 "Open decisions & inputs needed before Phase 0" (SOW-2-v2:1305-1337) lists 25
  items (13 editorial/brand decisions, 12 developer inputs) gating Phase 0. None are grepped as
  resolved anywhere in SOW-1 — checked each item's keyword against SOW-1's 32 lines; the one
  near-hit ("counsel," SOW-1:27, "Portable legal posture") addresses only SOW-1's own legal
  framing for a different property, not SOW-2-v2 item 22's counsel-contact input. All 25 remain
  open at chain's end.
- SOW-1's own two inline **"Ruling:"** statements (SOW-1:23, SOW-1:26) are self-declared by the
  filing stream, not cited to a Master ruling: neither carries a `RULING-NNN` reference, and
  `zeo --inbox cosmovitral` confirms no ruling was ever requested or landed for this stream.
  Asserted, not sourced — carried forward on the stub for a later Master pass to ratify or
  reverse formally.

## 3c. Claims asserted without a check

- SOW-1:6 ("Convergence validation") asserts as fact that "An independent Claude, working the
  newspaper in depth across two SOW revisions, also chose Ghost, hit the predicted
  no-custom-fields ceiling (its §3.1), and... independently reinvented three of our doctrines" —
  no file, commit, or SOW path is cited for that "independent Claude['s]" work.
  `find /Users/rodbot/code/zeroemployeeorg/org/projects -type d -iname "*newspaper*"` returns
  nothing — no such stream dir exists in this corpus as of this read. Unverifiable against
  anything on disk here.
- SOW-1:3 cites `Publishing-Stack-Decision-Record-Ghost.md` as the document this addendum
  "extends." `grep -rl "Publishing-Stack-Decision-Record-Ghost" /Users/rodbot/code/zeroemployeeorg/org`
  returns only SOW-1 itself — the cited document does not exist anywhere in this corpus.
  Unresolvable citation.
- SOW-2-v2's effort estimates ("7-10 weeks," per-Phase day counts in §17) and KPI targets
  (§12.3) are forward-looking design estimates, not shipped claims — flagged for completeness,
  not as a schema violation: this is a pre-schema, pre-ledger design document, and there is no
  `state: SHIPPED` anywhere in the chain to hold to the keystone rule.

## 3d. Open questions answered in prose

- SOW-1:23 — "the newspaper's share images are scoped as a consumer of the tweet-card/`@sa/image`
  pipeline — one build, not two" — answered inline as a "Ruling," not routed through Master.
- SOW-1:26 — "v2's simple worker proceeds as designed... registered as a future QuackTool
  convergence" — same pattern, answered inline as a "Ruling."

Both are prose-level decisions inside a stream's own filing rather than a filed
`RULING-REQUESTED` status plus a Master citation — see 3b and the diary entry filed alongside
this recon (`learnings/cosmovitral/2026-08-16-cosmovitral.md`).

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- SOW-1:29-32 defers "True merge → Newspaper SOW v3" and names two blockers: the complete v2
  document (already falsified as an active blocker, see 3a) and "the handover date (still the
  missing input that sizes urgency)" (SOW-1:32) — a business input never supplied anywhere in
  this chain.
- SOW-2-v2 §19 (SOW-2-v2:1305-1337) names 25 further inputs/decisions gating Phase 0 — none
  resolved in-chain.
- No ruling was ever requested for this stream: `zeo --inbox cosmovitral` reports 0 open / 0
  answered / 0 resolved / 0 by-supersession. `zeo --triage .` renders cosmovitral as
  `pre-schema   cosmovitral/cosmovitral  (2 files)` — DARK, exactly as RULING-241 s1.0's
  worklist states.
