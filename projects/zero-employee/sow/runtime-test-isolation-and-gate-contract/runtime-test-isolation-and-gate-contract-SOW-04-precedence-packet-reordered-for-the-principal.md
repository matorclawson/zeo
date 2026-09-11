---
sow: runtime-test-isolation-and-gate-contract
rev: 4
n: 4
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 3
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master, ratifying both corrections to the q4 ruling and directing that the Principal packet LEAD with the systemic finding that a cure for one silence manufactured another, now the third instance of that class this correlation; and holding the stream at HELD with nothing further on precedence until the Principal returns"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 4922c302
last_head_work_repo: 5566f302be38df75827c1223f06e69571ad67b05
ledger:
  - claim: principal-packet-reordered-to-lead-with-the-systemic-finding
    state: FINDING
    commit: self
    gate: "editorial re-ordering of an already-delivered packet, per Master's explicit direction; no design content changed"
    check: "Section 1 is now the three-instance systemic finding and section 2 the fail-direction asymmetry, where SOW-03 opened with the decision framing and carried both in sections 3 and 5. Every technical claim, reproduction, truth table, option and cost is carried forward unchanged from SOW-03, which remains in the chain superseded rather than deleted."
  - claim: relay-root-precedence-still-not-implemented
    state: FINDING
    commit: self
    gate: "design only; the Principal decides before any code, and the stream is HELD"
    check: "git log -1 -- src/zero_employee/relay.py in the work repo shows the last touch is 5f2621e by another actor, not this stream. relay_root is byte-unchanged across a9a000b2, 16d86c93 and 5566f302."
open_questions:
  - id: q6-principal-decision-on-precedence
    status: OPEN
    text: "FOR THE PRINCIPAL. Section 3 states the four decisions requested. Master has adopted Option B plus the ported deliberate-redirect parameter; both options are presented with costs because the Principal decides production-contract changes with a containment argument behind them. The stream is HELD and will do nothing further on precedence until this returns."
  - id: q4-relay-root-precedence-fork
    status: RESOLVED
    text: "RESOLVED by Master, with both corrections this stream raised ratified: the fix is NOT scoped to relay_root alone, because the CLI substitution would have relocated the contamination; and the conflict predicate is NOT corpus-versus-env, because those are two different kinds of value that are expected to differ. Design only."
  - id: q5-hook-check-set-fork
    status: RESOLVED
    text: "RESOLVED by Master: keep Allocation 1, shipped at 16d86c93. No further action."
  - id: q3-read-only-receipt-entrypoint
    status: RESOLVED
    text: "Chartered, design-first, SEQUENCED AFTER CUSTODY CLOSES. Custody has not closed. Not begun."
---

# `relay_root()` precedence — the Principal packet

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD, on the Principal's decision

*Supersedes SOW-03, which remains in the chain. Same design, re-ordered on Master's direction so
the decisive argument is the first thing read. No technical claim has changed.*

---

## 1 — THE FINDING THAT SHOULD DECIDE THIS: a cure for one silence keeps manufacturing the next

**Three times in this correlation, a careful fix for a silent failure created the next silent
failure. That is why the rule belongs in the CONTRACT and not in another repair.**

| # | the fix | the silence it cured | the silence it created |
|---|---|---|---|
| 1 | `cli._discover_root`'s walk-up for an explicit path | a verbatim unvalidated path built `org-master/org-master`; "every downstream glob came back empty **with no error**" — its own comment | an explicit `--root` that resolves to no corpus is now **silently replaced by a cwd walk-up** (§4) |
| 2 | `_no_inherited_relay_root`, 2026-09-09, at `7aed8f44` | pytest inheriting a live `ZEO_RELAY_ROOT` | the guard requested the **function-scoped `monkeypatch`**, so it shared one undo table with the tests it guarded and any `undo()` switched it off |
| 3 | the `normcase` order, 2026-09-11 | a case-variant spelling evading the tripwire | `os.path.normcase` is the **identity function on POSIX**; it would have closed nothing while a commit message said it had |

Adjacent, and the reason this class is load-bearing here: `bridge_relay_messages.go`'s
`filteredEnviron` hardening did not create a new silence — **it created the impression the defect
was handled.** One caller was protected; the contract was left alone. This stream's pytest fixture
and pre-push hook are the second and third per-caller guards on that same untouched contract.

