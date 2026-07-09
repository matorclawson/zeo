> **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY ARCH-SEP-Decision-Doc-Rev2.md`
> _(§13 dated status header — backfilled 2026-07-09 per CLAUDE.md Rev 6; source of Created: (git-add). Header-only: content below is unchanged from the original.)_

# ARCH-SEP Decision Doc — Rev1 **SKELETON** (evidence-wired, findings PENDING)

> **STATUS: NOT THE DELIVERABLE.** This is the pre-wired frame for
> `ARCH-SEP-Decision-Doc-Rev1.md`. Every verdict below is a *slot* keyed to a
> recon section (Q#) and a *decision rule*. It is filled only from
> `arch-sep-recon-v1.sh` output run against the live worktree. Nothing here is a
> finding; per charter, findings come from bytes, not from the charter's prose.
>
> **Why it exists as a skeleton:** ARCH-SEP Claude booted (§0/§1) and proved the
> `sovereignagents` repo is not reachable from its container (no worktree, no
> `.git`, empty uploads). Producing the current-state map, mount verdict, or
> surface rec now would violate §DoD ("all on verified bytes") and §3
> ("Unread = UNKNOWN"). This frame + the instrument is the honest deliverable
> until bytes arrive. → **ESCALATE (§7): missing prerequisite = the repo.**

---

## Part 1 — Current-state map  *(fed by Q0, Q1, Q2, Q3, Q4)*
Four sub-maps, each a table of `claim → file:line evidence`:
- **Ingestion** ← Q1.1–1.3. Fill: content source path(s); compiled at build vs read at runtime.
- **Render-path fs assumptions** ← Q2.1–2.2. Fill: every non-`SA_MEDIA_ROOT` absolute/repo-relative path in the render/make path.
- **Brand boundary** ← Q3.1–3.2. Fill: `@sa/brand-descriptor` dep set + its importers.
- **Dependency-law edges** ← Q4.1–4.3. Fill: every `engine → brand` and `engine → content` import, each with `file:line`.

## Part 2 — Mount-boundary verdict (THE load-bearing output)  *(fed by Q1+Q2+Q3+Q4)*
Answers Master's Docker reframe: *where must mount-boundaries sit so a later git-split is invisible to the deployed system?*
- **Decision rule:** the mount boundary must fall on every seam where a Part-1 edge currently crosses engine↔brand or engine↔content. A clean container boundary is achievable **IFF** Q1.3 shows content is *runtime-read* (not build-baked) **AND** Q2.2 finds no repo-relative render paths beyond `SA_MEDIA_ROOT` **AND** Q4 finds zero `engine → {brand,content}` import edges.
- **CONFIRMED** (Docker gives 3-repo runtime from the monorepo today) iff all three hold. **REFUTED / conditional** otherwise → list each failing condition as a now-constraint the sprint must fix before the boundary is drawable.

## Part 3 — Topologies A/B/C(/D) with tradeoffs  *(shapes fixed by charter; verdicts fed by Part 1–2)*
Axes (columns): access control · deploy complexity · contributor ergonomics · release-cadence independence · reversibility.

| Topology | Access-control | Deploy | Ergonomics | Cadence | Reversibility | **Viable iff…** |
|---|---|---|---|---|---|---|
| **A** 3 git repos | strong IP line | — | intern still faces GitHub | — | — | Q3 shows brand mount-clean; Q4 zero engine→content |
| **B** engine private + non-git content surface | strongest for non-tech | more pipeline parts | best for "barely emails" | — | — | Q5 shows a runtime-mountable content path |
| **C** hybrid by contributor | per-class surfaces | — | best overall fit | — | — | B's condition + a git content repo for Jens-class |
| **D** (recon-discovered) | — | — | — | — | — | only if bytes reveal a shape A–C miss |

Fill each `—` from evidence; do not pre-rank. Note the assumption-delta (§3): "add a second contributor class" is a promote-to-first-class decision, not glue — flag it as Master's ruling if the bytes force it.

## Part 4 — Non-git content-surface recommendation  *(fed by Q5)*
Candidates: web form · headless CMS · Ghost (roadmap) · watched cloud folder (Dropbox/S3).
- **Decision rule:** recommend the surface the *current* pipeline most cheaply supports at runtime — i.e. the one whose pickup mechanism Q5.1/Q5.2 shows already exists or is nearest. Explicitly answer: **is the D2-B distribution watcher the same mechanism as a content-ingestion watcher, or two?** (Q5.2). Score every candidate against the "barely sends emails" bar.

## Part 5 — Phased plan  *(fed by Part 2 verdict)*
- **Safe/valuable NOW:** whatever the mount verdict says can be drawn without a git-split (draw container mount-boundaries in the right place in the monorepo).
- **Behind the ratchet:** the actual git-repo extraction (separate chartered stream; this recon does not extract).
- **Build split-compatibly NOW:** D2-B and Wave-1 (see Part 6).
- **Overlap note:** MH manifest-hygiene is a shared prerequisite of the split (charter Q4) — record, don't fix (§7 circle-of-control).

## Part 6 — What D2-B and Wave-1 MUST assume (so they aren't rebuilt)  *(fed by Part 2)*
Explicit constraint list, e.g. "content lives at mount `X`, not repo path `Y`"; "engine container reads brand as mounted validated descriptor, never imports it"; "render resolves media only via `SA_MEDIA_ROOT`." Each item traces to a Part-2 boundary. **Does NOT gate** D3/profrod, D1, or Issue #1 (charter).

---
*Revision note (Rev1 skeleton): initial evidence-wired frame. Rev1 proper is
produced by pasting `arch-sep-recon-v1.sh` output back; each slot fills from its
keyed Q#. If a slot cannot fill from bytes, it becomes an explicit
`human_needed: insufficient_spec` line (§6), never a guessed verdict.*
