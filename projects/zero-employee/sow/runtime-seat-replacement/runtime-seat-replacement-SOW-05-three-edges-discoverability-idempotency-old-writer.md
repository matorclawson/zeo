---
sow: runtime-seat-replacement
n: 5
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-06-launch-id-cardinality-threat-boundary-and-proof-plan.md
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-04-consumer-audit-serialization-and-lifecycle-matrix.md
restaufwand: 5
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying Principal's three corrections to the SOW-04 acceptance: successor discoverability was scoped to the survivor only, the retry/two-replacements rows contradicted each other, and the old-35b7d99f binary is also a WRITER, not only a reader - settle before any code"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 1f3ae35fad46fe27020ca3832bc937c90c88bcba
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: successor-discoverability-wired-into-all-four-named-sites-by-design
    state: DRAFT
    commit: none
    check: "see s1 - ConsoleProject gets a targeted (non-enumerating) fallback for a structured replacement console id, tried only after the unchanged old-compatible path misses; ProvisionSeatReplacement covers provision; projectStatus is redesigned to APPEND a seat-status row for an active successor rather than merely annotate the original row, which composes restoration+status in one place; relay (syncProjectRelay) requires zero new code because it already ranges generically over status.Seats rather than indexing [0]/[1] - confirmed by reading its loop, not assumed"
    gate: "design proposal, not yet implemented"
  - claim: retry-and-two-replacements-unified-one-rule-not-two
    state: DRAFT
    commit: none
    check: "see s2 - the contradiction is resolved by recognizing my own mechanism already disambiguates the two only for the crash-before-completion case (genuinely no visible entry, safe to redo) and CANNOT disambiguate a retry-after-success from an unrelated second call (both see an existing entry) - so the chosen rule is documented refusal via CurrentSeatReplacement's had/not-had check alone, with no request-identity plumbing added, and the ledger is simplified from a numbered chain to a single present/absent artifact per (project, generation, seat), which is what makes 0-or-1 the entire state space and removes the ambiguity structurally rather than by added bookkeeping"
    gate: "design proposal, not yet implemented"
  - claim: old-writer-pair-advance-risk-named-as-a-real-uncloseable-in-code-gap-with-bounded-mitigations
    state: FINDING
    commit: none
    check: "see s3 - constructed the exact scenario: original seats both eventually show Retired (including Master's own, in a LATER, separate incident) while an active replacement's successor is alive; the frozen 35b7d99f advanceGeneration checks restoration.Specs()'s ORIGINAL identities only, sees both Retired, and WRITES a pair-advance with zero awareness the successor exists - verified against the exact quoted function bodies already read this chain, not newly assumed. No code-level prevention is possible against an already-deployed binary's own write path; named as a genuine residual rather than closed. Bounded mitigations proposed: every NEW-code path to AdvanceGeneration gains an additive refusal when either seat has an active replacement; a new detection capability flags a replacement ledger entry orphaned by a since-advanced Generation; and an explicit, code-cannot-enforce operational rule is stated plainly rather than implied"
    gate: "design proposal + a falsifiable scenario construction, not yet implemented; the operational half is a runbook statement, not a code gate, and is named as such"
---

# SOW-05 — three edges: successor discoverability, retry/two-replacements, the old binary as writer

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: DESIGN-MEMO)

