---
sow: runtime-test-isolation-and-gate-contract
rev: 3
n: 3
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 2
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master, ruling q4 as Option B plus the narrow deliberate-redirect parameter and q5 as Allocation 1, and directing that the precedence design go to the Principal with both options and their costs before any code, because it touches a production contract with a containment argument behind it"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_work_repo: 5566f302be38df75827c1223f06e69571ad67b05
last_head_sow_repo: a8b91fed
ledger:
  - claim: second-silent-substitution-found-at-the-cli-layer
    state: FINDING
    commit: self
    gate: "direct execution of the resolution functions, read-only, no relay call and no write"
    check: "PYTHONPATH=<repo2>/src .venv/bin/python3 calling cli._discover_root with an explicit tempdir that holds no claude-md/CLAUDE.md: _discover_root(explicit) -> None, _discover_root(None) -> the CWD corpus, effective root -> the CWD corpus, 'did the caller's explicit root survive' -> False. Reproduced live; the caller's named path is discarded and nothing is printed."
  - claim: conflict-test-cannot-be-corpus-versus-env-compatibility-risk-identified
    state: FINDING
    commit: self
    gate: "source read of the live Go caller, cmd/zeo/bridge_relay_messages.go:80-92"
    check: "runRelay passes --root d.RelayRoot AND sets ZEO_RELAY_ROOT=d.ManagedRelayRoot from two DISTINCT config fields holding two DIFFERENT KINDS of value, a corpus and a relay ledger. They are expected to differ, so a naive refuse-when-they-differ rule would break every managed-console call. Section 4.2."
  - claim: relay-root-precedence-designed-not-implemented
    state: FINDING
    commit: self
    gate: "design only, per Master's explicit instruction; Principal decides before any code"
    check: "git log -1 -- src/zero_employee/relay.py shows the last touch is another actor's commit, not this stream's. relay_root is byte-unchanged across a9a000b2, 16d86c93 and 5566f302; grep -n 'def relay_root' src/zero_employee/relay.py:191 with the same body SOW-02 quoted."
open_questions:
  - id: q6-principal-decision-on-precedence
    status: OPEN
    text: "FOR THE PRINCIPAL. Section 6 states the decision requested. Master has adopted Option B plus the deliberate-redirect parameter; both options are presented here with costs because the Principal decides production-contract changes with a containment argument behind them. Two sub-decisions ride along and are NOT Master's to settle: whether the CLI's layer-1 substitution is corrected in the same change, and whether the Go bridge migrates in lockstep or behind a compatibility window."
  - id: q4-relay-root-precedence-fork
    status: RESOLVED
    text: "RESOLVED by Master: Option B plus the narrow deliberate-redirect parameter, with Option A disqualified by its own mechanics since nine call sites pass corpus positionally, so every internal call would silently become an escape unless explicit were threaded from the boundary, converting a containment boundary into an opt-in. Sameness is (st_dev, st_ino), not string equality. Design only; the Principal decides before code."
  - id: q5-hook-check-set-fork
    status: RESOLVED
    text: "RESOLVED by Master: keep Allocation 1, already shipped at 16d86c93. Allocation 3 was disqualified because it moves the RULING-435 guard to a .py-only hook and would have missed the Go test that caused RULING-435, and a guard that cannot catch its own originating case is not a guard. Allocation 2 was disqualified as a multi-minute gate in front of a certain refusal. No further action."
  - id: q3-read-only-receipt-entrypoint
    status: RESOLVED
    text: "Unchanged from SOW-02: chartered, design-first, SEQUENCED AFTER CUSTODY CLOSES. Custody has not closed. Not begun."
---

# `relay_root()` precedence: the design, for the Principal

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD, on the Principal's decision

## 1 — What is being decided, and why it is yours

Three contaminations of the live `zeoruntime` relay ledger, by two routes, all caused by one
contract: **`relay_root()` discards a caller's explicit root without a word when
`ZEO_RELAY_ROOT` is set.** Master has ruled the SHAPE of the fix. This memo exists because the
change touches a production contract with a **containment** argument behind it — a managed root
may be a boundary a caller must not escape — and that is the Principal's call, not Master's and
not mine.

**No code has been written. `relay_root` is byte-unchanged.**

## 2 — Why guarding callers one at a time has already failed twice

`cmd/zeo/bridge_relay_messages.go:45-56` documents this exact defect **in the tree today**:

> *"a caller passed --root /tmp and STILL wrote the production ledger, because ZEO_RELAY_ROOT was
> set in the calling shell and relay.py's own precedence favors the env var"*

