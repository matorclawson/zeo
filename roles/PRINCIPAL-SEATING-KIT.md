# PRINCIPAL SEATING KIT — how any project seats (or re-seats) a Principal

> **Last-updated:** 2026-09-12 · **Status:** ACTIVE · CLAUDE.md Rev 17 protocol
> retained; envelope linter pointer migrated to the qualified Go command.
> Original support-source custody and replacement commands are recorded in
> `tools/corpus-verify/org-support-python-retirement-stage-b-20260912-v1.md`.

> Created 2026-08-31 under Operator directive: every project gets its own Principal
> (per the seat-architecture restructure,
> `ruling/SPARRING-SEAT-ARCHITECTURE-RESTRUCTURE-2026-08-31.md`). The pattern below
> is the sovereign-agent Sparring's compile-and-equip handover
> (msg_0ff71436-6bbe-46fe-bead-9a01ed97c33c), generalized. Role definition:
> `roles/BOOT-PRINCIPAL.md`.

## The law of the kit: compile and equip — never decide

Whoever prepares a seating packet (usually the project's Sparring; the Master where
no Sparring is seated) RECONSTRUCTS the ephemeral layer and POINTS at the durable
one. They do not make Principal decisions, do not resolve the blocked-decision
register, and do not grant themselves authority in the process. The packet says so
on its face, and the repo wins on any conflict with it.

## What a seating packet contains (the six sections)

1. **Identity**: project, org repo, work repo(s), the seat being filled, the
   compiling seat, and the sender-vs-durable rule (envelope protocol,
   msg_01a053b0; skill `authoring/message-envelope-SKILL.md`; linter
   `"$ZEO" envelope lint`, using the explicit absolute admitted Go binary as
   described by that skill).
2. **Durable-record anchors**: where the governance actually lives — ruling
   directories, latest operative rulings/charters, live PRs, protected branches
   with exact heads at compile time (re-fetch on boot; anchors orient, bytes rule).
3. **Ephemeral-layer reconstruction**: the dead/absent Principal's demonstrated
   review standard, in-flight intentions, and program state — explicitly labeled
   a reconstruction, with UNVERIFIED marked as UNVERIFIED. Never filled by guessing.
4. **Blocked-decision register**: every decision that ONLY a Principal may make,
   parked with its exact object (head, PR, ruling) and the advisory
   recommendations already on record. Work that needs no Principal continues;
   nothing on this register is decided by the compiler.
5. **Authority boundaries**: the BOOT-PRINCIPAL model — Principal decides
   judgment (scope, release, closure, disposition, progression); on conflicts of
   FACT the byte-grounded Sparring verdict prevails; Operator tops both; Steward
   holds long-term vision; durable-bytes-only communication.
6. **Seating steps**: (a) Operator starts the runtime (any provider — Codex
   expected; sessionless from other seats is the DESIGN assumption, not a
   limitation); (b) the new binding reads the packet + BOOT-PRINCIPAL; (c)
   re-fetches every anchor; (d) files a ResumeReceipt (envelope, fresh msg id) on
   the packet's PR/issue: binding identity, packet digest consumed, observations
   re-verified, discrepancies, queue position; (e) works the blocked-decision
   register IN ORDER, one enveloped durable message per disposition. The
   orientation interval (packet receipt → ResumeReceipt) is measured and logged
   as native-handover dogfood.

## Fleet register of Principal seats to fill (Operator directive 2026-08-31)

| Project | Packet | Compiling owner of the ephemeral layer |
| --- | --- | --- |
| zero-employee | `projects/zero-employee/handover/PRINCIPAL-SEAT-MEMORY-2026-08-31.md` (complete) | zero-employee Sparring (done) |
| ducktyper | `projects/ducktyper/handover/PRINCIPAL-SEATING-01.md` (scaffold) | DuckTyper Master + reviewing seat |
| sovereign-agent | `projects/sovereign-agent/handover/PRINCIPAL-SEATING-01.md` (pointer) | sovereign-agent Sparring (its handover already exists in its repo) |
| zeocore | `projects/zeocore/handover/PRINCIPAL-SEATING-01.md` (scaffold) | zeocore Master |
| zeo ("zeo-site" per directive — NAMING OPEN, see scaffold) | `projects/zeo/handover/PRINCIPAL-SEATING-01.md` (scaffold) | zeo-release Master |
| profrod-site | org-profrodai `projects/profrod-site/handover/PRINCIPAL-SEATING-01.md` | profrod-site Master |
| profrodai-resources (NAMING OPEN: corpus has `profrodai-website`) | org-profrodai scaffold | that project's Master |

A scaffold is honest about being a scaffold: anchors are real and observed; the
ephemeral layer is a template the named owner fills. Seating on an unfilled
scaffold is possible but the new Principal then does its own archaeology — filled
is faster, and the fill is one bounded task.
