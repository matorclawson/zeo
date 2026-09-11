---
sow: runtime-test-isolation-and-gate-contract
rev: 2
n: 2
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 1
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master, accepting SOW-01 and issuing three rulings: land the normcase hardening now as its own commit; the read-only receipt entrypoint is chartered design-first, sequenced after custody closes; and state the hook check-set fork concretely rather than receive a blind ruling. Plus the standing ruling that relay_root's env-over-argument precedence is this stream's bounded follow-on, design only."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 0ff98d17
last_head_work_repo: 5566f302be38df75827c1223f06e69571ad67b05
done_when: "Master rules on the precedence fork in section 3 and the hook fork in section 4; neither is implemented by this stream before that ruling"
restaufwand: "two rulings, then one bounded implementation of whichever precedence option is chosen; the receipt entrypoint design is chartered but SEQUENCED AFTER CUSTODY CLOSES and is deliberately not begun here"
ledger:
  - claim: case-and-alias-detection-gap-closed-ruling-1-discharged
    state: SHIPPED
    commit: 5566f302be38df75827c1223f06e69571ad67b05
    gate: "direct helper exercise against a private scratch sentinel, plus the repo's static gates; NOT pytest, NOT the suite"
    check: "ZEO_RELAY_ROOT bound to a private scratch sentinel, .venv/bin/python3 imports tests/conftest.py directly and calls the helpers: confiscation, identity recorded, exact spelling, trailing slash, CASE VARIANT, dotted path and symlink alias all recognised; an unrelated sibling temp root correctly NOT recognised; sentinel left empty. 11 of 11 green. ruff format --check, ruff check, py_compile and check_test_host_safety.py --root . all green."
  - claim: normcase-is-a-no-op-on-this-platform-verified-not-assumed
    state: FINDING
    commit: 5566f302be38df75827c1223f06e69571ad67b05
    gate: "read of the live interpreter, not of documentation"
    check: "A/A differential, one input, three detectors, run on this host against a private scratch sentinel: os.path.normcase detects the case variant FALSE; str.casefold detects it TRUE; the (st_dev, st_ino) pair detects it TRUE, both paths resolving to (16777229, 143572165). Negative control, an unrelated sibling directory, correctly FALSE. The normcase arm failing while the other two succeed on identical input is what establishes the finding behaviorally rather than by citing documentation."
  - claim: relay-root-precedence-designed-not-implemented
    state: FINDING
    commit: self
    gate: "design only, per Master's explicit instruction not to implement the choice"
    check: "section 3 presents both precedence options with what each costs, grounded in src/zero_employee/relay.py:191-209, cmd/zeo/bridge_relay_messages.go:45-56 and :83-91, and src/zero_employee/cli.py:3396. No source change was made to relay_root."
open_questions:
  - id: q4-relay-root-precedence-fork
    status: OPEN
    text: "RULING REQUESTED. Section 3. Two options: A, the explicit argument wins and the environment is a default; B, a conflict is REFUSED. Master's rule that silence is what is ruled out is satisfied by either. My recommendation is B with a narrow deliberate-redirect escape, for the reason in 3.5, but the choice is Master's and I have implemented neither."
  - id: q5-hook-check-set-fork
    status: OPEN
    text: "RULING REQUESTED. Section 4. Three concrete allocations of the named check set across pre-commit, pre-push and the CI plan, with the cost of each stated as time and as what goes unchecked. Currently shipped is allocation 1."
  - id: q3-read-only-receipt-entrypoint
    status: RESOLVED
    text: "RESOLVED by Master's Ruling 2: the entrypoint IS CHARTERED, design-first, SEQUENCED AFTER CUSTODY CLOSES. Deliberately not begun this rev, because beginning it now would violate the sequencing the ruling attached to the charter. Carried so the next session finds it as chartered-and-waiting rather than as an open question someone re-litigates."
  - id: q1-hook-check-set-allocation
    status: RESOLVED
    text: "RESOLVED by restatement: q5 carries this question forward in the concrete form Master required, three named allocations with their costs, instead of asking for a ruling in the abstract. Closed here so the fork is asked in exactly one place."
  - id: q2-tripwire-digest-normalisation
    status: RESOLVED
    text: "RESOLVED by commit 5566f302. Closed by filesystem identity plus casefolded digests rather than by os.path.normcase, which is a no-op on this platform; see section 2."
---

# Ruling 1 discharged with a substituted mechanism, the precedence fork designed, and the hook fork stated concretely

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

## 1 — The sentence that must survive into any summary of this incident

