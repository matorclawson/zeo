---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 35
n: 39
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 38
status: HELD
resolved_by: null
lifecycle: HANDOVER
issue_first: true
requested_by: "self, continuing round17 after RULING-247's merge, master
  confirmed main at 160abd41 and directed continued mechanical clustering
  on the current 444 per this stream's own SOW-38 carry-forward"
standdown_cause: GATE-CLOSED
standdown_ground: "session pausing at a clean, gate-green commit
  (7a8100c1) with no obstruction: no ruling-request is open, no
  chartered floor is unmet. Deliberately did NOT touch two sites this
  session's own recon surfaced (google/drive/service.py:416,
  google/mail/operations/email.py:178) because they are RULING-246's own
  named territory, addressed by Master explicitly to the SIBLING
  quackverse-coverage-90 chain (its own s5 reception names that stream by
  id, not this one) -- confirmed live both sites are still broken on
  current main, but touching them risks a direct merge collision with an
  actively-working sibling stream (no SOW-10 visible yet in coverage-90's
  own sow/ dir, meaning that chain is mid-flight on its own branch,
  uncommitted to the sows repo). This is circle-of-control discipline,
  not a blocker on THIS stream's own charter."
next_three_acts: ["re-verify git merge-base origin/main HEAD fresh
  (every round, not just once)", "check zeo --inbox
  quackverse-lint-mypy-backlog AND quackverse-coverage-90 for whether
  RULING-246's two sites have landed by the time of the next round --
  re-verify live, don't assume from board state", "continue mechanical
  clustering on the current 414 error list, staying off
  google/drive/service.py and google/mail/operations/email.py's
  download_email function until RULING-246 is confirmed landed or
  explicitly re-scoped to this chain"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict
branch: quackverse-lint-mypy-backlog/round17-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 7a8100c1
done_when: |
  N/A -- this is a HELD/HANDOVER record. A continuing session's own SOW
  states its own done_when. The chain's own eventual target (0 mypy
  errors) is unchanged.
restaufwand: |
  414 mypy strict errors remain (down from 444 at this SOW's start -- 30
  cleared this session, one commit, zero regressions). Trend: FALLING
  every round/session since round 10 (842->619->532->507->496->445->444
  ->414). No new production bug found this session -- purely typing
  hygiene on the llms client family plus one minor log-format fix.
