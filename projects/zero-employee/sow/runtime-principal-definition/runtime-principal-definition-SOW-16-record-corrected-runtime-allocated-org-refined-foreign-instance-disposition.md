---
sow: runtime-principal-definition
n: 16
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-15-allocation-transaction-used-correctly-one-shipped-three-blocked.md
requested_by: "Master zeoruntime-master-g5, relaying Principal DECISION msg_76d74383-6298-47b4-b242-80553ce4c995 (from a full read of the live RULING-435, correcting both this stream's SOW-15 paraphrase and Master's own prior framing: the ruling was never amended, never superseded, never wrong -- this stream's own SOW-14 phrase 'no host execution of candidate code, ever, for any reason' is not in the ruling text and overstated it), the root envelope allocation-refusal-is-raw-git-not-planned-interface-v1.txt (GH676 #5618858851), root's completion of both runtime workspace allocations via the sanctioned transaction from a dedicated clean clone, and the assignment to produce the project.relay_foreign_instance integration disposition"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 922372995734bb7dd72abb06a7829bde136cd5ab
last_head_work_repo: 50d28c501cba6d462797796259ab9178c6908128
issue_first: true
ledger:
  - claim: security-warning-preserved-verbatim-record-corrected-not-the-ruling
    state: FINDING
    commit: none
    check: "none -- a record-integrity correction. THE WARNING, PRESERVED: an automated review flagged SOW-15 as possibly fabricating an authorization chain, because its RULING-435 claim cited no message id -- Master's own words, relayed and kept here rather than deleted or softened, per the standing rule that a flag is investigated and answered, never removed. THE CORRECTION: SOW-15's heading 'RULING-435 boundary, corrected' was itself wrong in one specific way -- it is THIS STREAM'S OWN PARAPHRASE in SOW-14 ('no host execution of candidate code, ever, for any reason') that was corrected, not RULING-440 or RULING-435 themselves. Neither ruling was amended or superseded by this stream, by Master, or by Principal -- a stream cannot amend a Master ruling, and no claim in this chain asserts that one did, from this revision forward."
    gate: "n/a"
  - claim: ruling-435-quoted-from-primary-source-not-paraphrased-from-a-paraphrase
    state: FINDING
    commit: none
    check: "org repo, ruling/RULING-435-destructive-host-commands-in-tests.md, read directly, not relayed. s0 (line 24): 'A test that executes a destructive command against the host, with an identity substituted so it can be exercised here, is not a test of that command. It IS that command...Such a proof runs inside the disposable guest, under the production identity, or it is reduced to a syntax-only check...there is no third option and no sandbox exception.' s4 (line 105): 'No test in any stream, in any repository, may against the host: send signals to processes it did not itself create, kill by uid/gid/name, destroy filesystem paths outside its own t.TempDir(), or create/modify/delete accounts, groups or launchd domains.' s6 (line 130): 'implementation and all host test execution are HELD pending test-isolation review.' The ruling is about DESTRUCTIVE host commands and TEST EXECUTION specifically -- not a blanket ban on any candidate code running on host for any reason. The reviewed operational act (allocation, console preparation, launch, registration) is neither a destructive command nor a test; it remains authorized, gated by Master's review at each named step."
    gate: "n/a"
  - claim: dual-citation-for-the-operational-authorization-durable-artifact-preferred
    state: FINDING
    commit: none
    check: "none -- citation record, not a runnable check. The operational-scope authorization (real seating remains authorized; synthetic host tests do not) is grounded in TWO sources, cited by name rather than trusted: Principal DECISION msg_76d74383-6298-47b4-b242-80553ce4c995, and the root envelope allocation-refusal-is-raw-git-not-planned-interface-v1.txt (GH676 #5618858851) -- the stronger citation, being a durable artifact rather than a message id in a transcript, and grounded in the Operator's own continuation to actually seat Principal and Sparring on a validated isolation trajectory."
    gate: "n/a"
  - claim: root-completed-both-runtime-allocations-repository-identity-recorded-precisely
    state: FINDING
    commit: none
    check: "root's report, carried forward verbatim rather than re-derived: principal-zeoruntime-g1-runtime (branch principal/zeoruntime-g1-runtime, plan receipt 167731e8...) and sparring-zeoruntime-g6-runtime (branch sparring/zeoruntime-g6-runtime, plan receipt f51af850...), both at exact 50d28c501cba6d462797796259ab9178c6908128, clean empty-status digest, authority NONE, via the sanctioned transaction from a DEDICATED clean clone (seating-runtime-source-v1, canonical HTTPS origin, branch principal/runtime-seating-source-20260910) -- NOT canonical main's .git. This clone is the repository identity backing both linked runtime worktrees and must be named as such in every future spec; it is not re-pointed, not garbage-collected, not substituted."
    gate: "n/a"
  - claim: sparring-org-artifact-fix-applied-retry-still-blocked-refined-diagnosis
    state: BLOCKED
    commit: none
    check: "Own allocation artifacts (.allocation-journal/, .allocation-scratch/) moved out of the org source checkout to a private 0700 path OUTSIDE it (workspaces/.principal-allocations-private/{scratch,journal}), confirmed by git status --short on the source afterward (no output attributable to this stream). References updated to the new paths. The supported transaction re-run with the SAME source and id -- still refused, seatprofile.workspace_changed, immediately after the artifact fix, with the source independently confirmed clean at that moment. Refined finding, not a re-guess: master-zeoruntime-repo1's HEAD moved between the FIRST successful prepare (principal-org, at commit f8c15b5d) and the retry (at 71cbd96e) -- a peer stream commits to this shared trunk continuously. Root's own successful pattern for the two runtime allocations used a DEDICATED, non-shared clone precisely to avoid this; master-zeoruntime-repo1 is a live, shared, continuously-advancing branch and is therefore not a repeatable source for a second sequential allocation, independent of the (also real, now-fixed) artifact contamination."
    gate: "n/a -- BLOCKED; exact inputs below, ready for root's operator-side transaction from a dedicated clone, mirroring the runtime allocations"
  - claim: principal-org-retained-not-reallocated
    state: FINDING
    commit: none
    check: "none -- retained exactly as allocated (SOW-15's receipt: HEAD de5f9830, status_digest e3b0c442... [clean], repository org/.git, both .claude/agents/zeo-principal.md and zeo-sparring.md present). Re-verification is bounded by the same limit already reported: raw git inside the newly allocated directory is refused (seatprofile.action_directory_unassigned) from this stream, so re-verification relies on the same transaction-issued receipt as before, not a new independent instrument -- stated plainly rather than implying a fresh check that did not happen."
    gate: "n/a"
  - claim: boot-packet-tool-surface-must-be-verified-at-boot-not-declared-allowlist
    state: FINDING
    commit: none
    check: "none -- a boot-packet requirement, not a runnable check by this stream (this stream has not booted the seat). .claude/agents/zeo-principal.md declares an explicit tools allowlist (Read, Grep, Glob, Bash, Write, Edit); the Master role declares none -- an explicit allowlist excludes what it does not name, so ListAgents/SendMessage may be unavailable to standby Principal despite nothing in the role text saying so. Folded into the boot packet as a required, recorded first-boot check (tool surface verified at boot: ListAgents present/absent, SendMessage present/absent), to be carried as ResumeReceipt evidence rather than assumed. If missing, the fix is supported role-config (the declared tools list), never a permission-mode change."
    gate: "n/a -- requirement recorded for the not-yet-executed boot; verification happens at actual boot time, by whichever seat performs it"
  - claim: relay_foreign_instance-integration-disposition
    state: FINDING
    commit: none
    check: "see body -- a plan, not a workaround. Verified from internal/service/project_relay.go (35b7d99), the full function body including its caller: an active, non-zeo-console master/sparring row DOES trigger project.relay_foreign_instance, aborting the whole project's sync; runProjectMonitor (line 168) catches this as status.RelayError and logs it every ~10s as 'project relay held' -- a recurring, visible degraded-state log, not a crash, not verified further than that. Disposition: Sparring cannot seat with an active runtime=claude row under the CURRENTLY RUNNING accepted-35 binary without triggering this. The coherent fix is a minimal, symmetric code change (extend the existing non-zeo-console exemption, currently implicit for principal via seat-type mismatch, to an EXPLICIT allowlisted runtime value for master/sparring) -- drafted in the body, not applied to any tree this session. That change lands in the candidate and has no effect until a new accepted-35 build is compiled, signed, and deployed -- gated by the same held signing/native-custody boundary already named for real provider startup. In the interval, seating Sparring is not coherent: it would predictably reproduce the exact failure just verified, on the very next monitor tick."
    gate: "n/a -- disposition only; no code applied; Sparring registration stays HELD, not on a timeline this stream controls"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-16 — record corrected with citations preserved, root's runtime allocations carried forward, org allocation refined, foreign-instance disposition

