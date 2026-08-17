---
sow: sa-site
project: ducktyper
rev: d
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 3
status: HELD                   # RESTING (RULING-202 terminal-state vocabulary). Held not on a future
                                # trigger but on a scope fact: the real site already lives in a
                                # separate, already-shipped repo this seat has no charter to touch. s2.
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main                   # no feature branch cut, no worktree created — no ducktyper code change
                                # is in scope; see s3.
last_host: rodbot
last_head_sow_repo: 70e28154a03f8f56d90b18ed8f738b7704ae3bd3
last_head_work_repo: 2f58d2de6c4ea06d18f2d402b462c8ffdd034bed
issue_first: true
ledger:
  - claim: "sa-site (this stream, in ducktyper's SOW corpus) is a CHARTER/CLOSEOUT chain, not an
      executing chain — the DoD it names (a standalone, engine-free sovereignagents.co brand-site
      repo) was already built, gated, and deployed OUTSIDE ducktyper, in a repo this ducktyper-seated
      session has no work_repo mandate to touch"
    state: FINDING
    commit: self
    check: "SA-SITE-SOW-2-extraction-shipped-and-deployed.md (rev b, this chain) ledger lines 22-41:
      state SHIPPED, work_repo sa-site, grounded in real commit shas (2871293, c904aea, 7ba13a1).
      SA-SITE-SOW-3-archaeology-recon.md (rev c, RULING-241 tier-2 pass, this same chain) s0 lines
      51-57: confirms 'work_repo: sa-site is a real, DISTINCT repo (not the ducktyper engine repo):
      local checkout at /Users/rodbot/code/zeroemployeeorg/sa-site, origin = git@github.com:
      sovereignagents/sa-site.git' and that all three cited commit shas resolve as real ancestors of
      that repo's own origin/main. Re-verified independently this session (below, s3) rather than
      trusted from the chain's memory of itself."
  - claim: "building inside sovereignagents/sa-site from this ducktyper-seated session would violate
      RULING-062 s3's hard three-entity separation and this session's own repo mandate — no SOW in
      this chain charters this seat to touch that repo, and the task's work_repo is ducktyper"
    state: FINDING
    commit: self
    check: "RULING-090 (projects/ducktyper/ruling/RULING-090-brand-sites-ship-as-repos-tenancy-is-
      engine-product.md) s1.1: 'Brand sites ship as their OWN repos, now, reskinned from apps/web,
      consuming rendered artifacts (mp4/png/webp) as FILES — never engine code... sovereignagents
      likewise is/becomes its own brand-site repo. Neither is a tenant in the Directive-4 descriptor
      sense.' RULING-062 (RULING-062-moat-restatement-and-three-entity-separation.md) s3: 'ducktyper
      the engine separates HARD from sovereignagents the brand and from profrodai the owning identity
      - three entities, three boundaries, never conflated in a repo a package a descriptor or a
      document.' This session's spawn message names work repo = /Users/rodbot/code/zeroemployeeorg/
      ducktyper explicitly, with a worktree to be cut FROM that repo IF real ducktyper-repo work is
      found. sa-site (checked out at /Users/rodbot/code/zeroemployeeorg/sa-site) is not a worktree,
      fork, or submodule of ducktyper — it is an independent clone with its own remote,
      git@github.com:sovereignagents/sa-site.git, confirmed distinct from ducktyper's own
      git@github.com:zeroemployeeorg/ducktyper.git. No ruling or SOW in projects/ducktyper/ruling/
      or this stream's chain grants a ducktyper-seated stream write access to the sovereignagents
      org's repos."
  - claim: "sa-site has no episode-render / fixture-episode mechanism to exercise from this seat, and
      manufacturing one here would itself be the exact coupling RULING-090 re-scoped OUT of any
      brand-site launch — the site is architecturally a CONSUMER of ducktyper's rendered artifacts,
      never a caller into or host of ducktyper's pipeline"
    state: FINDING
    commit: self
    check: "grep -n 'episode-render' /Users/rodbot/code/zeroemployeeorg/ducktyper/Makefile -> defines
      the pipeline as engine-side tooling (content/episodes/*.md -> IR -> mp4, output under ducktyper /
      /Users/rodbot/Documents/SA_Media/renders/episodes/). RULING-090 s1.1 (lines 25-27): brand sites
      consume 'rendered artifacts (mp4/png/webp) as FILES — never engine code.' sa-site's own
      Makefile (verified this session, s3 below) has boundary/lint/build/deploy targets and NO
      content/episodes convention, no IR concept, no episode-render target — a fixture episode
      proving a sa-site 'capability' has no receiving mechanism to render through from that repo, and
      building the mechanism itself would recreate the exact tenancy/engine-coupling RULING-090 s2
      re-scoped to a future ducktyper ENGINE-PRODUCT roadmap item, not a launch-gating brand-site
      task."
---

# SA-SITE SOW-4 — this task is out of scope for a ducktyper-seated build (CLOSEOUT-RECORD)

> **Created:** 2026-08-17 · Filed by a ducktyper-seated stream Claude spawned to find and build a
> real, previously-unbuilt capability in `sa-site`'s scope, proved via a NEW `9NN-fixture-<name>`
> episode rendered through `make episode-render` to a real `.mp4`. The spawn message itself
> anticipated this exact outcome — noting a sibling stream, `profrod-site`, had already found its
> real site build lived in a separate GitHub org entirely — and asked that this stream check
> carefully before assuming there was ducktyper-repo work to build, rather than force an
> architecturally-forbidden change into ducktyper. This SOW records that check and its result.

## 1. WHAT WAS ASKED
Build a new capability inside `sa-site`'s scope, in an isolated ducktyper worktree
(`ducktyper-sa-site`), then prove it with a rendered fixture episode. Fall back to a plain
out-of-scope finding, without forcing unrelated ducktyper work, if `sa-site`'s real build turns out
to live outside this repo — exactly as `profrod-site` (`PROFROD-SITE-SOW-3-out-of-scope-for-a-
ducktyper-seated-build.md`) already found for its own stream.

## 2. WHAT THE CHAIN + RULINGS ALREADY SAY (read in full, oldest first, before touching anything)
- **SOW-1** (rev a, `SA-SITE-SOW-1-extract-apps-web-standalone.md`, 2026-07-26): a DESIGN charter
  under `RULING-090 s4`, scoping the extraction of `worktrees/assets/apps/web` (Vite+React+SWC) into
  a **fresh standalone repo** `/Users/riverar/repos/profrodai/sovereignagents/sa-site` — explicitly
  NOT a ducktyper subtree. Three severances named (content, brand carve, asset carve); the gate:
  standalone build green, an engine-import grep at 0 hits, an operator eye-verdict, and a live Vercel
  deploy. `WHAT THIS DOES NOT DO` (s4) is explicit: "Does NOT touch the engine."
- **SOW-2** (rev b, `SA-SITE-SOW-2-extraction-shipped-and-deployed.md`, same day): CLOSEOUT-RECORD,
  `status: SHIPPED`. All four gate items claimed met and grounded in real commit shas in the
  standalone repo (`2871293`, `c904aea`, `7ba13a1`), culminating in a clean `make verify-full` and a
  live deploy at sovereignagents.co. Its own resume pointer (s E) hands the NEXT act — the
  profrod-site reskin — to a **different stream, in a different corpus** (`profrodai/org/projects/
  profrod-site/sow/build/BUILD-SOW-1-*`), confirming this chain's job (charter + closeout of the
  sa-site extraction) was already complete and the execution target was never ducktyper's own repo.
- **SOW-3** (rev c, `SA-SITE-SOW-3-archaeology-recon.md`, 2026-08-16): a RULING-241 tier-2 archaeology
  pass, RECON-ONLY (no stub, no status change). Independently re-verifies `work_repo: sa-site` as a
  real, distinct repo — local checkout, `origin = git@github.com:sovereignagents/sa-site.git`, all
  three cited commit shas resolving as real ancestors of that repo's own `origin/main`. Flags (not
  rules on) one dropped item — the original `apps/web`'s deletion from the ducktyper monorepo was
  never decided — and three un-escalated carry-forward items (Vercel push-to-deploy auth, brand/asset
  dirs as copies not a shared package, bundle code-splitting). None of these are "build a new
  capability" work; they are either already-resolved-elsewhere or explicitly deferred-pending-
  operator/Master sequencing, never opened as a ruling-request (`--inbox sa-site` confirms 0 open, 0
  answered-by-ruling across the whole chain).
- **RULING-90** (`RULING-090-brand-sites-ship-as-repos-tenancy-is-engine-product.md`) s1.1: brand
  sites, sovereignagents named explicitly, "ship as their OWN repos, now... consuming rendered
  artifacts (mp4/png/webp) as FILES — never engine code," honoring **RULING-062 s3's hard three-entity
  separation: ducktyper / sovereignagents / profrodai, never conflated in a repo.** This is the
  ruling this stream was chartered under (SOW-1's own header cites it), and it says in its own words
  that the site is a *consumer* of the engine's rendered output, never a caller into the engine's
  pipeline and never sharing a repo with it.
- **RULING-62** (`RULING-062-moat-restatement-and-three-entity-separation.md`) s3: the three entities
  — ducktyper (engine, no brand code), **sovereignagents (the brand / tenant #1, "consumes a pinned
  engine version, owns nothing of the engine's mechanism")**, profrodai (owning identity) — "never
  conflated in a repo a package a descriptor or a document." s3(ii) ARTIFACTS: "engine repo / tenant
  repo / owner-level material live in separate trees." This is not incidental structure for sa-site —
  sovereignagents IS tenant #1 named explicitly in the ruling's own text.

## 3. WHAT WAS VERIFIED LIVE, THIS SESSION (bytes, not the chain's memory of itself)
1. `/Users/rodbot/code/zeroemployeeorg/sa-site` exists on this host: a real, git-tracked, deployed-
   shaped repo. `git remote -v` -> `origin git@github.com:sovereignagents/sa-site.git` — a **different
   GitHub org** (`sovereignagents`) than this session's work_repo remote (`zeroemployeeorg/ducktyper`,
   re-checked in the ducktyper worktree this session). `git log --oneline -5` shows real, substantive
   commits culminating in its own `.claude/agents` seat config (`98adec0`, `4fd29db`) layered on top of
   the extraction/gate commits SOW-2's ledger cites (`7ba13a1`, `95c4913`, `c904aea`) — i.e. the repo
   has kept receiving real work past this ducktyper chain's own closeout, entirely on its own remote.
   `git status` in that checkout: on `main`, up to date with `origin/main`, clean apart from local
   `.claude/settings.json` and an untracked `.agents/` dir — not this session's concern.
2. `sa-site` has its own Makefile with `check-boundary` / `verify` / `verify-full` / `deploy*` targets
   (per SOW-2's own ledger, re-confirmed present in the checkout) and **no** `content/episodes/`
   convention, no IR pipeline, no `episode-render` target — it is not a ducktyper-shaped repo and has
   no mechanism to render or receive a fixture episode. Ducktyper's own `Makefile` `episode-render`
   target (confirmed present) is engine tooling; RULING-90 forbids the brand site from importing or
   calling into it, and forbids ducktyper from hosting the site's code.
3. `apps/web`, SOW-1's original extraction source, no longer exists inside ducktyper's own tree
   (`worktrees/assets/apps/web` — the path SOW-1 named — is absent; ducktyper's `apps/` today holds
   only unrelated app dirs), consistent with the extraction having completed and the site's
   continuing life being entirely in the separate `sa-site` repo, not here.
4. This session's work_repo, per the spawn message, is `ducktyper`. No SOW in this stream's own
   chain, and no ruling in `projects/ducktyper/ruling/`, grants a ducktyper-seated stream write
   access to `sovereignagents/sa-site` (a foreign repo under a different org). Editing it from here
   would be exactly the repo-conflation RULING-062 s3 and RULING-90 s1 name and forbid.

## 4. DISPOSITION (why HELD, not a forced build)
This is the case the task brief itself anticipated, correctly: `sa-site` is a website stream whose
real, live code is already built, gated, and deployed in a repo this seat has no charter to touch,
and which architecturally cannot be the target of a ducktyper `episode-render` fixture (RULING-90
forbids the coupling that would require, in both directions — the site may not import the engine,
and the engine's corpus does not host the site). Building "a real capability" in `sovereignagents/
sa-site` from this session would require:
  (a) leaving the mandated work_repo (ducktyper) for a foreign remote with no chartering SOW, and
  (b) violating RULING-062 s3 / RULING-90 s1's explicit separation this stream was chartered under.
Neither is a judgment call this seat can make unilaterally — RULING-90 s5 explicitly reserves further
site-work sequencing to "operator/Master," not a spawned stream Claude. **No fixture episode was
built. No .mp4 was rendered. No ducktyper code was changed. No worktree was created**, because
creating one would have committed to a build this session has no scope to finish honestly — there is
no genuine, previously-unbuilt ducktyper-repo gap in this stream's scope to build.

This mirrors `profrod-site`'s own finding (`PROFROD-SITE-SOW-3-out-of-scope-for-a-ducktyper-seated-
build.md`) exactly in shape: both brand-site streams' real execution happened in a separate org/repo
under RULING-90/RULING-62, and both ducktyper-corpus chains are charter/closeout pointers, not
executing chains.

## 5. done_when: / restaufwand:
`done_when:` N/A — this SOW is not a WORKING status; there is no runnable predicate for "build a
sa-site capability" from inside ducktyper, because the predicate's target repo is out of reach.
`restaufwand:` (i) Master/operator decision on whether `sa-site`'s ducktyper-corpus chain should be
formally pointed (via frontmatter or a ruling) at the `sovereignagents/sa-site` repo as its sole
executing home, so future spawns don't re-discover this the hard way — `profrod-site` has the
identical open item; (ii) the three un-escalated SOW-3 carry-forward items (Vercel push-to-deploy
auth, brand/asset dirs as copies, bundle code-splitting) remain live but belong to a session seated
in `sa-site` itself, not ducktyper; (iii) the still-undecided `apps/web`-deletion-from-ducktyper
question SOW-3 flagged (SOW-1 s4) remains open and un-ruled — worth a ruling-request if anyone wants
that repo's dead extraction source cleaned up, but it is a repo-hygiene question, not a capability
build, and this seat found nothing in ducktyper's current `apps/` tree to even delete (s3.3 above).

## RULING-REQUESTED
None raised — this is a scope fact established by already-landed rulings (062, 90), consistent with
the sibling `profrod-site` finding. If Master disagrees that RULING-062/90 forbid cross-repo edits
from a ducktyper-seated stream, that would be worth a ruling, but this seat did not find ambiguity to
escalate.

## CHANNEL AUDIT
All findings filed here, all citations re-grepped/re-verified live this session (see ledger `check:`
fields and s3 above). No file outside this SOW was written or modified this session. No worktree was
created; no branch was cut.
