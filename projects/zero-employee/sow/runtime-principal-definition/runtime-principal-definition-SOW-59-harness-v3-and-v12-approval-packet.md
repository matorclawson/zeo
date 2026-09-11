---
sow: runtime-principal-definition
n: 59
schema_rev: 17
project: zero-employee
genre: sow
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
restaufwand: "Root re-runs isolated CI against harness v3 (expected 35/35, no production or fixture code left unaccounted for). No execution is requested, proposed, or performed by this stream. Any future decision to run phased-daemon-transition-v12.py for real is a separate, distinct authorization this packet does not request and this stream does not initiate."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- a handover and approval-packet record, not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-58-harness-v2-fixes-identity-versus-occurrence.md
requested_by: "Master zeoruntime-master-g5: CI-40 ran harness v2 against the handed-over pin, 33 of 35 passed, both new lifecycle cases failed on precise fixture defects, not design problems. Failure 1: host.processes held only the daemon, so ps -axo returned empty after bootout and v12's own production rule (correctly) reads an empty census as unknown, not absence -- populate normal unrelated background processes; and once populated, a runner that always returns bootout 0 would bootstrap the candidate instead of ever exercising restoration, so the restoration test must model bootout nonzero or uncertain with the original actually gone and registration absent. Failure 2: registration_read_mode was set uncertain before bootout, refusing in Phase 0 preflight before ever reaching bootout -- keep the initial preflight healthy, switch registration reads to uncertain only as bootout's own effect, then assert bounded unresolved recovery and no bootstrap. Do not alter the production absence rules; v12 source stays unchanged. Use a new harness v3, preserve all 33 unit cases, explicitly verify which effect path each new case reaches. Return the exact pin, then the concrete v12 transition and recovery approval packet -- not another abstract diagnosis."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: dc37ce7cef42d52750a06138fd36046a260b748b
last_head_work_repo: e54594131e227a0999ecbefd53835b695889ac08
issue_first: true
ledger:
  - claim: v12-production-script-reconfirmed-unchanged-before-harness-v3-work
    state: FINDING
    commit: "zero-employee@b7ceab00862cc1aefa8fd16942c937840fa49598"
    check: "shasum -a 256 on phased-daemon-transition-v12.py, private preparation area, before any v3 work: 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3 -- identical to the digest at every prior handover (SOW-56/57/58). No production-code edit was made or needed; both CI-40 failures were isolated to the harness's own fixture."
    gate: "shasum -a 256, run this round -- identical to the prior handover's recorded value"
  - claim: fixture-populated-with-background-processes-empty-census-no-longer-reachable
    state: FINDING
    commit: none
    check: "FakeHostState.__init__ now seeds self.processes with pid 1 (/sbin/launchd), 41 (/usr/libexec/UserEventAgent), and 77 (/usr/sbin/cfprefsd) alongside the daemon's own pid -- none of these are ever removed by do_bootout, so ps -axo's fake output remains genuinely non-empty (three well-formed rows) after the daemon's own pid leaves. Independently re-derivable: _executable_census_match's own 'zero rows' branch is now unreachable from any test in this harness once the daemon alone has departed, matching Master's framing that an empty census is a state the real machine cannot be in."
    gate: "python3 -m py_compile phased-daemon-transition-v12-harness-test-v3.py -> OK"
  - claim: bootout-exit-code-and-registration-post-bootout-effect-independently-configurable
    state: FINDING
    commit: none
    check: "host.bootout_exit_code (new, default 0) is returned verbatim by the fake launchctl bootout handler, independent of ground truth -- TestStatefulTwoInvocationLifecycle sets it to 2 so bootout ITSELF forces the recovery branch even though the (now correctly non-empty, cleanly-resolving) census alone would otherwise let old_daemon_gone return True and the ordinary Phase 4 happy path proceed to bootstrap the CANDIDATE. do_bootout(original_actually_disappears, registration_after) now applies registration_after (\"normal\" or \"uncertain\") ONLY at the moment bootout is called -- host.registration_read_mode starts \"normal\" in __init__ and Phase 0's own preflight (which independently reads registration via independent_service_identity, confirmed by the durable phase log carrying a '0-baseline-identity' entry) always sees the healthy value, never the later, test-configured uncertainty."
    gate: "python3 -m py_compile phased-daemon-transition-v12-harness-test-v3.py -> OK"
  - claim: explicit-effect-path-verification-added-not-just-exception-message-matching
    state: FINDING
    commit: none
    check: "run_transition_and_capture_phases (new helper) spies on tempfile.mkdtemp to capture run_transition's own run_dir even on abort, then reads phases.jsonl back directly. TestStatefulTwoInvocationLifecycle asserts phases[-1]['phase'] == '4-bootout-failed' with restoration.attempted/identity_observation.exact_match/command_result.bootstrap_exit read directly from the durable record (not inferred from the exception text), and asserts the SECOND, refused call's own phase log is exactly ['0-signing-provenance'] -- independently confirmed against the actual source ordering in v12.py (grep of every note() call and the unknown-role require()'s position relative to them) before writing the assertion, not assumed. TestUncertainRegistrationAfterBootout asserts '0-baseline-identity' IS present (preflight completed on a healthy read) and phases[-1]['old_daemon_gone'] is None (never a guessed True or False)."
    gate: "python3 -m py_compile phased-daemon-transition-v12-harness-test-v3.py -> OK; grep of note() call ordering in v12.py performed directly before authoring the corresponding assertions, this round"
  - claim: all-33-prior-unit-cases-preserved-append-only
    state: FINDING
    commit: none
    check: "harness v3 was created by copying v2 in full (cp, not a rewrite) and then editing only FakeHostState, EndToEndFixtureMixin, and the two end-to-end test classes -- every other test class (TestExecutableCensusMatch, TestProcessStillRunningCombination, TestRunBounded, TestOldDaemonGoneBoundedWithBaseline, TestRestoreOriginalServiceV12, TestReconciliationV12, TestIndependentServiceIdentityConsolidated, TestServiceRegisteredRobustness) is untouched. v2 itself remains on disk, unedited, in both the private preparation area and the shared work_worktree -- append-only, not superseded by deletion."
    gate: "n/a -- construction method (cp then targeted edit) is itself the guarantee; py_compile confirms the result is at least syntactically whole"
  - claim: handed-over-with-a-freshly-independently-verified-fixed-content-pin
    state: SHIPPED
    commit: "zero-employee@e54594131e227a0999ecbefd53835b695889ac08"
    check: "Commit identity re-derived by a SINGLE, fresh, unambiguous `git log -1 --format=%H` immediately after the commit -- per SOW-57's own lesson, never assembled from a multi-command block's mixed output -- independently cross-checked by `wc -c` (40) and `git show --stat` (confirms scripts/phased-daemon-transition-v12-harness-test-v3.py, 1079 insertions) before being cited anywhere. Shared work_worktree confirmed clear of this stream's own untracked drafts immediately before the copy (other actors' unrelated Go/authorization files present and untouched); sha256 re-verified identical to the private-area source after copy (ed805ebb263b32aabd1c45ddf019212b5cf8cc49f0321470012cfca08c650277); `uv run ruff format --check .` / `uv run ruff check .` both re-confirmed clean across the whole shared tree post-copy; committed by EXPLICIT PATHSPEC, confirmed by the commit's own '1 file changed' summary."
    gate: "shasum -a 256 (private area vs shared worktree, post-copy), git log -1 --format=%H (fresh, single command), wc -c, git show --stat -- all run fresh this round"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# runtime-principal-definition SOW-59 — harness v3 closes CI-40's two fixture defects; the v12 transition-and-recovery approval packet (supersedes SOW-58)

