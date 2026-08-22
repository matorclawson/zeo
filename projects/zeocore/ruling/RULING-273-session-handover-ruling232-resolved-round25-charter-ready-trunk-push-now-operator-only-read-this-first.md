---
ruling: "273"
title: "Session handover: RULING-232 mint collision resolved (tombstoned, re-minted RULING-272, citations repointed in org and quackverse), round 25 recon (SOW-56) charter-ready but not yet chartered, and a live-discovered change to trunk-push mechanics -- the guard now explicitly reserves ALL quackverse trunk pushes/merges/rebases-while-on-main to the operator, contradicting this seat's own boot instructions, and one commit (adc26b96) sits on local main unpushed as a result"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator-requested session restart mid-turn -- filed as a durable handover per this org's own standing convention (RULING-244/248/250/253/256/261/268) rather than left in chat"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "acknowledged -- the next session's first act reads this ruling in full before anything else, per RULING-268's own §0 discipline which this ruling continues"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-273 — session handover: RULING-232 resolved, round 25 charter-ready, trunk-push mechanics changed mid-session, READ THIS FIRST

## 0 — do not trust a single number in this file; re-measure before acting

Same standing discipline as every ruling in this chain (RULING-251 through RULING-268 all say
this, and it has caught real drift every time it was tested). **First three acts:**

1. Re-measure `make lint`, `make typecheck`, `make test-fast`, `make test` fresh, live, on
   quackverse main — do not cite any number below until you have.
2. Read this ruling to EOF. Read RULING-271 (org-scope, `sovereignagents/org/ruling/`) and
   RULING-268 (this project) if you need the fuller chain — not restated here in full.
3. **Read `.claude/hooks/check-trunk-guard.sh` in the quackverse repo before attempting ANY
   `git push`, `git merge`, or `git rebase` on this project.** It changed shape mid-session
   (§3 below) and now explicitly blocks something this seat's own boot instructions say Master
   should do directly.

## 1 — state as of this session's interruption (live-verified where marked, not relayed)

Quackverse local `main` HEAD: `adc26b96` (one commit ahead of `origin/main` at `f75d2e6d`,
**NOT YET PUSHED** — see §3, this is not an oversight, it is currently blocked by design).
`sovereignagents/org` main: `35bf44a`, pushed, confirmed durable.

