---
genre: charter
charter: DS6-03
sow: ds-6
project: governance-layer
seat: TOOLSMITH
created: 2026-08-07
updated: 2026-08-07
supersedes: DS6-CHARTER-02 (QUEUE ORDER ONLY - its bytes stay as history and its seat definition in §0 still governs)
status: ACTIVE
requested_by: intake/2026-08-07-zeo-session-and-digest.md, ruling/RULING-214-requested-by-names-a-moving-target.md
landing_commit: self
schema_rev: 17
done_when: "sow-lint --triage reports 0 rulings whose asking SOW lacks a citing resolved_by; stream-index.md exists and every binds: entry in a post-208 ruling resolves through it; a WORKING status with no done_when FAILS the lint; `zeo --digest` and `zeo --session` both run; session-costs.jsonl carries non-null token figures"
restaufwand: "6 items, one of which (1+3) is a single build. UNMEASURED in hours - the seat states its own estimate in its first SOW rather than inheriting mine"
---
# DS6-CHARTER-03 — the register of ruled-but-unbuilt

## 0 — WHY THIS EXISTS AS BYTES

DS-6 was spawned for this work by a Master's chat message. **Under RULING-206 that message dies
with the spawning seat's context and leaves the executing stream with no charter** — the exact
"intent arrived in chat and died there" failure `intake/README.md` was created to end, one layer
below the operator. This charter is that message made durable. Where it and the spawn message
disagree, **this file wins**; where either disagrees with `sow-lint`, **the tool wins.**

§0 of DS6-CHARTER-02 still defines the seat: TOOLSMITH, files at
`projects/governance-layer/sow/ds-6/`, one chain, builds `sow-lint` and its siblings. You do not
migrate corpora, you do not rule, you never write into a public work repo (RULING-049).

## 1 — THE ORDERING PRINCIPLE

**Ordered by which items are actively producing wrong answers, not by which are newest.** An
instrument that reports closed work as open is worse than an instrument that reports nothing,
because a Master acts on it and wastes a stream's session.

## 2 — THE REGISTER

**ITEM 1 + ITEM 3 ARE ONE BUILD.** Per RULING-214 §5: `<stream>#<n>` is undereferenceable until a
stream id resolves to a path, and `stream-index.md` does not exist on disk. Shipping the
`requested_by` repair without the index mints a citation form nothing can dereference — a new
ghost class created by the ruling meant to end ghosts.

- **(3) `stream-index.md` + the binds lint** — RULING-208, filed and unbuilt. Build the index from
  the frontmatter `sow:` field, **never from the dirname**: `projects/quackverse/sow/repo-hygiene/`
  holds files declaring `sow: quackverse-repo-hygiene`. The divergence is real and is not a defect
  to fix by renaming directories.
- **(1) the `requested_by` work** — per RULING-214 §2 build the *lint* (a ruling whose asking SOW
  lacks a citing `resolved_by` is an ERROR at `--commit-check`, WARN otherwise) and §3 the stable
  `<stream>#<n>` form. **Do not build a second closure mechanism**; RULING-020 §8 says "one
  mechanism" and RULING-214 §4 records the Master draft that violated it. The historic backfill is
  a Master act; four rows are already executed at `edb316f`.
- **(2) RULING-202's fields** — `done_when:` / `restaufwand:` required on any WORKING status, and
  nothing checks. Worse than unenforced: the **CHARTER genre is not graded at all**
  (`ZEO-RELEASE-CHARTER-01` carries neither field and lints as "1 skipped (deliberate)"). Two
  halves: grade the genre, then require the fields. **With tests.**
- **(4) `zeo --digest` and `zeo --session`** — per `intake/2026-08-07-zeo-session-and-digest.md`,
  whose NOT-THIS is the scope fence. `tools/hooks/zeo-digest.sh` already works and is bounded **by
  AUTHORSHIP, not by clock** — a run of commits by one author since the last commit by someone else,
  because `git --since` filters on AUTHOR date and a rebase preserves it while moving the commit.
  **Fold it in; do not rewrite the bounding logic.** For `--session`, the
  tmux → unlock → cd → claude order is load-bearing (`roles/BOOT-MASTER.md`, paid three times on
  2026-08-07).
- **(5) the Stop hook writes nulls** — `tools/hooks/cc-stop.sh` reads `total_cost_usd` and `usage.*`
  off the Stop payload; every row in `session-costs.jsonl` is null. **This is the Master's defect,
  not the stream's.** Remedy proven before charter: the payload carries `transcript_path`, and the
  transcript jsonl carries per-message `message.usage` — one real transcript summed to
  cache_creation 136544, cache_read 3150161, output 19900 across 47 messages. **There is no cost key
  in the transcript**, so log TOKENS as ground truth and make cost a derived figure with a visible,
  dated rate table. Do not write a computed number that reads as measured.
