---
sow: quackverse-repo-hygiene
project: quackverse
rev: 56
n: 57
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 56
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
author: MASTER (quackverse)
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 5b7bc71e
requested_by: "operator (in-chat, 2026-08-15, no filed artifact — CLAUDE.md s14 / RULING-109 s3: 'provide the dedicated streams with their seed SOWs such that a new session can start them')"
standdown_cause: RELIEVED
standdown_ground: "all six RULING-228 clusters landed and were independently gated by
  Master before merging (quackverse-repo-hygiene-SOW-56); this rev is the index a fresh
  session reads to find, per stream, whether there is live work or nothing to do — it is
  not itself blocked on anything."
next_three_acts:
  - "for the ONE open stream (quackverse-lint-mypy-backlog), read its own SOW-02 (quackverse-lint-mypy-backlog-SOW-02-round1-closeout-round2-seed.md) — that file carries its own next_three_acts, don't re-derive from this index"
  - "for any of the five closed streams, zeo --locate <stream-id> . to confirm this index is still current before trusting it — a closed stream can always get NEW work via a fresh ruling, this index only reflects state as of 2026-08-15"
  - "if starting a brand-new session with no other context, read RULING-228 first (the charter all six streams trace to), then this file, then whichever stream's own chain applies"
done_when: |
  # Index/handover rev — nothing to verify behaviorally. Self-check: the six stream ids
  # named below all resolve via `zeo --locate <id> .` in the org corpus, and the one
  # marked OPEN (lint-mypy-backlog) has a SOW-02 with a non-empty next_three_acts.
---

# SOW — Repo Hygiene — Rev 56 (n:57) — seed index for RULING-228's six streams, so a new session can start any of them cold

**Created:** 2026-08-15 — **Status:** RESTING — **Lifecycle:** HANDOVER — **Supersedes:** Rev 55 (n:56)

> The operator asked for seed SOWs so a new session (no memory of this one) can start any
> of RULING-228's six streams. Five of the six FINISHED their charter this session and are
> at rest — filing a fresh `CLOSEOUT` rev on each would be padding, not signal, when their
> own `SOW-01` already says `status: SHIPPED` and SOW-56 already records the merge. The
> real gap was the one OPEN stream (`quackverse-lint-mypy-backlog`, explicitly multi-round
> per RULING-228 §4), which now has its own `SOW-02` handover with `next_three_acts`. This
> rev is the index: read it first, it tells you which of the two situations you're in for
> any given stream id, and where to go next.

## How to read this if you are a fresh session with zero context

1. Read `RULING-228` (`org/projects/quackverse/ruling/RULING-228-repo-hygiene-splits-into-six-scoped-streams.md`) — it's short, states the operator's original objection, and charters all six streams.
2. Find your stream in the table below.
3. If **CLOSED**: `zeo --locate <stream-id> .` to confirm nothing changed since; if still closed, there is nothing to do under that stream id — new work needs a fresh ruling, not a reflex reopen.
4. If **OPEN**: go straight to that stream's own latest SOW — it carries `next_three_acts`, don't re-derive from this index.

## The six streams

| Stream id | Cluster | State | Chain dir | What happened |
|---|---|---|---|---|
| `quackverse-cli-legacy-retire` | A | **CLOSED** | `sow/cli-legacy-retire/` | 10 `test_cli/*.py` files + `mocks.py` deleted. `quack_core.interfaces.cli.*` confirmed deleted wholesale at `175956c8`, zero current consumer. Merged `4693d40c`. `restaufwand` in SOW-01 names two items explicitly declared NOT this stream's scope (a sibling dead package, a declined smoke-test option) — informational, not open work. |
| `quackverse-contracts-media-fix` | D | **CLOSED** | `sow/contracts-media-fix/` | `SlicedClipData` and siblings confirmed NEVER built (not retired — zero commit ever added the module). Three speculative test classes deleted. Merged `ba0b7416`. `restaufwand: 0`. |
| `quackverse-paths-resolver-fix` | C | **CLOSED, but surfaced real future work for a DIFFERENT stream** | `sow/paths-resolver-fix/` | `PathResolver` re-exported from `quack_core.core.paths` (2-line fix; class was never deleted, just stopped being re-exported after a 2025-04 refactor). Merged `821096ab`. **SOW-01's `restaufwand` names a genuine, substantial RUNTIME (non-collection) API-shape drift across all of `test_paths/`** — tests expect a module-of-free-functions API, source is now a `PathService` class. This is NOT a reason to reopen this stream (its collection-only charter is fully discharged) — it is a lead for a FUTURE, not-yet-chartered ruling if Master decides it's worth a dedicated stream. Read SOW-01 §restaufwand in full before scoping that future work. |
| `quackverse-errors-http-registry-fix` | E | **CLOSED, one small future lead** | `sow/errors-http-registry-fix/` | Three independent single-symbol breaks, each resolved on its own evidence (`global_error_handler`, `new_id`/`stable_hash`, `PluginLoaderProtocol` + a 338-line dead discovery subsystem). Merged `a8a3e53a`. `restaufwand` names one sibling file (`test_registry.py::test_load_integration_module`) hitting the same underlying `IntegrationRegistry` design gap — confirmed pre-existing, not this stream's to fix, a lead for whoever charters that subsystem's design later. |
| `quackverse-lint-mypy-backlog` | F | **OPEN — go to its own SOW-02** | `sow/lint-mypy-backlog/` | Round 1: full ruff/mypy backlog measured and broken down; one safe 5-site mechanical fix shipped. Merged `2866a049`. Explicitly multi-round per RULING-228 §4 — **this is the one stream with live, seeded next work.** See `quackverse-lint-mypy-backlog-SOW-02-round1-closeout-round2-seed.md` for `next_three_acts` and the full carryover map (ANN-family, E501, N999, N803, C901, A002, and the highest-value lead: no `py.typed` marker anywhere in `quack_core`, root-causing 44% of the mypy backlog). |
| `quackverse-fs-internals-fix` | B | **CLOSED** | `sow/fs-internals-fix/` | 3 `test_fs/*.py` files reworked against current `_ops`/`_internal`/`normalize.py` shape. Two small genuinely-lost behaviors found and judged non-load-bearing (a debug log call, one raise-vs-fallback branch) rather than escalated or silently dropped. Merged `5b7bc71e`. `restaufwand: 0` for the chartered scope; SOW-01 separately notes 54 pre-existing `test_service.py`-and-siblings runtime failures, unrelated to this stream, independently re-confirmed by Master as identical before/after this stream's merge. |

## Two things this index deliberately does NOT do

- **Does not re-open any of the five closed streams.** Their `restaufwand` items are real
  and worth acting on, but per this whole session's own repeated discipline (SOW-37
  onward): a stream names what it finds outside its charter, it does not silently absorb
  it. The paths-resolver-fix runtime drift and the registry-design gap are candidates for
  NEW rulings/streams, not reasons to reflexively reopen streams that finished their
  actual charter cleanly.
- **Does not invent a new corpus-wide "seed" or "dispatch" directory convention.** The
  correct mechanism already existed in `authoring/sow-authoring-SKILL.md` (`status: HELD`
  / `lifecycle: HANDOVER`, `next_three_acts`, filed as the next rev in the stream's own
  chain) — this rev and `lint-mypy-backlog`'s SOW-02 use it as documented, nothing novel.

## Channel audit

Every claim above is either restated from `quackverse-repo-hygiene-SOW-56` (already filed,
already independently verified by Master) or freshly stated with its own reasoning. Nothing
stranded in chat.

— MASTER (quackverse), 2026-08-15
