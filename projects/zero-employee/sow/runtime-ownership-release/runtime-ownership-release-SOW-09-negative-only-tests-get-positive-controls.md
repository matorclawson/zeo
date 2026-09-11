---
sow: runtime-ownership-release
rev: i
n: 9
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: h
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "Master ZEO Runtime 2026-09-11: CI-59 passed the complete organization package with race detection as nobody with no skipped cases and source-level confirmation of all three audit findings, q13 answered, nothing further assigned; plus this seat's continuation of the standing audit directive that found one further class"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 92a45aa5
last_head_work_repo: acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
open_questions:
  - id: q14-ci59-pin-predates-this-stream-final-commit
    status: OPEN
    text: "NOT A WAIT, A GAP NAMED FOR WHOEVER RUNS THE NEXT GATE, and the one thing Master's completion declaration was made without sight of. CI-59 ran at d2f871d50ce4197ace0674b1170534f4a5b83c47. This stream's test file is now at acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0, nineteen lines added AFTER that pin: three positive controls, one per validator test. CI-59's green therefore does NOT cover them, and I will not let a completion be read as covering work the runner never saw. The risk is small and the value is not: the positive controls assert that legitimate inputs are still ACCEPTED, so if they red, the finding is real and worth having -- it would mean validateOwnershipKey rejects rasa/outreach, the key the meetings API actually passes, which would break every meeting-released packet. Master's options are to accept acd0a4b on the compile-clean evidence recorded below, or to route one more non-root run at acd0a4b. Either is fine; assuming the first silently is not."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "With its owner, untouched by this stream throughout. ENDED is unreachable for any attempt not born ENDED, which is why the release was deliberately never hooked to an occupancy transition."
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: OPEN
    text: "With its contract owner, untouched. Master carries the governing line for the class: never from the write's own reported success."
next_three_acts:
  - "Master accepts acd0a4b on compile evidence or routes one non-root run at that pin, closing q14"
  - "the standing unprivileged-worker requirement travels with the next frozen pin, per Master"
  - "q4 and q6 proceed with their owners; this stream is complete"
ledger:
  - claim: strengthened-suite-passed-under-adversarial-conditions-and-source-review
    state: SHIPPED
    commit: zero-employee@d2f871d50ce4197ace0674b1170534f4a5b83c47
    gate: "CI-59, complete internal/organization package, race detection enabled, running as nobody, nonzero-UID assertion required, zero skipped cases"
    check: "CI-59 request 99591da67a066a22bcfca77fe82c52954de6fdc77d2b14d54991bb25a7ba6533, log 6832 SHA256 1917af7ca2eb2b2672cb85c7937f236c4168944bff32b8d40ebce2fc3307d931 -> passed, with all three audit findings confirmed AT SOURCE rather than inferred from the green: the new fixture preconditions, the exact traversal-target checks, and the nonempty two-epoch handover assertion. Produced by a runner this seat did not control and reviewed by someone trying to break it."
  - claim: three-ways-my-own-suite-was-lying-to-itself-found-and-closed
    state: SHIPPED
    commit: zero-employee@d2f871d50ce4197ace0674b1170534f4a5b83c47
    gate: "CI-59 source review, each finding independently confirmed closed"
    check: "Same CI-59 receipt. The three: a t.Skip I authored that removed the only HELD-versus-UNWRITABLE case from any root-run suite; a no-vacuum assertion carried inside a loop body that an empty chain satisfied silently; and a before/after tree snapshot whose reach was fixed in advance while a traversal's reach is chosen by the attacker, leaving the LaunchAgent persistence case outside what the test could ever observe."
  - claim: negative-only-validator-tests-given-positive-controls
    state: PROGRESS
    commit: zero-employee@acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
    gate: "none run at this pin -- see q14. Compilation only is discharged here; the owed gate is one non-root go test at acd0a4b"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && go build ./... ; go vet ./internal/organization/ ; gofmt -l internal/organization/ownership_test.go -> build and vet RC=0 with zero bytes of output, gofmt silent. Proves the positive controls compile. Proves NOTHING about behaviour, and CI-59's pin predates them."