- **(6) two in `tools/doctrine/`** — nine hardcoded `/Users/riverar` paths in
  `scaffold-org-corpus.sh`; and the positional `FILES[4:]` slice, which is in
  `resync-inherited-corpus.sh:110`, **not** in scaffold — I was told scaffold "very likely" carried
  it and **grepping falsified that**. Also `--resync-check` reports CURRENT while a whole genre is
  missing, because it derives files by name and cannot see a directory added after its list was
  written. The fix is directory-aware; it is not another name on the list.

## 3 — WHAT IS OUT OF SCOPE, EXPLICITLY

The classifier and the model question. `qwen3.6:35b` is still downloading and RULING-213 §2's
disposition belongs to archive-arch, which has been relayed at
`ruling/MASTER-RELAY-archive-arch-model-2026-08-07.md`.

## 4 — THE STANDING TERMS

Self-lint before filing — **you own the linter, which is exactly why you are the least-checked
seat.** ESCALATE, never PRUNE; no "v1 for now"; a scope that does not fit emits **SPLIT
RECOMMENDED** with a cut-line and stops. You may commit to `main`; you may not push a trunk.

**Every measurement in this charter is re-runnable and none of it is load-bearing on my word.**
My first ghost count was 51 and was wrong. If a figure here does not reproduce, say so loudly —
that is the highest-value thing this seat can return.

---
## AMENDMENT A1 (2026-08-07, GOVERNANCE Master) — item 2 is bigger than the register said, and item 7

**ITEM 2 SHARPENED, on the operator's word.** The register said `done_when:`/`restaufwand:` are
*unenforced*. **On charters they are UNREACHABLE, which is a different defect.** The CHARTER genre
is not dispatched by the linter at all — **this charter lints as `0 passed · 1 skipped
(deliberate)`**, and it carries both fields. So the fix is ordered:

1. **Dispatch the CHARTER genre.** Until a charter is graded, no field requirement on a charter can
   ever fire, and every charter in the corpus is silently exempt from every rule.
2. **Then** require the two fields on WORKING statuses across genres.

Use this file as the fixture: it is a real charter, carrying both fields, currently ungraded.
**A test that only proves the fields are required will pass while charters stay invisible** — that
is a presence check standing in for a behavioural one (§6), inside the tool that enforces §6.

**ITEM 7 (NEW) — `intake/2026-08-07-stable-artifact-identity.md`, filed by the operator today.**
Not chartered to you yet and **not to be started**; recorded so the register is not read as
complete. Two defects, one intake: **the COUNTER RACES and the NAME MOVES.** Measured twice today —
two Masters minted RULING-214 ninety seconds apart, both having run the RULING-035 §3 pre-mint
check correctly, and the 19-ghost sample split 7 restructure / **11 slug drift** / 1 gone.

**The operator has already fenced the obvious fix and you must read the fence before designing:**
not a hash replacing the integer (227 landed references are immutable under RULING-004, and a human
reads this corpus before any tool does); not a lock or central counter service; not a rename of
anything landed. The offered-not-ruled shape: **the integer stays identity, the slug becomes free
to move, and a collision is made DETECTABLE AND SURVIVABLE rather than prevented** — because a check
that reads disk can never see a concurrent peer.

**This connects directly to your item 1.** RULING-214 §3's `<stream>#<n>` is the SOW-side instance
of exactly that principle: integer identity, mobile slug. **Do not design item 1 in a way that
forecloses item 7** — if `<stream>#<n>` works for SOWs, the ruling-side answer is likely its twin,
and you should say so in your SOW rather than let two seats derive it separately.

## AMENDMENT A2 (2026-08-07) — one operational fact, learned the hard way

**You and I share one git index.** While I staged the RULING-215 renumber you staged `ds-6-SOW-13`
and `cc-stop.sh` into the same index, and a bare `git commit` from either of us would have shipped
the other's work under the wrong message — **c591b46's exact shape, live, today.** §EXPLICIT-PATHSPEC
is not a style rule on this repo right now; it is the only thing keeping our commits separable.
Keep printing `git diff --cached --name-only -- <your paths>` before every commit.

Also: **`git push` is denied to both of us by the mechanism**, and correctly. Do not attempt it,
and do not treat an unpushed commit as lost work — commits are durable locally and the operator
lands them.

---
GOVERNANCE Master, 2026-08-07. Execution model: **AGENT** (RULING-206).