The Go layer protects **itself** with `cmd.Env = filteredEnviron(relayEnvOverrideVars)`. One caller
hardened; the contract untouched. My pytest fixture and my pre-push hook are the second and third
per-caller guards on the same unfixed contract. **This is RULING-435 §1 at the API layer: a guard
on one helper cannot stop a route that never calls the helper.** A fourth route will be found.

**The root cause is an overloaded variable.** `ZEO_RELAY_ROOT` carries two meanings — a
**deliberate** managed-root redirect and an **ambient** shell leftover — and `relay_root()` cannot
tell them apart. The Go path can only tell them apart because it strips the variable and re-sets
it itself, which is a capability no other caller has.

## 3 — NEW FINDING: there are TWO stacked silent substitutions, not one

**Reproduced live, read-only, no relay call and no write.** With an explicit `--root` naming a
directory that holds no `claude-md/CLAUDE.md`:

```
explicit --root given:           /tmp/not-a-corpus-gm0ba08i
_discover_root(explicit)      -> None
_discover_root(None) fallback -> /Users/.../workspaces/master-zeoruntime-repo1
EFFECTIVE corpus the CLI uses -> /Users/.../workspaces/master-zeoruntime-repo1
did the caller's explicit root survive?  False
```

`cli.py:3396` is `root = _discover_root(_relay_flag(rest, "root")) or _discover_root(None)`.
`_discover_root(explicit)` runs `find_canonical_claude_md` (`core.py:77`), which walks UP looking
for the corpus marker and returns `None` when there is none — and the `or` then falls back to a
**walk-up from the current working directory.** Nothing is printed.

**So the 2026-09-10T12:24:08Z dryrun suffered two substitutions in series:**

1. **`cli._discover_root`** silently replaced `--root /tmp/zeo-spec-dryrun` with the org corpus.
2. **`relay.relay_root`** then discarded that corpus too, because `ZEO_RELAY_ROOT` was set.

**FIXING ONLY LAYER 2 WOULD HAVE CHANGED THE CONTAMINATION TARGET, NOT PREVENTED THE
CONTAMINATION** — with the env unset, that dryrun would have written into the **org corpus**
instead of `/tmp`. Layer 1 must be decided alongside layer 2 or the ruling is only half-applied.

**And the tension the Principal should see, because it is not a careless bug:** layer 1's
walk-up was ITSELF added to fix a silent failure. Its own comment records that a verbatim
unvalidated path once produced `org-master/org-master` and "every downstream glob against it came
back empty with no error." **The near-miss self-heal cured one silence by creating another.** That
is the strongest argument that the rule being set here — *an explicit argument is honoured or
refused, never quietly replaced* — belongs in the contract rather than in any one repair.

## 4 — The mechanism, and the one thing that makes the naive version wrong

### 4.1 The deliberate-redirect parameter already exists — in Go, and only in Go

`cmd/zeo/bridge_watcher.go:292` already defines it:

> `--managed-relay-root`: *"canonical, shared, managed relay ledger path (relay.py's own
> ZEO_RELAY_ROOT) — OPTIONAL, explicitly passed, never inherited"*

**The Python CLI has no such flag: `grep -c 'managed-relay-root' src/zero_employee/cli.py` → 0.**
The deliberate/ambient distinction Master's ruling requires is already invented, already named,
already documented as *"explicitly passed, never inherited"* — and it simply never crossed the
language boundary. **The recommended design is to port the contract that already exists, not to
invent one.**

### 4.2 COMPATIBILITY RISK — the conflict test cannot be "corpus versus env"

`bridge_relay_messages.go:80-92`: `runRelay` passes `--root d.RelayRoot` **and** sets
`ZEO_RELAY_ROOT=d.ManagedRelayRoot`. These are **two distinct config fields holding two different
KINDS of value** — a *corpus* and a *relay ledger*. **They are expected to differ.** A naive
"refuse when the explicit root differs from the environment" rule would refuse **every managed
console call in the fleet.**

So the conflict is not between two paths. It is between two **claims about where the relay
ledger is**:

- an explicit `--root C` claims the ledger is `C/executions/relay`;
- `ZEO_RELAY_ROOT=R` claims it is `R`;
- **they conflict only when both are asserted and neither is declared deliberate.**

### 4.3 The rule, stated precisely

| caller gave explicit root | `ZEO_RELAY_ROOT` set | deliberate redirect declared | outcome |
|---|---|---|---|
| no | no | — | corpus default, as today |
| no | yes | — | env wins, **as today** — the managed seat console case, containment intact |
| yes | no | — | the caller's root, as today |
| **yes** | **yes** | **no** | **REFUSE: `relay root conflict`, naming both** |
| yes | yes | **yes** | the declared managed root; explicit, never ambient |

