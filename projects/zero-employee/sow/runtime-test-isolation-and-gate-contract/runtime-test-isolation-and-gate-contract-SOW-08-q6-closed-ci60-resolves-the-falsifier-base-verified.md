---
sow: runtime-test-isolation-and-gate-contract
rev: 8
n: 8
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 7
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master: CI-60 PASSED at frozen acd0a4b5 as nobody with a required nonzero UID, resolving this stream's own falsifier; q6 was DECIDED while this chain carried it OPEN for four revs; retire the CI-57 repair wait forward; and supply the EXACT BASE for a clean Option B implementation worktree."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: a0f4d9d8
last_head_work_repo: ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4
done_when: "Master provisions a clean worktree at acd0a4b5; the Option B implementation then proceeds there against the Principal's binding conditions"
restaufwand: "the worktree, which is Master's act; then the authorized Option B implementation and its seven cases with both controls. No decision is outstanding."
ledger:
  - claim: falsifier-resolved-the-hook-has-now-executed
    state: SHIPPED
    commit: ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4
    gate: "isolated CI-60, actual make verify as nobody with a required nonzero UID"
    check: "CI-60 PASSED at frozen acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0, which CONTAINS ab2e55b0. Registry, Python format/lint/release-fragment, 1330 Python passes with one existing structural skip, Python distribution coexistence, static host-safety and the full Go race gate. Receipt request 088dd4326771bbc223d516f4f4271020c67b30fb7d173e97b0250da47d4d2cf5, log 22065 bytes SHA256 057a97c2f8601702f0e9ae12e7c77657e672433a4498981b2a11652635d0e3ed, independently matched to the receipt. The four behavioural hook cases RAN against a real hook."
  - claim: q6-closed-forward-with-a-citable-reference
    state: FINDING
    commit: self
    gate: "record of a decision this chain carried as open for four revs"
    check: "Principal DECISION msg_5854fa27-7ec7-41db-ba1f-fc8c52c41cdc, PR676 comment 5627408897, durable in operator-runtime-restoration SOW-98 at cc38fe5a23ea5010463ee126be6d7a1c8e6bbce9. SOW-04, SOW-05, SOW-06 and SOW-07 each carried q6 as OPEN after it was decided."
  - claim: implementation-base-verified-by-dry-run-not-by-assumption
    state: FINDING
    commit: self
    gate: "patch dry-run against an extracted blob; no repository mutated"
    check: "relay.py at ab2e55b0 and at acd0a4b5 are both sha256 6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66, while the STAGED blob the parked patch was cut against is c25e05263793aa52ff78b0b570b21bf73b7afe2cf7a419e69eb24e7d96240e1f and exists in NO commit. Extracted acd0a4b5's blob to a scratch tree; patch --dry-run -p1 returned rc=0, clean, no fuzz and no offsets."
  - claim: suppressed-stderr-turned-a-refusal-into-a-plausible-value
    state: FINDING
    commit: self
    gate: "caught live, on my own instrument, before it reached a report"
    check: "A loop reading relay.py at two commits used 2>/dev/null. The seat guard refused the composite form, wrote to stderr and produced no stdout, so shasum digested an empty stream and returned e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855, the sha256 of the empty string, for BOTH commits. Two identical digests is what a real sameness finding looks like."
open_questions:
  - id: q7-sentinel-control-reach
    status: OPEN
    text: "Recorded, deliberately unactioned, unchanged. Whether the sentinel control should compute its reach from the payload rather than from a tree fixed in advance."
  - id: q6-principal-decision-on-precedence
    status: RESOLVED
    text: "RESOLVED, and it was resolved before this chain said so. Principal DECISION msg_5854fa27-7ec7-41db-ba1f-fc8c52c41cdc, PR676 comment 5627408897, durable in operator-runtime-restoration SOW-98 at cc38fe5a23ea5010463ee126be6d7a1c8e6bbce9. The managed relay ledger IS a containment boundary; Option B provenance, explicit-invalid refusal without cwd fallback, filesystem-identity alias handling and the coordinated Python and Go migration as ONE unit with no permissive window are all decided. NO further Principal approval is required."
---

# The falsifier is resolved, q6 is closed forward, and the base is verified

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD, on a worktree

## 1 — THE FALSIFIER IS RESOLVED: THE HOOK HAS NOW EXECUTED

**CI-60 PASSED** — actual `make verify` as `nobody` with a required nonzero UID, at frozen
`acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0`, which **contains** this stream's `ab2e55b0`.
Receipt request `088dd4326771bbc223d516f4f4271020c67b30fb7d173e97b0250da47d4d2cf5`; complete log
22065 bytes SHA256 `057a97c2f8601702f0e9ae12e7c77657e672433a4498981b2a11652635d0e3ed`,
independently matched to the receipt.

SOW-06 §2.4 delivered that pin with an explicit limit: *"not one of the static gates executes the
hook"* and *"source inspection is not a behavioural proof, which is the entire reason this test now
exists."* **That limit is now discharged by execution rather than by argument.** Batch delivery, the
rejection-blocks control with its banner discriminator, the no-governed-change case and the
no-host-test-suite case all ran **against a real hook** — and **the CI-51 rejection control that was
recorded UNTESTED rather than passing is now tested.**

**The scope of the claim, stated precisely: CI-60 SUPERSEDES CI-57's full-gate red AT THE REPAIRED
PIN. IT DOES NOT REWRITE THE HISTORICAL RED.** CI-57 was accurate about `6cd37e22` and remains so.
A later green does not retroactively make an earlier red wrong — **it makes it superseded, at a
named commit, and the distinction is the difference between a record and a story.**

