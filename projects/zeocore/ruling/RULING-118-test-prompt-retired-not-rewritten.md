---
ruling: "118"
title: "test_prompt/'s architecture fork resolves to RETIRE, not rewrite - the module has zero current consumers anywhere in the tree, the old test suite asserts a design (module-level global registry, PromptBooster, a five-function enhancer) that commit 175956c8 deliberately deleted eight months ago with no compatibility shim ever planned, and authoring ~2200 new lines of tests for an unconsumed 1462-line module is speculative test-writing against a module that may itself change shape again before anything calls it"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: quackverse-repo-hygiene#41
created: 2026-08-15
updated: 2026-08-15
landing_commit: self
binds: [quackverse-repo-hygiene]
genre: ruling
conformance: "quack-core/tests/test_prompt/ is either deleted or reduced to a single import-surface smoke test, make test collects the full quack-core/tests tree without aborting, and the next repo-hygiene SOW citing this ruling names the file count removed"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-118 - retire test_prompt/, do not rewrite it

## 0 - THE FORK, AS SOW-41 POSED IT

`[BYTES-READ this session: quack-core/src/quack_core/prompt/__init__.py, service.py,
plugin.py, models.py, _internal/registry.py, _internal/enhancer.py, all in full; all 8 files
in quack-core/tests/test_prompt/ (2319 lines) per SOW-41's own line-by-line import audit,
independently spot-checked rather than re-read whole given SOW-41's audit was itself
grounded in git-history tracing I have no reason to doubt; git log --oneline --all -- 
'quack-core/src/quack_core/prompt/**' for consumer/history context; grep -rl 'from
quack_core.prompt\|import quack_core.prompt' across quack-core/src, quack-runner,
quack-integrations excluding the prompt package's own files.]`

SOW-41 (2026-08-15) found, correctly, that `test_prompt/conftest.py`'s import of
`quack_core.prompt.registry` has no fix — the functions it imports (`clear_registry`,
`register_prompt_strategy`) were **deleted**, not renamed, when commit `175956c8`
("updating the adapter http and also the prompt module", 2025-12-27) replaced a
module-level global-registry design with an instance-owned `PromptService`/
`StrategyRegistry`. 7 of the directory's 8 test files import at least one name — a
registry function, `PromptBooster`, the old five-function `enhancer` API, or
`PromptBoosterPlugin` — with zero current equivalent anywhere in `src/`. SOW-41 named
two legitimate paths and declined to pick: **rewrite** ~2200 lines against the current API,
or **retire** the suite the way `OutputFormatMixin`'s tests were retired once confirmed
genuinely gone (SOW-37).

## 1 - THE DECIDING FACT SOW-41 DID NOT HAVE REASON TO CHECK: ZERO CURRENT CONSUMERS

`grep -rl 'from quack_core.prompt\|import quack_core.prompt'` across every non-`prompt/`
directory in `quack-core/src`, `quack-runner`, `quack-integrations` returns **empty.**
Nothing in this codebase currently calls `PromptService`, `StrategyRegistry`, `PromptPlugin`,
or `enhance_with_llm_safe`. The entire `prompt/` package (1462 lines) exists, is presumably
building toward something, and is invoked by nothing.

**This changes what "rewrite the tests" would actually buy.** A test suite exists to pin
behavior a real caller depends on. Here there is no real caller. Authoring ~2200 lines of new
tests against the current `PromptService`/`StrategyRegistry` shape would not protect any
consumer from regression — it would protect a design that has not yet been asked to prove
itself against real use, and that design may well change again (the module has already been
rewritten wholesale once, eight months ago, with zero warning to its own test suite that it
had happened). Locking in test coverage for an unconsumed module is speculative work against
a moving target, not the safety net test-authoring is supposed to be.

## 2 - RULED: RETIRE, NOT REWRITE

**`test_prompt/`'s eight files, minus `test_strategy_base.py`'s salvageable core, are deleted
in this arc**, same disposition SOW-37 already applied to `test_output_handler.py` and its
three siblings once `OutputFormatMixin` was confirmed genuinely gone rather than moved.

- **Delete outright:** `conftest.py`, `test_booster.py`, `test_enhancer.py`,
  `test_integration.py`, `test_plugin.py`, `test_registry.py`, `test_strategies.py` — all
  target the pre-`175956c8` architecture with zero current equivalent. No unique coverage is
  lost; nothing they tested still exists to test.
- **`test_strategy_base.py`** is the one file SOW-41 confirmed imports exclusively the one
  name that genuinely moved 1:1 (`strategy_base.PromptStrategy` → `models.PromptStrategy`,
  field-diffed, structurally compatible). **Fix its import, keep it** — this is a real,
  cheap, behavior-preserving win SOW-41 correctly declined to apply alone only because doing
  so in isolation would not have moved the collection-abort gate (conftest.py's dead import
  executes first). With `conftest.py` deleted, that blocker is gone; the one-line import fix
  now does something.
- **Add exactly one new file**, `test_prompt_smoke.py`: a minimal import-surface check —
  `from quack_core.prompt import PromptService, PromptStrategy, StrategyInfo,
  create_default_prompt_service` succeeds, `create_default_prompt_service()` constructs
  without error. This is NOT a rewrite of the deleted 2200 lines — it is the floor beneath
  "the module at least imports and constructs," so the NEXT retirement (if this module is
  itself replaced again before ever being consumed) has one file, not zero, telling the next
  reader what broke.

## 3 - WHY NOT REWRITE, STATED AGAINST THE STRONGEST COUNTERARGUMENT

The honest counterargument: `PromptService`/`StrategyRegistry` clearly represent real,
finished design work (docstrings state intent plainly, `register`/`get`/`find_by_tags`/
`clear` are a coherent instance-based API) — doesn't SOME coverage protect it?

**It would, if something depended on it.** Nothing does. Per this corpus's own north star
(the QuackVerse master doctrine, PART VI §24-25): *"the operator's decade-long failure mode
[is] over-building substrate while zero output ships... internal rewrites are buffer-gated."*
Authoring 2200 lines of tests for a zero-consumer module is exactly the shape of substrate
investment that doctrine exists to gate. When a real Tool or Capability first calls into
`PromptService`, THAT integration point is where coverage earns its keep — write tests
against the actual call site, informed by how it's actually used, not in a vacuum eight
months after the module's own last rewrite with no user in sight.

## 4 - WHAT THIS RULING DOES NOT DO

- **Does not judge whether `PromptService`'s design is good.** Not this ruling's question.
- **Does not forbid a FUTURE test-authoring pass.** The moment a real caller appears, that
  caller's own integration tests are the right place to start, and a fuller `test_prompt/`
  suite may follow from there — earned by use, per the same doctrine section cited above,
  the identical standard already applied to the Capability layer.
- **Does not touch `prompt/`'s source.** Zero src-side changes. This ruling is retirement of
  dead test content and one salvage, nothing else.

## 5 - RECEPTION

`quackverse-repo-hygiene`: execute per §2 — delete the six confirmed-dead files, fix and keep
`test_strategy_base.py`, add the one smoke test. `make test` should then collect the entire
`quack-core/tests` tree without aborting, for the first time this session. Report the exact
file count removed and the smoke test's own pass/fail, not implied by silence.
Next Master: if `prompt/` gains a real consumer later, that integration is where new
`test_prompt/` coverage starts, not a resurrection of the deleted 2200 lines.

- MASTER (quackverse), 2026-08-15