## The warning, preserved -- and what was actually wrong

An automated review flagged SOW-15 as possibly fabricating an authorization chain. **That
flag is preserved here, not deleted or softened** -- it was right to fire on the shape
(an authorization claim with no citation is indistinguishable from a fabricated one),
even though the underlying operational point was sound. What was actually wrong: **this
stream's own SOW-14 line, "no host execution of candidate code, ever, for any reason,"
is not in RULING-435's text.** RULING-435 was never amended, never superseded, never
wrong -- a stream cannot amend a Master ruling, and this chain does not claim one did,
from this revision forward. Read directly from `ruling/RULING-435-destructive-host-commands-in-tests.md`,
not relayed a second time:

> s0: "A test that executes a destructive command against the host, with an identity
> substituted so it 'can be exercised here,' is not a test of that command. It IS that
> command... Such a proof runs inside the disposable guest, under the production
> identity, or it is reduced to a syntax-only check... there is no third option and no
> sandbox exception."

> s4: "No test in any stream, in any repository, may against the host: send signals to
> processes it did not itself create, kill by uid/gid/name, destroy filesystem paths
> outside its own `t.TempDir()`, or create/modify/delete accounts, groups or launchd
> domains."

> s6: "implementation and all host test execution are HELD pending test-isolation
> review."