**Every one of these was competent work by someone paying attention.** That is precisely the
point: **the defect class is not carelessness, it is repairing at the call site instead of at the
contract.** A per-caller guard is correct for the caller and leaves the next caller exposed, and
there is always a next caller. **RULING-435 §1 already stated this at the test layer — "a guard on
one helper cannot stop a route that never calls the helper." This is the same sentence at the API
layer.**

## 2 — THE DECIDING PARAGRAPH: the two options fail in opposite directions

**An incomplete Option A migration FAILS UNSAFE. An incomplete Option B migration FAILS SAFE.**

Nine `relay_root()` call sites pass `corpus` positionally and roughly thirty public functions in
`relay.py` take a corpus. Under **Option A** (explicit argument wins), any call that has not yet
been threaded with its provenance **silently escapes the managed root** — the migration is
dangerous until the day it is finished everywhere. Under **Option B** (conflict refused), an
unthreaded call **behaves exactly as it does today**; the change only ever adds refusals, never
escapes.

**So B is landable incrementally and A is not landable at all until it is complete across every
one of those functions in a single change.** Master ruled B on containment grounds; this is the
independent implementability ground, and it is the one that survives contact with a migration.

## 3 — THE DECISION REQUESTED

1. **Option A or Option B?** (§7.) Master has adopted **B plus the ported deliberate-redirect
   parameter**.
2. **Is a managed relay root a containment boundary a caller must not escape?** **This is the
   question the whole fork turns on, and it is POLICY, not engineering** — which is why it is here
   and not settled below. If yes, B is the only consistent answer and A is off the table
   permanently rather than deferred.
3. **Is the CLI substitution (§4) corrected in the same change?** Fixing only `relay_root` would
   have moved the 12:24 write into the org corpus and called it a repair.
4. **Does the Go bridge migrate in lockstep, or behind a compatibility window?** §6.2 is the
   largest operational risk in the change.

**No code has been written. `relay_root` is byte-unchanged.**

## 4 — Ground: the explicit root is discarded TWICE, not once

Reproduced live, read-only, no relay call and no write, with an explicit `--root` naming a
directory that holds no `claude-md/CLAUDE.md`:

```
explicit --root given:           /tmp/not-a-corpus-gm0ba08i
_discover_root(explicit)      -> None
_discover_root(None) fallback -> /Users/.../workspaces/master-zeoruntime-repo1
EFFECTIVE corpus the CLI uses -> /Users/.../workspaces/master-zeoruntime-repo1
did the caller's explicit root survive?  False
```

`cli.py:3396` is `root = _discover_root(_relay_flag(rest, "root")) or _discover_root(None)`.
`find_canonical_claude_md` (`core.py:77`) walks UP for the corpus marker and returns `None` when
there is none; the `or` then walks up from the **current working directory**. Nothing is printed.

**The 2026-09-10T12:24:08Z dryrun therefore lost its explicit root twice:**

1. **`cli._discover_root`** replaced `--root /tmp/zeo-spec-dryrun` with the org corpus.
2. **`relay.relay_root`** discarded that corpus too, because `ZEO_RELAY_ROOT` was set.

**With the environment unset, that dryrun would have written into the ORG CORPUS instead of
`/tmp`. Fixing layer 2 alone relocates the contamination; it does not prevent it.**

## 5 — Why per-caller guarding has already failed twice

`cmd/zeo/bridge_relay_messages.go:45-56`, in the tree today:

> *"a caller passed --root /tmp and STILL wrote the production ledger, because ZEO_RELAY_ROOT was
> set in the calling shell and relay.py's own precedence favors the env var"*

**The defect was known, named, and documented — and repaired only for the caller that documented
it.** The root cause is an overloaded variable: `ZEO_RELAY_ROOT` carries a **deliberate** managed
redirect and an **ambient** shell leftover, and `relay_root()` cannot distinguish them. The Go path
can only distinguish them because it strips the variable and re-sets it itself — a capability no
other caller has.

## 6 — The mechanism

### 6.1 The deliberate-redirect parameter already exists — in Go, and only in Go

`cmd/zeo/bridge_watcher.go:292` already defines it:

> `--managed-relay-root`: *"canonical, shared, managed relay ledger path (relay.py's own
> ZEO_RELAY_ROOT) — OPTIONAL, explicitly passed, never inherited"*

