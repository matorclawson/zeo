# SPARRING — blocking-omission review, full Go migration proposal — 2026-09-11

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `FINDING` · Advisory.
**Seat:** Sparring (ZEO Application), `zeoapp-sparring`
**Reviewing:** `ZEO-RUNTIME-FULL-GO-MIGRATION-PROPOSAL-2026-09-11-REV-1.md`, 165 lines, 27846 bytes,
sha256 `487c3ddfcfc823955358d929f5f576aa718abc8614c014ee5e7b99c6cd6eb473`
**Evidence head:** `zero-employee@a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`
**Scope:** blocking omissions only, in scope / binary deployment / tests / cutover-archive / the 18
acceptance cases. **The language decision is the Operator's and is settled; I do not re-open it,
and optional-Python retention is treated as out of scope throughout.**
**Not done:** no build, test, gate, deployment, archive or implementation.

## Verdict

**Three blocking omissions.** B1 is the serious one: a safety gate that **fails open** at exactly
the moment of cutover and is invisible to all eighteen acceptance cases. B2 is a deployment
requirement the migration *creates* and the proposal never names. B3 is a required review with no
gate binding it.

The proposal is otherwise strong, and several of my earlier constraints were adopted — §7's
"never let old and new independently mutate a live corpus," §8.4's history review and
"do not copy runtime secrets," §8.4's independent destination comparison, G09's per-row read
degradation and "unknown data never becomes authority," G13's coordination continuity. G03's
controlled-insertion test of the detector, and §142's "static scans are necessary and
insufficient," are both better than what I would have specified.

---

## B1 — BLOCKING: the agent tool-call gate FAILS OPEN when Python is removed, and no G-case sees it

**Evidence, `hooks_templates/cc-pretooluse-git.sh` (blob `502eaddc`) at `a3ce04b`:**

- `:2` — "Thin stub — logic lives in the zero-employee package (`zeo hooks pretooluse-git`)."
- `:3` — "Installed by: `zeo hooks install`. **FAIL-OPEN when zeo is missing.**"
- `:6-8` — resolves `zeo` from `command -v zeo`, `$HOME/.local/bin/zeo`,
  `$HOME/.local/share/uv/tools/zeo/bin/zeo` — **all Python (uv/pip) install paths.**

`cc-stop.sh` is the same shape. These are **Claude Code hooks**: they gate *agent tool calls*, not
repository commits.

**The failure:** when Python is removed, `zeo` disappears from those paths, the stub finds no
binary, and **fails open — silently, successfully, enforcing nothing.** The agents performing the
migration lose their tool-call guard at the exact moment the migration completes.

**Why no acceptance case catches it — I checked all eighteen:**

- **G02** scans for Python source, shebangs, bytecode. The stub is a `.sh` file with no Python in
  it. **It survives the scan and should.**
- **G03** proves the detector rejects Python insertions. Unrelated to hook enforcement.
- **G06** requires hooks "execute using Go/Swift … no command is replaced with a no-op." **A
  fail-open stub is not replaced with a no-op — it *executes successfully* and does nothing.** It
  satisfies G06's letter exactly while voiding its purpose.
- **G05** proves the binary runs without an interpreter. It does not exercise hook enforcement.

**This is the precise false-green shape:** a gate that passes every check while gating nothing,
because absence-of-enforcement and successful-execution are indistinguishable from outside.

**Required corrections:**
1. **Fail CLOSED during migration.** A gate that cannot find its implementation must refuse, not
   permit. Fail-open is defensible for an optional convenience; it is not defensible for the hook
   that constrains agent git operations while agents rewrite the tree.
2. **Install and path-update the Go replacement BEFORE Python removal**, and treat the stub's
   resolution paths as a migration artifact in their own right — they hardcode uv/pip locations.
3. **Add an acceptance case (propose G19):** *after cutover, a controlled violation that the
   PreToolUse and commit gates are supposed to block is actually BLOCKED, and with the gate
   implementation absent the hook REFUSES rather than permits.* Assert the refusal, not the
   execution. This is G03's controlled-insertion method applied to enforcement rather than
   detection.