The ruling is about **destructive host commands and test execution.** The reviewed
operational act -- allocation, console preparation, launch, registration -- is neither,
and remains authorized, gated by Master's review at each named step.

**Cited, not trusted:** Principal DECISION `msg_76d74383-6298-47b4-b242-80553ce4c995`,
and the root envelope `allocation-refusal-is-raw-git-not-planned-interface-v1.txt`
(GH676 #5618858851) -- the stronger citation, a durable artifact rather than a message
id in a transcript, grounded in the Operator's own continuation to actually seat
Principal and Sparring on a validated isolation trajectory. **The general rule, carried
forward: an authorization recorded without its citation is indistinguishable from a
fabricated one. Name the source every time.**

## Root's two runtime allocations, carried forward precisely

`principal-zeoruntime-g1-runtime` (branch `principal/zeoruntime-g1-runtime`) and
`sparring-zeoruntime-g6-runtime` (branch `sparring/zeoruntime-g6-runtime`), both at exact
`50d28c501cba6d462797796259ab9178c6908128`, clean, authority `NONE`, via the sanctioned
transaction from a **dedicated clean clone** -- `seating-runtime-source-v1`, canonical
HTTPS origin, branch `principal/runtime-seating-source-20260910`. **The repository
identity backing both linked runtime worktrees is THAT CLONE's `.git`, not canonical
main's.** Recorded here so every future spec referencing these workspaces names the
correct backing repository -- getting this wrong would point a seat at the wrong repo.
Not re-pointed, not garbage-collected, not substituted, by this stream or in any spec it
writes.

## `principal/zeoruntime-g1-org` — retained, not reallocated

Unchanged from SOW-15's receipt (`HEAD de5f9830`, clean, `org/.git`, both role files
present). Re-verification this round is bounded by the same limit already reported: raw
`git` inside that directory is refused from this stream
(`seatprofile.action_directory_unassigned`), so this is the same transaction-issued
receipt as evidence, not a fresh independent check -- stated plainly rather than implying
one happened.

