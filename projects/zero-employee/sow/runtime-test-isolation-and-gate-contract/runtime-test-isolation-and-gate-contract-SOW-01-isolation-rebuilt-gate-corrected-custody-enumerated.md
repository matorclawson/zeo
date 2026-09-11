---
sow: runtime-test-isolation-and-gate-contract
rev: 1
n: 1
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes:
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
requested_by: "Master (ZEO Runtime, master-zeoruntime-repo1-d5) under corr_runtime-recovery-20260910 at Principal direction, verdicts msg_63ff0a76 and msg_d50a10c9, plus four mid-session course corrections: the CI-43 reproduction and acceptance criterion, the three extra rows, the p-live priority and freeze narrowing, and the SOW-14 v1 supersession requirement"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: be8a6398
last_head_work_repo: 16d86c9365b0668320800f242dc0164c0fa39970
done_when: "root's CI-43 test, unchanged at sha 2ced5de371f7400554abff13000e7f5c03bf45862fcac0c5a5ec5f90c0883836, exits 0 against commit a9a000b2 with its private sentinel byte-identical before and after, AND a full-suite run with that same sentinel inherited leaves the sentinel byte-identical"
restaufwand: "the isolated-CI verdict itself, which this stream is prohibited from producing; three named open questions below; and the custody disposition, which is the Principal's and is explicitly not proposed here"
ledger:
  - claim: relay-root-isolation-v2-supersedes-the-2026-09-09-v1
    state: SHIPPED
    commit: a9a000b2f585e5a6f5d9c20d6dd262a912e966de
    gate: "isolated CI, RULING-437 worker"
    check: "root CI-43 unchanged at /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/test_principal_relay_environment_isolation_v1.py sha 2ced5de371f7400554abff13000e7f5c03bf45862fcac0c5a5ec5f90c0883836, plus the full-suite run under an outer private sentinel. CI-49 and CI-50 GREEN as reported by Master; those two receipts are Master's bytes, not read by this stream. NOT RUN on this host."
  - claim: guard-test-treated-as-a-failed-instrument-and-strengthened
    state: SHIPPED
    commit: a9a000b2f585e5a6f5d9c20d6dd262a912e966de
    gate: "isolated CI, RULING-437 worker"
    check: "tests/test_conftest_relay_root_guard.py::test_a_tests_own_undo_cannot_restore_the_inherited_relay_root, three arms. Arms none and legacy-shared-monkeypatch MUST still escape; arm installed MUST NOT. Carried by the same CI-49/CI-50 suite runs. A run in which all three arms merely go green by not escaping would mean the probe stopped reproducing and is itself a failure."
  - claim: pre-push-gate-contract-corrected-no-host-behavior-run
    state: SHIPPED
    commit: 16d86c9365b0668320800f242dc0164c0fa39970
    gate: "isolated CI, RULING-437 worker"
    check: "CI-51 PASSED at 16d86c93, request 12affa34098b1b30261f29367a26a5d54fdc295b76e8e48efc5e10e20a42772a, log 16550 bytes sha c96c75ca5d7c0703ee69a8c23f750b7e214f5ce4cf9d5448d621351b628e42ce. It observed the ACTUAL hook invoking static host-safety and changed-governance discovery, then the expected direct-push refusal, with NO pytest and NO go execution among the observed uv calls. SCOPE LIMIT, see section 4.1: the fixture contained no changed governed file, so changed-file REJECTION is UNTESTED, not passing."
  - claim: live-relay-custody-enumerated-with-unknowns-preserved
    state: FINDING
    commit: self
    gate: "read-only enumeration; no gate target applies, this claim is an observation and its commit is the recon's own record"
    check: "find /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay -type f | sort  ->  15 files, being 12 instance rows plus 1 message plus principal-authority.json plus principal.lock; shasum -a 256 over each reproduces the digests in section 5; for d in projects/*/relay, every OTHER project holds exactly master+sparring rows and messages, no principal-authority.json, no lock, no fixture-shaped row."
