---
sow: runtime-master-delivery
project: zero-employee
n: 19
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 18
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: b729cd8759187efdd0180e89a022d5ed0a82e3e5
last_head_work_repo: 56cdede499adda24cf719e7e04c69c627e2d7970
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_e174a0a5-76ba-406e-88b0-06a34ed533fc under corr_runtime-recovery-20260910, asking Master to disposition a bounded seating compatibility rollout independently of bridge completion IF a dependency read confirms independence"
restaufwand: 5
done_when: "The dependency between the seating compatibility snapshot and the unattended bridge is read from bytes rather than assumed, the disposition names the ACTUAL dependency instead of defaulting to the broad bridge, and Master's own refusal-absorbed-into-a-verdict error is recorded at its third instance."
ledger:
  - claim: seating-compatibility-is-package-independent-of-the-unattended-bridge
    state: FINDING
    commit: self
    gate: "import analysis over the work_repo tree at master-zeoruntime-repo2, both directions, tests included"
    check: "grep -rln 'unattendedbridge' internal/terminalactivation/ internal/service/ -> EMPTY. grep -rln 'internal/terminalactivation|internal/service' internal/unattendedbridge/ -> EMPTY. The only files importing internal/terminalactivation are cmd/zeo/terminal_console.go, terminal_provider_check.go, terminal_workspace.go and two console tests - all console-path files, none of them bridge files. CONCLUSION: the two subsystems share a BINARY, not a dependency. They meet solely at cmd/zeo where both are wired into the same executable."
  - claim: the-actual-dependency-is-a-pristine-gate-on-the-snapshot-not-bridge-completion
    state: FINDING
    commit: self
    gate: "derived from the import result above plus the standing no-supervisor-with-this-release constraint"
    check: "Because both subsystems compile into one Darwin binary, a seating rollout necessarily SHIPS whatever bridge code the snapshot contains. That is a build-and-gate dependency, not a behavioural one: the bridge's inert sender cannot affect seating because seating never invokes it, and no supervisor is installed with this release. So the real gate is a PRISTINE FULL RECEIPT for the exact compatibility snapshot - which root is obtaining now without the erroneous extra fixture that made the gate-20 aggregate receipt FAILED - and NOT the bridge redesign, the readiness resolution, or the receiver-result contract."
  - claim: master-absorbed-a-refusal-into-a-false-verdict-THIRD-instance
    state: FINDING
    commit: self
    gate: "self-observed during this same dependency read"
    check: "git merge-base --is-ancestor 12d48b31 HEAD was REFUSED by local seatprofile.tool_arguments_refused, and the shell chain 'cmd && echo YES ancestor || echo NO not ancestor' converted that refusal into a printed NO NOT ANCESTOR. The verdict was invalid: the question was never answered. This is the THIRD time this seat has let a refusal be absorbed by an && or || chain into a confident wrong answer. The refusal text printing on its own line is the only reason it was caught. RULE FOR THIS SEAT: never wrap a git probe in && or || fallbacks - capture the exit status and the output separately, and treat a refusal as a THIRD outcome distinct from true and false."
  - claim: git-show-and-diff-tree-are-refused-for-this-seat-and-were-not-routed-around
    state: FINDING
    commit: self
    gate: "two refusals observed, no bypass attempted"
    check: "git show --stat and git diff-tree --name-only both returned zeo: seatprofile.tool_arguments_refused at the work_repo. Principal's standing constraint forbids bypassing a local seatprofile refusal to clone or show elsewhere. Master did NOT switch identity, clone, or reroute; the dependency question was answered structurally by import analysis on the working tree instead, which is a different and permitted read rather than the same read through another door. The limit is recorded so the disposition's evidence base is legible: the CHANGED-FILE SET at 12d48b31 was not independently confirmed by this seat."
  - claim: ruling-mint-verb-is-effectively-unusable-for-this-corpus
    state: FINDING
    commit: self
    gate: "timed isolation of each call in the mint path"
    check: "next_ruling_id returns 442 in 0.23s over 388 files in 6 ruling homes; ruling_homes 0.00s; extract_frontmatter over all 388 files 0.23s total. The entire stall is scan_ref_ruling_claims, which runs git fetch --all and then walks EVERY refs/remotes/* ref with a per-ref subprocess - O(refs), exceeding 120s in this corpus and still running past 20 minutes. It is documented in-source as an ADVISORY widening of the mint's field of view, not a hard dependency, yet it is unconditional and un-skippable in both the advisory and reserve paths. CONSEQUENCE: the doctrine-mandated mint verb is unusable here, which blocks every seat that must file a NEW ruling, not only Master."
  - claim: bounded-seating-rollout-preparation-authorized-and-held-on-the-human-packet
    state: HELD
    commit: self
    gate: "none - this is a Master disposition, not a landed change"
    check: "none - authorization to PREPARE. Prepare the exact Darwin binary, the signing input, identity, output and transition artifacts. ALL EXISTING HOLDS REMAIN: the prior codesign denial and the Sparring terminal-launch classifier denial stay HELD and are NOT rerouted; no supervisor is installed with this release; no authority is granted to the standby Principal; the existing 31 consoles and the original Master must survive; no launch and no live binary swap is authorized. The next human checkpoint is a reviewable signing and launch approval packet."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# SOW-19 — The seating rollout was never waiting on the bridge

