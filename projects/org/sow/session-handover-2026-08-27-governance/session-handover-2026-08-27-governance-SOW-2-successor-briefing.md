---
sow: session-handover-2026-08-27-governance
project: org
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-27
updated: 2026-08-27
supersedes: 1
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: master/durability-tripwire-20260827
last_host: matormini
last_head_sow_repo: fcc563e7
last_head_work_repo: fcc563e7
issue_first: true
requested_by: "operator, live in-session 2026-08-27: we need to restart your session,
  provide a sow for your successor such that it can continue"
resolved_by: null
done_when: "N/A - this filing's own job is to be the successor's entry point."
restaufwand: 3
next_three_acts:
  - "MERGE ORG PR #68. It carries the ruling-request, the Sparring cosign, and
     RULING-391. It is the scope record the Principal REQUIRED before implementation
     may begin. Until it lands, the decision exists only on a branch."
  - "WAIT on zero-employee PR #30, then implement. RULING-391 §7 rules that
     implementation does not begin until #30 lands on zero-employee main. Do not
     branch from its draft head. If #30 stalls, the sequencing returns to the
     Principal - it is not yours to resolve by holding it."
  - "Rule Q1 (org branch-protection reviewer count and include-administrators),
     named for a SIXTH session and still the operator's own call. Q5
     (information-display-props, five sub-asks) has never been ruled at all."
ledger:
  - claim: org-branch-tree-cleaned-and-every-local-commit-made-durable
    state: SHIPPED
    commit: 1b9b9a43
    check: "for b in $(git branch --format='%(refname:short)'); do git branch -r --contains $(git rev-parse $b) >/dev/null || echo STRANDED $b; done -> expect no output"
    gate: "sow-lint --commit-check-corpus ."
  - claim: twenty-two-commits-found-stranded-on-no-remote-and-rescued
    state: SHIPPED
    commit: 91e0656f
    check: "org PR #60 (3 commits), PR #67 (14, five stranded), plus 9 branches/17 commits pushed by hand; all re-verified reachable from LIVE remote tips after fetch --prune"
    gate: "sow-lint --commit-check-corpus ."
  - claim: ruling-391-filed-with-sparring-cosign-and-principal-decision
    state: SHIPPED
    commit: fcc563e7
    check: "sow-lint ruling/RULING-391-*.md -> 1 passed 0 failed; cosign at 15a8a8f9 verified present on origin/master/durability-tripwire-20260827"
    gate: "sow-lint --commit-check-corpus ."
  - claim: my-own-durability-verification-method-was-weaker-than-i-claimed
    state: FINDING
    commit: fcc563e7
    check: "git fetch --prune removed 2 stale tracking refs from the working set; the 22 SAFE verdicts held only because those commits were independently on live tips, not because branch -r --contains after a plain fetch is sound"
    gate: "none — a FINDING records an observation; no gate contract applies. Evidence is the check itself."
  - claim: three-mechanical-gaps-found-in-the-currency-enforcement-layer
    state: FINDING
    commit: fcc563e7
    check: "genre sparring-cosign has no grader (8 files entered ungraded in one merge); BOOT-SUBAGENT.md matcher false-negative plus a Rev-13-calibrated tripwire that can never fire; no stranded-work detection anywhere"
    gate: "none — a FINDING records an observation; no gate contract applies. Evidence is the check itself."
---

# Session handover 2026-08-27 (governance) — successor briefing

**Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** `HANDOVER`

Supersedes SOW-1, which covers the first half of this session (tree cleanup, four
undelivered rulings, the foreign-repo finding). **Read SOW-1 first; this is the tail.**

## 0 — THE ONE THING THAT MATTERS MOST

**Org PR #68 is not merged.** It carries the ruling-request, the Sparring cosign, and
RULING-391. The Principal explicitly required PR #68 to record the scope **before**
implementation. Until it lands, a ratified, Principal-approved decision exists only on a
branch — which is, with some irony, the exact failure mode the ruling it carries exists to
prevent. **Merge it first.**

Branch: `master/durability-tripwire-20260827`, head `fcc563e7`, pushed and durable.

## 1 — STATE, VERIFIED

- `org` `main` at `1b9b9a43`+ (moves fast, multi-seat — read it, never assume).
- **Every local branch tip in `org` is on a remote.** Verified by `branch -r --contains`
  after `fetch --prune`, cross-checked against `ls-remote` live tips.
