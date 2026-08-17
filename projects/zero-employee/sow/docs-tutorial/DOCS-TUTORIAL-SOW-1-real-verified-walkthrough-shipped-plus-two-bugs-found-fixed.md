---
sow: docs-tutorial
project: zero-employee
n: 1
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
resolved_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: cd3f9bd
done_when: "docs/tutorial.md exists, every command in it was actually run against a real scratch corpus with real output shown (not invented), and it's linked from the README -- met this filing"
restaufwand: 0
carry_forward:
  - "A pre-existing, unrelated test (test_digest_matches_the_real_bash_script_on_the_same_commit_range) is flaky near a minute boundary -- it asserts byte-identical output across two independently-timestamped subprocess runs, which can legitimately differ by a minute. Caught live during this session's own push (failed once, passed on retry). Not fixed here -- unrelated to the tutorial work, noted for a future small fix."
ledger:
  - claim: "readme-and-docs-audited-against-the-real-verb-surface"
    state: FINDING
    commit: self
    check: >-
      `zeo help --all` (the tool's own canonical listing) printed ~40 real
      verbs/flags with substantial detail already in the help text itself.
      README's own Command Reference table covered roughly 25 rows and missed
      sow set/add/remove, intake subcommands, mint, index, doctor, and cost-verb
      detail. Confirmed the user's complaint was grounded in a real gap (docs
      thinner than the actual surface, zero worked examples anywhere) rather
      than accepting "0 documentation" at face value -- README was 254 lines,
      docs/getting-started.md 86 lines, both real but thin and example-free.
    gate: "none — a documentation-coverage audit, not a project verify gate"
  - claim: "end-to-end-tutorial-shipped-every-command-actually-run"
    state: SHIPPED
    commit: zero-employee@cd3f9bd
    check: >-
      docs/tutorial.md walks intake capture -> mission -> propose (grounded in
      real file paths/line ranges, verified against real evidence-path and
      line-range rejection) -> promote to SOW -> a design fork escalated via
      RULING-REQUESTED -> answered by a filed ruling, delivered via
      resolved_by -> zeo --priority ranking the result. Built against a real
      scratch corpus at /tmp/zeo-tutorial-corpus, every command run for real,
      every shown output pasted from an actual run, not written from memory of
      what the tool should do. Linked from README's Quick Start and
      Documentation sections.
    gate: "none — a documentation artifact; verified by actually running every command shown, recorded per-command in the doc's own build process"
  - claim: "spec-json-crash-found-and-fixed-live"
    state: SHIPPED
    commit: zero-employee@0854200
    check: >-
      Building step 3 of the tutorial for real, piping the mission's own
      natural-sounding prose expectation into --spec -, crashed with a raw
      json.JSONDecodeError traceback -- the ONLY unguarded failure path across
      all four --spec call sites (sow new, intake new, intake propose, intake
      promote), which otherwise consistently print a clean message + exit code
      for every other failure. Fixed with one shared _load_spec_json() helper;
      6 new regression tests (malformed JSON, missing file, valid-JSON-but-
      not-an-object) across all four commands. make verify: 688 passed.
    gate: "make verify"
  - claim: "done-when-type-field-mismatch-found-and-fixed-live"
    state: SHIPPED
    commit: zero-employee@74a75a2
    check: >-
      Building the same tutorial step, a done_when item spelled with type:
      "command" but only `criterion` set (the natural mistake -- the tool's own
      mission questions ask for a "criterion" regardless of type) passed
      validation cleanly, then rendered the literal string "`None` -> exit 0"
      into the shipped SOW body. Fixed with a pydantic model_validator on
      DoneWhenItem enforcing type/field correspondence, message naming the
      likely intended fix. 2 new tests (the malformed shape rejected; a
      well-formed companion still accepted, proving no over-correction).
      make verify: 690 passed.
    gate: "make verify"
---

# DOCS-TUTORIAL-SOW-1 — a real, verified tutorial, plus two bugs the writing process found and fixed

## 0 — what prompted this