**The test suite came within one field value of promoting a fixture into the live decider seat.**

`tests/test_relay.py:1083`'s `monkeypatch.undo()` is followed by
`promote_principal_authority("p-successor", supersedes_instance_id="p-live")`. Against the live
root it was refused for exactly one reason: `promote` requires `supersedes_instance_id` to name
the CURRENT decider, and the current decider was `p-second`, not `p-live`. Had the record named
`p-live` at that instant — which it would have, had the tests run in a different order, or had
line 1047's `register` landed before line 771's `bootstrap` — a fixture successor would have been
promoted into live deciding authority, with `confirmed_reviewed_handoff=True` supplied by the
test as a human attestation that nothing mechanically verifies.

**That converts "a stray row appeared in a registry" into what it actually was: a near-miss on
the authority seat itself.** It is recorded here, at the top, because SOW-01 buried it in a table.

## 2 — Ruling 1 discharged, and why the mechanism is not the one named

**Commit `5566f302be38df75827c1223f06e69571ad67b05`, `tests/conftest.py` only, explicit pathspec.**

Master ruled: land the `normcase` hardening now. **I checked the mechanism before landing it, and
`os.path.normcase` is the IDENTITY FUNCTION on POSIX, darwin included** — it lowercases only on
Windows. Verified against the live interpreter rather than from memory:
`os.path.normcase('/Users/Rodbot/FOO')` returns `/Users/Rodbot/FOO` unchanged.

Confirmed by A/A differential rather than by reading docs — one input, three detectors, on this
host: `os.path.normcase` detects the case variant **False**, `str.casefold` **True**,
`(st_dev, st_ino)` **True** with both spellings resolving to the same pair `(16777229, 143572165)`,
and an unrelated sibling directory correctly **False**.

**Landing it literally would have closed nothing while the commit message said it had.** That is
the comment-outruns-code defect, which is the defect this entire correlation is about, and it
would have been introduced by the fix for it. So I implemented the ruling's INTENT — close the
case-variant detection gap — with two mechanisms that work here, and recorded the substitution in
the source, the commit message and this SOW rather than quietly delivering the named mechanism.

- **PRIMARY, filesystem identity.** `(st_dev, st_ino)` of the confiscated location is recorded at
  confiscation and compared against any later value. A hard link, a symlink, a dotted path, a
  trailing slash and a case variant are all DIFFERENT STRINGS naming ONE directory, and every one
  compares equal. **This also closes the hard-link and distinct-real-path residual SOW-01 named as
  unclosable by string comparison**, which `normcase` would not have touched either. An inode
  number leaks nothing about a path.
- **FALLBACK, casefolded digests.** Added beside the raw, slash-trimmed and resolved forms, these
  survive a delete-and-recreate that changes the inode but not the path. Identity and digests fail
  in opposite directions, which is why both are kept.

**The one cost, stated rather than buried:** on a case-SENSITIVE volume, two genuinely distinct
directories differing only in case would collide and fail a test loudly. That is a FALSE ALARM
and never a false all-clear, it is the correct direction for a tripwire, and no test in this suite
names such a pair because every `ZEO_RELAY_ROOT` a test sets derives from `tmp_path`.

**And the distinction Master credited is worth restating, because it bounds all of the above:
this is DETECTION of a re-set. The PRIMARY GUARANTEE is that the value is absent and
unrestorable, and no spelling question touches that at all.**

Exercised directly against a private scratch sentinel — never the live root, never through
pytest — 11 of 11 green, including the case variant that `normcase` would not have caught, and
including the negative control that an unrelated sibling temp root is correctly NOT recognised.

## 3 — RULING REQUESTED: `relay_root()` precedence

Master's rule, which both options below satisfy: **an explicit argument that conflicts with the
ambient environment must not be silently discarded. Either the argument wins, or the call is
refused as a conflict — never accepted while doing something else.**

### 3.1 The ground

`src/zero_employee/relay.py:191-209`:

```python
def relay_root(corpus: Path) -> Path:
    configured = os.environ.get("ZEO_RELAY_ROOT")
    if configured:
        ...validation of the env value only...
        return root
    return Path(corpus) / "executions" / "relay"
```

**`corpus` is never consulted when the variable is set. It is not compared, not validated, not
mentioned in the error text. A caller's explicit `--root` is discarded without a word.** Nine call
sites in `relay.py` route through this one function, and `src/zero_employee/cli.py:3396` feeds it
the CLI's own `--root` flag, which is how the 12:24:09 contamination happened.