Row 4 is the 12:24 contamination and the only behaviour that changes for an ambient caller.
Row 5 is the Go bridge and every legitimate managed redirect.

**Sameness, where it is tested, is `(st_dev, st_ino)` and never string equality** — Master's
ruling, and the lesson commit `5566f302` paid for. With the caveat that a root which does not yet
exist has no inode, so the comparison must fall back to the resolved-and-casefolded digest form
already built in `tests/conftest.py`, and that fallback must be named in the code rather than
implied.

## 5 — The two options, with costs

### OPTION A — the explicit argument wins; the environment becomes a default

- **Gains:** the signature stops lying; `--root X` means X, which is what every reader already
  believes. Both observed contaminations become impossible.
- **Costs:** **it breaks containment.** Nine `relay_root()` call sites pass `corpus` positionally,
  so "explicit" must be threaded from the boundary or every internal call silently becomes an
  escape. **Master's disqualifying reason, recorded so it is not re-litigated: that converts a
  containment boundary into an opt-in.** It also reverses a documented production intent.
- **The asymmetry that decides it, and it is about failure modes rather than taste:** an
  INCOMPLETE Option A migration fails **unsafe** — an unthreaded call silently escapes the managed
  root. An incomplete Option B migration fails **safe** — an unthreaded call simply behaves as it
  does today. **B can be landed incrementally; A cannot be landed at all until it is complete
  everywhere.** With ~30 corpus-taking public functions in `relay.py`, "complete everywhere" is
  not a small claim to make in one change.

### OPTION B — a conflict is REFUSED, plus the deliberate-redirect parameter  *(Master's adopted shape)*

- **Gains:** containment preserved. The 12:24 silent write becomes a loud refusal. Nothing that
  works today stops working **except** callers who were already being silently overridden — which
  is the population we are trying to find. Incrementally landable, fails safe.
- **Costs, stated plainly:**
  1. `--root X` still does not mean X inside a managed console; the reader is surprised **loudly**
     rather than silently. B improves honesty, not intuitiveness.
  2. **Scripts that today pass a harmless stale `--root` inside a managed console will start
     failing.** Finding them is discovery work, not a code change, and it cannot be enumerated
     from this repo alone.
  3. **The Go bridge must migrate or be grandfathered** — see 4.2. It passes `--root` and the env
     together on every call, so without declaring deliberateness it lands in row 4 and refuses.
     This is the largest single risk in the change.
  4. Threading `explicit` still costs the same as in A; only the failure direction differs.

### Recommended shape, if B is chosen

1. Add `--managed-relay-root` to the Python CLI, mirroring the Go flag that already exists, and
   treat it as the **only** deliberate redirect.
2. Carry provenance **with the value** — a small `CorpusRef(path, explicit: bool)` accepted
   anywhere a `Path` is accepted today — rather than as a keyword threaded through ~30 signatures
   or as module state. **Module-level or contextvar state is rejected outright: it would recreate
   the exact ambient-versus-deliberate ambiguity this change exists to remove, one layer up.**
   A bare `Path` keeps today's meaning, which is what makes the migration fail safe.
3. Migrate the Go bridge in the same change to pass `--managed-relay-root` instead of relying on
   the env var it sets for itself.
4. Decide layer 1 (§3) in the same breath: a `--root` that cannot be resolved to a corpus is
   **refused**, not silently walked up from cwd.

## 6 — THE DECISION REQUESTED

1. **Option A or Option B?** Master has adopted B plus the deliberate-redirect parameter.
2. **Is the managed root a containment boundary a caller must not escape?** If yes, B is the only
   consistent answer and A is off the table permanently rather than deferred. **This is the
   question the whole fork actually turns on, and it is a policy question, not an engineering one.**
3. **Is layer 1 corrected in the same change?** §3 shows that fixing only layer 2 relocates the
   contamination rather than preventing it.
4. **Does the Go bridge migrate in lockstep, or behind a compatibility window?** §4.2 is the
   largest operational risk.

## 7 — Scope boundary, stated so it is not assumed away

This design does **not** address: a test or caller that AUTHORS a live path from another source,
which is `check_test_host_safety.py`'s layer; the disposition of any contaminated row, which is the
Principal's and is not proposed anywhere in this chain; or the read-only receipt entrypoint, which
is chartered and **sequenced after custody closes** and is deliberately not begun.

**Nothing here is implemented.** Work-repo commits this stream owns remain `a9a000b2`,
`16d86c93`, `5566f302` — all local, all explicit pathspec. No pytest or go test was run on this
host. No relay artifact was created, deleted, repaired, promoted or registered.

All decisions and ruling-requests this session are filed in this SOW chain: yes.