open_questions:
  - id: q1-hook-check-set-allocation
    status: OPEN
    text: "The commission named sow-lint, format, vet, typecheck and static analysis as checks that must keep running in .githooks/pre-push. I implemented the fast static and governance set only: check_test_host_safety.py plus the changed sow/ruling commit-check. I did NOT add go vet, mypy, ruff format-check or ruff check, on the grounds that ruff already gates every Python change at .githooks/pre-commit, and that vet and mypy are multi-minute compilation and typecheck passes whose verdict belongs in the isolated CI receipt rather than in front of a guaranteed refusal. That is a design judgement inside Master's stated scope, not a scope reduction I claim authority over. RULING REQUESTED. If Master wants the full set, it is a four-line addition to the file."
  - id: q2-tripwire-digest-normalisation
    status: OPEN
    text: "The post-test tripwire compares sha256 digests of path SPELLINGS. It digests the raw value, the slash-trimmed value AND Path.resolve() of it, so symlink aliases, .. segments and trailing slashes ARE caught, because resolve() is realpath. It does NOT apply os.path.normcase, so on this case-insensitive volume a case-variant spelling would evade DETECTION. Hard links and two genuinely distinct real paths to one directory likewise evade it. I did not fix this in-flight because root's proof is bound to the exact pins a9a000b2 and 16d86c9, and a third commit mid-run creates pin ambiguity in exactly the dimension this program is trying to make exact. A one-line normcase hardening is ready on request, sequenced after root's run reports. RULING REQUESTED on the sequencing."
  - id: q3-refusal-permanent-or-containment
    status: OPEN
    text: "Master asked whether the unconditional pre-push refusal is permanent contract or incident containment. My answer, stated in the file itself: it is the contract RULING-437 s3 already mandates, and it is correct only for as long as the receipt gate cannot be evaluated read-only. A developer with legitimate work commits locally, hands the exact SHA to the isolated worker, and the publishing principal runs zeo publish. That route requires a Principal act today. If the org wants a self-service route, the fix is NOT to weaken the hook but to charter a read-only entrypoint that answers is there a PASSED receipt bound to this exact HEAD from host-installed policy alone, taking only a repository path and a SHA. The falsifier is written into the hook. RULING REQUESTED on whether to charter that entrypoint."
---

# Isolation rebuilt on a lifecycle no test can reach, the gate contract corrected, and the live relay custody enumerated

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

## 1 — What this stream was for, and what it superseded

`_no_inherited_relay_root` at `tests/conftest.py:81` was not missing. It was built on
2026-09-09 at runtime commit `7aed8f4472f80abd663a68b1c5189a9acfb07701`, recorded in
`operator-runtime-restoration-SOW-14`, and it passed fifteen focused tests, two nested
pytest subprocess controls against disposable external registries, and a full `make verify`
gate at 1167 Python passes. It also had a dedicated guard test,
`tests/test_conftest_relay_root_guard.py`, whose entire job was to protect it.

**All of that was true and the guard was still switchable off by any test that asked.**
This stream is v2. It does not rebuild v1's idea more carefully; it removes the property
v1 depended on.

## 2 — The defect, in one sentence and then in bytes

**A guard that shares a lifecycle with the thing it guards is not a guard.**

`_no_inherited_relay_root(monkeypatch)` requested pytest's `monkeypatch` fixture.
`monkeypatch` is FUNCTION-SCOPED, and a function-scoped fixture is CACHED PER TEST, so the
autouse guard and the test function received **the same `MonkeyPatch` instance and shared
one undo table.** `tests/test_relay.py:751` calls `monkeypatch.undo()` to drop its own
`save_instance` failure injection; that call also dropped the guard's
`delenv("ZEO_RELAY_ROOT")`. Line 771's `_bootstrap_live(root, instance_id="p-second")`,
written to assert that a second bootstrap is REFUSED, then ran against the restored live
root, because `src/zero_employee/relay.py:191` `relay_root()` prefers the environment
variable over the corpus argument it is handed. It was not refused there, because that root
held no prior principal binding.

v1's stated falsification condition was "a guarded nested run still writing externally, or
an explicit managed-root selection no longer working." **Neither occurred, and neither could
have, because none of the fifteen tests ever called `undo()`.** The verification was
complete against an enumerated list of escape routes and blind to the one that existed.

## 3 — The v2 design, and why no test-reachable call defeats it

The inherited values are **CONFISCATED at `tests/conftest.py`'s own module import** — plain
`os.environ.pop`, module-level, no patcher of any kind. That line runs before any test module
in the directory is imported, before any fixture is instantiated, and therefore **before any
`MonkeyPatch` instance exists in the process.**

`MonkeyPatch.undo()` restores only what a `MonkeyPatch` RECORDED at its own `setenv`/`delenv`
call. By the time any of them runs the variable is already absent, so the only prior state any
undo table can ever hold for it is `notset`, whose undo is a **deletion**. There is no handle
to hand out because the strip never used a patcher at all.

The values are kept only as **sha256 digests** (`_INHERITED_DIGESTS`), never as strings: the
live root's path is not reconstructible from anywhere in this process, while a re-set to that
same location stays mechanically detectable by an autouse pre-test and post-test tripwire that
fails the test outright.

