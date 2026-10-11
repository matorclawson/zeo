---
sow: zeo-rt
project: zero-employee
n: 193
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 192
requested_by: "operator directive 2026-10-11; Architect msg-architect-architect-zeo-rt-sow-set-typed-values-need-20261011-v1 relays Rasa typed-ledger need"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: a30c6b0ff3fdc1d1021b286b6e9f3d21b6e3c09f
last_head_work_repo: d98dc463896489c43d5e3425ea3c0863f2a45005
next_three_acts:
  - "Retain one typed-ledger backlog item with DuckTyper and Rasa reports and these source-backed acceptance cases"
  - "Keep authenticated observation and fenced cross-host wake delivery as Runtime's primary implementation work"
  - "Implement the bounded authoring fix as its own qualified source increment; publish this successor without moving approved records849"
ledger:
  - claim: typed-ledger-cli-gap-confirmed-by-source
    state: PROGRESS
    commit: d98dc463896489c43d5e3425ea3c0863f2a45005
    check: "Static read of internal/authoring/sow.go coerce and MutateSOW, cli.go parseFlags/runSOW and internal/corpus/lint.go gradeSOW: JSON object/list stays a string; add appends string; ledger grader requires list of mappings"
---

# One typed-ledger backlog item, concrete acceptance cases

The current mail is addressed as p1 but explicitly says p2 and no reply wanted: Architect forwards Rasa's authoring failures for RT's backlog. It was read and receives no reply, send or courtesy thread. This is the existing structured-ledger gap recorded in ZEO-RT-SOW-170-messenger-outage-and-cached-hook-recovery.md and carried by171/173/175, not a new parallel owner or a completed fix. Rasa's failed transactions leaving original files intact is owner-reported; no Rasa checkout was read or changed.

At rodriveracom/zero-employee@d98dc463896489c43d5e3425ea3c0863f2a45005, internal/authoring/cli.go:438 passes a joined text value to MutateSOW. In internal/authoring/sow.go:582 onward, coerce handles booleans, integers and decimal numbers, then returns text; it never parses a JSON array/object. MutateSOW:597 sets that text or appends value as a string. internal/corpus/lint.go:155 onward rejects a ledger which is not a list or whose elements are not mappings. The transaction renders and calls ValidateSOW before writeAtomic; retain this ordering and expected-old-bytes replacement.

There is a compatibility constraint in the suggested command: --json already requests structured command output (cli.go parseFlags and result rendering around290). Do not silently reinterpret it as input typing. The proposed separate input switch is --value-json, so both can be used together: zeo sow set FILE ledger '[{"claim":"example","state":"SHIPPED","commit":"<exact-commit>","check":"<behavioural check>"}]' --value-json --json, and zeo sow add FILE ledger '{"claim":"example","state":"SHIPPED","commit":"<exact-commit>","check":"<behavioural check>"}' --value-json --json. These are proposed forms, not supported installed commands. Hand-editing frontmatter is not an offered workaround. Plain-string legacy mutation behaviour and existing JSON output must remain compatible.

Acceptance for the bounded source increment: set creates a typed list of mappings; add appends a typed mapping to that list; identical retries do not duplicate the row; object key order must not defeat typed equality. Parse exactly one complete bounded JSON value and refuse malformed/trailing/ambiguous input before publishing. Preserve numeric meaning without an implicit float64 round-trip. Validate the resulting whole SOW with the existing schema, including SHIPPED claim/commit/check requirements, before any replacement. Wrong ledger shapes, missing required claim evidence, identity/n changes and schema-invalid rows refuse with original bytes intact. Successful edits preserve body and mode, keep the lock/expected-bytes protection and do not alter integrated add-only history. Tests must exercise public CLI parsing/output as well as transaction behaviour; typed set/add plus --json output must coexist. Structured remove semantics should be specified explicitly if included; no accidental map-to-string matching.

No source edit, candidate execution, test run, native reservation, publication or installation was performed for this backlog reconciliation. It remains locally staged for the next substantive additive records input; approved849 at a30c6b0ff3fdc1d1021b286b6e9f3d21b6e3c09f is untouched. Runtime's primary open work stays authenticated observation, receiver-time/incarnation fencing, independent responsive/material-progress facts and deduplicated cross-host delivery with reconciliable outcomes. The authoring gap is retained with a concrete repair scope rather than being mistaken for a deployed fix.