## 0. What this closes

CI-40 ran harness v2 against the same production pin CI-37 already passed
on four real-entrypoint cases (the bridge owner's own track). 33 of 35
tests passed; both failures were precise, named fixture defects -- an
unrealistically sparse fake process table, and a registration-uncertainty
flag applied before the code path it was meant to describe. Neither
implicated `phased-daemon-transition-v12.py` itself, which is unchanged
(`18d9dfe6...`) across v2 and v3.

## 1. The two fixes, exactly as diagnosed

**Failure 1 (empty census).** `FakeHostState` now always carries normal,
unrelated background processes (`/sbin/launchd` and others) that
`do_bootout` never removes -- the census stays genuinely non-empty and
fully validated after the daemon's own pid leaves, so v12's own correct
"empty census is unknown, not absence" rule is never spuriously
triggered. Its own corollary: once the census resolves cleanly on ground
truth alone, `bootout`'s own reported exit code had to become
independently configurable (`host.bootout_exit_code`, default 0) --
the restoration test sets it nonzero, so bootout itself is what forces
the recovery branch, not an artificially-starved census.

**Failure 2 (premature uncertainty).** `do_bootout` now takes
`registration_after` and applies it only as its own effect. Phase 0's
preflight -- which independently reads registration via
`independent_service_identity`, confirmed present in the durable phase
log as a `0-baseline-identity` entry -- always sees a healthy read,
exactly matching a real daemon that is genuinely there when a transition
begins.

Both corrected end-to-end tests now capture and read back the actual
`phases.jsonl` (via a new `run_transition_and_capture_phases` helper) to
assert on the real effect path reached, not an exception-message
approximation.

## 2. The approval packet

This is the complete, consolidated reference for a future authorization
decision. **It requests no execution and this stream initiates none.**

**Artifacts, pinned:**
```
phased-daemon-transition-v12.py                       sha256 18d9dfe6498c54e3ee23d9e2ce1ec23d61452beef47830e6a9a602775f4832b3  (1207 lines, unchanged since SOW-56)
phased-daemon-transition-v12-harness-test.py          sha256 5883102018bba570d742d869980fba3a2238549f9803500dca29e5b651cf792a  (797 lines -- superseded by v2, kept, append-only)
phased-daemon-transition-v12-harness-test-v2.py       sha256 04530ae60944f600b44c1d4ff7abebf65712247f529234ace45ce7a51ec9e665  (941 lines -- CI-36: 34/34; CI-40: 33/35 on the two NEW lifecycle cases added since; superseded by v3, kept)
phased-daemon-transition-v12-harness-test-v3.py       sha256 ed805ebb263b32aabd1c45ddf019212b5cf8cc49f0321470012cfca08c650277  (1079 lines -- this handover; not yet run by root)
work_repo commit: zero-employee@e54594131e227a0999ecbefd53835b695889ac08
```

**Independent proof status, as relayed and separately corroborated where
this stream could:**
- CI-37 (bridge owner's own track, real-entrypoint tests against the
  actual production commit): 4/4 passed -- original restoration then a
  fenced second invocation; original still present, no duplicate
  bootstrap; candidate bootstrap timeout, no rollback; wrong registered
  pid, no effects. This stream did not author or run these; cited as
  received.
- CI-40 (this stream's own harness, v2): 33/35 passed. The 2 failures are
  the fixture defects fixed above -- not a production-code finding.
- Harness v3 (this handover): authored, `py_compile`-verified,
  formatted, linted. **Not yet run by root.** Expected: 35/35, with the
  two corrected lifecycle cases now exercising an actual restoration
  (Failure 1's scenario) and an actual bounded-unresolved recovery
  (Failure 2's scenario) rather than either refusing at the wrong point
  or never reaching the branch under test.

**What v12.py's own entrypoint would do if ever authorized to run for
real** (unchanged from its own source, restated here for one consolidated
reference, not a new claim): Phase 0 re-proves the signed candidate
binary, the manifest, the fleet, and -- as of this script's own already-
reviewed design -- ties the daemon's launchd-reported pid to the exact
pid the manifest records as `"daemon"`, refusing before any staging on any
mismatch. Phases 1-2 reconcile or create the backup and staged candidate
(refusing on any pre-existing, mismatched artifact, never overwriting or
deleting it). Phase 3 swaps the live plist to the candidate. Phase 4 calls
`bootout`, independently proves the original daemon gone via an executable
census plus a baseline-pid cross-check (both tri-state, both fail-closed),
and on ANY doubt reverts the plist file and attempts a best-effort
restoration of the ORIGINAL service via the exact same tri-state,
never-collapsed logic -- recorded, not merely claimed, in a durable,
per-run phase log. Only once the original is independently proven gone
does it call `bootstrap` (the point of no return, by design) and proceed
to Phase 5's independent post-check.

**Explicitly not part of this packet:** any request to run the above.
Live operational hold is unchanged; the currently-running daemon's own
state (pid 50354, per SOW-54's independently-corroborated restoration)
is not re-verified here since no host action is proposed that would need
a fresh read of it. A future decision to authorize an actual transition
is a separate, distinct act this packet does not initiate.

Neither `v12.py` nor any harness revision has been executed by this
stream -- `py_compile` only, per standing ceiling. No host behaviour
test, no live persistence, launch, or install action. Committed locally
only, not pushed.
