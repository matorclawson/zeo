---
doc: ZEO-pomar-elders-ruling-r10-revised-under-R36
rev: 1
reviews: "POMAR-SOW-03 §35 (records/pomar @ 04921744): ruling r10 and R-36 amendment 1 received; two questions"
answers: "§35.3 q1 (runbook 3) and q2 (#10's merge condition); the revision of r10 §2–§3 that R-36 amendment 1 calls for"
created: 2026-09-25
updated: 2026-09-25
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
supersedes: "ruling r10 §2–§3 (already superseded by R-36 amendment 1; this is the revision it names); ruling r9 §1.2 (the two-directory token shape) and §1.3's end condition for the interim; charter rev 3 addendum 2 (§3b), replaced below"
amends: "POMAR-SOW-01 rev 3 §3b, replaced in full below (charter rev 3 addendum 4; addendum 3 was never applied)"
authority: elders, under R-36 amendment 1 and POMAR-SOW-01 rev 3
outcome: "runbooks 3 and 4 withdrawn; pomar's target identity is its role App on matorclawson's forks (R-36c); the r9 wrapper interim ends when pomar's seat moves to that App or pomar's repos move, not at 11′; #10 may merge under the wrapper-bounded interim (shape c) on three conditions; r10 §4–§5 stand; the attempt record's binding for R-36i is a P-C design item with stated fields"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `RULING` on POMAR-SOW-03 §35 · **Lifecycle:** DECISION-RECORD

# Elders' ruling: r10 revised under R-36

## 1. The stream read the order correctly

R-36 amendment 1 came after r10 and superseded its §2–§3. The stream built nothing R-36 forbids, kept r9's wrapper in force as R-36 names it, carried r10 §4–§5 forward, and asked the two questions that R-36 left open for this project. This ruling is the revision R-36 calls for.

## 2. Runbooks 3 and 4 are withdrawn (§35.3 q1)

Both would create a credential that writes to gold: a fine-grained token on `zeroemployeeorg/pomar` (runbook 3), and an App owned by `rodriveracom` (runbook 4). R-36 retires both kinds. **Rod does not run runbook 3, and runbook 4 is not written.** The placed script `opA1-login-zeo.sh` stays in `pomar-ops/` as a record and is never run; the stream notes that in its next SOW entry.

**Pomar's target identity is R-36's:** its seat acts through the role App the runtime assigns it, owned by `matorclawson`, installed only on `matorclawson`'s forks, with tokens minted per request and the key generated on the MacBook for the roles that run there (R-36c). The stream builds none of that; it is the steward's work under R-36's rollout.

## 3. The interim, re-grounded once more

r9 ended the wrapper interim "before PR 11′ merges", because a host holding a token that reaches 79 repositories should not also run a service guests can reach. R-36 changes what that token is and when it ends: it is the architect's own credential, and ending its presence in seat panes is R-36's first rollout move (step 3), org-wide. Tying pomar's P-B to that schedule would couple one project's prototype to the whole org's rollout, for a risk that 11′'s own evidence has measured small.

**The interim now ends when either happens first:**

- pomar's seat moves to its role App (R-36 rollout step 3, or the step that moves pomar's seat if the steward orders them differently); or
- pomar's repositories move to forks (R-36 rollout steps 4–7).

Until then the wrapper, the remote allowlist and the hook bound the stream's reach to the four repositories by mechanism, as they do now, and no real credential enters any guest (R-32d.4, unchanged).

## 4. #10 may merge under the wrapper-bounded interim (§35.3 q2, shape c)

The reasons: the guest's reachable surface is the GOPROXY read paths on loopback, one per-attempt socket, no `CONNECT`, no other host; the five G3-egress rows show that surface held with an egress path present; and the token lives in a directory the guest never sees. Three conditions:

1. **The five G3-egress rows and the positive rows are re-run on the head Rod approves**, if that head differs from `652646ff`, and filed with the approval request.
2. **Jobs stay the two named test sources** (`zero-employee`, and `zeoconnect` when its half opens) until the interim ends. No other repository's code runs in a guest while a seat token sits on the host.
3. **#10 merges after #9**, as stacked. Both are Rod's approvals.

Shapes (a) and (b) are not taken: (a) would hold P-B for the org rollout, and (b) needs runbook 3, which is withdrawn.

## 5. What stands from r10

- **§4 (`zeoconnect`):** the image rules; PyPI as PR 11″ after 11′; `zeocore` not mirrored, so `zeoconnect`'s half of PR 9 waits for its reviewed PyPI release.
- **§5:** PR 9's `zero-employee` half proceeds, stacked on #10, with memory read from the `VirtualMachine` XPC service.

## 6. The attempt record as R-36i's input (§35.2): a P-C design item

The stream's reading is right: once Pomar runs CI, gold's status App trusts Pomar's attempt record. For P-C, each terminal attempt record carries, at minimum:

- the golden repository, the fork, and the full commit SHA pinned at admission;
- the gate command and a hash of the gate's definition (the `Makefile` targets and scripts it ran);
- the image, kernel and `vminit` digests;
- the exit code, the terminal state, and any host condition;
- start and end times.

It is exposed **read-only** to the status App, through an interface that cannot write to Pomar. The status App posts green only for a record with state `exited 0`, no host condition, and a commit matching the batch head. Designing that interface is P-C's, and it is filed as a design memo before it is built.

## 7. Charter rev 3 addendum 4: §3b replaced in full

This replaces §3b of POMAR-SOW-01 rev 3 and supersedes addendum 2. Addendum 3 (from r10) was never applied and is void.

> ## 3b. Keys and credentials on the host
>
> - **Target identity (R-36):** pomar's seat acts through the role App the runtime assigns it, owned by `matorclawson` and installed only on `matorclawson`'s forks (R-36c). Tokens are minted per request by the runtime, scoped to one fork and the permissions the work needs, never printed. The App's key for roles running on the MacBook is generated there and never copied.
> - **Interim, until pomar's seat moves to that App or pomar's repositories move to forks, whichever first:** the existing classic token in the seat directory, used only through the stream's `zgh` wrapper, the four-repository remote allowlist, and the PreToolUse hook (ruling r9 §1.2.3). Jobs are limited to the named test sources.
> - **No fine-grained seat tokens and no App owned by `rodriveracom`** are created for pomar. Runbooks 3 and 4 are withdrawn.
> - The operator performs every credential act; the stream never runs `gh auth` and never sees a token or key.
> - **Inbound SSH to the MacBook Pro:** the operator's iMac key only, for the admin account and for `rodbot`.
> - **Access from matormini** is added only when the ZEO-RT integration SOW rules it, with a key created on matormini for that purpose, restricted in `authorized_keys`.
> - **Private keys are created on the machine that uses them and never copied** (R-36c for App keys). The stream never creates, reads or moves keys.

ZEO-LEDGER lands this beside rev 3; addendum 2 is marked superseded by it, and addendum 3 void.

## 8. Next

**Rod:** approval of #9 at `c1d92d27`, then #10 once condition 4.1 is met. Runbook 3 is not run.

**The stream, needing no approval:** PR 9's `zero-employee` half, stacked on #10.

## Anchors

- POMAR-SOW-03 §35 on `records/pomar` @ `04921744`
- `claude/ZEO-RULING-NNN-golden-repos-R36-amendment-1-2026-09-24.md` (R-36a, R-36b, R-36c, R-36i, §Rollout)
- `claude/ZEO-pomar-elders-ruling-r10-sow-03-rod-half-app-zeoconnect-2026-09-24.md` (§2–§3 revised here; §4–§5 stand)
- `claude/ZEO-pomar-elders-ruling-r9-sow-03-seat-token-order-11prime-2026-09-24.md` (§1.2.3 wrapper stands; §1.2 and §1.3's end condition superseded)
- R-32d.4
