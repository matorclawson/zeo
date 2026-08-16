---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 36
n: 40
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 39
status: HELD
resolved_by: null
lifecycle: HANDOVER
issue_first: true
requested_by: "self, continuing round17 after Master confirmed
  coverage-90 round7 is genuinely mid-flight on RULING-246's two sites
  (drive/service.py:416, mail/operations/email.py:178), and directed
  continued mechanical clustering on 414 with a live re-verification
  before assuming either way"
standdown_cause: GATE-CLOSED
standdown_ground: "session pausing at a clean, gate-green commit
  (54f65786) with no obstruction: no ruling-request is open, no
  chartered floor is unmet. Re-verified RULING-246's two sites live at
  session start -- both still unfixed on current main (68804e70),
  confirming coverage-90's own work is genuinely still in flight, not
  assumed from Master's prior message alone. Continued to stay off both
  sites and the whole google/drive + google/mail file family this
  session as a precaution (broader than the two exact named sites),
  picking github/service.py instead -- a different integration family,
  named nowhere in RULING-246."
next_three_acts: ["re-verify git merge-base origin/main HEAD fresh
  (every round, not just once)", "re-verify live whether coverage-90 has
  landed RULING-246's two sites before assuming either way -- do not
  trust this SOW's own snapshot, it will already be stale", "continue
  mechanical clustering on the current 401 error list, same discipline
  as this session's own commit"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict
branch: quackverse-lint-mypy-backlog/round17-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 54f65786
done_when: |
  N/A -- this is a HELD/HANDOVER record. A continuing session's own SOW
  states its own done_when. The chain's own eventual target (0 mypy
  errors) is unchanged.
restaufwand: |
  401 mypy strict errors remain (down from 414 at this SOW's start -- 13
  cleared this session, one commit, zero regressions). Trend: FALLING
  every round/session since round 10 (842->619->532->507->496->445->444
  ->414->401). No new production bug found this session -- purely a
  typing-narrowing/defensive-guard fix on a verified-safe invariant, plus
  one narrowly-scoped ignore with an explicit non-escalation rationale.
