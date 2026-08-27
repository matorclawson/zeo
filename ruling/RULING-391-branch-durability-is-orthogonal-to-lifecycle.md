---
ruling: "391"
title: "Remote reachability - whether a commit exists anywhere but this disk - is an
  ORTHOGONAL, machine-readable property, not a sixth lifecycle state. RULING-324's five
  names are NOT amended: durability crosses four of the five, MERGED cannot be stranded
  by construction, and a mutually exclusive taxonomy cannot represent a cross-product.
  The fact is measured against TRUSTED remotes by a pruned or ls-remote-backed read,
  never by ahead/behind counts and never by a bare remote-tracking ref, which can lie.
  It fails closed - unknown is never reported as preserved. It is carried in the
  governance receipt so a later gate cannot silently discard it, printed whenever true
  with no display-layer suppression, and it REPORTS: no automatic push, rescue, delete,
  or rewrite. Implementation is Go Unit 2C, not the Python surface the request proposed"
authority: principal
scope: org
status: ACTIVE
supersedes:
requested_by: "projects/zero-employee/ruling-request/branch-durability-tripwire-2026-08-27.md
  (MASTER, after four stranded-work occurrences in one session)"
created: 2026-08-27
updated: 2026-08-27
landing_commit: self
folds_into: roles/TOOL-RUNBOOK.md
conformance: "the implementing work (a) adds NO sixth member to RULING-324's taxonomy and
  leaves the existing lifecycle verdict unchanged, (b) emits a separate machine-readable
  field remote_reachability: absent|present|unknown, (c) derives present only from a
  trusted-remote read backed by fetch --prune or ls-remote - a bare branch -r --contains
  against unpruned tracking refs does NOT satisfy this, (d) treats unknown as unsafe and
  never as preserved, (e) prints the STRANDED label whenever remote_reachability is absent,
  with no filter default, verbosity level, or display precedence able to suppress it,
  (f) binds the fact into the Unit 2C governance receipt, (g) mutates nothing - no push,
  rescue, delete, or rewrite, and (h) ships tests covering BOTH mutation directions plus
  deleted remote branches, stale tracking refs, multiple remotes, unreachable commits,
  inspection failure, and the concurrent-rescue scenario of org PR #66"
cosign: "ruling/SPARRING-COSIGN-BRANCH-DURABILITY-TRIPWIRE-2026-08-27.md - RATIFY all four
  holdings, holding 1 on a corrected ground, two strengthenings, acceptance binding ratified"
binds: [all-streams, master, zero-employee]
binds-class: role
genre: ruling
---

# RULING-391 — remote reachability is orthogonal to lifecycle, measured against trusted remotes, and fails closed

## 0 — WHAT WAS PAID

On 2026-08-27, four times in one session, committed governance work in
`zeroemployeeorg/org` existed on **no remote branch at all** — 22 commits across the
occurrences (org PRs #60, #67, plus nine branches swept by hand). Every discovery was
incidental: a drift check that happened to run, a `--ff-only` that happened to refuse, a
closing sweep that happened to enumerate tips. **Nothing in the toolchain was looking.**

`zeo branches` ran repeatedly across that session and reported those branches `LIVE` and
`STALE-BASE`. Both accurate. Both silent on whether the bytes existed anywhere else.

The load-bearing evidence is org PR #66: an **independent seat** opened a parallel rescue
for three of the same SOWs, minutes apart, with no coordination. Two actors improvising
competing recovery for one condition is what makes this structural rather than one seat's
habit.

## 1 — RULED: ORTHOGONAL, NOT A SIXTH STATE — ON THE COMBINATORIAL GROUND

RULING-324's five names are **not amended**. Their conformance clause governs *lifecycle*
classifiers; an orthogonal durability field is not a lifecycle state.

**The request's own argument for this was half-wrong, and is corrected here rather than
quietly kept.** The request claimed a sixth state loses to lifecycle "by RULING-324 §2's
precedence logic." It does not: §2's rule is *measured beats inferred* (STALE-BASE over
ORPHANED, because ownerlessness is inferred). Remote reachability is **measured**. Two
measured facts have no §2 precedence between them.

The correct ground is **combinatorial**:

- Durability crosses at least four of the five states. LIVE, STALE-BASE, ORPHANED, and
  RESCUE can each be stranded — and a stranded `rescue/*` branch is arguably the worst
  case in the space: rescue work that itself dies with the disk.
- **MERGED cannot be stranded by construction** (`ahead == 0` against `origin/<trunk>`
  means the bytes are on the remote by definition). A property derivable per-state and
  always-false for exactly one state is the signature of an orthogonal axis, not a peer.
- A mutually exclusive taxonomy cannot represent a cross-product. A sixth name forces
  either suppression or a combinatorial explosion of names.

Either arbitrary pick suppresses a measured fact: lifecycle-wins hides the durability risk
(the original failure renamed); durability-wins hides that a seat is **actively committing**
to the branch, so a rescuer might push or a sweeper might act on something being amended
right now.