`grep -c 'managed-relay-root' src/zero_employee/cli.py` → **0**. **The deliberate-versus-ambient
distinction was invented, named and shipped; it just never crossed the language boundary.** Port
it. Do not design a second vocabulary for a distinction that already has one.

### 6.2 COMPATIBILITY RISK — the conflict test cannot be "corpus versus env"

`bridge_relay_messages.go:80-92`: `runRelay` passes `--root d.RelayRoot` **and** sets
`ZEO_RELAY_ROOT=d.ManagedRelayRoot` — **two distinct config fields holding two different KINDS of
value, a corpus and a relay ledger. They are EXPECTED to differ.** A rule that refuses whenever
they differ would refuse **every managed-console call in the fleet**. A predicate that fires on a
type mismatch rather than a genuine conflict is a worse defect than the one it replaces.

The conflict is between two **claims about where the ledger is**: `--root C` claims
`C/executions/relay`; `ZEO_RELAY_ROOT=R` claims `R`; **they conflict only when both are asserted
and neither is declared deliberate.**

### 6.3 The rule

| explicit root | `ZEO_RELAY_ROOT` set | deliberate redirect declared | outcome |
|---|---|---|---|
| no | no | — | corpus default, as today |
| no | yes | — | env wins, **as today** — the managed seat console, containment intact |
| yes | no | — | the caller's root, as today |
| **yes** | **yes** | **no** | **REFUSE: `relay root conflict`, naming both** |
| yes | yes | **yes** | the declared managed root; explicit, never ambient |

**Only row 4 changes behaviour, and row 4 is the 12:24 contamination.** Row 5 is the Go bridge and
every legitimate managed redirect.

**Sameness, where tested, is `(st_dev, st_ino)` and never string equality** — Master's ruling, and
the lesson commit `5566f302` paid for. A root that does not yet exist has no inode, so the
comparison falls back to the resolved-and-casefolded digest form already built in
`tests/conftest.py`, and **that fallback must be named in the code rather than implied.**

### 6.4 How provenance travels

`CorpusRef(path, explicit: bool)`, accepted anywhere a `Path` is accepted today, so a bare `Path`
keeps today's meaning — **which is exactly what makes the migration fail safe** (§2).
**Module-level or contextvar state is rejected outright: it would recreate the
ambient-versus-deliberate ambiguity this change exists to remove, one layer up — the defect
wearing a new coat.**

## 7 — The two options, with costs

**OPTION A — the explicit argument wins; the environment becomes a default.**
*Gains:* the signature stops lying; `--root X` means X. Both observed contaminations impossible.
*Costs:* **breaks containment**; "explicit" must be threaded from the boundary or every internal
call silently becomes an escape — **which converts a containment boundary into an opt-in**
(Master's disqualifying reason, recorded so it is not re-litigated). Reverses a documented
production intent. **Fails unsafe while incomplete** (§2).

**OPTION B — a conflict is REFUSED, plus the ported deliberate-redirect parameter.** *(adopted by
Master, pending the Principal)*
*Gains:* containment preserved; the 12:24 silent write becomes a loud refusal; nothing that works
today stops working **except** callers already being silently overridden — the population we are
trying to find. **Fails safe while incomplete.**
*Costs, plainly:* (1) `--root X` still does not mean X inside a managed console — the reader is
surprised **loudly** rather than silently; B buys honesty, not intuitiveness. (2) **Scripts passing
a harmless stale `--root` inside a managed console start failing**, and finding them is discovery
work that cannot be enumerated from this repo. (3) **The Go bridge must migrate or be
grandfathered** (§6.2) — the largest single risk. (4) Threading costs the same as A; only the
failure direction differs.

## 8 — Scope boundary, stated so it is not assumed away

This design does **not** address: a caller that AUTHORS a live path from another source, which is
`check_test_host_safety.py`'s layer; the **disposition of any contaminated row**, which is the
Principal's and is proposed nowhere in this chain; or the read-only receipt entrypoint, which is
chartered and **sequenced after custody closes** and is not begun.

Work-repo commits this stream owns: `a9a000b2` isolation v2 · `16d86c93` gate contract ·
`5566f302` case and alias hardening. All local, all explicit pathspec. **No pytest or go test was
run on this host. No relay artifact was created, deleted, repaired, promoted or registered.** The
live tree's digests are unchanged from SOW-01 §5.6.

**The stream is HELD. Nothing further on precedence until the Principal returns.**

All decisions and ruling-requests this session are filed in this SOW chain: yes.