The operator's own words: "you need to provide documentation and examples
and best practices for everything, this is an open source repo but it has 0
documentation and even the readme is extremely basic." Verified before
acting rather than accepted at face value (per this org's own doctrine, the
repo wins — check bytes before building): the README was 254 lines, not
empty, and `docs/getting-started.md` existed at 86 lines. But `zeo help
--all` (the tool's own canonical listing) shows ~40 real verbs; the README's
own Command Reference table covered roughly 25. More importantly: **zero
worked examples existed anywhere** — no walkthrough of the actual governance
workflow (intake → grounded proposal → SOW → ruling → priority) this tool
exists to support. The operator's complaint was grounded, even though "0
documentation" overstated the literal count.

Asked the operator to prioritize given the real scope (a real tutorial vs.
completing the CLI reference vs. documenting the methodology vs. all three
as a multi-part effort) rather than guess. Chose: a real end-to-end
tutorial first.

## 1 — the tutorial, built by actually running every command

`docs/tutorial.md` walks one real scenario (adding a health-check endpoint
to a service) through the full governance lifecycle: `zeo intake` capture,
`zeo intake mission`/`propose`/`promote` (grounding a proposal in real file
paths and line ranges, with the evidence-verification rejections shown as
real, deliberate behavior, not glossed over), the resulting SOW, escalating
a design fork via `status: RULING-REQUESTED`, filing and delivering a
ruling via `resolved_by`, and `zeo --priority` ranking the result.

**Built against a real scratch corpus** (`/tmp/zeo-tutorial-corpus`), not
written from memory of what the tool should do — every command shown was
actually run, every pasted output is real. This surfaced two real defects
the tool's own documentation would otherwise have silently taught users to
work around or never notice.

## 2 — bug 1: `--spec` crashed with a raw traceback on non-JSON input

Step 3 of the tutorial (`zeo intake propose ... --spec -`) is the step most
likely to trip a new user — `zeo intake mission`'s own printed questions
read like they want prose answers, and `--spec` actually requires JSON.
Piping plain prose in crashed with an unhandled `json.JSONDecodeError`
traceback — the only unguarded failure path across all four `--spec` call
sites (`sow new`, `intake new`, `intake propose`, `intake promote`), every
other one of which already prints a clean message and a real exit code for
its other failure modes.

Fixed with one shared `_load_spec_json()` helper (file-not-found, JSON
syntax errors, and valid-JSON-but-not-an-object all now fail the same clean
way) rather than patching four call sites individually — the same
one-fix-not-N discipline this session's `git-dir-guard` fix used earlier.
Six new regression tests. `zero-employee@0854200`.

## 3 — bug 2: a `done_when` type/field mismatch silently rendered `None`

Building the same step correctly (once bug 1 was fixed), a `done_when` item
shaped `{"type": "command", "criterion": "..."}` — plausible, since the
field name `criterion` is what a human would reach for regardless of
type — passed schema validation cleanly, then the SOW renderer read the
never-set `command` field and literally wrote `` `None` → exit 0 `` into
the shipped SOW body. No error anywhere in the chain; a green validation
pass over garbage content.

Fixed with a `model_validator` on `DoneWhenItem` enforcing that
`type: "command"` requires a non-empty `command` field and
`type: "inspection"` requires a non-empty `criterion` field, with an error
message naming the likely intended fix. Two new tests — the malformed shape
now rejected, and a companion test proving a correctly-shaped item still
passes (no over-correction). `zero-employee@74a75a2`.

## 4 — one flaky test, caught and noted, not fixed

Pushing this work, `.githooks/pre-push`'s own gate went red once on
`test_digest_matches_the_real_bash_script_on_the_same_commit_range` — a
pre-existing, unrelated test that asserts byte-identical output between two
independently-timestamped subprocess runs, which legitimately differ by a
minute near a boundary (measured: failed comparing `07:18` against `07:19`
timestamps in otherwise-identical output). Retried the push; passed clean
the second time, confirming it was a timing flake, not a real regression
from this session's changes. Recorded as `carry_forward`, not fixed here —
out of scope for a documentation session, and the fix (excluding the
timestamp line from the byte-identical comparison, the same normalization
pattern the test already applies to ruling-citation differences) is small
and well-understood for a future pickup.

## CHANNEL AUDIT

The doc-scope decision (asked, not assumed), both bugs, and the flaky-test
finding are all recorded here plainly.

— Master (AGENT, RULING-206), 2026-08-17
