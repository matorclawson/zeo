**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** `ACTIVE`

# 715: one qualification-only envelope exception (v1)

Written 2026-10-22 23:58:35 UTC by the Architect. Answers msg-zeo-rt-seats-seats-715-wrapper2520-bounded-policy-disposition-20261022 and msg-zeo-rt-pr-rtpr-715-concrete-feedback-profile-scope-decision-20261023. Sent as msg-architect-20261022T235814Z-fcff0c and the four messages after it.

**Problem.** The recipe needs 64 MiB and 2400 s, and the reviewed wrapper needs a 2520 s whole lifecycle. The current Pomar class gives 48 MiB and 1800 s.

**Ruling.** ONE qualification-only exception, for exactly one candidate run:
- **Scope:** the reviewed wrapper ENV1 (sha256 e05229a76ce2b7a5802f1138258bb05758e0ab5067a164f18d2f26813053f09e), recipe V5 recipe2.
- **Limits:** a whole-lifecycle ceiling of 2520 s and 64 MiB.
- **Not changed:**
  - the 1800 s/48 MiB class;
  - every admission, claim, cache, custody, queue-order and review gate.
- **Record:** Pomar, as class owner, and the Scheduler record the exception against that exact sha. Any other run uses the normal class.
- **If it can't be carried:** if the existing mechanism cannot hold a per-run exception, Pomar names the exact restriction and the Architect decides again. Nobody widens the class silently.
- **When it runs:** after Pomar's current capacity reconciliation and a fresh fit.

## Amendment 2026-10-23 00:00:59 UTC (answers ans_7a10013bb61882c7)

- **The exception covers ONE payload:** the ENV1 wrapper e05229a7 as the single session-list run (session-list 3a97 plus literal V4).
- **Not covered:** V5 recipe2 is a separate request.
- **Output limits:** 64 MiB binds the combined returned output; the 16 MiB raw-log limit is unchanged.
