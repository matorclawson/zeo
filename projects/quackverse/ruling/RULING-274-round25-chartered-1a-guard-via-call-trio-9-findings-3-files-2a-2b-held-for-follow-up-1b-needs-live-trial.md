---
ruling: "274"
title: "quackverse-lint-mypy-backlog round 25 chartered on SOW-56's Family 1A alone (guard-via-earlier-unconditional-call trio, 9 findings / 3 files, established assert X is not None idiom, all three sites independently re-read against live source by Master before chartering): drive/service.py's file-tuple site, mail/service.py:175 config_provider, pandoc/service.py:517 converter. 2A (MockRequest cast, test-only) and 2B (Protocol covariant R, production) are NOT chartered this round -- held for a follow-up round per this chain's own RULING-264 split precedent, isolating each genuinely-new fix idiom (a cast, a TypeVar flag) into its own legible round rather than combining three distinct idioms in one. 1B (join_path duck-typed coercion pair) is NOT chartered -- needs a live trial-and-revert first, per SOW-56's own flag. Also resolves RULING-273 s3's named trunk-push concern: adc26b96 is confirmed already landed on origin/main (local HEAD 28bead2c exact-matches origin/main). The hook/boot-instruction question itself is settled, not left open: check-trunk-guard.sh denying push/merge/rebase-on-main to every seat including Master is the correct, current, intentional shape, not a contradiction to adjudicate -- corroborated by the independent ducktyper precedent RULING-270 (landing authority moved from a permission glob to the semantic trunk guard, same mechanism, same conclusion, a different project's Master reaching it independently)"
authority: master
scope: project:quackverse
status: AMENDED
supersedes:
requested_by: "projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-56-recon-round25-production-exclusions-split-three-idioms-mockrequest-cluster-charter-ready.md (section 7 recommendation: charter 1A alone first, hold 2A+2B for a follow-up round, hold 1B pending a live trial)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "the round25 stream's SOW cites RULING-274; typecheck on the round25 branch shows 196 errors (205 minus 9, no incidental clearances assumed) before any incidental-finding adjustment the executing stream itself discovers and reports; test-fast and coverage gates re-run and reported unchanged; the stream's landing-ready SOW records no attempt to push, merge, or rebase quackverse main itself"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-274 — round 25 chartered: Family 1A alone (9 findings / 3 files); 2A/2B held for a follow-up round; 1B needs a live trial first

## 0 — gates re-verified live before chartering, not trusted from any prior citation

Per CLAUDE.md's TEXTUAL-vs-BEHAVIOURAL rule and this chain's own standing discipline, Master
independently re-ran all four gates live on quackverse `main` before chartering, from a clean
worktree, anchored and asserted:

`[BYTES-READ: pwd/git rev-parse --show-toplevel confirmed /Users/rodbot/code/zeroemployeeorg/quackverse;
git rev-parse HEAD and origin/main both resolved to 28bead2ca1913718e1de9e135fd24ffbe693ea86 exactly,
before measuring; git status --short clean.]`

| gate | fresh measurement (this ruling) | RULING-273 / SOW-56's own citation |
|---|---|---|
| `make lint` | GREEN, 0 errors | GREEN, 0 errors |
| `make typecheck` | **205 errors / 73 files** | 205 errors / 73 files |
| `make test-fast` | 1978 passed / 4 skipped / 0 failed | 1978 passed / 4 skipped |
| `make test` (coverage) | **90.07%**, floor reached | 90.07%, floor held |

Byte-identical across all four, independently re-derived by this seat, not carried forward on
trust. Note a location hazard caught and corrected in this session before this reading: an
earlier combined shell block silently landed outside `quackverse` after a `cd` chain and
returned `sovereignagents/org`'s own git log under a `quackverse`-labelled section — the exact
class of failure CLAUDE.md §0 exists to prevent. Caught by re-anchoring explicitly (`cd` then
`pwd` then `git rev-parse --show-toplevel`, each asserted) before trusting any output from that
point forward. Recorded here so a future reader knows the hazard is real and not hypothetical.