**Capability preserved, inheritance severed.** `monkeypatch.setenv("ZEO_RELAY_ROOT", str(tmp))`
works exactly as before, and its teardown now correctly DELETES rather than resurrecting an
inherited value. `tests/test_managed_relay.py` lines 13, 38 and 60 depend on that and are
unaffected by construction.

### 3.1 The reachability enumeration Master required — closed, and not closed

Master's instruction was that v1 failed by being complete against a list, so name what else
can reach the guard's lifecycle. Below, each vector with its verdict.

**CLOSED — structurally, not by care:**

- `monkeypatch.undo()`. Nothing recorded the value. This is the incident's route.
- `pytest.MonkeyPatch()` constructed fresh, and `MonkeyPatch.context()`. Same reason: a patcher
  can only restore what it observed, and none of them observed anything.
- **Subprocess inheritance.** The parent's `os.environ` no longer carries the variable, so every
  `subprocess.run`, every `uv run`, every `git` call inherits a clean environment. **The fixture
  approach could never do this**, because a fixture's delenv is alive only inside one test.
- **Fixture ordering, including another autouse fixture running first.** No fixture can execute
  before the module that defines it is imported, and the strip happens at that import.
- `importlib.reload` of the conftest. Re-running the confiscation against an environment that no
  longer holds the variable is a no-op.
- **pytest-xdist workers**, or any worker process model. Each worker imports the conftest in its
  own process, so each performs its own strip.
- **A test reading `_INHERITED_DIGESTS`.** sha256 is not invertible. A test can clear the dict and
  silence the TRIPWIRE, but clearing it cannot restore the value; the primary guarantee does not
  depend on the dict.

**NOT CLOSED — named, with the layer that owns each:**

- **A test that AUTHORS a live path from another source** — a hardcoded `~/.local/share/...`, a
  config read, a `zeo` CLI invocation whose output names it. This is not restoration and no
  conftest can prevent it. Its layer is `scripts/check_test_host_safety.py`-class static analysis.
  **This is the route the 2026-09-10T12:24:08Z CLI dryrun actually took** — see section 5.2 — so
  it is not hypothetical.
- **A plugin or session-scoped fixture that SETS the variable after the strip.** The pre-test
  tripwire fails the test when the value matches the inherited digests, and scrubs otherwise. Not
  prevented, detected.
- **Case-variant spellings, hard links, and two distinct real paths to one directory.** See open
  question q2. Symlinks, `..` segments and trailing slashes ARE covered, because `_value_digests`
  digests `Path.resolve()`, which is realpath.
- **`pytest --noconftest`, or a rootdir that does not load `tests/conftest.py`.** The guard is
  simply absent. **No conftest can fix this from inside itself, and it is precisely why section 4
  exists**: the durable control is that a host behavior run does not happen, not that the guard
  holds when it does.
- **`synthetic_corpus_identity_environment`** still uses the shared-`monkeypatch` shape. Left
  deliberately, reasoned in the file: it is opt-in rather than autouse, and ZEO_SEAT /
  ZEO_INSTANCE_ID / ZEO_CONVERSATION select an IDENTITY, not a WRITE TARGET, so restoring them
  cannot direct a write out of the corpus once the root is confiscated. Named so a reader knows it
  was considered, not missed.

### 3.2 The guard test was a failed instrument, and now says so

`tests/test_conftest_relay_root_guard.py::test_hook_inherited_relay_root_is_isolated` passed
throughout the incident. **It could not have failed**: its probe suite never calls `undo()`, so it
exercised only shapes the guard already survived. A guard test that cannot fail when the guard is
bypassed does not merely fail to catch — it CERTIFIES.

The file's docstring now states that in those terms, and a second test was added with **three
arms**:

- `none` — no conftest. Escape expected.
- `legacy-shared-monkeypatch` — the defective guard written out INLINE, verbatim in shape.
  **Escape expected, and it must keep escaping.** This is the permanent positive control, and it
  is the piece v1 lacked: it makes it impossible for the third arm's pass to decay into a
  tautology, because a probe that stopped reproducing the defect would turn this arm green and
  fail the test.
- `installed` — the repository's real `tests/conftest.py`. **No escape permitted.**

The probe's `monkeypatch.undo()` targets only its own `setattr`, which is exactly how
`test_relay.py:751` uses it. The caller is doing nothing unusual. That is the point.

## 4 — The half SOW-14 left open

SOW-14 states, in its own words, **"No production relay behavior or hook is changed."** That is
the unclosed half. The 2026-09-09 repair hardened the fixture and left `.githooks/pre-push`
running the full Python suite on this host — so the fixture had to hold alone, and on 2026-09-10
it did not.