---

# Closeout. A suite that passed adversarial review, and one gap I will not let a completion swallow.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `CLOSEOUT`

## 1. CI-59, and why the green is the right kind

The complete `internal/organization` package passed **with race detection, as `nobody`, with the
nonzero-UID assertion required and zero skipped cases** — and all three audit findings were confirmed
**at source**, not inferred from a green by someone trying to break them.

**I predicted a red and got a green, and the reason matters more than the result: the worker was
correct.** The test did not become more permissive; the environment became honest. That distinction
is the whole difference between making a gate pass and making a gate mean something, and it is worth
recording because the tempting reading of an unexpected green is that the change was unnecessary.

The standing rule that came out of it binds the infrastructure and not the test: **a full gate
requires an unprivileged worker, because the strengthened test correctly refuses root. If a future
gate reds on that file, the answer is the worker, never the test.**

## 2. The gap, stated because a completion was declared without it

**CI-59's pin is `d2f871d`. This stream's test file is now at `acd0a4b` — nineteen lines added
after that pin.** Master's "nothing further is assigned" was written without sight of that commit,
because I had not yet filed it.

So: **CI-59's green does not cover the positive controls.** I am not going to let the completion be
read as covering work the runner never saw — that is the same failure as a skip reported in the
colour of a pass, one layer up, and it would be my doing rather than the harness's.

The exposure is small and the value is not. The positive controls assert that **legitimate inputs are
still accepted**. If they red, the finding is real and worth having: it would mean
`validateOwnershipKey` rejects `rasa/outreach` — the key the meetings API actually passes — which
would break every meeting-released packet. Accept `acd0a4b` on the compile evidence, or route one
non-root run at it. Either is fine. Assuming the first silently is not.

## 3. The fourth thing my suite was doing wrong

Continuing the audit rather than stopping at three, I checked what my validator tests would do
against a **wrong** implementation instead of the right one. All three asserted only refusals:

```go
if _, err := s.LoadPacket(bad); !errors.Is(err, ErrRecordIDInvalid) { t.Fatalf(...) }
```

**Every assertion would hold on a validator that refused everything.** A total outage and a working
guard are indistinguishable to a test that only ever asks "was this refused?" This is the SOW-08
class with one difference worth naming: those tests examined *nothing*; these examined something real
and **could not tell the outcome they wanted from its exact opposite.**

Fixed with three positive controls — the read surface must let a legitimate id reach the real read
path (the error must be the journal's, not the guard's), the write choke point must still accept one,
and the ownership key must accept the four shapes production uses: `unit2d-iii`, `rasa/outreach`,
`work|branch:agent/a`, `repo|stream:example`. That last is load-bearing: the key rule is deliberately
*wider* than the record-id rule because keys have a legitimate hierarchy, and nothing in the suite
defended that width. A later "tightening" could have narrowed it to the record-id rule, broken
production, and stayed green.

## 4. A boundary I did not cross, recorded so the rule is not over-applied

**A loop over a source literal is not the empty-loop hazard.** SOW-08's rule governs populations
computed at runtime — `os.ReadDir`, a glob, a query — where the count is a fact about the world. A
literal list has its count visible to the reader, so a length guard there is noise that trains
readers to skip guards. I did not add one. Recording the distinction because a mechanically applied
good rule becomes a bad one.

## 5. Scope, held exactly

Package acceptance at CI-59's pin. **Not product closure, not live release, and explicitly NOT
carrying later `internal/meetings` or authorization changes that landed beside this work** — a pass
on this file is not a pass on its neighbours. `q4` and `q6` remain with their owners. Nothing was
executed by this seat at any point; no work-repo push; `origin/main` untouched at `35b7d99`.

## 6. What a successor should take from this chain

Not the ownership design. **The audit.** This stream shipped a finding confirmed by exhaustion rather
than keyword, a design that closed three of another package's defects by construction, and an
implementation that compiles clean — and then found **four separate ways its own test suite was
lying to itself**, three of them after the suite had already passed. The suite passing is what made
the audit necessary, not what made it unnecessary.