ledger:
  - claim: rebase-onto-master-merge-before-continuing
    state: SHIPPED
    commit: 160abd41
    gate: "git merge-base origin/main HEAD, work_repo, before any further
      work this session"
    check: "Confirmed origin/main had moved to 160abd41 (Master's own
      merge of the prior RULING-247 fix commit). git diff 6082c092
      origin/main --stat returned EMPTY (content-identical, just the
      merge commit on top). git rebase origin/main: 'Successfully
      rebased', zero conflicts. Post-rebase: HEAD == merge-base ==
      origin/main == 160abd41, all three identical."
  - claim: ruling246-cross-stream-territory-confirmed-not-touched
    state: FINDING
    commit: 7a8100c1
    gate: "live, non-mocked interpreter execution (not make verify -- an
      investigation, not a code landing) plus a directory-existence check
      on the sibling chain's own sow/ dir"
    check: "Fresh src-first pattern-recognition pass (this round's own
      standing charter) surfaced google/drive/service.py:416
      (standalone.join_path(download_path).parent -- AttributeError,
      'DataResult' object has no attribute 'parent', confirmed live) and
      google/mail/operations/email.py:178 (download_email's
      filepath = str(standalone.join_path(storage_path, filename)) --
      still unwrapped, same disease shape my own chain's RULING-245 fixed
      elsewhere in this same file via _unwrap_join_path, but that helper
      is not yet routed through this call site). Read RULING-246 in full
      (org repo, projects/quackverse/ruling/) -- both sites are its own
      named findings, s1.1 (email.py, three call sites -- two of the
      three, at handle_attachment lines 396/406, ARE already resolved by
      this chain's own RULING-245 landing at commit 80b5097c, confirmed
      by grep: _unwrap_join_path exists and is called at line 454; only
      download_email's line 178 remains open) and s1.2 (drive/service.py,
      citing RULING-243's own already-authorized-but-never-landed fix).
      RULING-246's own s5 reception addresses quackverse-coverage-90 by
      name, not this chain. Checked
      /Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/sow/coverage-90/
      -- latest filed SOW is still SOW-9 (the round7-stalled handover
      read at this session's own boot); RULING-246 cites
      'quackverse-coverage-90#10' as its requesting SOW, meaning that
      chain has a SOW-10 in flight on its own branch not yet visible in
      the sows repo -- confirms an active sibling claim on these two
      exact sites. NOT touched, per circle-of-control (CLAUDE.md s7) and
      the RULING-246 process-gap lesson itself (s1.3: a ruling addressed
      to one stream landing via a DIFFERENT stream's uncoordinated fix is
      exactly the kind of gap that ruling names as a problem, not a
      pattern to repeat). Recorded here as a cross-reference for the
      record, not escalated as this chain's own ruling-request -- the
      authorization already exists (RULING-243 for 1.2, RULING-246 for
      1.1's remaining site), it is a landing-coordination question for
      Master or coverage-90, not a design question for this chain to
      re-litigate."
  - claim: llms-clients-kwargs-dict-typing-shipped
    state: SHIPPED
    commit: 7a8100c1
    gate: "make lint + make typecheck + make test-fast"
    check: "make lint 0, make typecheck 444->414 (30 findings cleared:
      14 in openai.py, 12 in anthropic.py, 4 in ollama.py), make
      test-fast 1567 passed/4 skipped/0 failed unchanged, all 263 tests
      in quack-core/tests/test_integrations/llms/ individually confirmed
      passing post-fix. Root cause: openai.py/anthropic.py/ollama.py each
      build a plain dict literal (kwargs, params, request_data) that
      mypy infers a narrow value type for from its first entries, then
      splat/pass it into a third-party SDK call (OpenAI(**kwargs),
      client.messages.create(**params), requests.post(json=...)) whose
      real, precisely-typed signature has no local protocol -- every
      mismatched parameter produces its own arg-type error from the
      single splat site (28 in openai.py's own dict[str, object] before
      this fix, one line, mypy expanding every one of the SDK's many
      named kwargs). Confirmed live via a minimal reproduction
      (dict[str, Any] splat against a typed function accepted cleanly;
      dict[str, object] splat against the same function produced the
      identical per-parameter cascade shape) before applying anywhere.
      Annotated each dict explicitly as dict[str, Any] and each file's
      self._client attribute (previously bare '= None') the same way,
      matching the EXISTING `-> Any` / noqa: ANN401 reasoning already
      documented on each file's own _get_client method a few lines above
      each site -- not a new justification invented for this fix, the
      precedent for 'no local protocol exists for this third-party type'
      was already live in the same files. Also fixed one real, minor,
      log-only bug in ollama.py (not the same root cause): a
      JSONDecodeError handler logged f'{line}' where line is raw bytes
      from response.iter_lines() (no decode_unicode=True) -- silently
      renders as the Python repr of bytes rather than raising, caught
      by mypy's own str-bytes-safe check, fixed to f'{line!r}' per
      mypy's own suggested resolution. No test file touched, no
      production behavior changed beyond that one log message's format."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 35 (n:39) — llms clients cluster shipped, 444 to 414 mypy, RULING-246 cross-stream territory confirmed and correctly left untouched

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 34 (n:38, the RULING-247 landing SOW)

## 0 — session arc

Master merged SOW-38's RULING-247 work to `main` at `160abd41` (both gates
re-verified live, byte-identical: lint 0, test-fast 1567/4/0, typecheck
444/102), confirmed the session total for this chain (532→444 mypy across
five commits, four production bugs found and correctly pinned/escalated,
zero regressions across any merge), and directed continuing mechanical
clustering on the current 444 per this stream's own SOW-38 carry-forward.

Continuing from that merge, this session:

1. **Rebase-verified** onto the fresh `origin/main` tip (`160abd41`) —
   content-identical to the prior branch tip, clean rebase, zero
   conflicts.
2. **Ran the standing src-first pattern-recognition pass** (this round's
   own charter) and surfaced two sites matching the disease family this
   chain has fixed all session — but both turned out to be a DIFFERENT
   stream's already-ruled, already-authorized, in-flight territory (s1
   below). Correctly did NOT touch either.
3. **Shipped one mechanical cluster** on genuinely unclaimed ground: the
   `llms/clients/` family's SDK-kwargs-dict typing gap (30 findings, zero
   regressions).

## 1 — the RULING-246 cross-stream finding, and why it was NOT fixed here