`.githooks/pre-push` at commit `16d86c93`:

- **REMOVED** `uv run python -m pytest -q`. A RULING-435 isolation-boundary breach in its own
  right, because that ruling governs WHAT EXECUTES on this host and not who chose to run it
  (RULING-437 s0: a standing hook is not an exception). It was also the delivery vehicle for the
  live authority write.
- **REMOVED** all four lines advertising the push-time bypass flag. RULING-437 s0 names that flag
  as the first of three tempting non-fixes; RULING-435 s3's outstanding defect is a source comment
  that still instructs the reader to repeat the incident. **A hook that advertises its own escape
  hatch is that defect, in that file.**
- **KEPT** the changed sow/ruling governance validation, unchanged in behavior.
- **ADDED** `scripts/check_test_host_safety.py`, the RULING-435 static guard — a pure static read,
  and the check whose absence from this hook let the hook become the incident's route. Run here
  against the current tree: clean, 321 test files scanned, exit 0.
- **ENDS** in an unconditional refusal routing to RULING-437 s3's order.

**Why the hook does not evaluate the receipt itself, from bytes rather than preference:**
`internal/publish.Gate` (publish.go:135) requires `RequiredPlanID`, `RequiredPlanDigest`,
`ReceiptID`, `AllowedRepository`, `AllowedPushURLs` and a separate trusted
`PublisherCheckoutPath`. Every one of those is policy the publishing principal ratifies per run.
A hook holds none of them and would have to invent defaults — a second verifier wearing the
proven one's name, which RULING-437 s2 forbids by name and which this program has paid for three
times. The falsifier is written into the file: if a read-only entrypoint ever exists taking only
a repository path and a SHA, the hook should call it and allow the push on success.

**The publisher is not exempted, it simply never arrives**: `internal/publish`'s
`hardenedGitArgs` (publish.go:495) runs every git call with `-c core.hooksPath=/dev/null`. That
is a property of the trusted publication path, not a carve-out written into the hook.

**RESIDUAL, recorded plainly because overstating it is how the next reader stops looking for the
real control: removing the advertisement removed the ADVERTISEMENT, not the CAPABILITY.**
`git push --no-verify` still works and no hook can prevent it. **A hook is a speed bump on a
cooperating actor.** The real controls are remote branch protection, the publisher's exclusive
hold on forge credentials, and RULING-437 s1's rule that a credential and an execution
environment for untrusted code never coexist in one process.

**Master's tripwire, answered by exhaustion rather than assurance:** `zeo --commit-check` cannot
touch the relay root. `src/zero_employee/cli.py` imports relay in exactly two places — line 2890
inside `_cmd_seat` and line 3387 inside `_cmd_relay`, both function-local imports — and the
`--commit-check` dispatch reaches neither. Separately, the work repo has no `sow/`, `ruling/` or
`claude-md/` directory, and all seven governance-shaped `.md` paths in it sit under `testdata/`,
which `changed_governance.py:23` excludes by construction. **That branch of the hook was already
inert in this repo. The only thing the old pre-push actually did here was run the host suite.**

`Makefile` line 105's hook description said "pre-push: tests + changed governance files" and now
matches the code. A description outrunning its code is the same defect in reverse.

### 4.1 What CI-51 proved, and precisely what it did not

**CI-51 PASSED at `16d86c9365b0668320800f242dc0164c0fa39970`**, request
`12affa34098b1b30261f29367a26a5d54fdc295b76e8e48efc5e10e20a42772a`, log 16550 bytes sha
`c96c75ca5d7c0703ee69a8c23f750b7e214f5ce4cf9d5448d621351b628e42ce`. It exercised the ACTUAL
hook: static host-safety, changed-governance discovery, then the expected direct-push refusal,
and **the observed `uv` calls contain no pytest and no go execution.** That is the contract
change verified behaviorally rather than by reading the script — the distinction this whole
program turns on.

**IT DID NOT PROVE THE REJECTION PATH. The fixture contained no changed governed file, so the
branch where a governed file IS changed and IS rejected was never entered. Record it as
UNTESTED, not as passing.** This is exactly the discipline that would have caught v1: **a green
run states what it ran, not what it covers.** v1's fifteen tests were green about everything
they touched and silent about `undo()`, and the silence read as coverage.

Together with CI-49 and CI-50 — the unchanged CI-43 reproduction and the full-suite run under
an outer private sentinel, both reported GREEN by Master, whose receipts are Master's bytes and
not read by this stream — Phase 1 is closed.

## 5 — PHASE 2: the custody enumeration

Read-only throughout. **Nothing was deleted, repaired, normalised, promoted or registered.**