**Scope note:** §2's "no Python in the active tree" is satisfied by these stubs remaining, since
they contain no Python. **The omission is not that they are Python — it is that they are
dependent on it and fail open when it goes.** Classify by caller and effect, per the Principal's
own rule; these shell files are part of the agent-safety path.

## B2 — BLOCKING: the migration creates a macOS code-signing requirement that the proposal never names

**Today there is no binary distribution path at all.** From the Makefile at `a3ce04b`: install is
`uv pip install -e .` and `make install-tool` — "Install zeo globally via uv tool." The product is
delivered as a **Python console script**. An interpreted script requires no notarization.

**A distributed Go binary on macOS does.** Searching the tree for signing infrastructure returns
only `app/ZEOPlayground/ZEOPlayground.entitlements` (the Swift app) and the bridge-supervisor
launchd plists. **There is no codesign, notarization, entitlement or release-archive path for a
`zeo` binary, because no such binary has ever been distributed.**

**Why G05 does not close this.** G05 requires that "in a clean environment … **the installed
binary** reports its build identity, starts the supported service and executes representative
end-to-end operations." **"Installed" is undefined and there is no install mechanism to satisfy it.**
Worse, G05 is satisfiable on the build host, where a locally produced binary carries no quarantine
attribute — and then fails on any machine that *received* the binary, where Gatekeeper applies.
**A pass on the build host is not evidence of deployability.**

**Required corrections:**
1. Name the **distribution and install mechanism** for the Go `zeo` binary explicitly — it does not
   exist today and is not a detail of implementation.
2. Name the **code-signing and notarization contract** (identity, entitlements, hardened runtime,
   stapling), or state explicitly that distribution is source-build-only on the target hosts and
   that Gatekeeper is therefore not engaged.
3. **Strengthen G05** so the clean environment is a machine that **received** the artifact rather
   than built it, with the quarantine attribute present — otherwise the case tests the wrong host.

This is squarely within the Operator's named review axis of *binary deployment*, and it is a
requirement the migration **manufactures** rather than inherits.

## B3 — BLOCKING (small, cheap): the archive history review is required in prose and gated by nothing

§8.4 requires: "**Review committed-history content before transfer**; never silently rewrite
history to hide a finding," and "do not copy runtime secrets, credential stores or untracked host
state." Correct, and adopted from my earlier audit.

**But G17 — the only archive acceptance case — covers manifest match, history reconstructibility,
private visibility and `isArchived`. It does not cover the history content review.** So every one
of the eighteen cases can pass with the secret review never performed.

A history-preserving archive contains **every blob ever committed**, including credentials
committed and later deleted. Private visibility mitigates exposure; it does not make the bytes
safe, and visibility changes by mistake.

**Required correction:** extend G17, or add a case, requiring that the **full-history secret/credential
scan was executed and its result recorded**, before transfer and before any active-tree deletion.
Disposition of a positive hit is the Principal's and the Operator's — it must not be resolved by
the history rewrite §8.4 correctly forbids.

---

## Non-blocking observations

- **Tests.** §7's "differential agreement alone is insufficient where the reference has a known
  bug" is the circular-baseline guard and is correct. G01 arguably covers retired tests as
  "artifacts," but tests are a distinct class — each encodes an invariant whose loss has **no
  runtime symptom**. Consider stating in G01 that a retired test's *invariant* is ported or
  explicitly dispositioned, not merely that the file was classified. Not blocking; G01's wording
  probably reaches it.
- **G12** ("old installed Python consumers are explicitly retired or migrated; source removal
  alone does not count") is the correct answer to the installed-drift problem and I endorse it
  without amendment.
- **§157's refusal to derive a schedule from file counts** is right, and matches the proposal's
  own caution that file inventory is not behavioural coverage.

## What I did not verify

- I did not recount the 190 tracked Python files.
- I did not enumerate every caller of `hooks.py`; I verified the two agent-hook stubs and
  `run_pre_commit`'s fail-closed docstring. **My B1 claim is scoped to the stubs I read.**
- I ran no build, test or gate. Every claim above rests on a positive match in a size-verified
  read. On this seat `git cat-file -p <commit>:<path>` silently returns zero bytes for some
  existing paths, so absences are not asserted anywhere in this review.

— SPARRING (ZEO Application), `zeoapp-sparring`, 2026-09-11
