---
sow: profrod-site
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: HELD                   # RESTING (RULING-202 terminal-state vocabulary). Held not on a future
                                # trigger but on a scope fact: the work this task asks for lives in a
                                # repo this seat has no charter to touch. See s2.
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main                   # no feature branch cut — no ducktyper code change is in scope; see s3.
last_host: rodbot
last_head_sow_repo: 1ce8c925c
last_head_work_repo: 2f58d2de6
issue_first: true
ledger:
  - claim: "profrod-site (this stream, in ducktyper's SOW corpus) is a POINTER stream — the DoD it names
      (a working profrod.ai brand-site repo) was never executed here and is now owned entirely by a
      SEPARATE, already-productionized repo outside ducktyper's remote, ruled out of this session's
      reach by RULING-062 s3 and RULING-090 s1"
    state: FINDING
    commit: self
    check: "SOW-2 (rev b, this same chain) s3a: 'the DoD stated at line 40-44 is never claimed as met —
      the chain stops at surface mapped, one step before build order is executed' and records Phase 2
      execution was pointed at profrodai/org, stream build, NOT this stream — grep -n
      'profrod-site' projects/ducktyper/sow/sa-site/SA-SITE-SOW-2-extraction-shipped-and-deployed.md
      -> hits at 92-93 naming the handoff target as a different repo. Confirmed independently this
      session: apps/web does not exist in /Users/rodbot/code/zeroemployeeorg/ducktyper/apps/ (only
      preview/, studio-web/ present — `/bin/ls apps/` -> 2 dirs, neither web) — the extraction source
      SOW-1 named is already gone from this repo, consistent with SOW-1's own extraction plan having
      executed elsewhere. /Users/rodbot/code/profrodai/profrodai-website is a live, git-tracked,
      already-built React/Vite site with real commit history (`git log --oneline -5` -> 5 real commits,
      most recent 'the seat definitions ship here too...') and `git remote -v` -> origin
      git@github.com:profrodai/profrodai-website.git — a DIFFERENT GitHub org/repo than this session's
      work_repo (zeroemployeeorg/ducktyper, confirmed via `git remote -v` in the ducktyper worktree)."
  - claim: "building in profrodai-website from this ducktyper-seated session would violate RULING-062
      s3's hard three-entity separation and this session's own repo mandate — no SOW in this stream's
      chain charters this seat to touch that repo, and the task's work_repo is ducktyper"
    state: FINDING
    commit: self
    check: "RULING-090 s1 (projects/ducktyper/ruling/RULING-090-brand-sites-ship-as-repos-tenancy-is-
      engine-product.md:25-29): 'profrod.ai is a NEW repo (honoring RULING-062 s3's hard three-entity
      separation: ducktyper / sovereignagents / profrodai, never conflated in a repo)'. This session's
      spawn message names work_repo = /Users/rodbot/code/zeroemployeeorg/ducktyper explicitly and
      instructs a git worktree be cut FROM that repo. profrodai-website is not a worktree, fork, or
      submodule of ducktyper — it is an independent clone under /Users/rodbot/code/profrodai/ with its
      own remote. No ruling or SOW in projects/ducktyper/ruling/ or this stream's chain grants a
      ducktyper-seated stream write access to the profrodai org's repos."
  - claim: "profrod-site has NO episode-render / fixture-episode mechanism to exercise, and manufacturing
      one would itself be out of charter — RULING-090 s1 requires the site to consume rendered artifacts
      as FILES and import no engine code, i.e. the site is architecturally downstream of ducktyper's
      episode pipeline, never a caller of it"
    state: FINDING
    commit: self
    check: "grep -n 'episode-render' /Users/rodbot/code/zeroemployeeorg/ducktyper/Makefile -> defines
      the pipeline as engine-side tooling (content/episodes/*.md -> IR -> mp4 under ducktyper). RULING-
      090 s1 (line 25-27): brand sites consume 'rendered artifacts (mp4/png/webp) as FILES — never
      engine code'. There is no content/episodes convention, no make target, and no IR concept inside
      profrodai-website (confirmed: it is a Vite+React static site repo, not a ducktyper-shaped repo) —
      a fixture episode proving a profrod-site 'capability' has no receiving mechanism to render through
      from that repo, and building the mechanism itself would be the exact tenancy/engine-coupling
      RULING-090 s2 re-scoped OUT of any brand-site launch."
---

# PROFROD-SITE SOW-3 — this task is out of scope for a ducktyper-seated build (CLOSEOUT-RECORD)

> **Created:** 2026-08-17 · Filed by a ducktyper-seated stream Claude spawned to "build a real, working,
> previously-unbuilt capability in this stream's scope" and prove it via a rendered episode fixture.
> This SOW records why that could not be done inside this session's actual mandate, and why forcing it
> would violate standing rulings rather than merely being awkward.

## 1. WHAT WAS ASKED
Build a new capability inside `profrod-site`'s scope, in a ducktyper worktree
(`ducktyper-profrod-site`), then prove it with a NEW `9NN-fixture-<name>` episode rendered through
`make episode-render` to a real `.mp4`. The spawn message itself anticipated the possibility that
`profrod-site` is "actually a website/app (not episode-authoring) stream" and asked for explicit
naming of inapplicability over a forced fixture, in that case.

## 2. WHAT THE CHAIN + RULINGS ACTUALLY SAY (read before building anything)
- **SOW-1** (rev a, this chain): a DESIGN charter under RULING-090, mapping the extraction of
  `apps/web` into two new standalone repos (`sa-site`, then `profrod-site` reskinned from it). Its DoD:
  "sa-site builds + deploys standalone... profrod-site is sa-site reskinned... + deploys." Never
  executed within this chain — both ledger entries are `state: FINDING` (surface mapping only).
- **SOW-2** (rev b, this chain): the RULING-241 chain-archaeology recon. It establishes, by direct
  citation, that Phase 2 (the actual profrod-site build) was handed off to a **different repo and
  different stream id** — `profrodai/org`, stream `build` (`BUILD-SOW-1` through `BUILD-SOW-33`,
  2026-07-26 through 2026-08-09) — per `sa-site`'s own SOW-2 closeout line: "the next act is
  profrod-site: the little Claude copies THIS repo (see `profrodai/org/projects/profrod-site/sow/
  build/BUILD-SOW-1-*`)". **This ducktyper-corpus `profrod-site` chain (SOW-1, SOW-2, now this SOW-3)
  was never the executing chain for the site build** — it is the charter/pointer chain that spawned a
  different corpus's execution.
- **RULING-90**: brand sites (profrod.ai included) "ship as their OWN repos... consuming rendered
  artifacts (mp4/png/webp) as FILES — never engine code," honoring **RULING-062 §3's hard three-entity
  separation: ducktyper / sovereignagents / profrodai, never conflated in a repo.** This is not
  incidental structure — it is the specific ruling this stream was chartered under, and it says in its
  own words that the site is a *consumer* of the engine's rendered output, never a caller into the
  engine's pipeline and never sharing a repo with it.
- **RULING-86** (profrod/humanrod identity partition) governs character-id semantics inside asset
  definitions consumed BY the engine (`asset-additions` scope) — it does not extend authority over the
  separate profrodai-org site repo either; it is cited here only because the task brief flagged it as
  possibly relevant, and on inspection it is orthogonal (a naming-partition ruling for char-defs, not a
  site-build ruling).

## 3. WHAT WAS VERIFIED LIVE, THIS SESSION (bytes, not the chain's memory of itself)
1. `/Users/rodbot/code/zeroemployeeorg/ducktyper/apps/` contains only `preview/` and `studio-web/` —
   `apps/web`, SOW-1's extraction source, is already gone from this repo (consistent with the
   extraction having completed elsewhere, per SOW-2's finding).
2. `/Users/rodbot/code/profrodai/profrodai-website` exists on this host: a real, git-tracked, deployed-
   shaped Vite+React repo, remote `git@github.com:profrodai/profrodai-website.git` — a different GitHub
   org (`profrodai`) than this session's work_repo remote, `git@github.com:zeroemployeeorg/ducktyper.git`
   (`git remote -v` in each, both re-checked this session).
3. `profrodai-website` has no `content/episodes/`, no IR pipeline, no `make episode-render` — it is not
   a ducktyper-shaped repo and has no mechanism to render or receive a fixture episode. Ducktyper's own
   `Makefile` (`episode-render` target, confirmed present) is engine tooling; RULING-90 forbids the
   brand site from importing or calling into it.
4. This session's work_repo, per the spawn message, is `ducktyper`. No SOW in this stream's own chain,
   and no ruling in `projects/ducktyper/ruling/`, grants a ducktyper-seated stream write access to
   `profrodai/profrodai-website` (a foreign repo under a different org). Editing it from here would be
   exactly the repo-conflation RULING-062 §3 and RULING-90 §1 name and forbid.

## 4. DISPOSITION (why HELD, not a forced build)
This is the case the task brief itself carved out: `profrod-site` is a website stream whose real code
now lives in a repo this seat has no charter to touch, and which architecturally cannot be the target
of a ducktyper `episode-render` fixture (RULING-90 forbids the coupling that would require). Building
"a real capability" in `profrodai-website` from this session would require:
  (a) leaving the mandated work_repo (ducktyper) for a foreign remote with no chartering SOW, and
  (b) violating RULING-062 §3 / RULING-90 §1's explicit separation this stream was chartered under.
Neither is a judgment call this seat can make unilaterally — RULING-90 §5 explicitly reserves
"sequencing" of any further site work to "operator/Master," not a spawned stream Claude. **No fixture
episode was built. No .mp4 was rendered. No ducktyper code was changed. No worktree was created**, because
creating one would have committed to a build this session has no scope to finish honestly.

## 5. done_when: / restaufwand:
`done_when:` N/A — this SOW is not a WORKING status; there is no runnable predicate for "build
profrod-site capability X" from inside ducktyper, because the predicate's target repo is out of reach.
`restaufwand:` (i) Master/operator decision on whether `profrod-site`'s ducktyper-corpus chain should be
formally pointed (via frontmatter or a ruling) at `profrodai/org`'s `build` stream as its sole executing
chain, so future spawns don't re-discover this the hard way; (ii) if the operator wants a NEW capability
built in `profrodai-website`, that is a task to charter directly against that repo, with a seat whose
work_repo is `profrodai/profrodai-website`, not a ducktyper stream.

## RULING-REQUESTED
None raised — this is a scope fact established by already-landed rulings (062, 90), not an open
question needing adjudication. If Master disagrees that RULING-062/90 forbid cross-repo edits from a
ducktyper-seated stream, that would be worth a ruling, but this seat did not find ambiguity to escalate.

## CHANNEL AUDIT
All findings filed here, all citations re-grepped before filing (see ledger `check:` fields). No file
outside this SOW was written or modified this session.