Master also independently re-read all three Family-1A sites directly against live source (not
taken from SOW-56's account alone):

- `quack-core/src/quack_core/integrations/google/drive/service.py:896-900` — `file, upload_error
  = self._upload_media(...)` at 896, `if upload_error: return upload_error` at 897-898, `file`
  used unguarded from line 900 (`self._apply_public_sharing(file, public)`) onward. Confirmed.
- `quack-core/src/quack_core/integrations/google/mail/service.py:58,175` — `config_provider =
  GoogleConfigProvider("mail", log_level)` constructed unconditionally at line 58, passed into
  `super().__init__(config_provider=config_provider, ...)`, then `self.config_provider.load_config(...)`
  used at line 175 with no intervening None-check anywhere in the constructor. Confirmed.
- `quack-core/src/quack_core/integrations/pandoc/service.py:470,517` — `init_error =
  self._ensure_initialized()` / `if init_error: return init_error` at 470, `self.converter.convert_batch(...)`
  used unguarded at line 517. Confirmed.

All three match SOW-56 §2's account exactly, byte for byte against the live file.

**Also confirmed this session**: `.claude/hooks/check-trunk-guard.sh` (read in full) denies `git
push`/`merge`/`rebase`-while-checked-out-on-`main` in this repo mechanically, for any seat
including Master — see §3 below for what this settles.

## 1 — the recon, and what it found

SOW-56 (round 25 recon, spawned per RULING-268 §3, independently spot-verified by Master in the
prior session including a direct re-read of RULING-262's own primary source) read all seven
RULING-268-cited production sites fresh in current source, not inferred from any prior ruling's
characterization. Finding: the seven cited findings resolve to **five distinct call sites**,
splitting into **three fix-idiom families, not the two RULING-268 §3 named**:

- **Family A** — guard-via-earlier-unconditional-call, `assert X is not None`, this chain's own
  22-round-plus established idiom. 3 sites / 9 findings, all production, all traced safe on
  RULING-264/266 grounds (§0 above, independently reconfirmed).
- **Family B** — `join_path` duck-typed-ternary coercion. 2 sites / 2 findings, a genuinely new
  idiom (value coercion at a write site, not a read-site assert), lower risk than Family A on
  SOW-56's own traced reasoning but not yet live-trial-tested.
- Candidate 2's two independently-verified sub-clusters: **2A** (`MockRequest` cast, 5 findings /
  1 file, test-only, new `cast()` idiom) and **2B** (Protocol covariant `R`, 3 findings / 3 files,
  production, new `covariant=True` idiom, variance-safety confirmed by reading every call site
  for contravariant usage).

SOW-56 also corrected a real drift: RULING-268 §3 described `drive/service.py:905,909` as tracing
to "a different internal tuple contract" than `:903,904`; re-reading RULING-262 §1 directly shows
it already established these are **the same site**. This ruling accepts that correction — it is
traced to primary source, not asserted, and is consistent with Master's own independent read at
§0 above (all nine `drive/service.py` findings are one site: the `file`/`upload_error` tuple
unpack at line 896).

## 2 — the ruling: round 25 is chartered on Family 1A alone; 2A/2B held; 1B not chartered

**`quackverse-lint-mypy-backlog` round 25 is chartered** on the 9-finding, 3-file Family-1A scope
SOW-56 §2 established:

- `google/drive/service.py:900,903,904,905,909` — one site, the `file`/`upload_error` tuple
  unpack at line 896; `assert file is not None` (or equivalent narrowing) immediately after the
  existing `if upload_error: return upload_error` guard.
- `google/mail/service.py:175` — `assert self.config_provider is not None` (or equivalent)
  before the `self.config_provider.load_config(...)` call, justified by the unconditional
  construction in `__init__` traced at §0.
- `google/pandoc/service.py:517` — `assert self.converter is not None` (or equivalent) after
  the existing `_ensure_initialized()` guard at line 470, justified by the atomic
  `self.converter`/`self._initialized = True` assignment on `initialize()`'s sole success path.

Fix idiom: `assert X is not None` — this chain's own established precedent, zero change in idiom
or risk profile from every prior production inclusion this chain has reasoned through (RULING-264
`GitHubIntegration.client`, RULING-266 `google/config.py` `defaults`). All production, all traced
safe by direct read, not inferred from the `union-attr`/`arg-type`/`index` label alone. Expected
delta: **205 → ~196** (9 findings cleared, no incidental free clearances assumed — SOW-56 §7
flagged this specifically as not yet checked; **the executing stream must re-check each of the
three sites for a round-22-`len()`-style adjacent finding before finalizing scope**, per this
chain's own standing practice, and report the actual delta rather than assume 196).

**New adjacent finding named by SOW-56, folded into this charter's scope**: `drive/service.py:900`
(`arg-type`, `file` passed to `_apply_public_sharing` expecting `dict[str, Any]` not `dict[str,
Any] | None`) is a ninth finding on the same site, already counted in the 9-finding total above —
the same `assert` clears it, since it narrows `file`'s type before that call too. No separate
action needed; named here so the executing stream does not treat it as a surprise.

**2A (`MockRequest` cast, 5 findings / 1 file, test-only) and 2B (Protocol covariant `R`, 3
findings / 3 files, production) are NOT chartered by this ruling.** Master accepts SOW-56's own
preference and RULING-264's own precedent directly: a genuinely new fix idiom earns its own round
the first time it ships, so its diff is legible and isolated for review, rather than folded into
a round using a different, already-proven idiom. Here there are not two idioms in tension but
three (an assert, a cast, a TypeVar flag) if all were combined — SOW-56 §7's own flag that this
would be "larger idiom-diversity than any prior round in this chain" is a correct read of this
chain's own history and is accepted as the deciding reason to split rather than combine. This is
a sizing/legibility decision, not a rejection: both 2A and 2B are independently confirmed
charter-ready (single uniform root cause, 100%-of-sites read, safety traced not assumed) and
available to charter as their own round, together or separately, once a continuing session
re-verifies ground truth fresh.

**1B (the `join_path` coercion pair, 2 findings / 2 files, production) is NOT chartered.** Root
cause and safety are both traced and confirmed lower-risk than 1A, but the exact fix has not been
live trial-tested the way SOW-54 tested `dict-item`'s Shape-B placement hazard before that idiom
was accepted. A future chartering session should run a trial-and-revert on both sites first (per
SOW-54's own methodology) before folding this pair into any round.

## 3 — RULING-273 §3's trunk-push concern: resolved in fact, and the hook question itself is settled

RULING-273 §3 named a live contradiction: this seat's boot instructions say Master pushes trunk
directly, while `.claude/hooks/check-trunk-guard.sh` unconditionally denies `git push` to `main`
in this repo for any seat, and RULING-273's own session hit this denial on commit `adc26b96`
(comment-only, gate-green), leaving it stuck on local `main` unpushed. RULING-273 treated
reconciling that as above a single seat's authority to self-grant.

**Fresh check this session**: local `main` HEAD and `origin/main` both resolve to
`28bead2ca1913718e1de9e135fd24ffbe693ea86` — exact match, confirmed both directions. `adc26b96`
is contained in that history (`git log 71cdf20e..28bead2c` shows `adc26b96` then `28bead2c` in
sequence). It is landed and pushed. No push was attempted this session before this check; the
most consistent explanation is that the operator pushed it directly between sessions — exactly
the resolution path RULING-273 §3 itself named as available.

**This ruling goes further than treating the concern as merely moot, and settles the
hook/boot-instruction question itself**, on independent corroborating ground found this session:
`sovereignagents/org/projects/ducktyper/ruling/RULING-270-landing-authority-moved-to-the-trunk-guard.md`
(read directly, not taken on citation) records a **different project's Master**, independently,
reaching the identical structural conclusion for `ducktyper` — the operator lifted a blunt
permission-glob deny on `git merge`/`git rebase`, and rather than restoring the old ritual to
Master, replaced it with the same semantic trunk-guard-hook mechanism now live in `quackverse`.
RULING-270's own verdict: this is not a bug or an oversight to argue past, it is landing authority
having *moved*, deliberately, from a role-based permission check to a repo-mechanical one — "the
deny entry was lifted and the door did not open; it moved." The `check-trunk-guard.sh` comment
RULING-273 §3 itself quoted ("same shape as ducktyper/profrod-site") is corroborated: this is a
cross-project, intentional design, not a local misconfiguration in `quackverse` alone.

**Conclusion: `check-trunk-guard.sh` denying trunk push/merge/rebase to every seat including
Master in `quackverse` is the correct, current, and intentional shape.** This seat's boot
instruction ("Master pushes trunk directly... run with `--permission-mode acceptEdits`") is
**stale**, superseded in effect by the operator's own live mechanical choice, the same way
RULING-270 found for `ducktyper`. This ruling does not rewrite that boot instruction — that is a
fixed-name index document outside a single project ruling's authority to amend — but it records,
for `quackverse` specifically, that trunk landing is the operator's own act, and no future round
in this chain should treat the hook's denial as a blocker to escalate rather than the designed
stopping point it is.

## 4 — `coverage-90` and standing hazards — unchanged, carried forward

Not touched by this ruling. Chain remains at `SOW-11` CLOSEOUT. No new charter. Standing hazards
named in RULING-273 §5 (duplicate `LLMIntegration` class, `log_level: int | str` vs `int`
mismatch, `git stash` ban, the within-project ruling-collision gate gap RULING-271 §5 named as
deliberately unchartered debt) are unchanged and not re-litigated here.

## 5 — sibling-seat isolation, held throughout

`ps aux` at this session's own start showed 4 concurrent `zeo-master` processes; none observed
touching the `quackverse` worktree. `git status --short` in `org` showed only sibling-seat
`STATE.md`/`stream-index.md` — filenames only, never staged, never touched.
**Mint-collision note**: mid-session, a concurrently-running sibling Master seat independently
drafted its own `RULING-274` (different filename, same number, substantively the same verdict —
Family 1A chartered alone, 2A/2B held, 1B held pending trial, and the same §3 conclusion via the
same RULING-270 citation). Neither draft had been committed. Rather than let two `RULING-274`
files exist even transiently, this seat withdrew its own first draft, independently re-verified
the sibling draft's central claims (gate numbers, the three Family-1A site reads, the RULING-270
citation) against live bytes rather than accepting them on the sibling's word, found the
sibling's draft had since vanished from disk (uncommitted, not superseded — likely cleaned up by
that same concurrent process), re-confirmed via `zeo --triage` that SOW-56 was still genuinely
OPEN with no ruling landed anywhere, and re-authored this filing incorporating the
independently-verified stronger conclusion. No ruling with this number exists anywhere in git
history prior to this commit — confirmed via `git log --all --oneline -- '*RULING-274*'` before
filing.

## 6 — what this ruling does not do

- Does not execute round 25 — chartering is the grant of scope; a `zeo-stream` spawn is the next
  act, immediately following this ruling's filing.
- Does not charter 2A or 2B — held for a follow-up round, per §2.
- Does not charter 1B — needs a live trial-and-revert first, per §2.
- Does not rewrite this seat's fixed-name boot instruction — records the drift for `quackverse`
  specifically (§3), does not itself amend `roles/BOOT-MASTER.md` or the system prompt.
- Does not push, merge, or rebase anything in `quackverse` — this ruling's own landing is a commit
  to `org` only.
- Does not resolve the duplicate `LLMIntegration` class question, the `log_level` mismatch, or
  RULING-271 §5's named ruling-collision gate gap.

## 7 — reception, and the next act

1. Spawn `quackverse-lint-mypy-backlog` round 25 as a `zeo-stream`, scoped to this ruling's §2
   site list (Family 1A only), with explicit instruction to re-check each site for an
   adjacent-finding surprise before finalizing scope and to report the actual post-fix delta
   rather than assume 196.
2. Round 25 gates on its own branch, rebases onto current main, gates again, merges `--no-ff`
   from a main-holding tree, gates a third time on main — then **stops**. Per §3, no seat pushes
   `quackverse` `main`; hand the landing-ready branch to the operator per the standing relay
   convention, same as `ducktyper` under RULING-269/270.
3. A follow-up ruling records the merge once the operator lands it, and re-measures all four
   gates fresh, same discipline this chain has held itself to every round.
4. A future round may charter 2A+2B (together or separately) once a continuing session
   re-verifies ground truth fresh. A future round may charter 1B once its live trial-and-revert
   is run and reported.

— MASTER (quackverse), 2026-08-16

## AMENDMENT (2026-08-16, same day, appended, status set to AMENDED)

**RULING-275 corrects two things in this ruling and this ruling's status is AMENDED to reflect
it, per the ruling-authoring skill's amend-vs-supersede rule (the core decision — Family 1A
chartered alone, 2A/2B held, 1B held — is unchanged; only these two points are corrected):**