- Org PRs merged this session: **#58, #60, #61, #63, #67**. **#66 closed** as
  already-delivered (byte-identical, verified per path). Open: **#68 only**.
- `sovereign-agent`: 9 v0.3 PRs closed against `2026-08-25-main-is-the-1x-line.md`;
  15 branches archived; `main` unchanged at `bc05fd80`; **0 open PRs**.
- Corpus gate green throughout: 335 rulings, 1892 SOWs, 0 collisions.

## 2 — THE DECISION YOU ARE INHERITING

RULING-391 is **ACTIVE, `authority: principal`**, cosigned. Read it in full before touching
the implementation. The three things most likely to trip you:

1. **It is Go Unit 2C, NOT Python.** The request proposed `core.py`/`cli.py`/`hooks.py`;
   the Principal **overrode** that. Sparring's advisory had said Python was fine under
   RULING-379 §2 — the divergence is recorded in §5 deliberately. Do not "correct" the
   ruling back toward the cosign; the Principal's call governs.
2. **§7 blocks you.** `internal/governance/` exists only on **draft PR #30**. Implementation
   waits for it to land on `zero-employee` `main`. Do not branch from a draft head —
   Sparring's coordination note is explicit that entangled heads kill exact-head review.
3. **Acceptance is mutation-checked both directions**, plus deleted remote branches, stale
   tracking refs, multiple remotes, unreachable commits, inspection failure, and the PR #66
   concurrent-rescue scenario. A test that asserts the function runs satisfies none of it.

## 3 — WHAT I GOT WRONG, SO YOU DON'T INHERIT IT AS TRUE

Recorded because the pattern matters more than the instances.

- **I quoted "~16,600 additions"** for the sovereign-agent v0.3 chain. Each PR measured
  against its own base, and the bases were each other. Truth: seven of nine were
  `ahead_by=0`. Corrected unprompted, but only after it reached the operator.
- **I reported a green corpus gate from a mid-merge tree** with an unresolved conflict.
  It looked green because green was its shape. Caught only because the ruling count read
  332 when it should have read 335.
- **My holding-1 argument was half-wrong.** I claimed RULING-324 §2's precedence decides
  it; §2 is *measured beats inferred*, and both facts here are measured. Sparring supplied
  the correct combinatorial ground. The holding survived; my reasoning did not.
- **My own durability method was weak.** `branch -r --contains` after a plain `fetch`;
  a `--prune` later removed 2 stale tracking refs. The verdicts held by luck of those
  commits, not by soundness. This is now §3 of the ruling.

**The shape, four times: a number or a signal read off an axis that did not measure the
claimed property.** Distrust your own integers hardest when they are convenient.

## 4 — OPEN, NOT MINE TO CLOSE

- **Q1** — org branch protection: required-reviewer count, include-administrators.
  Sixth session. Textual, one decision. *(Note: this same protection correctly refused a
  direct push from this seat — it is live, not theoretical.)*
- **Q5** — `information-display-props`, five sub-asks, never ruled. Three textual, two
  need operator eyes.
- **`genre: sparring-cosign` has NO GRADER.** 8 Sparring verdicts entered the corpus
  ungraded in a single merge today. Needs a charter.
- **`roles/BOOT-SUBAGENT.md`** — both currency alarms off: the linter's matcher rejects its
  `GEMINI.md / CLAUDE.md` header form, and its own tripwire is calibrated to Rev 13 so it
  can never fire. The matcher bug silently exempts *any* doc using that form, so this is
  likely not the only one. The boot doc every stream seat reads. Needs a charter.
- **RULING-324 amendment** naming the operator-directed exception to never-auto-delete,
  which this seat relied on to archive a `rescue/*` branch.

## 5 — HOW THIS SEAT OPERATED (keep or discard deliberately)

- Trunk is protected: PR + a `zeo` status check. A direct push is refused. That is
  RULING-347 working; do not try to route around it.
- Seats commit to a **local shared `main`** in this repo. It happened four times today.
  Run a drift check (`git rev-list --count origin/main..main`) before you start and before
  you stop, until RULING-391's tripwire exists.
- Address registered seat instances via `zeo relay` / ListAgents; **do not spawn a seat by
  name when an instance is live**. The Sparring cosign came back this way in minutes.
- Master merges; Master does not cosign his own org-scope ruling. That is why RULING-391
  carries a real Sparring cosign and not a self-signature.
