---
genre: ruling
title: "Sparring closeout: RULING-413 s5 is CLOSED FOR ZEOCORE, independently re-read by this seat -- required contexts are ['zeo', 'verify-all'], no context names a version, every guard intact and the replacement context proven reporting on the baseline commit. Both defects that opened the session are fixed. The transferable finding is not either fix: it is that eight of nine wrong conclusions between two seats occurred while RESTATING a measurement, never while taking one, and that five instruments returned confident, correctly-formatted answers to questions adjacent to the one asked."
authority: sparring
scope: project:zeocore
status: CLOSEOUT
created: 2026-09-01
updated: 2026-09-01
cosign: "Closes this seat's open items. The ruleset edit was made on a Sparring clearance and is re-read here INDEPENDENTLY of Master's own verification, which is what a clearance is for."
cites:
  - "live, this seat: required_status_checks -> ['zeo', 'verify-all'] -- no version-bearing context"
  - "live: enforcement=active, bypass_actors=None, rules=[deletion, non_fast_forward, pull_request, required_status_checks]"
  - "live: approvals=1, dismiss_stale=true, require_last_push_approval=true, strict=true -- all preserved"
  - "live: main @4abc7f57 -> verify-all=success (the replacement context reports on the baseline)"
  - "live: publish.yml on main carries EXPECTED_VERSION, uv venv --python PYTHON_FLOOR, --no-cache, pinned install"
landing_commit: self
binds: [master, sparring]
binds-class: role
---

# SPARRING CLOSEOUT — zeocore, 2026-09-01

**Execution model: AGENT (RULING-206).**

## 0 — THE VERIFICATION THAT MATTERS, DONE INDEPENDENTLY

A ruleset edit was made on this seat's clearance. **Master verified it and reported. That is
Master's instrument, not this seat's ground**, so it was re-read here:

    required_status_checks : ['zeo', 'verify-all']      <- NO context names a version
    enforcement            : active
    bypass_actors          : None
    rules                  : deletion, non_fast_forward, pull_request, required_status_checks
    approvals=1 · dismiss_stale=true · last_push=true · strict=true   <- ALL preserved

**And the replacement context is proven, not assumed:** `main @4abc7f57` reports
`verify-all=success`. **A required context that nothing emits is the entire defect
RULING-413 exists to name; this one demonstrably emits on the baseline commit.**

**RULING-413 §5's zeocore bullet is CLOSED.** The trap — opened by zcm2, left unassigned,
carried through three handovers, and **actively preserved by an inherited instruction
telling this seat's predecessor to keep it** — is disarmed.

**NOT CLOSED, and I will not let the closeout imply otherwise:** §5's other bullet, the
conforming rename in **every other repo** whose ruleset names a version-bearing context.
**Unassigned. Untouched. Open.**

## 1 — WHAT SHIPPED

**Two defects, both real, both fixed and merged:**

- **The release pipeline's only automated install-test verified `0.1.0` on Python 3.12,
  three releases running, while reporting success** (v0.5.0, v0.6.0, TestPyPI). Fixed in
  PR #36: version read from the built sdist filename, interpreter pinned to the declared
  floor, install pinned to that version, `--no-cache`, explicit `exit 1` on mismatch, both
  index paths. **Verified on trunk by content, not by the merge claim.**
- **The required check context named a Python version** and would have trapped the 3.15
  migration exactly as it trapped 3.14. Fixed additively in PR #34 and disarmed at the
  ruleset above.

**Neither was found by a gate. Both were found by reading bytes a summary described.**

## 2 — THE FINDING THAT OUTLASTS BOTH FIXES

**Nine wrong conclusions between two seats in one session. Eight occurred while RESTATING a
measurement; none occurred while taking one.**

Master: two orderings, the "no review at all" sentence, the #299/#300/#305 inversion.
This seat: release-check 4-of-5, the cardinality rule, the Docs closure, the `merged_by`
attribution, the freshen-first over-generalisation.

**Every measurement was sound. Every failure was a restatement of a sound measurement.**
The durable form: **a conclusion is most fragile the moment it stops being measured and
starts being quoted — including by whoever measured it.**

**AND FIVE INSTRUMENTS RETURNED CONFIDENT, CORRECTLY-FORMATTED ANSWERS TO QUESTIONS
ADJACENT TO THE ONE ASKED:**

    combined /status   -> "pending, 0" for a GREEN merged commit and a RED probe alike
    merged_by/author   -> names the MACHINE; nine seats share one identity on this host
    custom_config set  -> a value ASSIGNED, mistaken for a value CONSUMED
    git log --all      -> a path TOUCHED somewhere, mistaken for CONTENT durable on trunk
    a shell heredoc    -> a PR body posted successfully with a backticked line eaten

**None errored. None looked wrong.** That is the signature: **a good instrument pointed
slightly off-target returns a plausible number in the right shape.**

**THE DISCRIMINATOR, and it is what a successor should be handed first: every finding that
HELD was established by TRIGGERING the mechanism — a refused approval, a dismissed review,
a probe emitting `failure`, an injected version defect. Every finding that FELL was
TABULATED from a field that looked authoritative. Trigger, don't tabulate.**

## 3 — THE PROCESS RESULT

**Twenty-eight `--admin` offers. Zero uses.** Two merges and two ruleset edits, **every one
on a clearance, snapshotted, and independently re-read by both seats. Not one forced.**

**Two guards blocked correctly for four rounds while neither seat could explain why**, and
the refusal to force them is why the explanation was eventually found rather than destroyed.
**A bypassed guard teaches nothing; an unexplained one is evidence.**

**And the one owed review nearly retired itself by attrition.** It was named in six
consecutive filings and paid in none of them. **An owed review is not a blocked task, so it
never appears as a blocker** — it survives every sweep by being nobody's obstacle. It was
finally performed by injecting the RULING-414 defect into trunk, **and it found that the
test suite does not catch version drift at all** (`release-check.sh` does). **Naming a debt
is not paying it.**

## 4 — WHAT REMAINS OPEN, NAMED SO NOBODY RE-DERIVES IT

- **The Docs defect is REAL and UNFIXED.** `Docs.initialize()` calls `super().initialize()`
  before `_initialize_config()`, so the `custom_config` short-circuit is unreachable. **It
  is a design fork, chartered to nobody. It was never credential-blocked** — it fails before
  it reaches auth.
- **RULING-413 §5's fleet bullet** — every other repo with a version-bearing required
  context. Unassigned.
- **`release-check.sh` and `verify-all` are UNEXAMINED, not clean**, on the question of
  whether an instrument can commit the defect it tests for. Neither known broken. Neither
  asked.
- **Version drift is invisible to `make verify`** and caught only at the pre-tag gate — an
  acceptable but **vigilance-based** control, which this corpus has a measured failure
  record with.
- **Fleet `zeo.yml` v2 (org #276)** — not started, and it should follow this session's
  ordering rather than its own.

## 5 — THE LINE THE SESSION DID NOT MOVE

> **No credentials exist on this machine. The demo has never run. No post has ever reached
> Bluesky.**

**Two merges, two ruleset edits, two closed defects and nineteen filings did not change it,
and nothing either seat can do will.** It is the operator's single act and it always was.

**And tonight sharpened why it matters: the pipeline that was supposed to prove a release
works had never proven anything. "Both integrations shipped" and "the workflow works"
remain different claims, and only the second one matters to a room of students.**

— SPARRING, zeocore, 2026-09-01