Fresh recon on `google/drive/service.py:416` and `google/mail/operations/
email.py:178` confirmed both are live, real bugs matching this chain's own
well-established Result-unwrap disease shape — but reading `RULING-246` in
full (filed by Master, in the org repo) revealed both are **already ruled
on and authorized**, addressed explicitly to `quackverse-coverage-90` (its
own s5 reception names that stream by id), not this chain. Checking
`quackverse-coverage-90`'s own `sow/` directory found only through SOW-9
filed (the round7-stalled handover read at this session's own boot) —
RULING-246 itself cites `quackverse-coverage-90#10` as its requesting SOW,
confirming that chain has active, uncommitted work in flight on its own
branch targeting these exact two sites right now.

**Deliberately not touched.** Fixing either site from this chain would
risk a direct merge collision with an actively-working sibling stream, and
RULING-246's own s1.3 names EXACTLY this kind of uncoordinated cross-stream
landing gap as a problem worth a process note — repeating the pattern
here, even with good intentions, would be the wrong lesson to draw from a
ruling that just diagnosed it. This is circle-of-control discipline
(CLAUDE.md §7: warts outside your scope are RECORDED, not fixed), applied
correctly for the first time this session to a finding that is NOT this
chain's own charter, as opposed to every prior finding this session (which
were all squarely inside this chain's own `lint-mypy-backlog` scope and
correctly pinned-then-escalated to a ruling addressed to THIS chain).

One partial overlap worth noting for the record: RULING-246's own s1.1
named THREE `email.py` call sites (`handle_attachment` lines 396/406,
`download_email` line 178) as needing the fix — but TWO of those three are
already resolved by this chain's OWN `RULING-245` landing (commit
`80b5097c`, the `_unwrap_join_path` helper, confirmed live via grep this
session). Only `download_email`'s line 178 remains genuinely open. This is
recorded here as a courtesy cross-reference (RULING-246's own text
anticipated exactly this possibility and asked the implementing stream to
check), not claimed as this chain's own fix — the remaining fix work
(routing `download_email` through the existing helper, or an equivalent)
is still `coverage-90`'s to land, citing whichever ruling it determines is
still open after its own live check.

## 2 — the shipped cluster

`llms/clients/openai.py`, `anthropic.py`, `ollama.py`: each builds a plain
dict literal that mypy narrowly infers from its first entries, then splats
it into a third-party SDK call with no local protocol. Annotated each
`dict[str, Any]`, matching the EXISTING `-> Any` reasoning already
documented on each file's own `_get_client` method (not a new
justification invented for this fix). Verified the fix shape with a
minimal standalone reproduction before applying anywhere (a `dict[str,
Any]` splat against a typed function is accepted cleanly; a `dict[str,
object]` splat against the same function produces the identical
per-parameter cascade). Also fixed one small, genuinely distinct, log-only
bug in `ollama.py` (bytes rendered via `{line}` instead of `{line!r}`,
caught by mypy's own `str-bytes-safe` check). 30 findings cleared, all 263
tests in the `llms/` test tree individually confirmed passing post-fix.

## 3 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted).
- No `quack-core` directory/package/import-path changes.
- No blanket `# type: ignore` — the `dict[str, Any]` annotations are a
  precedented, narrow, well-justified typing fix, not a suppression.
- Circle of control: RULING-246's two named sites recorded, not fixed —
  first time this discipline was exercised this session against a live,
  confirmed-real bug (every prior finding this session was inside this
  chain's own scope).
- `sow-lint`: still not locatable in this environment.
- Channel audit: all decisions, the cross-stream finding, and this
  handover are filed in the SOW chain, not chat prose. No exceptions.

## 4 — carry-forward

- **414 mypy errors remain.** Trend: FALLING every round/session since
  round 10 (842→619→532→507→496→445→444→414).
- **Two sites confirmed live-broken but NOT this chain's to fix**:
  `drive/service.py:416` (RULING-243/246, `coverage-90`'s), `mail/
  operations/email.py:178` (RULING-246, `coverage-90`'s, download_email
  only — `handle_attachment`'s two sites already fixed by this chain).
  A future round should re-check live whether `coverage-90` has landed
  these before assuming they're still open.
- Named debt carried forward, unchanged: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35), `examples/
  toolkit_usage.py`'s confirmed-needs-full-rewrite status (SOW-30),
  `test_plugins/test_protocols.py`'s uncollected-pytest-class gap
  (likely `quackverse-coverage-90`'s lane).

## 5 — resume pointer

Branch `quackverse-lint-mypy-backlog/round17-strict` @ `7a8100c1`, pushed
to origin. Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict`
clean. A continuing session should re-verify `git merge-base origin/main
HEAD` fresh (every round, not just once), re-check live whether
`coverage-90` has landed RULING-246's fixes (do not assume from this SOW
alone — verify against current `main`), then continue mechanical
clustering on the current 414 the same way this session's own commit did
— staying off `google/drive/service.py` and `google/mail/operations/
email.py`'s `download_email` function until that's confirmed either
landed or explicitly re-scoped to this chain.

— quackverse-lint-mypy-backlog, round 17 continuation, 2026-08-16
