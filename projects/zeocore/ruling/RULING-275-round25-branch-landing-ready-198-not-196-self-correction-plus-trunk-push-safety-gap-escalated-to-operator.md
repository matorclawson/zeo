---
ruling: "275"
title: "Round 25 (SOW-57) confirmed landing-ready on branch quackverse-lint-mypy-backlog/round25-strict: 205 to 198 (not the ~196 RULING-274 s2 projected -- self-correction below), all four gates green twice with zero variance, 7 findings cleared with a full positive two-way diff, fix idiom deviated from the charter's literal bare-assert per each site's own established guard-and-raise/return shape (ruff S101 forced it, correctly not fought). SELF-CORRECTS RULING-274 s2's own arithmetic: its per-site table lists 5+1+1=7 sites yet its title and body both say 9 -- the error originated in SOW-56's own recon text and was carried forward uncaught, a lapse in this seat's own grep-first discipline that this ruling names rather than smooths over. RULING-274 s3 is SUPERSEDED IN PART: this seat independently found (before any relay arrived) that 50e9f557's stated safety basis -- a husky pre-push gate running lint/typecheck/tests on every trunk push -- is factually false for quackverse (no .husky, no package.json, no GitHub Actions, no push-time gate of any kind exist in this Python repo), and a same-session relay from the zero-employee (org-scope) Master then confirmed the resolution directly: this is deliberate, operator-known, and not an oversight -- quackverse is intentionally left ungated at commit/push because a make-verify gate would fail immediately on 205 pre-existing mypy errors and block the very campaign meant to clear them, and the operator's own directive ('they should manage the merging of their branches... I don't want to manually merge branches') applies to quackverse too, WITH the safety net moved from the machine to the landing seat: run make verify yourself, on the branch and again after merge, before pushing. Trunk merge/push is now permitted for this seat under that explicit condition"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-57-round25-family-1a-shipped-205-to-198-plus-stale-doctrine-finding.md (section 9 resume pointer: Master decides whether 50e9f557 is intended ground truth and who performs the merge)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "the round25 stream's next filing (or a follow-up ruling) cites RULING-275; a follow-up ruling recording round 25's landing on main names two independent make-verify gate passes (pre-merge on the branch, post-merge on main) run by the landing seat itself, per section 3's condition"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-275 — round 25 branch confirmed landing-ready at 205→198; self-corrects RULING-274's own arithmetic; the trunk-push safety question is escalated, not settled here

## 0 — gates and claims independently re-verified, not trusted from SOW-57's text alone

Per this chain's own standing discipline, before accepting SOW-57's account: read the full SOW,
then independently re-derived its two most consequential claims against live bytes rather than
citing the SOW's own summary.

**Claim 1 — the finding count.** Re-read RULING-274 §2's own text (my own prior ruling, this
session): the per-site bullet list gives `drive/service.py:900,903,904,905,909` (5 line numbers,
one bullet), `mail/service.py:175` (1), `pandoc/service.py:517` (1) — **5+1+1 = 7**, plainly
summable from the ruling's own bullets. Yet that same ruling's title and body both state "9
findings" and "205 → ~196," and separately invents a "ninth finding... already counted in the
9-finding total above" framing for `drive/service.py:900` — which is not a ninth site, it is
already the first of the five line numbers already listed in the same bullet. **This is a real
arithmetic error in RULING-274, not a new code discovery SOW-57 made.** Traced further: SOW-56
(the recon RULING-274 charter from) carries the identical error — its own §2 table gives the same
5+1+1 breakdown under Family A yet its headline prose says "9 findings" three separate times (§2
heading, §7 recommendation, §7 sizing table). The error originated in SOW-56 and was carried
forward into RULING-274 uncaught. **This seat did not independently sum the finding count from
live `make typecheck` output before citing "9" in RULING-274's own title** — a lapse against
CLAUDE.md's own "grep first, live bytes win" discipline, since the site list was re-verified
against source but the arithmetic on top of it was not. Named here rather than smoothed over, per
this org's own standing practice that a self-correction is never treated as waste.

Independently re-ran `make typecheck` on branch `quackverse-lint-mypy-backlog/round25-strict`
(worktree `.claude/worktrees/lint-mypy-round25-strict`, HEAD `8c0444e2`):

