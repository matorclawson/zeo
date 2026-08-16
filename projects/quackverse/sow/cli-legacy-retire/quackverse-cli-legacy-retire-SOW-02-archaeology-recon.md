---
sow: quackverse-cli-legacy-retire
project: quackverse
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-cli-legacy-retire-SOW-01-genesis-shipped.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: fe6b421
last_head_work_repo: fe6b421
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'DONE_WHEN: PASS' projects/quackverse/sow/cli-legacy-retire/quackverse-cli-legacy-retire-SOW-01-genesis-shipped.md → hit at line 27"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
genre: sow
---

# RECON — quackverse-cli-legacy-retire chain archaeology (RULING-241)

**Chain read: 1 file, 326 lines, to EOF this session.** Schema-era (`schema_rev: 17`
frontmatter present). Board state confirmed going in: `zeo --board` shows
`quackverse-cli-legacy-retire` at rev 1, `SHIPPED`, 2026-08-15 — already board-visible,
NOT dark. This recon does not stub or re-status the chain; it records.

**Birth order.** One file, one commit: `git log --diff-filter=A` on the file returns
`edfc1d1` (2026-08-15) only. No ordering question — genesis and closeout are the same
document (`lifecycle: DECISION-RECORD`, `status: SHIPPED` from rev 1, SOW-01:10-11).

**Inbox / diary.** `zeo --inbox cli-legacy-retire`: 0 open, 0 answered-by-ruling, 0
resolved, 0 by-supersession — no ruling was ever requested or landed for this stream.
`learnings/cli-legacy-retire/` does not exist on disk (checked, absent).