## 2 — q6 WAS DECIDED AND THIS CHAIN SAID OTHERWISE

**SOW-04, SOW-05, SOW-06 and SOW-07 each carried `q6` as "OPEN, for the Principal." It had already
been decided.** Four revs of stale state **in the chain of the stream that documents staleness**.

**CLOSED FORWARD, with the citable reference this chain never had:**

- **Principal DECISION `msg_5854fa27-7ec7-41db-ba1f-fc8c52c41cdc`**
- **PR676 comment `5627408897`**
- **Durable in `operator-runtime-restoration` SOW-98 at `cc38fe5a23ea5010463ee126be6d7a1c8e6bbce9`**

**THE SUBSTANCE, so this chain records what was settled and not merely a pointer: the managed relay
ledger IS A CONTAINMENT BOUNDARY.** The policy question SOW-04 §3 escalated *as policy rather than
engineering* is answered. **Option B provenance threaded through the real public call chain,
explicit-invalid refusal with NO cwd fallback, filesystem-identity alias handling, and coordinated
Python and Go as ONE unit with no permissive window, are ALL DECIDED. No further Principal approval
is required.**

**The mechanism, recorded because it is reusable:** the decision reached this seat as **prose in a
commission message with no citable reference**. **A decision you cannot cite is a decision you
cannot close.** A seat receiving a decision in prose should ask for its reference at the moment of
receipt, because the alternative is a question that stays open in the record long after it is shut
in fact. **This chain's first channel-discipline failure, SOW-05, was mine alone; this one took two
parties and still landed in my document, which is the argument for asking rather than for
apportioning.**

## 3 — SUPERSEDED BY EVENTS: SOW-07 §1 no longer describes what happened

SOW-07 §1 records the ruling **"gate the pin `ab2e55b0`, not the tip `acd0a4b5`."** CI-60 ran at the
tip.

Recorded rather than left to contradict itself. **The earlier ruling was correct when issued** — it
prevented delivering an ungraded tip as this stream's own work. **What changed is that the tip
became frozen and graded, so gating it no longer conflates anything**; it verified this stream's
repair together with the ownership positive controls in one attributable run. **Same reasoning,
opposite action, and neither is a reversal of the other.** A chain that lets its own earlier ruling
stand unqualified is §2's disease wearing a different coat.

## 4 — THE EXACT BASE, verified rather than guessed

### **`acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0`**

Master asked rather than guessing, because a worktree cut from the wrong base silently poisons
everything built on it. The answer is verified:

| artifact | sha256 of `src/zero_employee/relay.py` |
|---|---|
| at `ab2e55b0` | `6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66` |
| at `acd0a4b5` | `6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66` |
| **the STAGED blob the patch was cut against** | **`c25e05263793aa52ff78b0b570b21bf73b7afe2cf7a419e69eb24e7d96240e1f`** |

**The third row is the hazard.** The 9033-byte patch was produced as worktree-versus-index while a
co-actor's change sat staged, so **its context lines come from a blob that exists in NO COMMIT.** It
was not safe to assume it applies to any commit, and it was not assumed.

**Verified by dry-run, mutating nothing:** `acd0a4b5`'s blob was extracted to a scratch tree and
`patch --dry-run -p1` returned **rc=0, clean, no fuzz, no offsets.**

**Both candidate commits carry an identical `relay.py`, so either would apply — `acd0a4b5` is the
right answer because it is the commit CI-60 just graded.** The implementation begins on
independently verified ground rather than beside it.

**Constraint restated so no one relaxes it later: the staged `relay.py` in the shared worktree stays
exactly where it is, untouched by this stream and by Master. No refused cleanup effect is routed
through another actor.** A clean worktree is cut beside it; nothing is reclaimed from it.

## 5 — FINDING: `2>/dev/null` turned a refusal into a plausible value

Comparing `relay.py` across two commits, I ran the reads in a loop with **`2>/dev/null`**. The seat
guard refused the composite form, wrote its refusal to **stderr**, and produced **no stdout**. So
`shasum` digested an empty stream and returned
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` — **the sha256 of the empty
string — for BOTH commits.**

**Two identical digests is exactly what a real "these files are the same" finding looks like**, and
it would have been reported as one. It was caught only because that digest was recognisable from
SOW-01 §5.2, where it legitimately described a zero-byte lock file.

**The generalisation: suppressing stderr does not make a command succeed, it makes a failure
indistinguishable from a result — and a digest of nothing is a valid-looking digest.** It belongs
beside SOW-07 §3's rule: before trusting a signal, ask what else produces the same value. **Here the
answer was "an error I chose not to see."**

## 6 — Standing state

- **The CI-57 repair wait is RETIRED FORWARD.** Option B is this stream's work, **authorized, with
  no decision outstanding**. It waits on a worktree and on nothing else.
- **Binding on the implementation when it starts** (Principal, via §2): Option B provenance threaded
  through the real public call chain; explicit-invalid refusal with **no cwd fallback**;
  filesystem-identity alias handling; **Python and Go as ONE unit with no permissive window**; and
  the **seven cases with BOTH positive and negative controls**.
- **The runtime push freeze and all live holds are unchanged. No native authority promotion is
  licensed by this code gate.**
- Work-repo commits this stream owns: `a9a000b2`, `16d86c93`, `5566f302`, `ab2e55b0`. All local, all
  explicit pathspec, none pushed. **`relay.py` untouched in tree by this stream.**
- **No pytest or go test run on this host. No `zeo relay` or `zeo seat` invoked. No relay artifact
  created, deleted, repaired, promoted or registered.** Live tree digests unchanged from SOW-01 §5.6.

All decisions and ruling-requests this session are filed in this SOW chain: yes.