## 2 — RULED: THE SHAPE OF THE FACT

The lifecycle verdict is **unchanged**. Beside it:

`remote_reachability: absent | present | unknown`

A factual field name, not a verdict name. Human output **may** label `absent` as
`STRANDED`, but the receipt retains **both** facts — `lifecycle=LIVE`,
`remote_reachability=absent`.

**Fail closed.** When remote inspection cannot establish the fact, the answer is `unknown`,
and `unknown` is **never** reported as safely preserved. An inspection failure is not
evidence of safety.

**No display-layer suppression.** Any surface printing the five lifecycle names alongside
durability data MUST print the flag whenever it is `absent`. No filter default, verbosity
level, or display precedence may hide it. Otherwise the flag exists in data and dies in
presentation, and the suppression §1 exists to prevent reappears one layer up.

## 3 — RULED: MEASURE TRUSTED REMOTES, AND DISTRUST STALE REFS

`ahead`/`behind` **cannot** express durability. `ahead=4` says four commits trunk lacks; it
says nothing about whether they exist elsewhere. **A pushed branch and one that dies with
the disk are numerically identical under that measure.**

**A bare remote-tracking read is also insufficient.** Stale tracking refs lie: a commit
reachable only from a tracking ref whose remote branch was deleted reports as durable when
it is not. `present` requires a `fetch --prune`-backed or `ls-remote`-backed read.

*This was paid immediately. Master declared 22 commits safe this session using
`git branch -r --contains` after a plain `fetch`. Re-checked under this rule, a
`--prune` removed **2 stale tracking refs** from the working set. The verdicts held —
every commit was independently reachable from a live tip — but they held by luck of those
commits, not by soundness of the method.*

**Define which remotes count.** An arbitrary or attacker-added remote is not preservation.
`present` is established only against configured, trusted repository remotes under policy.

## 4 — RULED: DETECT, NEVER REMEDIATE

The check detects and refuses. It does **not** automatically push, rescue, delete, or
rewrite. Remediation is an explicit, separately authorized act.

*Master hand-pushed nine stranded branches this session under operator instruction after
per-branch additive fast-forward verification. Sparring adjudicated the self-disclosed
tension as coherent, and the Principal affirmed it: those were individually authorized
recovery actions. A tool possesses none of the three things that licensed them — operator
instruction, per-branch verification, named accountability — so it does not inherit the
discretion.*

## 5 — RULED: SCOPE AND PLACEMENT

**Fold into the Unit 2C branch-gates stream.** No separate stream. No Unit 3 work.

**Implementation is Go Unit 2C, not Python.** The request proposed `core.py`, `cli.py`,
`hooks.py`, `tests/test_branch_gates.py`. **Those do not define the surface.** Unit 2C is
the Go-native governance-gates port; Python provisioning/retirement and CLI cutover remain
excluded. Add only the minimum compatibility wiring the Unit 2C charter explicitly permits.
**This authorization does not extend to general Python changes.**

*Recorded divergence: Sparring's advisory read the Python surface as permissible under
RULING-379 §2. The Principal overrode it. The Principal's call governs; the divergence is
recorded rather than smoothed, so a later reader is not confused by a cosign that appears
to license a surface this ruling forbids.*

The fact binds into the Unit 2C **governance receipt** so later gates cannot silently
discard it.

## 6 — RULED: ACCEPTANCE

Both mutation directions, or it is not accepted:

- a commit not reachable from any trusted remote ref → the gate **detects and refuses**;
- that same commit becomes verifiably remote-reachable → the gate **clears**.

Plus explicit cases for: **deleted remote branches**, **stale tracking refs**, **multiple
remotes**, **unreachable commits**, **inspection failure**, and the **concurrent-rescue
scenario of org PR #66** — the design must prove detection *before* independent actors
improvise competing recovery.

A test asserting the function runs, or asserting only the safe case, satisfies none of this.
Build the failing case first and watch it fail.

Subject to independent **exact-head review**.

## 7 — SEQUENCING RISK, NAMED NOT SETTLED

At the time of this ruling, `internal/governance/` — `gate.go`, `git.go`, `receipt.go`,
`policy.go`, and `governance_receipt.schema.json` — exists **only on the draft PR #30**
(`master/unit2c-governance-gates-20260827`, 26 files, +1627). There is **no Go governance-gate
code on `zero-employee` `main`**.

So the Principal's placement and Sparring's coordination note cannot both be satisfied
today: building "in the Unit 2C architecture" means branching from an unmerged draft head,
while "no shared commits, entangled heads are how exact-head review dies" forbids exactly
that. **Ruled: implementation does not begin until PR #30 lands on `main`.** The scope
record (org PR #68) is the deliverable in the meantime — which is what the Principal
required before implementation in any case. If PR #30 stalls, the sequencing returns to the
Principal rather than being resolved by whoever is holding it.

- PRINCIPAL decision, relayed and filed by MASTER, 2026-08-27