### 3.2 The finding that reframes the fork — THE DEFECT WAS ALREADY KNOWN AND WORKED AROUND PER-CALLER

`cmd/zeo/bridge_relay_messages.go:45-56` documents this exact defect, in the tree, today:

> *"EACH ONE, inherited from this Go process's own environment into the child, can silently win
> over the explicit flag (Master's live-fixture incident: a caller passed --root /tmp and STILL
> wrote the production ledger, because ZEO_RELAY_ROOT was set in the calling shell and relay.py's
> own precedence favors the env var)."*

The Go layer protects itself with `cmd.Env = filteredEnviron(relayEnvOverrideVars)` and then, at
`:83-91`, sets the variable BACK when a managed root is deliberately configured.

**So one caller was hardened and the contract was left as it was. Every other caller — the CLI, a
test, a human at a shell — still has the defect.** This is RULING-435 §1's own lesson at the API
layer: *a guard on one helper cannot stop a route that never calls the helper.* The pytest fixture
and the pre-push hook I shipped are two more per-caller guards on the same unfixed contract. **A
third route will be found unless the contract itself changes.**

### 3.3 Why this is genuinely a fork and not an obvious bug

The Go code above is the proof that env-priority is **load-bearing and deliberate**: it is the
transport by which a managed console is told which shared ledger it belongs to.
`cmd/zeo/terminal_tool.go:187` injects `ZEO_RELAY_ROOT` into a seat's environment for exactly that
reason, and SOW-14 records env-priority as *"as intended for production."* A managed root is
plausibly a **containment boundary a caller must not escape** — under that reading, a caller
passing `--root /tmp` inside a managed console SHOULD NOT get `/tmp`.

**The real defect underneath both readings: `ZEO_RELAY_ROOT` carries TWO DIFFERENT MEANINGS —
a deliberate managed-root redirect, and an ambient shell leftover — and `relay_root()` cannot tell
them apart.** The Go layer can only tell them apart because it strips the variable and re-sets it
itself. Nothing else in the system has that luxury.

### 3.4 The two options, with costs

**OPTION A — the explicit argument wins; the environment becomes a DEFAULT.**

`relay_root(corpus, *, explicit: bool)` — when the caller passed a root explicitly, it is used and
the environment is ignored; when it did not, the environment supplies the default.

- **Gains:** the signature stops lying. `--root X` writes to X, which is what every reader already
  believes. The 12:24 contamination becomes impossible. No caller must remember to sanitise.
- **Costs:** it **breaks containment.** Any code inside a managed console that passes a root
  positionally now escapes the managed ledger — and nine call sites in `relay.py` pass `corpus`
  positionally today, so "explicit" must be threaded from the CLI/API boundary rather than
  inferred, or every internal call silently becomes an escape. **This cost is the reason I am not
  choosing.** It also reverses a documented production intent, which is a shared-contract change
  and Master's call by definition.

**OPTION B — a conflict is REFUSED.**

When the variable is set AND the caller passed a root explicitly AND they do not name the same
location, raise `RelayError("relay root conflict")` naming both. When they agree, or only one is
supplied, proceed as today.

- **Gains:** satisfies the ruling without deciding the philosophical question, which is the point.
  **Containment is preserved** — an escape attempt fails loudly instead of succeeding quietly.
  The 12:24 contamination becomes a refusal. Nothing that works today stops working, because a
  deliberate managed console does not also pass a conflicting `--root`.
- **Costs:** it does not make `--root X` mean X, so a reader who expects that is still surprised —
  just loudly rather than silently. It needs the same `explicit` threading as Option A, so the
  implementation cost is nearly identical. And **it creates a new failure mode for any script that
  currently passes a harmless stale `--root` inside a managed console and gets away with it** —
  those calls start failing, and finding them is discovery work, not a code change.
- **Note the comparison is honest about sameness:** "name the same location" must be
  `(st_dev, st_ino)` identity, not string equality — the very lesson section 2 just paid for.

### 3.5 My recommendation, which is not a decision

**Option B, plus a narrow deliberate-redirect escape hatch:** a separate, explicit parameter
(never an environment variable) by which a caller that INTENDS to honour a managed root says so —
giving `relay_root()` the same ability to distinguish deliberate from ambient that the Go layer
gave itself by stripping and re-setting.

Reason: B is the smaller blast radius, it preserves a containment property that may be
load-bearing in ways this stream has not enumerated, and **it converts a silent write into a loud
refusal, which is the whole of the ruling.** A can be reached later from B; the reverse costs
another incident.