**Live re-verification (beyond the chain's own bytes).** Re-ran the chain's own
`done_when` gate today against the live `quackverse` repo (`/Users/rodbot/code/
zeroemployeeorg/quackverse`, `origin/main`): `pytest quack-core/tests/test_cli
--collect-only -q` → `no tests collected in 0.07s`, zero `ERROR` lines — the DoD still
holds. Independently confirmed `git ls-tree -r origin/main --name-only | grep
tests/test_cli` returns only `__init__.py` — the ten files + `mocks.py` are gone on
`origin/main` today, not merely on the stream's own branch. `git log --oneline
origin/main -- quack-core/tests/test_cli` shows commit `fc5b77bd` ("Retire
quack-core/tests/test_cli...") sitting directly in `main`'s linear history — the
work landed on `main` sometime after this SOW was filed (SOW-01:311 states "Never
touched `main`," which was true of the stream's own session; the subsequent landing
on `main` is Master's later act, not a contradiction of the claim as stated).

## 3a. DoD as first stated, and what the last rev claims

- DoD first stated in `done_when:` (SOW-01:21-28): `pytest quack-core/tests/test_cli
  --collect-only -q`, zero `ERROR` lines, "was 10 at spawn." Same rev is the only rev
  and claims PASS at authoring time (SOW-01:27,29): "PASS on this worktree (exits 0,
  prints PASS)," with the pre-fix baseline "independently re-confirmed" (SOW-01:30-33)
  by re-running collect-only against `origin/main` before the stream's own commit
  landed, rather than trusting RULING-228's own citation of the count.
- Chain's last (only) word closes the loop explicitly: "Chain is CLOSED at genesis —
  no open question, no ruling requested, nothing left for a successor" (SOW-01:320-321).
- Re-verified live today (see above): DoD still holds on current `origin/main`.

## 3b. Ideas raised then dropped (grepped absent from every later rev)

Single-rev chain — nothing to carry forward across revs. Two candidates for "dropped"
were checked; both are explicitly recorded as **declined-with-reasoning**, not silently
dropped:

- **RULING-118's smoke-test floor** (add one file pinning "the module at least
  imports"). Raised and DECLINED in the same rev (SOW-01:51-60, restaufwand; body
  §D, SOW-01:271-279): unlike `test_prompt/`'s one salvaged name
  (`test_strategy_base.py` → `models.PromptStrategy`), "zero of these ten files had
  any name that survived under any current path... no analogous name exists here"
  (SOW-01:53-56). Not dropped silently — reasoned and declined in the same document
  that raised it.
- **`quack_core.interfaces.api`** (a sibling package deleted in the same commit,
  `175956c8`, named in RULING-228 Cluster A but out of this stream's scope). Named
  "for completeness only; not this stream's scope, not silently absorbed"
  (SOW-01:45-50), and the Resume pointer explicitly defers it: "If
  `quack_core.interfaces.api`... ever grows a live import anywhere, that is new work
  for a fresh charter, not a reopening of this chain" (SOW-01:321-323). Re-checked
  live today: `grep -rl "quack_core\.interfaces\.api"` across current
  `quack-core/src`, `quack-runner`, `quack-showrunner`, `quack-tools`, `examples` on
  `origin/main` → empty, same as SOW-01's own finding (SOW-01:244-246). No successor
  stream/charter for it exists in this corpus as of this read (`find
  projects/quackverse -type d -iname "*interfaces-api*"` → empty). Still an open,
  named, unclaimed loose end — not resolved, not reopened.

## 3c. Claims asserted without a check

None found. Every ledger entry (SOW-01:61-192, six claims) carries a `gate:` and a
`check:` that names a re-run command and its literal output, including two claims that
explicitly say they did NOT trust an inherited number and re-ran it fresh instead of
assuming (`baseline-ten-collection-errors-reconfirmed-not-inherited-from-ruling-text`,
SOW-01:71-84; `pushed-to-own-branch-containment-verified-by-refetch-not-just-push-exit-
code`, SOW-01:181-192, re-fetches rather than trusting the push exit code). The one
soft item is `restaufwand`'s declined-smoke-test reasoning (SOW-01:51-60) — a design
decision, not a ledger claim, so the keystone check requirement doesn't bind it; it is
reasoned inline (see 3b) rather than asserted bare.

## 3d. Open questions answered in prose

- RULING-228 §1 Cluster A explicitly left the disposition question open: "does a CLI
  layer exist under a different name, or is this the same 'architecture retired, tests
  never updated' pattern RULING-118/226 already found twice" (RULING-228, Cluster A
  section) and §5 states "does not pre-diagnose any cluster's fix" (RULING-228 §5).
  This SOW answers it — "DELETE, all ten... no REWORK candidates" (SOW-01:207-208) —
  but the answer is not bare prose: it is backed by the ledger's grep/git-log evidence
  (3a/3c above), which is exactly what RULING-228 §5 chartered the executing stream to
  do on its own bytes. Not flagged as a violation; noted because it is the pattern §3d
  looks for, resolved with instrument backing rather than assertion alone.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- No item in this chain was blocked, held, or deferred to a ruling. `zeo --inbox
  cli-legacy-retire` confirms 0 open / 0 answered-by-ruling / 0 resolved / 0
  by-supersession — no ruling was ever requested for this stream.
- The one deferred item is the `interfaces.api` contingency (3b) — deferred to "a
  fresh charter" if it ever grows a live consumer, not to a ruling; still unclaimed
  today (checked live, see 3b).
- Separately observed (not a chain-internal blocker, recorded for continuity): the
  lint findings this SOW named as "pre-existing, not mine, not fixed" on the surviving
  `__init__.py` (N999 + E501 on the QV-LLM header banner, SOW-01:169-180, §F
  SOW-01:292-302) were later resolved by a different stream: `git show c8fe705a --stat`
  on `origin/main` shows the QV-LLM header banner stripped from
  `quack-core/tests/test_cli/__init__.py` ("run --mode strip repo-wide on QV-LLM
  headers, per RULING-231"), which removes the E501 finding this SOW correctly
  declined to touch. Confirmed live: `git show origin/main:quack-core/tests/test_cli/
  __init__.py` today shows no QV-LLM banner content left. This is downstream resolution
  by a different ruling's stream, not a gap in this chain.
