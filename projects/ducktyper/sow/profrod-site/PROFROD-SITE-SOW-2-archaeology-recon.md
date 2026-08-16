---
sow: profrod-site
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 6d7535a
last_head_work_repo: 6d7535a
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'sa-site-precondition-is-MET' /Users/rodbot/code/profrodai/org/projects/profrod-site/sow/build/BUILD-SOW-1-reskin-sa-site-into-profrod-site.md → hit"
---

# PROFROD-SITE SOW-2 — chain archaeology RECON (RULING-241)

> **Created:** 2026-08-16 · **Status:** FINDING (read-only recon; this stream shows `status: DESIGN`
> on the board and is NOT closed by this filing — see NOTE below). This is a RULING-241
> chain-archaeology pass, not a design decision. It records what the chain contains and cites
> live bytes. It does not judge, does not fix, does not change SOW-1's status.

## NOTE — VARIANT HANDLING (board says DESIGN, still WORKING)
`zeo --locate profrod-site` at filing time: `latest PROFROD-SITE-SOW-1-charter-extract-and-reskin.md,
n:1 rev:a status:DESIGN`. Per the archaeology dispatch for this stream, no CLOSEOUT/HELD/BLOCKED/STALE
stub is filed and SOW-1's status is untouched. This RECON is the entire deliverable.

