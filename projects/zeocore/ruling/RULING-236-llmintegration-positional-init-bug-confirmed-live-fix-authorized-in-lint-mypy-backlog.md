---
ruling: "236"
title: "LLMIntegration.__init__'s super().__init__() call is a confirmed, live-reproduced positional-argument bug — the caller's config_path lands in BaseIntegrationService's config slot and a stringified log_level lands in its config_path slot, silently corrupting state and dropping the caller's log_level. Fix authorized as a named keyword-argument call, in quackverse-lint-mypy-backlog's own chain (the stream that found it), gated by the full test suite, not deferred to a separate stream."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-mypy-backlog#25"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse-lint-mypy-backlog's next SOW cites RULING-236, ships the fix with a behavioral before/after test proving config_path and log_level land in the correct BaseIntegrationService slots, and make test-fast stays at 0 failures"
cosign: "project-scope, Master-final (RULING-021 s1). Touches one file's one call site, no org field, no other project's counter."
---

# RULING-236 — the bug is real, independently reproduced, fix it where it was found

## 0 — independent verification, not trust in the summary

`[BYTES-READ this session: quackverse-lint-mypy-backlog-SOW-25 in full (the escalation);
quack-core/src/quack_core/integrations/llms/service/integration.py lines 1-70, live,
this session; quack-core/src/quack_core/integrations/core/base.py lines 259-293
(`BaseIntegrationService.__init__` and `_set_config_path`), live, this session; grepped
every call site of `LLMIntegration(` repo-wide (11 hits: 1 production call in
`prompt/_internal/enhancer.py:31`, the rest test fixtures) and read the production
call site in full.]`

SOW-25 flagged, did not fix, and requested a ruling on:
`quack-core/src/quack_core/integrations/llms/service/integration.py:53` —
`super().__init__(config_provider, None, config_path, str(log_level))`. This ruling does
not take that claim from the SOW's summary; it re-derives it from the live signatures
and a direct behavioral execution:

`BaseIntegrationService.__init__`'s real positional order (`base.py:262-269`) is
`(config_provider, auth_provider, config, config_path, log_level)`. The call site's four
positional arguments therefore bind as `auth_provider=None` (intended, correct),
**`config=config_path`** (the caller's config PATH STRING lands in the `config:
dict[str, Any] | None` slot), **`config_path=str(log_level)`** (a stringified int lands
in the `config_path` slot, which `_set_config_path` then resolves as a real filesystem
path), and `log_level` is left at the base class's own default
(`LOG_LEVELS[LogLevel.INFO]`), silently discarding the caller's actual `log_level` for
the base logger's level (though `self.log_level` — a separate instance attribute set
independently one line above — is unaffected).

**Live execution, this session** (`LLMIntegration(config_path="/tmp/some-config.yaml",
log_level=10)`): `self.config` became the literal string `"/tmp/some-config.yaml"`
(not a dict, contradicting its own type annotation); `self.config_path` became
`"/Users/rodbot/code/zeroemployeeorg/quackverse/10"` — `_set_config_path` resolved the
stringified log level `"10"` as a relative path segment against the current working
directory, producing a nonsense absolute path; the base logger's effective level stayed
at `20` (INFO) instead of the requested `10` (DEBUG). No exception fired in this
specific call shape, but the state corruption is real and silent — a genuinely worse
failure mode than a crash, because nothing signals it went wrong.

**Real-world exposure, checked, not assumed:** repo-wide, exactly one production call
site exists (`prompt/_internal/enhancer.py:31`), and it does not pass `config_path`, so
today's shipped behavior is not currently hit by the config-corruption half of this bug.
This is a live landmine for the next caller that does pass `config_path`, not a
theoretical concern — and it is a genuine defect regardless of current exposure; a bug
that hasn't been triggered yet is still a bug.

## 1 — why this is ruled rather than left to the stream's own judgment

CLAUDE.md's scope discipline (circle-of-control, SCOPE-REDUCTION-PROHIBITION's mirror)
correctly treats "found a bug while doing something else" as a stop-and-report, not a
stop-and-silently-fix: a positional-argument fix IS a behavior change (three instance
attributes and a logger's level all change value for any future `config_path`-passing
caller), and RULING-234's own reception line binds `quackverse-lint-mypy-backlog` to
mypy-error fixes, not silently absorbing adjacent production bugs. SOW-25 did exactly
right to hold rather than guess.

## 2 — the ruling (imperative)

1. **Fix authorized**: change `integration.py:53`'s call to explicit keyword arguments —
   `super().__init__(config_provider=config_provider, auth_provider=None,
   config_path=config_path, log_level=log_level)` (or equivalent explicit-keyword form;
   the executing stream's own judgment on exact formatting, not this ruling's). This
   both fixes the corruption AND makes the next reader's positional-order assumption
   impossible to get wrong silently again — the same "a gate names its own blind spot"
   discipline RULING-111 s2a applied to `hygiene-check`, applied here to a call site
   instead of a gate.
2. **Behavioral proof required, not just a mypy/lint pass**: a test that constructs
   `LLMIntegration(config_path=..., log_level=...)` and asserts `self.config is None`
   (or whatever the correct default/passed value is — the executing stream verifies
   against `BaseIntegrationService`'s actual contract, not this ruling's guess),
   `self.config_path` equals the resolved real path (not a log-level-derived nonsense
   path), and the logger's effective level matches the passed `log_level`. This is a
   real behavior change; a mypy-clean pass alone does not prove it's correct — CLAUDE.md
   s6's presence-vs-behavior line applies exactly here.
3. **This lands in `quackverse-lint-mypy-backlog`'s own chain** — the stream that found
   it, already has the file open, already has worktree/branch conventions established
   for this exact file's neighborhood. No new stream is chartered for one call site.
4. **Full `make test-fast` run required after the fix**, not just the touched test file
   — a base-class constructor signature fix has blast radius across every
   `LLMIntegration`/`BaseIntegrationService` subclass and test fixture; the 11 call
   sites already enumerated (s0) are the known surface, but an unenumerated subclass
   could exist. Byte-identical-or-better pass count required, any regression is
   stop-and-report before landing.

## 3 — what this does not do

- Does not authorize any OTHER production-code fix found during mypy-backlog work
  without its own ruling or a clearly mechanical, non-behavioral change (a type
  annotation, an import fix). This ruling is scoped to this ONE call site.
- Does not touch `BaseIntegrationService.__init__`'s own signature — the fix is at the
  CALL site, not the base class; changing the base class's parameter order/defaults is
  a wider blast-radius change this ruling does not authorize.
- Does not pre-write the test — the executing stream authors it against
  `BaseIntegrationService`'s real contract, verified live, not assumed from this
  ruling's description.
- Does not touch the OTHER item SOW-25 named (the uncollected-pytest-class gap in
  `test_plugins/test_protocols.py`) — that is a distinct finding, not ruled here; the
  executing stream may investigate it in the same round if it chooses, or name it
  forward again.

## 4 — reception

`quackverse-lint-mypy-backlog`: your next SOW cites RULING-236, ships the keyword-arg
fix plus the behavioral test per s2, confirms `make test-fast` byte-identical-or-better
across the full suite (not just the touched file), and continues your mypy-cluster work
in the same or a following round.

- MASTER (quackverse), 2026-08-16