**I have implemented neither. `relay_root` is unchanged at `5566f302`.**

## 4 — RULING REQUESTED: the hook check-set fork, stated concretely

Master declined to rule blind. Here are the actual options. The named set is: sow-lint governance
`--commit-check`, `ruff format --check`, `ruff check`, `mypy`, `go vet`, and
`check_test_host_safety.py`.

Fixed context: **`pre-push` now always ends in a refusal** (RULING-437 §3), so every check placed
there runs in front of a guaranteed failure. And `pre-commit` already runs `ruff format --check`
plus `ruff check`, gated to commits touching `.py`.

| | ALLOCATION 1 — shipped at `16d86c93` | ALLOCATION 2 — full set at pre-push | ALLOCATION 3 — shift left |
|---|---|---|---|
| pre-commit | ruff format-check, ruff check | unchanged | **+ check_test_host_safety, + mypy on changed files** |
| pre-push | check_test_host_safety, governance commit-check, refuse | **+ ruff x2, + mypy, + go vet**, refuse | governance commit-check, refuse |
| CI plan | everything, and it is the gate of record | unchanged | unchanged |
| cost per push | seconds | **minutes, every time, before a certain refusal** | ~instant |
| cost per commit | ~0.15s | ~0.15s | **seconds, on every commit, and commits are frequent** |
| what goes unchecked locally | mypy, go vet — caught in CI | nothing | go vet — caught in CI |
| the risk | a stream sees a type or vet failure only at CI | **a hook people route around, which .githooks/pre-commit's own header warns is worse than no hook** | mypy-on-changed-files is a narrower check than mypy, and a narrower check wearing a broader name is the §14 banned middle ground |

**The judgement I will not make alone:** Allocation 2 is the literal reading of "vet and typecheck
keep running", and I believe it is the wrong engineering, because a multi-minute gate in front of
a certain refusal is the exact shape that teaches people to reach for the flag I just removed from
that file. Allocation 3 is the best cost profile but moves `check_test_host_safety` — the
RULING-435 guard — to a hook that only fires on `.py` commits, which would have missed the Go
test that caused RULING-435 in the first place.

**Recommendation: keep Allocation 1**, and treat mypy and `go vet` as the CI receipt's job, since
under RULING-437 the receipt is the gate of record and a local pass grants nothing.

## 5 — `test-1`, flagged prominently as Master required

**It is the only contaminated row still `status: active` holding `write_authority: workspace-write`,
and it is the one nobody can explain. UNKNOWN and LIVE is the worst pair, and it should not be
allowed to age into background.**

- **ACT: UNKNOWN.** Not found in the work repo at HEAD, any `zero-employee` worktree, either
  2026-09-10 Codex rollout, non-self Claude transcripts, `~/.zsh_history`, or the runtime
  `terminal-activation` / `service` / `governance` state directories.
- **ROUTE: inferred structurally, and route is not act.** It carries `runtime_address: "t1"`, and
  the captured dryrun record proves `runtime_address` comes from `--thread-id`. No pytest path in
  this corpus sets one — `p-second` and `p-live` both have it null. So the shape says CLI
  `register --thread-id t1`, the same route as the 12:24 dryrun, **which is precisely the route
  section 3 exists to close and which neither shipped commit closes.**
- Written 2026-09-10T17:12:08.268768Z, after the 12:33:33Z authenticated baseline.
- **The absence of a recoverable prior snapshot is not proof that no prior authority existed**, and
  by the same discipline, the absence of an explanation for `test-1` is not proof it is benign.

Disposition is the Principal's and is not proposed here.

## 6 — Ruling 2 acknowledged and deliberately not begun

The read-only receipt entrypoint is **CHARTERED, DESIGN-FIRST, SEQUENCED AFTER CUSTODY CLOSES.**
Custody has not closed. **Beginning the design now would breach the sequencing the ruling attached
to the charter**, so this rev records it as chartered-and-waiting rather than producing it early.
Carried as `q3: RESOLVED` so the next session finds a settled charter and not an open question to
re-litigate.

## 7 — Standing state

Work repo commits, all local, all explicit pathspec, none pushed:
`a9a000b2` isolation v2 · `16d86c93` gate contract · **`5566f302` case and alias hardening.**
`relay_root` unchanged. No pytest or go test run on this host. No relay artifact created, deleted,
repaired, promoted or registered. The live tree's digests are unchanged from SOW-01 §5.6.

All decisions and ruling-requests this session are filed in this SOW chain: yes.