## 0. CHAIN CENSUS
1 file in `projects/ducktyper/sow/profrod-site/`: `PROFROD-SITE-SOW-1-charter-extract-and-reskin.md`
(102 lines, read to EOF). Birth: commit `1c8fc51` 2026-07-26 ("file PROFROD-SITE SOW-1 charter extract
apps web to sa-site standalone then reskin to profrod-site deploy both to vercel"), at the pre-restructure
path (content-identical move at `9ea53bc` 2026-08-02, "restructure sovereignagents org under projects/" —
confirmed via `git log --follow`, no intervening content commit). `zeo --inbox profrod-site`: 0 open,
0 answered-by-ruling, 0 resolved, 0 by-supersession — nothing outstanding was ever filed against this
chain. `learnings/profrod-site/` does not exist in this repo.

## 3a. DoD as first stated vs. what the (only) rev claims
DoD, SOW-1:40-44: "sa-site builds + deploys standalone (zero @sa/engine deps); profrod-site is sa-site
reskinned (copy/tokens/Mator->ProfRod) + deploys." This is the ONLY rev in this chain — there is no later
rev to compare against. The ledger (SOW-1:22-29) carries exactly two claims, both `state: FINDING`,
neither a `SHIPPED` build/deploy claim: `extraction-surface-is-three-couplings-all-mapped` and
`brand-barrel-drags-engine-so-carve-the-files-not-the-package`. **Within this chain, the DoD stated at
line 40-44 is never claimed as met — the chain stops at "surface mapped," one step before "build order"
(§3, SOW-1:66-86) is executed.**

Cross-chain fact (not this stream, cited for context only): the SIBLING stream `sa-site` in the same
project (`projects/ducktyper/sow/sa-site/`, same repo) carries the OTHER HALF of this charter's Phase 1
and reached `status: SHIPPED` at its SOW-2 (`zeo --locate sa-site` → `latest SA-SITE-SOW-2-
extraction-shipped-and-deployed.md, n:2 rev:b status:SHIPPED`). That file states the handoff explicitly,
outside this stream's own chain: `projects/ducktyper/sow/sa-site/SA-SITE-SOW-2-extraction-shipped-and-
deployed.md:92-93` — "sa-site is DONE. The next act is profrod-site: the little Claude copies THIS repo
(see `profrodai/org/projects/profrod-site/sow/build/BUILD-SOW-1-*`)". So Phase 2 execution was pointed at
a DIFFERENT repo entirely (`profrodai/org`, remote `git@github.com:profrodai/org.git`), under project
`profrod-site` but stream **`build`**, not this stream (`profrod-site` in `ducktyper`). That corpus
(`profrodai/org/projects/profrod-site/sow/build/`) holds 33 files, BUILD-SOW-1 through BUILD-SOW-33,
first dated 2026-07-26, most recent 2026-08-09, its own ledger citing `sa-site-precondition-is-MET`
(BUILD-SOW-1 ledger, verified: `grep -n 'sa-site-precondition-is-MET' profrodai/org/projects/profrod-site/
sow/build/BUILD-SOW-1-reskin-sa-site-into-profrod-site.md` → hit). **That chain is out of this stream's
scope (different repo, different stream id, different board) and is not archaeology'd here — recorded
only as the fact that explains why THIS chain never advanced past SOW-1.**

## 3b. Dropped ideas (raised in a rev, absent from later revs)
N/A — single-rev chain, nothing to diff against. No claim in SOW-1 is contradicted or dropped within
this chain's own bytes.

## 3c. Claims asserted without a check
None at `state: SHIPPED` — the chain never reaches SHIPPED. Both ledger claims are `state: FINDING` with
non-empty `check:` fields (SOW-1:25, SOW-1:29) describing byte counts and import grep results (e.g. "70
src imports", "169 .md", "0 src hits" for dead aliases). **These checks are NOT independently re-runnable
from this session**: their source path, `/Users/riverar/repos/profrodai/sovereignagents/worktrees/assets/
apps/web`, is on a different host/user (`last_host: ENG-UK-0006`, SOW-1:17) not mounted here. Flagged as
`PRESENT_BEHAVIOR_UNVERIFIED` from this vantage point only — not a defect in the SOW's own keystone
compliance (the check field is populated and descriptive, per schema), just unverifiable by this
fact-finder without that host.

## 3d. Open questions answered in prose
None found. Grepped the full file for `?`, `whether`, `TBD`, `unclear`, `unknown` — one hit, and it is
NOT answered in prose (see 3e).

## 3e. Blocked / held / deferred items, and ruling status
One explicit deferral, SOW-1:83-85: "PHASE 3 — ducktyper stays engine: apps/web is now extracted; whether
to DELETE apps/web from the monorepo is a SEPARATE ruling (do not delete source in this stream without
operator ok — the sites are copies; removing the origin is a distinct act)." `zeo --inbox profrod-site`
shows 0 open and 0 answered-by-ruling — no ruling on the apps/web deletion question has landed in a form
this inbox tool attributes to this stream. Whether it was settled elsewhere (e.g. inside the `sa-site` or
`profrodai/org` chains) was not checked — out of this stream's scope per the archaeology dispatch.

Also recorded as a structural (not content) finding: SOW-1's own frontmatter (`sow_repo:
sovereignagents/org`, SOW-1:12) predates the 2026-08-02 `projects/` restructure and the repo's current
name (`zeroemployeeorg/org` on this host, confirmed via `git remote -v`); this is the ordinary staleness
of an unedited historical frontmatter block, not a chain defect — recorded per §13, not corrected (never
edit another rev's file).

## SELF-CHECK (citations re-grepped before filing)
- SOW-1:25,29 ledger checks — read directly, present. VERIFIED.
- SOW-1:40-44 DoD text — read directly, present. VERIFIED.
- SOW-1:83-85 Phase 3 deferral — read directly, present. VERIFIED.
- `SA-SITE-SOW-2...md:92-93` handoff line — `grep -n "profrod-site" projects/ducktyper/sow/sa-site/
  SA-SITE-SOW-2-extraction-shipped-and-deployed.md` → hit at line 92-93. VERIFIED.
- `BUILD-SOW-1...md` ledger claim `sa-site-precondition-is-MET-copy-it-do-not-re-extract` —
  `grep -n 'sa-site-precondition-is-MET' /Users/rodbot/code/profrodai/org/projects/profrod-site/sow/build/
  BUILD-SOW-1-reskin-sa-site-into-profrod-site.md` → hit. VERIFIED.
- `zeo --inbox profrod-site` — 0/0/0/0, re-run, unchanged. VERIFIED.