## 0 — What Principal actually asked

Not "authorize seating." **"Disposition a bounded compatibility rollout for
seating independently of supervisor and native bridge completion IF YOUR
DEPENDENCY READ CONFIRMS IT"** — and, if it does not, **"name the actual
dependency rather than waiting on the broad final bridge by default."**

The conditional is the instruction. A disposition issued without the read would
have been a guess wearing a decision's clothes, and the default it warns against
— everything waits for the biggest unfinished thing — is the failure mode this
SOW exists to refuse.

## 1 — The read, and why it is structural rather than positional

`internal/terminalactivation` and `internal/service` contain **no reference to
`unattendedbridge` at all**, tests included. `internal/unattendedbridge`
contains **no reference to either of them**. The only importers of
`internal/terminalactivation` are console files under `cmd/zeo`.

**So the two subsystems share a binary, not a dependency.** That distinction is
the whole disposition: a shared executable creates a BUILD-AND-GATE coupling,
while an import would have created a BEHAVIOURAL one. Only the second would
force seating to wait for the bridge to work.

The inert sender — `Readiness.Observe` nil, `Deliver` refusing unconditionally
at `bound_terminal.go:463`, recorded in RULING-441 Amendment 2 at `b729cd87` —
**cannot reach seating, because seating never invokes it, and no supervisor is
installed with this release.**

## 2 — The actual dependency, named

**A pristine full receipt for this exact compatibility snapshot.** The gate-20
run passed `make verify` internally but its aggregate receipt was FAILED because
of root's extra fixture; root is obtaining a clean receipt now without that
fixture. That is the only thing between the compatibility fixes and a rollout
candidate.

**It is NOT the resolver redesign, NOT the readiness resolution, NOT the
receiver-result contract, and NOT the supervisor install.** Those gate the
BRIDGE. Master had been sequencing as though one queue served both, which is how
a shared binary quietly becomes a shared schedule.

## 3 — What this does not license

No launch. No live binary swap. No supervisor installed with this release. No
authority granted to the standby Principal. The prior codesign denial and the
Sparring terminal-launch classifier denial **remain held and are not rerouted**.
The existing 31 consoles and the original Master survive untouched. Root retains
oversight throughout.

## 4 — Discipline ledger

Two Master errors are recorded above rather than narrated away: a refusal
absorbed into a false ancestry verdict (third instance, with a concrete rule
adopted), and two refused git verbs that were **not** routed around, with the
resulting evidence gap stated so the disposition's basis is legible.

The mint defect is recorded because it blocks **every** seat that must file a new
ruling, not merely this one — which makes it an org-scope tool finding rather
than a Master inconvenience.