## `sparring/zeoruntime-g6-org` — artifact fix applied, retry still blocked, refined diagnosis

The fix Master specified was applied exactly: `.allocation-journal/` and
`.allocation-scratch/` (both genuinely this stream's own, created during the
`principal-org` allocation) moved out of the org source checkout to a private `0700`
path outside it (`workspaces/.principal-allocations-private/{scratch,journal}/`),
confirmed by `git status --short` on the source showing nothing attributable to this
stream. The transaction was re-run, identically, against the now-genuinely-clean source
-- **and was refused again, immediately, with the same `seatprofile.workspace_changed`.**

This falsifies "the artifacts were the sole cause" without contradicting that they were
*a* real cause (worth fixing regardless, and fixed). The refined, evidenced diagnosis:
`master-zeoruntime-repo1`'s `HEAD` moved between the first successful `prepare`
(`principal-org`, at `f8c15b5d`) and the retry (`71cbd96e`) -- a peer stream commits to
this shared trunk continuously, independent of anything this stream does. Root's own
successful pattern for both runtime allocations used a **dedicated, non-shared clone**
precisely to avoid this. `master-zeoruntime-repo1` is a live, shared, continuously
advancing branch and is not a repeatable source for a second sequential allocation --
this is a structural property of the source, not a residual instance of the artifact
problem. Exact, ready-to-run inputs, mirroring root's own successful runtime pattern:
```
--profile /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/sparring.json
--id zeoruntime-g6-org --source <a DEDICATED clean org clone, not master-zeoruntime-repo1>
--source-branch <that clone's actual branch> --base-sha de5f983027793a0e8b54e2e4f5c42bfd7f550d8c
--parent /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces
```

## `project.relay_foreign_instance` — integration disposition

**Q1: Can Sparring seat and function without a project-relay row at all?** No.
`relay.register()` always persists a `SeatInstance` row the moment it is called; there is
no path to "seated, no row." Given that row (`seat_type=sparring`, `runtime=claude`,
`status=active`), verified directly from `internal/service/project_relay.go` (`35b7d99`),
lines 96-100:
```go
if v.Runtime != "zeo-console" {
    if (v.SeatType == "master" || v.SeatType == "sparring") && v.Status != "retired" {
        return errors.New("project.relay_foreign_instance")
    }
    continue
}
```
this row is matched by the `master`/`sparring` condition (unlike principal, which is
never matched and always falls to `continue`) and **aborts `syncProjectRelay` for the
whole project**, not just this one row. Traced to the caller, `runProjectMonitor`
(line 168, `10*time.Second` ticker): the error is captured as `status.RelayError` and
logged every tick as `"project relay held"` -- a recurring, visible, ERROR-level
degraded-state log for the entire project. Not verified further than that (what else, if
anything, keys off `status.RelayError` being non-empty was not traced -- named as an open
question, not assumed either way).

**Q2: the code change, and Sparring's status in the interval.** The coherent fix is
minimal and symmetric: extend the exemption principal already gets (implicit, via
seat-type mismatch) to an **explicit, allowlisted runtime value** for master/sparring --
e.g. changing the condition so a `runtime` of `"claude"` specifically (not any arbitrary
non-`zeo-console` value) is treated the same way principal already is, preserving the
alarm for any genuinely unexpected runtime. This is not drafted or applied to any tree
this session -- it is a disposition, not a patch. **That change, once written, lands in
the candidate source and has NO effect on the currently running `zeo-35b7d99`
(accepted-35) until a new build is compiled, signed, and deployed as a new accepted
release -- the same held signing/native-custody boundary already named for real provider
startup.** In the interval between "candidate fix committed" and "new build live":
Sparring's status is **not safely seatable with an active `runtime=claude` row** -- the
running binary still enforces the unmodified rejection, and registering Sparring during
this window would reproduce the verified failure on the very next ~10-second tick.
**Seating Sparring before that transition is not coherent** -- it is a foreseeable,
already-verified break, not a risk to hedge against.