Gates last measured live this session, at quackverse commit `71cdf20e` (before the two commits
named above, both of which are comment-only/non-code and should not perturb these numbers, but
re-verify, don't assume):

| gate | last live measurement this session |
|---|---|
| `make lint` | GREEN, 0 errors (re-confirmed again after both local commits `35bf44a`-equivalent org changes and `adc26b96`) |
| `make typecheck` | **205 errors / 73 files** |
| `make test-fast` | 1978 passed / 4 skipped |
| `make test` (coverage) | **90.07%**, floor held |

Byte-identical to RULING-268's own cited numbers, independently re-derived, not carried
forward on trust — see this ruling's own history for the re-derivation.

## 2 — what this session actually did

1. **Re-measured all four gates fresh** per RULING-268 §0's own instruction — confirmed
   byte-identical to RULING-268's claims. One correction to RULING-268's own record: main HEAD
   had already advanced to `71cdf20e` (a sibling seat's harmless hook-scoping fix) by the time
   this session started reading it.

2. **Reconned round 25** (delegated to a `zeo-stream` seat, filed as SOW-56, independently
   spot-verified by Master including re-reading RULING-262's primary source directly). Finding:
   RULING-268 §3's "seven excluded production sites, two exclusion families" framing was itself
   drifted from its own cited source (RULING-262 §1) — the seven sites actually resolve to
   **five distinct call sites in three fix-idiom families**:
   - **1A** (charter-ready): guard-via-earlier-call trio, 9 findings / 3 files
     (`drive/service.py`'s file-tuple site, `mail/service.py:175`, `pandoc/service.py:517`),
     established `assert X is not None` idiom, production-safe on RULING-264/266 grounds.
     Expected **205 → ~196** if chartered alone.
   - **1B** (needs a live trial before charter): `join_path` duck-typed-ternary coercion pair,
     2 findings / 2 files, a genuinely new idiom, lower risk than 1A but not yet trial-tested.
   - Candidate 2's two sub-clusters, both independently re-verified charter-ready: **2A**
     `MockRequest` cast (5 findings / 1 file, test-only, new `cast()` idiom) and **2B** Protocol
     covariant-`R` (3 findings / 3 files, production, new `covariant=True` idiom,
     variance-safety confirmed by reading every call site).
   - SOW-56's own recommendation: charter **1A alone first**; hold 2A+2B for a follow-up round
     (mirroring this chain's own RULING-264 split precedent); hold 1B pending a trial-and-revert.
   - **Round 25 is NOT yet chartered.** SOW-56 is filed, on main, charter-ready. This is the
     next session's first substantive act after re-measuring gates.

3. **SOW-56 got stuck behind a corpus-wide blocker**, which surfaced and resolved a genuine
   org-scope defect (see §2a below) — this consumed most of the session's remaining time and
   is the reason round 25 itself did not get chartered.

### 2a — the n-collision gate blocker, escalated correctly, resolved by org-scope ruling

A corpus-wide `zeo` pre-commit hook (added by a sibling seat earlier this session) began
hard-blocking **every** commit to `sovereignagents/org`, regardless of staged files, because
two pre-existing SOWs in the unrelated `quackverse-coverage-90` stream both carried `n:10
rev:9`. This seat had operator approval to renumber one of the two files, but before acting,
read `coverage-90` SOW-11 §0 and found a prior Master had *deliberately* left both files
untouched on this org's own append-only-SOW doctrine, already resolving the collision by
convention (mint forward, cite both, don't rewrite history). Recognizing operator approval
does not override a standing doctrine finding, this seat corrected its own initial plan,
declined to renumber, and escalated to the org-scope seat (`zero-employee`) instead of working
around the gate.

**Result: RULING-271** (org-scope, `sovereignagents/org/ruling/RULING-271-...md`) ruled
candidate 3 (fix the gate, not the SOWs): a live SOW whose own `supersedes:` names a colliding
`n` in the same project now reconciles that collision to WARN (visible, non-blocking) instead
of ERROR. Landed in the `zero-employee` uv tool, verified behaviourally against the real
corpus (2 blocking errors before, 0 after), SOW-56 and two other stranded filings landed at
`sovereignagents/org@b5b6db6` once the gate was genuinely fixed.

RULING-271 also assigned this seat a follow-on: **two different ACTIVE rulings both
self-minted `RULING-232`** in `projects/quackverse/ruling/` (the N999 lint-ignore disposition,
and an unrelated repo-hygiene rebase record) — flagged unresolved across **six consecutive
prior handovers** (RULING-248, 250, 251, 256, 261, 266, 267). This seat executed RULING-271
§3's disposition directly:

- Determined mint order by commit timestamp (not filename): the rebase record (`75a517f`,
  01:50:38) is earlier and **keeps `232`**; the N999 disposition (`887ca1e`, 03:43:08) is later.
- **Tombstoned** the N999 file in place (content preserved, append-only, a dated tombstone
  section appended pointing to its new home) rather than deleting or rewriting it.
- **Re-minted** its content verbatim as `RULING-272` (new file, same substance, a provenance
  note at the top explaining the re-mint).
- **RULING-233** cites RULING-232's N999 content substantively seven times (not just the
  collision) — rather than rewrite RULING-233's own historical prose, appended a resolution
  note mapping every `RULING-232` reference in it to `RULING-272`.
- **`quackverse/pyproject.toml`'s own N999/N803 per-file-ignore comments** (the only LIVE,
  behavior-adjacent citations, not just ruling-to-ruling prose) were updated directly to cite
  `RULING-272` — comment-only, zero lint/behavior change, reconfirmed green before and after.
- Committed to `org` at `35bf44a`, pushed, confirmed durable. Gate re-verified: **0
  ruling-number collisions across 210 ruling files** — RULING-232's collision is closed, no
  new collision introduced.
- The `pyproject.toml` fix was committed to `quackverse` local `main` at `adc26b96` — **this
  is the commit currently stuck unpushed, see §3.**

## 3 — trunk-push mechanics changed mid-session; this seat's own boot instructions are now stale

This seat's system prompt says Master should run trunk operations (push/merge/rebase to
`main`) directly, with `--permission-mode acceptEdits`, and that the repo-wide deny list in
`.claude/settings.json` is what makes a STREAM seat unable to push trunk, not Master.

**That is no longer accurate for `quackverse`, as of a sibling seat's commit `f75d2e6d`
("security: extend trunk guard to merge/rebase, same shape as ducktyper/profrod-site") this
session.** `.claude/hooks/check-trunk-guard.sh` (replacing the earlier `check-trunk-push.sh`)
now denies, unconditionally, for ANY seat including Master:

- `git push` whose resolved destination (explicit refspec or current-branch default) is `main`
  in this repo — deny reason, verbatim: *"Trunk landings need the operator's own push."*
- `git merge` or `git rebase` while checked out on `main` in this repo (own-branch
  merge/rebase, or merge/rebase performed from a non-trunk checkout, remains unrestricted).

This seat hit this directly and for real: attempting `git push origin main` on the
`pyproject.toml` citation fix (commit `adc26b96`, comment-only, zero behavioral change, lint
reconfirmed green) was denied with exactly that message. This seat did **not** attempt to
route around it (`--no-verify`, `-C` redirection, rewording) — the hook is explicitly designed
to resist exactly that, and the run-bypassed doctrine in this seat's own system prompt says a
trunk push is one of the small number of acts the mechanism should refuse "without asking
anyone," full stop, regardless of seat.

**What this means for the next session**: `adc26b96` sits on local `main`, one commit ahead of
`origin/main` (`f75d2e6d`), containing only the two-line comment fix described in §2a. It is
NOT pushed. Either:
- The operator pushes it directly (it is trivial, reviewed, gate-green, low-risk — a citation
  fix, nothing else), or
- A future ruling reconciles this seat's system-prompt instruction ("Master pushes trunk
  directly") against the now-live hook's contradicting behavior — that reconciliation is above
  this seat's own authority to self-grant, since the hook is exactly the kind of mechanism the
  doctrine says should not be argued past by the seat it restricts.

**Do not assume this hook's behavior is uniform across projects** — its own comments say it
was extended "same shape as ducktyper/profrod-site," implying other projects' Masters may be
hitting the identical fork. Worth a cross-project note if the next seat has visibility into
those.

## 4 — round 25: still not chartered, charter-ready per SOW-56

See §2 above for the sizing. **Next substantive act, after re-measuring gates and resolving
§3's push question**: charter round 25 per SOW-56's own recommendation (1A alone first,
9 findings / 3 files, expect 205→~196) or a different split if the charter session's own
judgment differs — SOW-56 offers a recommendation, not a mandate. Recon is done; do not re-recon
from scratch, but do re-verify SOW-56's cited gate numbers are still current before chartering,
per this chain's own standing practice (main may have moved further by then).

## 5 — standing hazards and carry-forward, unchanged unless noted

- `git stash` remains both conventionally (RULING-258) and mechanically blocked in `quackverse`
  — confirmed still firing this session, correctly.
- Duplicate `LLMIntegration` class in `quack_core.integrations.llms.service`: still named,
  still not escalated, still open.
- Shared `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int` mismatch: still
  seen, still left alone, visible under `arg-type` in the current error surface.
- `coverage-90`: unchanged, chain remains at SOW-11 CLOSEOUT (now also referenced by RULING-271
  as the doctrine-correct precedent for mint-collision handling). Floor confirmed held at
  90.07% every time measured this session. No new charter.
- Doc/tool name drift (`sow-lint` vs the actually-installed `zeo` binary): still unresolved,
  still flagged, not this session's to fix.
- **NEW org-scope debt named by RULING-271 §5, not this seat's to fix**: detecting two live
  rulings sharing an integer *within a single project scope* (the same class of bug RULING-232
  was) is not yet caught by any automated gate — `check_ruling_corpus` deliberately scopes to
  `scope: org` only, to avoid resurrecting 28 false positives from legitimate cross-project
  number reuse. Recorded as debt, deliberately unchartered by RULING-271. If another
  within-scope ruling collision surfaces before that gap is closed, resolve it the same way
  this session resolved RULING-232 (mint order by commit timestamp, tombstone the later,
  re-mint forward) — do not wait for the gate to catch it.
- Multiple concurrent `zeo-master` processes are normal in this org — confirm via `ps aux` at
  your own session start, 3-4 sibling seats were active throughout this session. Their
  uncommitted files (`org/STATE.md`, `org/stream-index.md`) were checked via `git status
  --short` before every commit, filenames only, never staged, never touched.

## 6 — what this ruling does not do

- Does not push `adc26b96` to `quackverse` `origin/main` — blocked by design, see §3, not this
  seat's to force.
- Does not charter round 25 — SOW-56 is the charter-ready input; chartering is the next
  session's own act.
- Does not resolve the trunk-push-mechanics-vs-boot-instructions contradiction named in §3 —
  names it, does not adjudicate it.
- Does not resolve the duplicate `LLMIntegration` class question or the `log_level` mismatch.
- Does not close RULING-271 §5's named-but-unchartered within-scope ruling-collision gate gap.

## 7 — reception, and the next act

1. Re-measure all four gates fresh (§0) — not optional, first act.
2. Read `.claude/hooks/check-trunk-guard.sh` before any push/merge/rebase attempt on this repo.
3. Resolve or route `adc26b96`'s unpushed state (§3) — operator push, or a ruling reconciling
   the contradiction, whichever the situation calls for by the time you read this.
4. Charter round 25 from SOW-56 (§4) once §3 is clear, or proceed on other quackverse work if
   round 25 is deliberately held back for some reason this ruling doesn't anticipate.
5. Continue avoiding `git stash` in `quackverse` (mechanically enforced, but the discipline
   should not depend on the enforcement holding).

— MASTER (quackverse), 2026-08-16