**THE BINDING DISCIPLINE FOR EVERYTHING BELOW, from the Principal and restated by Master: THE
ABSENCE OF A RECOVERABLE PRIOR SNAPSHOT IS NOT PROOF THAT NO PRIOR AUTHORITY EXISTED.** Where
this audit cannot recover a prior state, it says so; it does not conclude the prior state was
empty. That distinction is load-bearing for section 5.4, because the record's own absence at the
12:33:33Z baseline was ALREADY named by the Principal as not-a-vacancy: *"an empty record does
not mean vacancy"*, and *"live bootstrap of the already-existing root will be a separate explicit
verified operation, never inferred from an empty registry."* **A test then inferred it from an
empty registry.**

Independent corroboration of stability since: root's read of live `principal-authority.json` at
**2026-09-10T23:31:31.113040Z** returned 711 bytes, sha
`21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db` — byte-identical to this
stream's own read. **The record has not moved since 22:10:12.736674Z.**

### 5.1 The whole tree, not the row that raised the alarm

`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay` holds **15
files**: 12 instance rows, 1 message, `principal-authority.json`, `principal.lock`. Digests:

*(Corrected in place, same rev, 2026-09-11: the first filed text said "16 files" beside a
breakdown that sums to 15. The breakdown was right and the total was an arithmetic slip. It is
corrected here rather than by a rev bump because no decision changed, and it is recorded rather
than quietly fixed because a wrong number inside a keystone check is exactly the kind of thing
that should discredit an audit. The full post-audit digest pass is at section 5.6.)*

| artifact | sha256 | first evidence of write |
|---|---|---|
| `principal-authority.json` | `21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db` | 2026-09-10T22:10:12.736674Z |
| `instances/p-second.json` | `7e191eb986ec0140a5939630036979239ee4b392097b92fd3916705673a423d1` | 2026-09-10T22:10:12.736674Z |
| `instances/p-live.json` | `e7c2bdac0408e6f80b662df21d76afc12756421a2aaa0667b8726394cfd0bd13` | registered 22:10:12.825139Z, last written 22:11:41.272531Z |
| `instances/test-1.json` | `c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11` | 2026-09-10T17:12:08.268768Z |
| `instances/dryrun-principal.json` | `9ab2f83ca289bd97271c83ab072b1330e063691a06f92b58eebae51442db3773` | registered 12:24:09.891374Z, retired 12:32:49.437936Z |
| `principal.lock` | empty file, 0 bytes | birth 2026-09-10T12:24:09 local |
| 8 console rows `zeoruntime-{master,sparring}-g{2..5}` | see appendix | 2026-09-09, registered_at in each row |
| `messages/msg_7636114f872d45af.json` | `db10a487ab3b7c1c2ffe31b4be5d5c2bb6b80ea99f19fce35b7fa90d42492bfd` | 2026-09-09T04:41:36.025599Z, acked |

**A writer-identity signal that owes nothing to name plausibility.** The eight console rows are
serialised COMPACT, single-line, insertion-ordered. The four contaminated rows are
PRETTY-PRINTED, two-space, ALPHABETICALLY SORTED — `dump_canonical`, the Python `relay.py`
writer. **Two different writers produced these files, and the split is exactly the contaminated
set versus the legitimate set.** This is structural evidence about provenance that does not
depend on any field the row itself asserts — which matters, because Master's second correction
established that nothing at `register`, `bootstrap` or `promote` requires any binding field to be
non-null before granting authority, so **the fields prove nothing about provenance.**

A second such signal: `p-live` and `p-second` carry `native_session_bound_at`,
`native_session_history` and `native_session_name`; `dryrun-principal` and `test-1` do not.
Both groups declare `schema_version: 1`. **The shape split tracks source pin, and
`schema_version` does not track it** — recorded as a finding in its own right.

**`principal.lock` is 0 bytes**, sha `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`,
which is the sha256 of the empty string — an independent confirmation of the size, not a
restatement of it.

### 5.2 Per-artifact attribution, kept separate from disposition

**`principal-authority.json` + `instances/p-second.json` — ATTRIBUTED (act).**
`p-second` is minted in exactly one place in the corpus: `tests/test_relay.py:771`,
`_bootstrap_live(root, instance_id="p-second")`, inside a `pytest.raises` that expected refusal.
The record's single history entry is `2026-09-10T22:10:12.736674+00:00`, matching the row's
`registered_at` to the microsecond. Every binding field is null; `bootstrapped: true`;
`decider_write_authority: workspace-write`.
**Keep the two kinds of evidence distinct, per Master's instruction:** CI-43 proves the
MECHANISM on demand and produces a structurally identical record in a sentinel; it does not prove
this act. The act's attribution rests on the timestamp falling inside the 22:09:23.624Z to
22:10:27.232Z push window plus the uniqueness of the mint site.