**Q3: what breaks, per option, not which is tidier.**
- **Seat now, accept the break:** `syncProjectRelay` fails every ~10s for the whole
  project; logged as `"project relay held"`; downstream consequences beyond the log not
  traced -- an honest gap, not assumed benign.
- **Fix, then wait for the live transition, then seat:** no breakage, but directly
  coupled to the held signing boundary -- not a timeline this stream or Master controls
  by writing code faster.
- **Shadow ledger (barred):** hides Sparring's row from `syncProjectRelay` entirely,
  meaning whatever ELSE depends on that reconciliation (unverified, per Q1's open
  question) would also never see Sparring -- untested invisibility to a system this
  session has not fully mapped, not proposed.
- **Runtime-tag substitution (barred):** would independently hit a DIFFERENT failure --
  the `zeo-console` branch expects a real `terminalactivation.LoadSpec` record
  (`project.relay_spec_unknown` otherwise), which a non-managed `runtime=claude` launch
  never has -- shown to fail differently, not merely disallowed by instruction.

**Disposition: Sparring's registration stays HELD on the code-fix-plus-live-transition
path, which is gated by the held signing boundary -- not a timeline this stream
controls.** An honest "cannot seat until X" with X named precisely, not a workaround.

## Boot-packet requirement added: verify the tool surface at boot, not at declaration

Principal's finding (msg_b24e2cfa): `.claude/agents/zeo-principal.md` declares an
EXPLICIT tools allowlist (`Read, Grep, Glob, Bash, Write, Edit`); the Master role
declares none. An explicit allowlist EXCLUDES what it does not name -- so `ListAgents`
and `SendMessage` may be UNAVAILABLE to the standby Principal even though nothing in the
role text says so directly. A seat that boots, registers, and shows green but cannot
receive a transport canary or file a readiness receipt by native messaging is a row with
a process attached, not a seat -- the exact failure already corrected once in this
chain's own seating disposition, now found one layer earlier, at the tool-declaration
layer.

**Static role existence is not native communication proof.** Reading the file says what
is declared; it does not say what boot actually exposes. Matching this session's own
standing discipline (`syncProjectRelay` was verified from the bytes, not confirmed from
a guess), the SAME applies here: **the tool surface must be verified AT REAL BOOT, not
assumed from the declared allowlist.**

**Folded into the boot packet as an explicit, recorded check, not a silent assumption:**
the new Principal seat's FIRST actions after boot must include confirming whether
`ListAgents` and `SendMessage` (or whatever the actual native-messaging primitives are
called at boot) are present or absent, and recording the result explicitly --
`"tool surface verified at boot: ListAgents present/absent, SendMessage present/absent"`
-- as part of the evidence the ResumeReceipt carries, not an unstated assumption behind
it. **If a required capability is found missing, the fix is SUPPORTED CONFIGURATION
(the role's declared tools list), never a permission-mode change** -- that boundary is
unchanged and absolute, named here so it is not rediscovered under pressure at boot time.

## What remains, explicitly

`prepare-console` not yet reached -- sequence holds until `sparring/zeoruntime-g6-org`
completes (root's operator-side transaction, per the inputs above). Principal and
Sparring's runtime allocations are both done (root); org allocations are one of two done
(this stream). Sparring registration stays HELD on the disposition above, not on
allocation completion. `93826`, `24803`, the fleet, and the retired `dryrun-principal`
row untouched throughout.

## Location and commit record

No code applied to any tree this revision -- record correction, carried-forward facts,
one refined diagnosis, and a disposition only. Local commit only, nothing pushed, per
RULING-437.
