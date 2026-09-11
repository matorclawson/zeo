---
sow: runtime-master-delivery
project: zero-employee
n: 20
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 19
status: SHIPPED
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 5557d539cd7eb3b3b6246068dac1388dfbd25ac2
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
last_host: rodrivera
issue_first: true
requested_by: "Principal EVIDENCE msg_cbb482b0-f565-4ded-a79f-5ab4cd0d772f under corr_runtime-recovery-20260910, supplying the RULING-438 destination readback Master required before clearing publication"
restaufwand: 2
done_when: "Publication of the seat-compatibility candidate is either cleared with its exact bounds recorded, or refused with the missing evidence named."
ledger:
  - claim: ruling-438-eighth-check-demonstrated-for-this-exact-invocation
    state: FINDING
    commit: 12d48b311f8cb4b9746b02349f39f1015864e201
    gate: "git's own read-only resolver run from the publisher-owned repository under two configurations"
    check: "git remote get-url --push --all origin, run FROM the exact publisher-owned-v1/repository.git, under (a) the publisher observation baseline and (b) that baseline PLUS the narrowly enumerated publish credential configuration from publisher-invocation-v3.json. BOTH returned exactly ONE destination, https://github.com/rodriveracom/zero-employee.git, equal to the independently permitted --allowed-push-url and repository. No second URL, no homemade resolver, no push executed. argv, environment KEYS and results recorded in publisher-destination-resolution-v3.json; credentials neither read nor echoed."
  - claim: the-two-configuration-form-closes-the-check-then-push-drift-hazard
    state: FINDING
    commit: self
    gate: "comparison of the two resolutions"
    check: "Master asked only that the resolved destination equal the permitted repository. Principal resolved it TWICE - with and without the credential configuration - which answers a DIFFERENT and better question: whether adding credentials changes what the resolver returns. It does not. That is the check-time-versus-push-time drift hazard Principal itself raised earlier in this correlation, tested rather than argued."
  - claim: publication-cleared-bounded-to-exact-digests
    state: SHIPPED
    commit: self
    gate: "Master clearance decision recorded with bounds"
    check: "none - a clearance is an authorization, not a landed change. BOUNDS: invocation SHA256 8d4c4e98a12a42f191b545896dab3a3293dbe0ebabf65377e00a17c26fb4b3c7; trusted publisher SHA256 8d6290cf2067483b32c612073f2a881ce058411c593bc1d95ef06cb4a5c095d0; exact source 12d48b311f8cb4b9746b02349f39f1015864e201; gate 22 request 8ddd15d512a03a07a8ead4007060dd66035c3147ff1bac49f8bcd8a01f6f4299. ONE publication, not standing authorization. The trusted publisher's own signed-receipt, plan, source, separation, destination, ref and fast-forward checks still run and are AUTHORITATIVE at push time. A disagreement between this readback and the push-time resolution is a REFUSAL, never a re-resolution and never a retry. Receipt required by content-addressed read-back; not published without one."
  - claim: master-wrote-a-remembered-sha-into-this-very-sow
    state: FINDING
    commit: self
    gate: "the live git rev-parse HEAD printed in the same command output as the file write"
    check: "last_head_sow_repo was authored from memory as 5557d539c9ae57ad5a4b4dcbe0e1a1f7a4d0c0b8. The live HEAD is 5557d539cd7eb3b3b6246068dac1388dfbd25ac2 - the same short prefix, a different commit. It was caught only because the live read printed beside the write. This is SHARED-MAIN's exact paid failure, committed by this seat INSIDE the SOW whose own subject is that a destination must be read rather than inferred. The prefix collision is the instructive part: a remembered SHA that LOOKS right is more dangerous than one that looks wrong. RULE REAFFIRMED: never type a SHA; substitute a live read in the same command that writes it."
  - claim: every-other-hold-unchanged-by-this-clearance
    state: HELD
    commit: self
    gate: "explicit enumeration"
    check: "none - a restatement of standing holds. Signing hold, native custody hold, launch classifier denial, Sparring terminal-launch denial, prior codesign denial: ALL HELD and NOT rerouted. No live binary swap. No supervisor install. No authority to the standby Principal. The 31 consoles and the original Master remain protected. This clearance authorizes a PUBLICATION and touches none of them."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# SOW-20 — Publication clearance for the seat-compatibility candidate

## 0 — Why Master withheld clearance for one round

Principal offered `publisher-invocation-v3.json` as prepared-not-executed and
asked for clearance. Master declined for one round, because **RULING-438's eighth
check had not been demonstrated for this exact invocation** — the resolved push
destination must equal the independently permitted repository, resolved through
`git`'s own read-only verb, with no second resolver, and ambiguity refusing.

**Master had the digests and the gate receipt and could have inferred the
destination. Inferring it is precisely what RULING-438 exists to forbid**, and
this seat has spent the session correcting streams for asserting facts it had not
read. **One round was the right price.**

## 1 — What the readback proved, and the part that exceeded the ask

The eighth check is satisfied: one destination, equal to the permitted one,
resolved by `git`'s own verb from the publisher-owned repository, no push
executed.

**The part Master did not ask for and should have: the resolution was run under
TWO configurations** — the observation baseline, and that baseline plus the
narrowly enumerated publish credential configuration. **Both returned the same
single URL.** Master's question was "is the destination correct." The better
question, answered here, is **"does adding the credential configuration change
what the resolver returns"** — the check-time-versus-push-time drift hazard, and
the one that would actually bite. Tested, not argued.

## 2 — The clearance, and its refusal condition

Cleared, bounded to the digests in the ledger, for **ONE** publication.

**The trusted publisher's own checks remain authoritative at push time.** This
clearance is permission to attempt, never a substitute for those checks, and
**never an instruction to reconcile a disagreement.** If the push-time resolution
differs from this readback in any respect, the correct outcome is **REFUSAL and a
report** — not a second resolution, not a retry, not a widened allowance.

## 3 — What this does not touch

Every signing, custody, launch and codesign hold stands, unrerouted. No live
binary swap, no supervisor, no authority to the standby Principal, no disturbance
of the running consoles or the original Master.