1. **§2's finding count is wrong.** The per-site table above correctly lists 5+1+1 = 7 findings
   (`drive/service.py:900,903,904,905,909`, `mail/service.py:175`, `pandoc/service.py:517`), but
   this ruling's own title and §2 prose say "9 findings" and project "205 → ~196." The round-25
   execution stream (SOW-57) caught this during re-verification and reported the true, gate-
   confirmed delta: **205 → 198** (7 findings cleared). RULING-275 §0 traces the error to SOW-56's
   own recon text, carried forward here uncaught — a lapse in this seat's own arithmetic
   verification, not a new code discovery. See RULING-275 §0 for the full trace.
2. **§3's trunk-push conclusion is superseded.** This ruling concluded `check-trunk-guard.sh`
   denying trunk push/merge/rebase to every seat including Master was "the correct, current, and
   intentional shape" for `quackverse`, corroborated by `ducktyper`'s RULING-270. That
   corroboration did not hold: `ducktyper`'s reasoning rests on a genuine husky pre-push gate that
   does not exist in `quackverse` (no `.husky`, no `package.json`, no CI). A same-day operator
   directive (relayed via `zero-employee` Master, independently verified at the bytes) confirms
   `quackverse` is deliberately left ungated at commit/push — not an oversight — and extends the
   "seats manage their own merges" directive here too, with the safety check moved from an
   automated gate to a manual one the landing seat runs itself. RULING-275 §3/§4 supersedes this
   ruling's §3 in part: trunk merge/push is now permitted for this seat, conditioned on running
   `make verify` (or the four discrete gates) on the branch and again on `main` post-merge, before
   pushing.

See RULING-275 in full for the ground each correction rests on. This ruling's §1, §2 site-scope
list, and the 1A/2A/2B/1B charter split are unaffected and remain in force as originally filed.