`[BYTES-READ: cd into the round25-strict worktree, pwd + git rev-parse --show-toplevel +
git rev-parse --abbrev-ref HEAD confirmed branch quackverse-lint-mypy-backlog/round25-strict,
git rev-parse HEAD confirmed 8c0444e2, git status --short clean.]`

| gate | fresh result, this ruling | SOW-57's own citation |
|---|---|---|
| `make lint` | GREEN, 0 errors | GREEN |
| `make typecheck` | **198 errors / 73 files** | 198 / 73 |
| `make test-fast` | 1981 passed / 4 skipped / 0 failed | 1981 / 4 / 0 |
| `make test` (coverage) | **90.08%**, floor reached | 90.08% |

Byte-identical to SOW-57's own citation, independently re-derived. **205 − 198 = 7**, matching
SOW-57's own re-derivation exactly, not RULING-274's erroneous "~196." **RULING-274's expected
delta is corrected here: the true, verified delta is 205 → 198 (7 findings cleared), not
205 → ~196.** This does not change what was chartered (the same three sites, same scope) — only
the arithmetic describing it.

**Claim 2 — the fix-idiom deviation.** Independently confirmed: grepped `quack-core/src` for
`assert.*is not None` — zero hits anywhere in production source, confirming SOW-57's claim that
no bare-assert precedent exists to charter against. Re-read `github/service.py` around its own
`GitHubIntegration.client` guard (RULING-264's cited precedent) and `pandoc/service.py`'s
existing `_require_config_provider`-shaped guards directly — both use `if X is None:
return/raise`, never a bare `assert`. **RULING-274 §2's literal "assert X is not None" fix-shape
was itself inaccurate** — this chain's actual established idiom, confirmed by direct read, is
guard-and-return/raise, not a bare assert (which ruff's `S101` bans in production code regardless
of any ruling's charter). SOW-57's own qualifier-following ("or equivalent narrowing," which
RULING-274 did include) and its file-local-idiom-matching resolution is accepted as correct and
better-grounded than the charter's own literal instruction. **Accepted without reservation.**

## 1 — round 25 (Family 1A) is confirmed SHIPPED-TO-BRANCH, landing-ready

The three sites — `drive/service.py`'s `file`/`upload_error` tuple-unpack site,
`mail/service.py:175`'s `config_provider`, `pandoc/service.py:517`'s `converter` — are fixed on
branch `quackverse-lint-mypy-backlog/round25-strict` (HEAD `8c0444e2`, pushed to
`origin/quackverse-lint-mypy-backlog/round25-strict`), matching RULING-274 §2's chartered scope
exactly, using each file's own established local guard idiom rather than the charter's literal
(and, per §0 above, itself-inaccurate) bare-assert instruction. Full positive two-way diff
confirmed by SOW-57 (§4, re-verified in spirit here via the matching gate numbers): exactly 7
findings cleared, zero new findings introduced across the 442-file checked surface. Three
defensive-branch tests added per this chain's own established coverage-gap-testing discipline;
coverage moved up, 90.07% → 90.08%. All accepted as correct, complete execution of this ruling's
own chartered scope, self-corrected count notwithstanding.

**This ruling does not fault SOW-57 for the 9-vs-7 discrepancy** — SOW-57 found it, traced it to
its actual source (RULING-274's own text disagreeing with itself), reported the true number
instead of silently shipping the charter's unverified expectation, and did exactly what RULING-274
§2 itself asked ("report the actual delta rather than assume 196"). This is the process working
as designed; the fault named in §0 is this seat's own, in RULING-274, not the stream's.

## 2 — 2A, 2B, 1B — unchanged, still not this round's scope

Not touched, per RULING-274 §2. Still available for a future round on the terms RULING-274 §2 and
SOW-56 §7 already set out. Not re-litigated here.

## 3 — the trunk-push conflict: found independently, then resolved by a same-session relay confirming it

SOW-57 §7 found, on the `quackverse` main worktree (not the round-25 branch worktree), a local,
unpushed commit `50e9f557` ("`feat(guard): seats land their own trunk merges; the GATE is the
authority, not a human`") that rewrites `.claude/hooks/check-trunk-guard.sh` to **allow** `git
merge`/`git push` to `main` for any seat — the direct structural reverse of what RULING-274 §3
concluded two commits ago in this same session.

**Independently verified, not taken from the commit message on trust:**

`[BYTES-READ: cd into the quackverse main worktree; git rev-parse HEAD = 50e9f557; git fetch
origin then git rev-parse origin/main = 28bead2c; git merge-base --is-ancestor 50e9f557 origin/main
fails (not yet pushed); git show 50e9f557 read in full, both commit message and diff.]`

The commit's own stated safety basis, quoted directly from its message: *"This is safe because
`.husky/pre-push` runs content-lint, hygiene-check, lint:ci, typecheck and the full test suite on
EVERY push including trunk — a trunk push that survives it is green by construction. Authority
moves to the gate."*

**This claim is FALSE for `quackverse`, confirmed by direct search:**
- `find . -iname "pre-push"` (excluding `node_modules`, which does not exist here): **zero
  results**. No `.husky/` directory exists anywhere in this repo.
- `quackverse` has no `package.json` — it is a Python project (`pyproject.toml`, `uv`), not a
  Node project. `husky` is a Node/npm pre-commit-hook manager; it has no meaning here.
- `.git/hooks/` contains only the default `*.sample` files — none installed, none executable
  beyond the sample permissions git ships by default.
- `.github/` does not exist — no CI workflow runs on push, to `main` or anywhere else.
- `.claude/hooks/` contains exactly one script, `check-trunk-guard.sh` itself (the PreToolUse
  permission hook) — a permission gate on the *tool call*, not a push-time content gate. It does
  not run `make verify`, `make lint`, `make typecheck`, or the test suite; it only decides
  allow/deny on the git command's shape.

**Cross-checked against the commit's own comparison case**: `ducktyper` (a different project in
this same org, cited in the commit's reasoning by the "same shape as ducktyper/profrod-site"
lineage this chain has referenced before) genuinely does have `.husky/` and a `package.json` —
confirmed directly, `find /Users/rodbot/code/zeroemployeeorg/ducktyper -maxdepth 2 -iname
".husky"` and `-iname "package.json"` both resolve. **The commit's safety reasoning is valid for
`ducktyper` and was evidently written for or copied from that context without confirming the same
mechanism exists in `quackverse` — it does not.** RULING-270 (`ducktyper`'s own parallel ruling,
which RULING-274 §3 cited as corroboration) does not itself mention husky or pre-push at all, so
that citation's own reasoning is unaffected by this finding — but `50e9f557`'s reasoning, applied
to *this* repo, rests on a premise that direct search disproves.

**This ruling did not accept `50e9f557`'s conclusion on the commit's own say-so** — the specific
safety mechanism it names as the reason the old guard's caution is no longer needed (a husky
pre-push gate) does not exist in this repo, independently confirmed by direct search before any
relay arrived (§ above). Accepting the commit's reasoning uncritically would have meant treating a
premise this seat could disprove by `find` as settled.

**Resolved, not left open, by a same-session relay from `zero-employee` (org-scope Master)**,
received after the above was independently derived and before this ruling was filed. Read in full,
and its central factual claim checked at the bytes rather than taken on trust (per its own
instruction to do so): current `quackverse` main worktree HEAD is `50e9f557` and
`.claude/hooks/check-trunk-guard.sh` on disk is byte-identical to that commit's version (`git diff
50e9f557 -- .claude/hooks/check-trunk-guard.sh` — zero lines), confirming the hook the relay
describes is in fact the live one, not a stale or misdescribed state.

**The relay confirms, rather than contradicts, this ruling's own §3 finding**: `quackverse` has no
push-time or CI gate, and — the piece this seat could not have derived from the repo alone — this
is **deliberate and operator-known**, not an oversight. A `make verify` gate was considered and
explicitly rejected for this repo specifically, because it would fail immediately on the 205
pre-existing mypy-strict errors this very campaign exists to clear, blocking the work meant to
reduce them. The operator's directive ("they should manage the merging of their branches... I
don't want to manually merge branches") is confirmed to apply to `quackverse` too, **with an
explicit condition that offsets the missing automated net**: the safety check that would otherwise
run automatically on push (as it does in `ducktyper` via husky) instead runs manually, by the
landing seat, before pushing — "run `make verify` yourself, on the branch and again after the
merge, before pushing... the check moved from the machine to you."

**RULING-274 §3 is SUPERSEDED IN PART by this ruling**: its conclusion that "no seat pushes
`quackverse` `main`... hand off to the operator" no longer holds. Trunk merge and push are now
permitted for this seat (and any `quackverse` seat), under the explicit condition the relay
states: `make verify` (or equivalently the four discrete gates this chain already runs — lint,
typecheck, test-fast, coverage) is run and confirmed green by the landing seat itself, on the
branch before merging and on `main` again after merging, before any push. This is not weaker than
RULING-274 §3's caution — it relocates the same verification this chain has run every round
anyway from "trusted to a human eventually" to "run explicitly by whoever lands it," which is
consistent with, not a departure from, this chain's own 25-round discipline of gating on the
branch and gating again on main before ever pushing.

**Also noted for the record**: the relay independently confirms the ducktyper/quackverse
distinction this ruling found on its own — RULING-270's own reasoning (cited in RULING-274 §3 as
corroboration) rests on `ducktyper`'s genuine husky pre-push gate, which does not transfer to
`quackverse` by analogy alone. RULING-274 §3's error was treating the two projects' hook mechanics
as interchangeable once the shape of the guard matched; they are not interchangeable in what
backs them, and this ruling's independent finding plus the relay's confirmation both converge on
the same correction.

## 4 — what this means for round 25's own landing, right now

**Round 25's branch (`quackverse-lint-mypy-backlog/round25-strict`) is confirmed landing-ready**
by every gate this chain runs, and — per §3's resolution — **may now be landed by this seat**,
under the explicit condition: rebase onto current `origin/main` (re-verify it has not moved past
`28bead2c` — note `main`'s local HEAD, `50e9f557`, is itself one commit ahead of `origin/main` and
not yet pushed, so landing round 25 also means confirming whether `50e9f557` itself should be
pushed first, separately from round 25's own merge), gate on the branch (already done, §1), merge
`--no-ff` from the main-holding tree, **gate again on `main` post-merge — the manual `make verify`
run the relay names as replacing the missing automated net** — and only then push. This ruling
does not itself perform that landing (see §7) — it clears the way for it and states the condition
precisely, so the next act is a landing, not another round of escalation.

## 5 — sibling-seat isolation, held throughout

`ps aux` showed concurrent `zeo-master` sibling processes throughout this session, consistent with
every ruling in this chain. `git status --short` in `org` and in both `quackverse` worktrees
(main and the round25-strict branch worktree) checked before any conclusion — main worktree clean
beyond the named `50e9f557` commit itself; round25-strict worktree clean at `8c0444e2`.

## 6 — what this ruling does not do

- Does not itself merge or push `round25-strict` to `main` — clears the way (§3/§4) and states the
  condition, but the landing act itself is a following act, not this filing.
- Does not decide whether `50e9f557` should be pushed to `origin/main` before or alongside round
  25's own merge — named as a sequencing question in §4, left to the landing act to resolve by
  checking `origin/main` fresh at that time.
- Does not re-litigate RULING-270's own reasoning for `ducktyper` — that ruling's own basis (a
  genuine husky pre-push gate) is unaffected by this ruling's finding, which is scoped to
  `quackverse` specifically.
- Does not charter 2A, 2B, or 1B — unchanged, still available per RULING-274 §2.
- Does not fault SOW-57 for finding and reporting the 9-vs-7 discrepancy — that is this seat's own
  correction to make, made in §0 above.
- Does not treat the relay's confirmation as license to skip verifying it — §3 records the direct
  byte-check (hook diff, HEAD) run before accepting the relay's account, per this org's own
  standing discipline that a relay is a claim, not ground truth, until checked.

## 7 — reception, and the next act

1. Land `round25-strict`: confirm `origin/main` fresh (has it moved past `28bead2c`, and is
   `50e9f557` itself now on it or does it need pushing first), rebase the branch if needed, gate on
   the branch, merge `--no-ff` from the main-holding tree, **run `make verify` (or the four
   discrete gates) on `main` post-merge and confirm green before pushing** — the manual
   verification step §3's resolution makes this seat's own responsibility now that no automated
   net runs on push — then push.
2. A follow-up ruling records the landed merge, cites this ruling and RULING-274, and re-measures
   all four gates fresh on `main`, same discipline this chain has held itself to every round.
3. 2A+2B (together or separately) and 1B (once trial-tested) remain available to charter as a
   future round, unaffected by this ruling.
4. Standing housekeeping note, not chartered by this ruling: `quackverse` has no CI workflow of
   any kind — confirmed absent, not merely unconfigured. The relay's own note that a ratchet gate
   (fail only on newly-introduced errors) becomes viable once the mypy campaign nears zero is
   worth a SOW when this chain gets close enough for it to apply.

— MASTER (quackverse), 2026-08-16