**`instances/p-live.json` — CREATION ATTRIBUTED (act); LAST WRITE ATTRIBUTED TO A ROUTE, RUN UNKNOWN.**
`runtime: "attacker-runtime"` is minted in exactly one place: `tests/test_relay.py:1047`,
`relay.register(root, seat="principal", instance_id="p-live", runtime="attacker-runtime")`,
inside the test at line 1022, immediately after that test's `monkeypatch.undo()` at line 1043.
`registered_at` is 22:10:12.825139Z — **89 milliseconds after `p-second`**, consistent with the
same suite process reaching a later test.
Against the live root that register was NOT refused, because the live record named `p-second` as
decider, so there was no approved `p-live` binding for it to be immutable against; it landed as a
fresh standby principal at `write_authority: none`. Line 1054's follow-up
`register(..., runtime="codex")` would then have raised outside a `pytest.raises`, which is how
the run went red and was read as a flaky gate.
The row's LAST write is `status: retired`, `last_heartbeat` 22:11:41.272531Z. **The only route in
the corpus that produces it is `tests/test_relay.py:854`, `relay.retire(root, "p-live")`, after
the `undo()` at line 848** — and that line can only succeed in a run where a `p-live` row already
exists, i.e. a run AFTER the one that created it. That is consistent with the retry at
22:10:54.790Z. **Which run performed it is UNKNOWN and I am not collapsing "consistent with" into
"proven".**
**Master's naming caution, confirmed empirically: `p-live` is a name chosen to look like
production and is a fixture; `p-second` looks like a fixture and reached production. Neither name
carried information.**

**`instances/dryrun-principal.json` — ATTRIBUTED (act), and ALREADY DISPOSITIONED by a prior actor.**
Proven from a captured tool record at
`.../recon/runtime-seating-live-fixture-incident-20260910-v1/host-command-and-result.json`: a Bash
call at 2026-09-10T12:24:08.324Z ran
`zero_employee.cli relay register --root /tmp/zeo-spec-dryrun --seat principal --instance
dryrun-principal --runtime claude --thread-id t-dryrun`, and its captured result carries
`registered_at: 2026-09-10T12:24:09.891374Z` — identical to the live row.
`manifest-before.json` states the root cause in the file itself: **"inherited ZEO_RELAY_ROOT
overrides --root throwaway corpus."**
**THIS IS NOT A PYTEST ESCAPE.** It is a plain CLI call with an EXPLICIT `--root` that was
overridden. **Neither my conftest change nor my hook change closes this route.** The defect class
is `relay_root()`'s env-over-argument precedence at `relay.py:191-209`; the fixture and hook fixes
close only its pytest-shaped instances. Recorded as the single most important scope finding here.
Disposition already applied by Root, per Principal EVIDENCE msg_8d471305 at 12:33:33Z: retired in
place through the operating Python at pinned source `50d28c501cba6d462797796259ab9178c6908128`,
before-sha `a5e4cb5e67589b2314fbaf1724b89c1b383befb8f1140c0f15ebccfa9d8f31aa`, after-sha
`9ab2f83c...`, **no row deleted**, treated as retained incident history.

**`principal.lock` — ATTRIBUTED (act) BY COINCIDENT TIME, NOT BY CAPTURE.**
`relay.py:80` places `principal.lock` at the relay root. Its birth timestamp is the same second as
`dryrun-principal`'s `registered_at`, and no earlier principal operation exists in the record.
**It is a byproduct of the 12:24:09 contaminating register, not of a legitimate seating.** It is a
zero-byte file and I have not touched it. Whether it is a stale lock that would obstruct a future
legitimate principal operation is not my call and is flagged.

**`instances/test-1.json` — ROUTE ATTRIBUTED, ACT UNKNOWN. This is the honest UNKNOWN of this audit.**
`seat_type: stream`, `runtime: codex`, `runtime_address: "t1"`,
`write_authority: workspace-write`, `status: active`, registered 2026-09-10T17:12:08.268768Z.
Searched and NOT found: the whole work repo at HEAD (`test-1` and `t1` appear in zero source
files), every `zero-employee` worktree, both 2026-09-10 Codex rollouts, all non-self Claude
transcripts, `~/.zsh_history`, and the runtime `terminal-activation`, `service` and `governance`
state directories. The only transcript hits are today's downstream discussion of the discovery
itself.
What IS provable from bytes: it was written by the Python `dump_canonical` writer, not the
console's compact writer; it lacks the `native_session_*` fields, placing it in the same source-pin
family as `dryrun-principal` rather than the 22:10 pair; and **it carries a `runtime_address`,
which the dryrun capture proves comes from `--thread-id`.** No test in the pytest corpus sets a
thread-id on these paths — `p-second` and `p-live` both have `runtime_address: null`. **So the
shape says CLI register with `--thread-id t1`, the same route as the 12:24 dryrun, not the pytest
route.**
**That is a ROUTE inference from structural evidence. The specific act is UNKNOWN. "Route
attributed" must not be read as "act attributed", and an artifact with no evidence of damage is
not an artifact with no damage.** It is also the only contaminated row still `status: active`
holding `workspace-write`.

