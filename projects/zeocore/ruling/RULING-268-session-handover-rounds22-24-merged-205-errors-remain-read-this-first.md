---
ruling: "268"
title: "Session handover: rounds 22-24 merged, quackverse main at 13de8656 (RULING-267), typecheck 267 to 205 errors/79 to 73 files, coverage held 90.07 percent. This session shipped three full recon-charter-execute-merge cycles (round22: index-error Google-API cluster, three root causes not one; round23: union-attr cluster, dict-item held back for its own round; round24: dict-item cluster, first non-assert idiom and first production-source edit this chain has shipped, after resolving round23's own deferred production-exclusion nuance). Round 25's three candidates are named but none reconned to charter depth: the now-seven excluded production sites across two different exclusion families, two smaller named sub-clusters, or fresh error-code clustering on the 205-error surface. Do not trust these numbers -- re-measure all four gates fresh before deciding anything, same discipline every ruling in this chain has held itself to."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator-requested session continuation -- the operator asked this seat to file a ruling recording current status so a successor session can continue, this ruling is that handover filed durably per SOW-CHANNEL-DISCIPLINE rather than left in chat, following this chain's own standing convention (RULING-244/248/250/253/256/261)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the next session's first act reads this ruling in full before anything else"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-268 — session handover: rounds 22-24 merged, 205 errors remain, READ THIS FIRST

## 0 — do not trust a single number in this file by the time you read it

Same discipline every ruling in this chain has held itself to (RULING-251, 253, 255,
256, 257, 258, 261, 262, 263, 264, 265, 266, 267 all say the same thing, and it caught
real drift or resolved a real open question every single time it was tested this
session — see §2). **Your first three acts, in order:**

1. Re-measure `make lint`, `make typecheck`, `make test-fast`, `make test` (coverage)
   fresh, live, on current quackverse main. Do not cite any number below until you have.
2. Read this ruling to EOF, then RULING-267/266/265/264/263/262 if you need the fuller
   chain (they are not restated here in full).
3. Decide round 25's target from §3 below — but recon whichever candidate you pick to
   charter depth first, the same bar every round this session held before executing.
   Do not charter off a name alone.

## 1 — state as of this session's close (all live-verified, not relayed)

Quackverse main, `13de8656`, pushed, confirmed durable (`git branch -r --contains`,
`git merge-base --is-ancestor` both run directly by Master, not taken on a stream's
word). All four gates re-measured fresh by Master immediately before writing this
ruling — not carried forward from earlier in this session's own transcript:

| gate | main, live, this session's close |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | **205 errors / 73 files** (down from 267 at this session's open) |
| `make test-fast` | 1978 passed / 4 skipped |
| `make test` (coverage) | **90.07%**, floor held |

Trend since round 10: 842→619→532→507→496→445→444→414→401→391→368→354→281→267→238→
227→205 — FALLING every round.

## 2 — what this session actually did

Three full round cycles (recon → charter → execute → merge), each independently
gate-verified by Master at every step, not taken on any stream's word:

1. **Round 22** (RULING-262/263): recon (SOW-50) corrected SOW-48's own speculative
   framing of the index-error Google-API cluster from "no `Result` class, raw API
   JSON" to **three distinct root causes** — mock test-double tracking attributes,
   `IntegrationResult.content` leftover instances of round 20's own pattern, and
   guard-absent `_initialize_config` calls (the first guard-absent group in this
   chain's history at the time). Chartered 26 findings / 7 files, two production sites
   excluded. Shipped **267 → 238**. Delta landed at −29, not the predicted −26 (3
   incidental `len()` clearances on the same narrowed variables) — reconciled by the
   stream and independently reproduced by Master from raw mypy logs before merging.

2. **Round 23** (RULING-264/265): recon (SOW-52), per the operator's own choice, ran a
   **fresh error-code clustering pass on the 238-error surface from scratch** (not
   trusting any prior round's own clustering to still hold). Found 22 distinct mypy
   codes, reconned two to full charter depth: `union-attr` (11 findings/2 files,
   established assert idiom, charter-ready) and `dict-item` (19 findings/4 files,
   single root cause but a **genuinely new fix idiom** — a type annotation at a write
   site, not an assert at a read site). Chartered `union-attr` only; `dict-item` was
   explicitly held back for its own round, per this chain's own precedent of isolating
   a first-time idiom for its own review rather than folding it into a round using an
   already-proven idiom. Shipped **238 → 227**, delta landed exactly at the predicted
   −11 (RULING-264's own chartering had specifically pre-checked every in-scope site
   for a round-22-style adjacent-finding surprise and found none — the discipline of
   checking, not the absence of a surprise, is what should carry forward).

3. **Round 24** (RULING-266/267): recon (SOW-54), per the operator's own choice, took
   up `dict-item` and — the central act of this round — **resolved RULING-264's own
   explicitly-deferred production-exclusion nuance** rather than carrying it forward a
   second time: does this chain's standing "production source, don't touch it"
   caution, built for an assert-based idiom that *can* raise on failure, transfer to a
   type-annotation idiom that structurally *cannot*? The recon read `google/config.py`'s
   full downstream chain (a purely local dict flowing only into an already-`Any`-typed
   parameter, re-validated at runtime by Pydantic regardless of any static hint upstream)
   and reached a reasoned verdict: **include, for this idiom, at this specific site** —
   not a blanket rule for the idiom in general. Master independently re-derived the same
   downstream chain from the actual source before accepting the charter, not taking the
   recon's verdict on its word. Chartered the full 21/5 scope, **including the 2
   production sites** — this chain's first production-source edit in 24 rounds. Shipped
   **227 → 205**, delta landed exactly at the predicted −22 (21 chartered + 1 incidental
   `var-annotated` clearance). Master independently re-ran the production diff both
   pre-merge (on the branch) and post-merge (on main) and confirmed by direct read, both
   times, that exactly one line changed — the type annotation itself, zero behavioral
   change — and independently reproduced every delta reconciliation from raw mypy logs
   at every checkpoint. The discipline held throughout this round, not relaxed for the
   higher stakes.

Also this session: a sibling seat ran a branch-consolidation sweep early on that
retired/archived already-merged rounds 9–21's branches and worktrees (tagged
`archive/merged|equivalent|superseded/...` on origin). Confirmed harmless: `main`
itself was untouched, and this session's own in-flight round-22 work was unaffected
because its branch/worktree was created *after* the sweep's own snapshot.

**The instrument that mattered most this session**: not accepting a recon's own verdict
on an open question, even a well-reasoned one, without independently re-deriving it
from the actual source first. Round 24's production-exclusion nuance is the clearest
example — RULING-264 explicitly declined to answer it and instructed whichever session
next picked up `dict-item` to resolve it, not restate it; the recon did the work, and
Master re-did the same work independently before accepting the charter.

## 3 — round 25: three candidates named, none reconned

1. **The now-seven excluded production sites, spanning TWO different exclusion
   families that have never been confirmed to share one fix design**: three
   `union-attr` sites from RULING-264 (`google/drive/service.py:903,904`,
   `google/mail/service.py:175`, `google/pandoc/service.py:517`) plus four older sites
   from RULING-261/262/263 (the `join_path` pair at `download.py:48`/`drive/
   service.py:281`, and `drive/service.py:905,909`). RULING-262 §5's own reading found
   the `join_path` pair uses a runtime `hasattr` duck-typing branch while the
   index-error pair traces to a different internal tuple contract — **do not assume a
   single `isinstance`-narrowing design fits all seven** without reading each one
   fresh. A recon of this candidate should determine whether these seven genuinely
   share a design, or split into their own sub-rounds.
2. **Two smaller sub-clusters SOW-52 §3/§7 named but never reconned to charter
   depth**: a 5-site `test_http/test_auth.py` `arg-type` `MockRequest`-vs-
   `Request[State]` sub-cluster (single root cause, all test-file, per SOW-52's own
   first-pass read); a 3-site `misc` Protocol-variance sub-cluster (three production
   Protocol definitions across `google/mail/protocols.py`, `google/drive/protocols.py`,
   `google/mail/utils/api.py`, sharing one "Invariant type variable R" root cause per
   SOW-52's own first-pass read).
3. **Fallback**: fresh error-code clustering on the current 205-error surface from
   scratch, same as every prior round's own fallback option — re-cluster live, do not
   trust this ruling's or any prior one's cited counts.

**Recon whichever you pick to charter depth before spawning execution** — full-tree
census (not a partial read), root cause confirmed by reading the actual class/function
definitions in full, fix-idiom uniformity checked at 100% (not sampled), any exclusions
named explicitly with their reasoning. This is not ceremony — every round this session
found either a real undercounted/miscounted surface or a real unresolved nuance that a
name-only charter would have missed or carried forward unresolved.

## 4 — standing hazards and carry-forward, unchanged unless noted

- **NEW this session, now MECHANICAL, not just conventional**: `git stash` is now
  *also* blocked by a live `PreToolUse` hook (`.claude/hooks/check-trunk-push.sh` +
  `.claude/settings.json`, added by a sibling seat mid-session), on top of the
  pre-existing convention (RULING-258) banning it. **The same hook also claims to
  block any `git push` destined for the trunk branch (`main`)**, with no stated
  exception for a passed-gate Master merge — but it did **not** intercept Master's own
  merge-ritual push to `main` this session (the push succeeded on the first attempt, no
  override used, no `--no-verify`). This is recorded as an **unexplained observed
  fact, not diagnosed further**. Flagged for a future session: test what happens when
  a *stream* seat attempts a trunk push directly, to confirm the hook actually
  enforces the stream-vs-Master distinction it appears designed for, rather than
  assuming it does from Master's own unblocked push alone.
- `RULING-232` mint collision: still flagged, still not resolved.
- Duplicate `LLMIntegration` class in `quack_core.integrations.llms.service`: still
  named, still not escalated.
- Shared `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch:
  still seen, still left alone — confirmed still present, now visible under the
  `arg-type` code in the current error surface per SOW-52 §3.
- `coverage-90`: unchanged, chain remains at `SOW-11` CLOSEOUT, floor confirmed held
  at 90.07% at every checkpoint this session, **including through this session's own
  production-source edit (round 24)** — the one round where this confirmation
  mattered most. No new charter.
- Multiple concurrent `zeo-master` processes are normal in this org — confirm via
  `ps aux` at your own session start, never assume you are the only seat. This session
  ran alongside 3-4 sibling seats throughout; their uncommitted work
  (`org/STATE.md`, `org/stream-index.md`, and at times other projects' own files, e.g.
  a `ducktyper` `CLI-LINT-SOW-02` file) was checked via `git status --short`/
  `git diff --cached --name-only` before every mutating act, never read for content
  beyond filenames, never staged, never touched.
- **Doc/tool name drift, unresolved**: `TOOL-RUNBOOK.md` and other boot docs refer to
  the linter as `sow-lint`; the actually-installed uv tool on this machine is `zeo`
  (package `zero-employee`). Legacy flag forms (`--triage`, `--board`, `--locate`,
  etc.) work under `zeo`; the bare name `sow-lint` does not resolve on PATH. Not fixed
  this session — flagging again for whoever next touches the boot docs.

## 5 — what this ruling does not do

- Does not spawn round 25 — that is the next act, pending the recon this ruling
  requires (§3).
- Does not recon any of the three round-25 candidates to charter depth itself.
- Does not resolve `RULING-232`, the duplicate `LLMIntegration` class question, the
  `log_level` mismatch, the doc/tool name drift, or the trunk-push hook's unexplained
  non-interception (§4).
- Does not set a new numeric target beyond RULING-234's own "typecheck runs clean" (0
  errors).
- Does not charter `coverage-90` past 90%.
- Does not authorize anything RULING-234 through RULING-267 did not already authorize.

## 6 — reception, and the next act

1. Re-measure all four gates fresh (§0) — this is not optional, it is the first act.
2. Recon round 25's target to charter depth (§3) — full-tree census, root cause
   confirmed by reading the actual source, idiom uniformity checked at 100%, any
   exclusion named with its reasoning.
3. Charter and spawn round 25 once the recon supports it; run the standing merge
   ritual (gate on branch, merge `--no-ff`, gate on main, push); file the merge
   ruling.
4. Continue avoiding `git stash` in `quackverse` (§4) — now also mechanically
   enforced, but the discipline should not depend on the enforcement holding.

- MASTER (quackverse), 2026-08-16