ledger:
  - claim: rebase-onto-master-merge-before-continuing
    state: SHIPPED
    commit: 68804e70
    gate: "git merge-base origin/main HEAD, work_repo, before any further
      work this session"
    check: "Confirmed origin/main had moved to 68804e70 (Master's own
      merge of the prior llms-clients commit). git diff 7a8100c1
      origin/main --stat returned EMPTY (content-identical, just the
      merge commit on top). git rebase origin/main: 'Successfully
      rebased', zero conflicts. Post-rebase: HEAD == merge-base ==
      origin/main == 68804e70, all three identical."
  - claim: ruling246-sites-reconfirmed-still-open-not-touched
    state: FINDING
    commit: 54f65786
    gate: "live grep + file read against current main, per Master's own
      explicit instruction to re-verify rather than assume"
    check: "grep -n 'join_path(download_path).parent' quack-core/src/
      quack_core/integrations/google/drive/service.py -- still present
      at line 416, unchanged from prior session's own finding. Read
      quack-core/src/quack_core/integrations/google/mail/operations/
      email.py lines 175-180 -- download_email's filepath = str(
      standalone.join_path(storage_path, filename)) still unwrapped,
      unchanged. Confirms coverage-90's own round 7 is genuinely still
      in flight on these exact two sites (matching Master's own account
      of sending that stream back to rebase and resolve a conflict with
      this chain's earlier RULING-245 landing). Continued to stay off
      both sites this session, and broadened the precaution to the whole
      google/drive + google/mail file family (not just the two exact
      lines) to avoid any risk of touching a file coverage-90's own
      branch might also be mid-edit on."
  - claim: github-service-null-guards-shipped
    state: SHIPPED
    commit: 54f65786
    gate: "make lint + make typecheck + make test-fast, plus a minimal
      standalone mypy reproduction confirming the narrowing-across-a-
      helper-call-boundary limitation before applying the fix anywhere"
    check: "make lint 0, make typecheck 414->401 (13 findings cleared),
      make test-fast 1567 passed/4 skipped/0 failed unchanged, all 150
      tests in quack-core/tests/test_integrations/github/ individually
      confirmed passing post-fix. self.client (GitHubClient | None) and
      self.config (dict[str, Any] | None) are both verified-safe
      invariants by construction -- self.client is only ever set
      non-None together with self._initialized = True in
      _create_github_client (confirmed via grep: no other assignment
      site exists), and initialize()'s own call order always runs
      _check_config_available() (validates self.config is not None)
      before _resolve_auth_token()/_create_github_client() are reached
      (confirmed by reading initialize()'s full body). Verified live,
      via a minimal standalone reproduction BEFORE applying the fix
      anywhere in the real file, that mypy genuinely cannot narrow
      self.X across a helper method's own internal None-check (a
      class with self.client: Optional[str], a helper returning
      Optional[str] as an error sentinel after checking self.client is
      None internally, and a caller checking the helper's return value
      -- mypy still flags self.client.upper() as union-attr in the
      caller). Added explicit `if self.client is None` / `if self.config
      is None` guards at 9 call sites, returning the same
      IntegrationResult.error_result shape already used throughout this
      file -- a genuine defensive strengthening (catches a
      theoretically-possible future state where the invariant breaks by
      a later code change), not a behavior change to any currently-
      reachable path. Also handled list_pull_requests's state parameter
      narrowly: GitHubClient.list_pull_requests declares
      Literal['open', 'closed', 'all'] while the service method's own
      signature is the wider str (matching GitHubIntegrationProtocol) --
      attempted narrowing the service signature to match, which
      correctly triggered mypy's own [override]/Liskov-substitution
      error against the protocol (confirmed live, then reverted).
      Settled on a single narrowly-scoped `# type: ignore[arg-type]`
      at the one call site instead, with an explicit comment stating why
      no new runtime validation was added (that would be a genuine
      production-behavior change -- rejecting a previously-passed-
      through-to-the-API value -- outside this round's typing-hygiene
      scope, and this stream's own charter says escalate rather than fix
      unilaterally on anything production-behavior-affecting)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 36 (n:40) — github service.py null-guard cluster shipped, 414 to 401 mypy, RULING-246 sites reconfirmed still open

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 35 (n:39, the llms-clients cluster + RULING-246 cross-stream note)

## 0 — session arc

Master merged SOW-39's llms-clients work to `main` at `68804e70` (both
gates re-verified live, byte-identical: lint 0, test-fast 1567/4/0,
typecheck 414/99), confirmed `coverage-90` round 7 is genuinely mid-flight
on RULING-246's two named sites (Master sent that stream back to rebase
and resolve a conflict with this chain's own earlier RULING-245 landing —
exactly the collision this chain's own stand-down avoided by not touching
those sites itself), and directed continued mechanical clustering on 414
with an explicit instruction to re-verify live whether `coverage-90` has
landed the fix before assuming either way — not trust the prior message
alone.

Continuing from that merge, this session:

1. **Rebase-verified** onto the fresh `origin/main` tip (`68804e70`) —
   content-identical to the prior branch tip, clean rebase, zero
   conflicts.
2. **Re-confirmed live, per Master's explicit instruction**, that both
   `drive/service.py:416` and `email.py:178`'s `download_email` are still
   unfixed on current `main` — `coverage-90`'s own work is genuinely
   still in flight, not assumed. Continued to stay off both sites this
   session, broadening the precaution to the whole `google/drive` +
   `google/mail` file family (not just the two named lines) as an extra
   margin of safety against any risk of touching a file `coverage-90`'s
   own branch might also be mid-edit on.
3. **Shipped one mechanical cluster** on genuinely unclaimed ground:
   `github/service.py`'s `self.client`/`self.config` None-narrowing gap
   (13 findings, zero regressions).