### 5.3 The complete write surface of one escaped suite run, and what it explains

Each test gets a fresh `MonkeyPatch`, so a restoration is scoped to the remainder of the one test
that called `undo()`. The escape surface is therefore exactly the writes that follow an `undo()`
inside the same test body. Enumerated in full:

| undo site | what follows | expected live effect | observed |
|---|---|---|---|
| 751 | 771 `_bootstrap_live(..., "p-second")` | bootstrap record + `p-second` row | **PRESENT** |
| 848 | 854 `relay.retire(root, "p-live")` | record status field + `p-live` row to retired | **PRESENT** (the 22:11:41 write) |
| 889 | reads only; the missing-row rebuild is documented side-effect-free | none | none |
| 1043 | 1047 `register("p-live", "attacker-runtime")` | `p-live` row created | **PRESENT** |
| 1083 | `promote_principal_authority("p-successor", supersedes_instance_id="p-live")` | **would have promoted a fixture successor into live deciding authority** | **REFUSED — no `p-successor` row exists and the record still names `p-second`** |
| 1117, 1598, 1622 | asserts only | none | none |

**Every predicted write is present and every predicted non-write is absent. The enumeration and
the disk agree, which is itself the evidence that this list is complete rather than lucky.**

**The line 1083 near-miss is the most consequential thing in this section.** It was refused only
because `promote` requires `supersedes_instance_id` to name the CURRENT decider, and the current
decider was `p-second`, not `p-live`. **Had the record named `p-live` at that moment, a test would
have promoted a fixture successor into live deciding authority.** Read alongside Master's second
correction — that `confirmed_sole_binding` and `confirmed_reviewed_handoff` are human-attested
booleans never mechanically verified, and that a record with all eight address fields null was
accepted as `bootstrapped: true` — the margin here was one field value, not one guard.

### 5.4 Last authenticated baseline and cutoff

**BASELINE: 2026-09-10T12:33:33Z**, Principal EVIDENCE msg_8d471305, bound to runtime
`50d28c501cba6d462797796259ab9178c6908128`, verified by Root against the live bytes at that time:
**"The actual current ledger has Master g5 active and Sparring g5 already retired; no
principal-authority.json."**

**Scope limit of that baseline, stated rather than assumed:** it authenticates the instances set
and the ABSENCE of `principal-authority.json`. It is SILENT on `principal.lock` (already present
since 12:24:09.891Z) and on the messages directory. Those two are **BASELINE-UNREMARKED**, not
baseline-confirmed.

**CUTOFF: 2026-09-10T12:33:33Z.** Everything first written after it is unaccounted for by that
baseline:

- `test-1.json` — 17:12:08.268768Z — **UNKNOWN act.**
- `principal-authority.json` and `p-second.json` — 22:10:12.736674Z — attributed.
- `p-live.json` — created 22:10:12.825139Z, last written 22:11:41.272531Z — creation attributed,
  last-write run UNKNOWN.

**Prior history the baseline sits on top of, which makes "authenticated" a harder word than it
looks:**

- **2026-09-09T10:59:35.740404Z** — `tests/test_relay.py:148` created a synthetic `stream-1.json`
  in the actual managed registry. Principal verified its identity, preserved bytes and digest, and
  removed only that one file (SOW-14). **That row is GONE from the tree, which is why today's
  `instances/` has no `stream-1.json`.** So the directory listing is not a complete history of what
  was ever written to it.
- **2026-09-10T12:24:09.891374Z** — the CLI dryrun contamination, retired in place, not removed.

**2026-09-10 is therefore the THIRD contamination of this ledger, by the SECOND distinct route.**

**Precedent for disposition, and it is precedent only:** Root's 12:33 act — pin the exact source,
assert the before-digest, act on ONE named row through the existing operating Python, read back,
preserve before/command/after evidence, delete nothing. **That is how a contaminated row was
handled. It is not authorization for me to handle one, and I have handled none.**