Supersedes SOW-04 (append-don't-revert). Binds `operator-runtime-restoration`.
**No Go source was written or modified this round.** Still HOLD, per
instruction: settle these three, then build.

## 1 — Successor discoverability: the accessor must be INVOKED, not merely exist

SOW-04's audit proved the sibling ledger is invisible to `ConsoleProject`'s
enumeration - true, and scoped only to protecting the **survivor**.
`cmd/zeo/terminal_tool.go:178`'s `consoleEnvironment` calls
`ConsoleProject(id)` for **whatever console id is launching**, including the
successor's own. Read directly: if `ConsoleProject` returns anything other
than the literal string `project.console_not_assigned`, `consoleEnvironment`
hard-fails with `terminal.project_assignment_unavailable`; if it returns
exactly that "not found" error, the function **succeeds but never sets
`ZEO_RELAY_ROOT`/`ZEO_INSTANCE_ID`**. Since `projectConsoleID` (unchanged,
per the accepted byte-identical design) never produces the successor's id,
`ConsoleProject` today would always land in the second case for a successor -
it would boot, but relay-blind, unable to participate in coordination. That
is the mirror image of the incident this unit exists to fix.

**Four sites, each traced to a concrete design, not merely listed:**

1. **Console assignment (`ConsoleProject`, `project_relay.go`).** Add a
   fallback tried **only after** the existing enumeration finds no match
   (that path is untouched, byte-identical, tried first): parse the
   requested `consoleID` against the KNOWN, self-controlled structured shape
   a replacement id has (`<project-id>-<seat>-replaced`, since s2 below
   drops the numbered suffix entirely), and if it parses, resolve `project-
   id`/`seat` directly and confirm via a **targeted, single-project**
   `CurrentSeatReplacement` call - never a second enumeration, so this
   cannot reintroduce the fleet-wide blast radius the whole design exists to
   avoid: a failure here is scoped to the one project the id names, exactly
   like the existing enumeration's own per-project failure already is.
   **Named trust assumption, not hidden:** this presumes an operator-chosen
   project id does not collide with the reserved `-<seat>-replaced` suffix
   shape - true today (`ProjectPlan.Validate` already treats project ids as
   host-operator-controlled, never remote input), narrow, and stated rather
   than engineered around with a reverse index this round does not need.
2. **Provision (`ProvisionSeatReplacement`).** Already designed (SOW-03/04):
   an entirely additive accessor, never touching `Provision`'s own
   `restoration.json`/`master.json`/`sparring.json`.
3. **Status/list AND relay, solved together.** `internal/service/
   project.go`'s `projectStatus` is extended to, for each of the plan's two
   seats, check `CurrentSeatReplacement` and - if active - **append** a
   third `ProjectSeatStatus` row for the successor (its own `ConsoleID`,
   its own observed launch state), rather than merely annotate the
   original row with a side field. Read `internal/service/
   project_relay.go`'s `syncProjectRelay` directly to confirm this is
   sufficient for relay too: its loop is `for _, seat := range status.Seats`
   - a plain range, never `status.Seats[0]`/`[1]` - so a THIRD entry an
   active replacement adds is picked up by the existing relay-sync logic
   with **zero new code in `project_relay.go` itself**. This is not an
   assumption; the loop was opened and read this round specifically to
   confirm it, because assuming a shared consumer's shape is exactly the
   failure class this whole chain has been correcting.

**What stays untouched:** `Restoration()`, `restoration.json`, `Provision`'s
existing per-seat behavior for an unreplaced seat, and `ProjectPlan` itself -
none of these are modified; the successor is composed on top of them by new,
additive reads at each of the four call sites above, never by changing what
the old-compatible functions return.

## 2 — Retry vs. two replacements: one rule, not two contradictory ones

Principal's catch, confirmed by re-deriving it rather than taking the
correction on faith: my SOW-04 matrix's "Retry" row assumed a retry
recomputes the **same sequence number** and therefore the **same bytes**,
landing on `WritePrivateArtifact`'s "identical content, succeed" path. That
is only true if the retry runs against a ledger that has **not yet
recorded** the first attempt's effect - which is exactly the "interruption
mid-write, crash before `os.Link`" case, not a general "retry" case. The
moment the first attempt's write has actually completed, a second call
(whether the same caller retrying or a genuinely different request) sees an
**existing** entry and cannot be distinguished from "two replacements" by
byte content alone - Principal's exact point: determinism gives a stable
value, not identity across a state transition.

**Resolution: collapse the two rows into one, and simplify the mechanism so
the collapse is exact rather than approximate.** Since this round's scope
already bars chained re-replacement of an already-replaced seat (SOW-03),
the ledger never needs more than **one** record per (project, generation,
seat) - presence or absence is the entire state, not a numbered chain.
Concretely: drop the sequence-numbered file scheme for a single fixed
artifact, e.g. `project-plans/<id>-seat-replacements/[generation-%06d/]
<seat>/replacement.json`. The rule becomes exact rather than heuristic:

- **No entry exists** → proceed, write the one artifact, succeed.
- **An entry already exists** → refuse (`project.seat_already_replaced`),
  **unconditionally, regardless of whether this is the original caller
  retrying, a different caller, or anything else** - the system does not
  need to know which, because refusal is the correct, safe outcome for all
  three, and the operator can read `CurrentSeatReplacement` to see exactly
  what already happened rather than trust a possibly-misleading second
  "success."

**No explicit request-identity/idempotency-key parameter is added.** This
was a real choice, not a default: `Store.Begin` (`store.go`) achieves true
idempotency because it is keyed by a caller-supplied, retry-stable `Intent.
ID`; replicating that here would mean plumbing a caller-generated nonce
through the CLI and the operator's own invocation, real machinery for a
rare, manually-invoked, single-operator action. A documented refusal is
simpler, matches this codebase's own bar against gold-plating a rare path
(named explicitly by Master re: interruption mid-write), and is
operationally safe: the operator sees the refusal and looks at the actual
state rather than trusts an ambiguous "success."

**Interruption mid-write, re-checked against the simplified single-artifact
design:** crash before `os.Link` → destination absent → `had == false` →
a subsequent call proceeds fresh, no contradiction. Crash after `os.Link`
succeeds → destination complete (link is atomic) → `had == true` → a
subsequent call refuses, exactly like the "already replaced" rule above,
with no special case needed. The two rows are now the same rule read from
two different starting states, not two different rules.

## 3 — The old binary is also a writer: the gap named, not closed by patching only the new reader

**Constructed scenario, not hypothetical:** seat A is replaced; its
successor is alive and working. Later, in a separate incident, seat B (the
one this whole effort protects today) is **also** eventually, legitimately
retired - a scenario outside today's incident but not outside the system's
lifetime. At that point `restoration.Specs()`'s **original** identities for
**both** seats show `Retired` (seat A's original, permanently, since day
one of the replacement; seat B's original, now, for real). The frozen
`35b7d99f` `advanceGeneration`, run against this project, reads exactly
those two original specs, sees both `Retired`, and - with **zero awareness
the sibling ledger or the successor exist** - proceeds to write a full pair
advance. It does this **through its own, already-compiled write path**,
which nothing in this design's code can intercept, because intercepting it
would require modifying that binary, explicitly barred.

**This is a real, uncloseable-in-code gap against the already-deployed
binary, named as such rather than argued away.** Two bounded mitigations
are proposed, each honestly scoped to what it actually covers:

1. **Every NEW-code path to `AdvanceGeneration`** (the CLI's `rotate` verb;
   any equivalent in `internal/service`) **gains an additive precondition**:
   refuse if `CurrentSeatReplacement` shows an active entry for **either**
   seat in the current generation, before calling `AdvanceGeneration` at
   all. This protects every caller running code from this feature onward -
   it does nothing for a caller still running the old binary directly,
   which is exactly the boundary being named, not papered over.
2. **A new detection capability, not a prevention one:** a function (name
   pending implementation, e.g. `OrphanedSeatReplacements(id)`) compares the
   CURRENT `Plan.Generation` against any replacement artifact found in an
   **older** generation's namespace (SOW-04's own namespacing is what makes
   "older" a checkable fact, not a guess) and surfaces it as a loud,
   explicit inconsistency - wired into `projectStatus`'s extension (s1) so
   it appears in `status`/`list` rather than requiring a separate lookup.
   This does not stop the old binary from writing; it stops NEW code from
   silently trusting the result afterward.
3. **An explicit operational statement, stated as what it is - a runbook
   rule, not a code gate:** a host capable of invoking `rotate`/
   `AdvanceGeneration` from any build that predates this feature must not
   be pointed at a project carrying an active seat replacement. Code cannot
   enforce this against a binary it does not control; naming it plainly is
   the honest alternative to implying a guarantee that does not exist.

**One partial, unreliable, named-as-such technical backstop already exists
by accident:** old `advanceGeneration`'s own "workspace must be clean"
check (`CaptureWorkspace(..., clean=true)`) would incidentally refuse if the
successor happens to have uncommitted work in the shared, reused worktree at
the exact moment of the race - this is not relied upon as a guarantee (a
momentarily clean tree defeats it) and is named only so a future reader does
not rediscover it and mistake accidental partial coverage for a designed
one.

## 4 — What this round still does not authorize

No Go source touched. `0efec35` unchanged, still refused not reverted. No
lineage or ledger record written to any live store. The two proofs (a real
`35b7d99f` binary accepting this design's output and resolving the
survivor's console id under unchanged old wrappers; an unrelated project
resolving when the affected one sorts first) remain the eventual falsifier,
owed once implementation lands under this now-three-times-corrected design.

## 5 — restaufwand

1. Implement s1's four wiring points (`ConsoleProject` fallback,
   `ProvisionSeatReplacement`, `projectStatus`'s appended row, confirm
   `syncProjectRelay` needs no change by reading its live behavior once code
   exists to observe).
2. Implement s2's single-artifact ledger and the collapsed refusal rule.
3. Implement s3's two NEW-code mitigations (`AdvanceGeneration` callers'
   additive refusal; `OrphanedSeatReplacements` detection wired into status).
4. Write s3's operational statement into whatever runbook/handover document
   governs this host's rotation tooling - a documentation deliverable, not
   a code one, and not owed by this stream alone.
5. The two proofs, built as executable artifacts once the above lands, with
   Principal's isolated worker named precisely for the `35b7d99f`-binary
   half neither this stream nor a same-process fixture can produce.