## 1 — the shipped cluster, and the design decisions inside it

`github/service.py` has two attributes (`self.client: GitHubClient |
None`, `self.config: dict[str, Any] | None`) that are verified-safe
invariants by construction — `self.client` is only ever set non-None
together with `self._initialized = True` in one place
(`_create_github_client`), and `initialize()`'s own call order always
validates `self.config is not None` (via `_check_config_available()`)
before either downstream method that assumes it is ever reached. mypy
cannot see either invariant across the intermediate helper-method call
boundary — confirmed with a standalone minimal reproduction BEFORE
touching the real file, to make sure the fix shape was right rather than
guessing.

Added explicit `if self.client is None` / `if self.config is None` guards
at 9 call sites, returning the file's own already-established
`IntegrationResult.error_result` shape. This is a genuine defensive
strengthening (protects against a hypothetical future code change that
breaks the invariant), not a change to any currently-reachable behavior.

One narrower design decision, made explicitly rather than silently:
`list_pull_requests`'s `state` parameter is `str` on the service method
(matching `GitHubIntegrationProtocol`) but `Literal["open", "closed",
"all"]` on the underlying `GitHubClient`. Attempted narrowing the service
method to match the client — this correctly triggered mypy's own
`[override]` error (Liskov substitution violation against the protocol),
confirmed live, then reverted. Landed on a single, narrowly-scoped `#
type: ignore[arg-type]` at the one call site instead, with an explicit
comment stating why no new runtime validation was added: adding a
rejection branch for invalid `state` values would be a genuine
production-behavior change (previously such values passed through to the
real API unvalidated), which is outside this round's typing-hygiene scope
and this stream's own standing charter to escalate rather than fix
unilaterally on anything production-behavior-affecting.

## 2 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted).
- No `quack-core` directory/package/import-path changes.
- One narrowly-scoped `# type: ignore[arg-type]` (the `list_pull_requests`
  `state` parameter, s1 above) — not a blanket sweep, a single site with
  an explicit rationale comment.
- Circle of control: RULING-246's two sites re-confirmed live, still not
  touched, per Master's own explicit re-verification instruction.
- `sow-lint`: still not locatable in this environment.
- Channel audit: all decisions and this handover are filed in the SOW
  chain, not chat prose. No exceptions.

## 3 — carry-forward

- **401 mypy errors remain.** Trend: FALLING every round/session since
  round 10 (842→619→532→507→496→445→444→414→401).
- **Two sites still confirmed live-broken but NOT this chain's to fix**
  (re-verified this session, per Master's instruction): `drive/
  service.py:416`, `mail/operations/email.py:178` (`download_email`
  only). A continuing session should re-verify live again before
  assuming either way — this SOW's own snapshot will already be stale.
- Named debt carried forward, unchanged: `repo-restructure` (RULING-111
  s1/RULING-232/RULING-234 s1), the duplicate `LLMIntegration` class in
  `quack_core.integrations.llms.service` (SOW-35), `examples/
  toolkit_usage.py`'s confirmed-needs-full-rewrite status (SOW-30),
  `test_plugins/test_protocols.py`'s uncollected-pytest-class gap
  (likely `quackverse-coverage-90`'s lane), the shared `BaseIntegrationService.
  __init__`'s `log_level: int | str` vs `int` mismatch (seen now in both
  `github/auth.py` and `github/service.py`, left alone both times — a
  wider signature change affecting every integration subclass, out of
  this round's narrow-fix scope).

## 4 — resume pointer

Branch `quackverse-lint-mypy-backlog/round17-strict` @ `54f65786`, pushed
to origin. Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round17-strict`
clean. A continuing session should re-verify `git merge-base origin/main
HEAD` fresh (every round, not just once), re-check live whether
`coverage-90` has landed RULING-246's fixes (do not assume from this SOW
alone), then continue mechanical clustering on the current 401 the same
way this session's own commit did.

— quackverse-lint-mypy-backlog, round 17 continuation, 2026-08-16