### 5.5 A checked negative

Every other project relay tree under
`/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/*/relay` — ducktyper, profrod,
profrodcommunityresources, profrodorg, rasacommunityresources, rasahq, sovereignagent,
sovereignagentresources, zeoapp, zeoconnect, zeocore, zeocreator, zeonewsroom, zeoorg, zeosite —
holds exactly its `<project>-master.json` and `<project>-sparring.json` plus messages. **No
`principal-authority.json`, no lock, no fixture-shaped row anywhere else.** The blast radius is
confined to the `zeoruntime` root. This is a checked negative, not an assumed one.

### 5.6 Post-audit integrity pass

Re-read after every read in this audit, digest by digest, all 15 files:

```
9ab2f83ca289bd97271c83ab072b1330e063691a06f92b58eebae51442db3773  instances/dryrun-principal.json
e7c2bdac0408e6f80b662df21d76afc12756421a2aaa0667b8726394cfd0bd13  instances/p-live.json
7e191eb986ec0140a5939630036979239ee4b392097b92fd3916705673a423d1  instances/p-second.json
c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11  instances/test-1.json
f3f11ea6988059fc2533560f7b637264cf44579f470ddc7e6b3b4a5b4eec77f3  instances/zeoruntime-master-g2.json
c834d02742acf52a0a42809ae88b0fc1724c603103b79944ac9494efdcd9c03f  instances/zeoruntime-master-g3.json
dbeed23be99dc6dd318691429eaddf80fd0b0e08d1a50b970752a11d0802454a  instances/zeoruntime-master-g4.json
d373553fc3d2303463573298f48131feed650b5a387d84507ebfe3506b28208a  instances/zeoruntime-master-g5.json
8166f7a20b446737b5f6682e0c8ae7aa1b15b07f3c7cc4927226fe062684aa47  instances/zeoruntime-sparring-g2.json
4c35c0473ca6f3cc9f575f3944dffeeab9eed72de2c3ff34476560881b26daf3  instances/zeoruntime-sparring-g3.json
15b91ee705be50fdfecd61bbd274d09144ddac3d23d05f6d6fc49c7107da7774  instances/zeoruntime-sparring-g4.json
56f2bd2a200ea7e85dc95360160c44b748834bf4380787e853350de22b723daa  instances/zeoruntime-sparring-g5.json
db10a487ab3b7c1c2ffe31b4be5d5c2bb6b80ea99f19fce35b7fa90d42492bfd  messages/msg_7636114f872d45af.json
21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db  principal-authority.json
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  principal.lock
```

`principal-authority.json` matches root's own 2026-09-10T23:31:31.113040Z read exactly, and every
other digest matches this document's own first read. **This audit changed nothing.**

## 6 — What this stream did not do, deliberately

No push of the work repo. No pytest and no `go test` on this host, including against my own change.
No deletion, repair, normalisation or promotion of any relay artifact. No `promote`, no `register`.
No touch of `ZEO_RELAY_ROOT` outside my own source change. No touch of `.claude/settings.json`.
No relay message sent, because writing a message would contaminate the tree this SOW is auditing.
`src/zero_employee/relay.py` is staged in `master-zeoruntime-repo2`'s index by another actor;
**both commits used explicit pathspec and neither carried it.**

All decisions and ruling-requests this session are filed in this SOW chain: yes.

## Appendix — the eight legitimate console rows

`zeoruntime-master-g2` `f3f11ea6988059fc2533560f7b637264cf44579f470ddc7e6b3b4a5b4eec77f3` ·
`-g3` `c834d02742acf52a0a42809ae88b0fc1724c603103b79944ac9494efdcd9c03f` ·
`-g4` `dbeed23be99dc6dd318691429eaddf80fd0b0e08d1a50b970752a11d0802454a` ·
`-g5` `d373553fc3d2303463573298f48131feed650b5a387d84507ebfe3506b28208a` (the only ACTIVE one) ·
`zeoruntime-sparring-g2` `8166f7a20b446737b5f6682e0c8ae7aa1b15b07f3c7cc4927226fe062684aa47` ·
`-g3` `4c35c0473ca6f3cc9f575f3944dffeeab9eed72de2c3ff34476560881b26daf3` ·
`-g4` `15b91ee705be50fdfecd61bbd274d09144ddac3d23d05f6d6fc49c7107da7774` ·
`-g5` `56f2bd2a200ea7e85dc95360160c44b748834bf4380787e853350de22b723daa`.
All eight carry a real `repository`, `worktree`, `branch` and `base_sha`. All four contaminated
rows carry null for every one of those fields — **a difference that is descriptive, not
evidential, since the system never checked them.**
