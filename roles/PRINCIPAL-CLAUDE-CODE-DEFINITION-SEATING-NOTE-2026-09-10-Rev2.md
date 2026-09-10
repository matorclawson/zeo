# Principal Claude Code Definition — Seating Note (Rev 2)

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

> Authored by `runtime-principal-definition` (project zero-employee), under
> Master `zeoruntime-master-g5`, routed by Principal
> `msg_bc96e9cb-de39-4719-b4d6-5358e664ca10` /
> `msg_035f0887-8cf4-464b-8f75-b5f3668312be` (`corr_runtime-recovery-20260910`).
> Companion artifact: `.claude/agents/zeo-principal.md`. Read-only sources this
> note is derived from and does not edit: `roles/BOOT-PRINCIPAL.md`,
> `roles/PRINCIPAL-SEATING-KIT.md`.
>
> **Supersedes:** `roles/PRINCIPAL-CLAUDE-CODE-DEFINITION-SEATING-NOTE-2026-09-10.md`
> (the original, first-authored note — already read in full by Principal
> before this correction, so per CLAUDE.md §5 this is a NEW, uniquely-named
> file rather than an in-place edit; the original file now carries a
> `SUPERSEDED-BY` stub pointing here). The original note's own exact bytes as
> first authored were, independently of this repo, recovered and archived by
> Principal from this session's transcript: manifest at
> `/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/principal-draft-review-v1/manifest.json`,
> seating-note sha256
> `b9e27483da40b23bfebf0fa222c9b77b026702b2f9867f16f0083cc00bd732cc`. This
> file's content differs from that archived original only in the corrections
> named below; it is not a full rewrite.
>
> **What changed from the original, and why (mirrors `.claude/agents/zeo-principal.md`'s
> own dated revision header, since both artifacts were corrected together):**
> the original's §4 gap summary called the Go native coordinator "not yet
> operative" — Master corrected this: it is accepted and running now (managed
> project plans, the Master seat, this fleet's Claude panes), and the real gap
> is narrower — Principal provisioning/discovery through that running surface,
> not whether it runs at all. §3 step 2's Codex framing is clarified as an
> observation about today's binding, not a restriction on a future one. §2's
> third bullet is reworded so "not how a real binding is seated" reads as a
> fact about the ritual being skipped, not about Claude Code being barred as a
> provider.

## 0 — What this note is, and is not

This note explains `.claude/agents/zeo-principal.md`: what it adds, what it
deliberately does not do, and the bounded procedure for using it **if and
when** an Operator decides to seat a Principal. **Nothing in this note
authorizes a seating.** It does not start, register, or simulate a Principal,
and it does not shortcut `roles/PRINCIPAL-SEATING-KIT.md`'s existing ritual.

## 1 — What `.claude/agents/zeo-principal.md` is

A house-form definition of the PRINCIPAL seat, matching the frontmatter and
body shape of the five files already in `.claude/agents/`
(`zeo-master.md`, `zeo-sparring.md`, `zeo-stream.md`,
`zeo-archaeology-master.md`, `zeo-fact-finder.md`), derived from
`roles/BOOT-PRINCIPAL.md` and `roles/PRINCIPAL-SEATING-KIT.md`. It exists so
the Principal role reads the same way every other seat does, and so a
Claude-Code-hosted session that needs to *understand* the Principal's
authority boundary — to brief one, to honor a Principal decision it is
executing under, or to reason about a past disposition — has a canonical,
house-shaped place to read that from, instead of reconstructing it from
`BOOT-PRINCIPAL.md`'s prose each time.

## 2 — What it is not

- **Not a launch.** Creating the file does not start, register, or simulate a
  Principal. The file's own opening section says so before anything else.
- **Not a new seating ritual.** The ritual is, and remains,
  `roles/PRINCIPAL-SEATING-KIT.md`'s six-section packet plus
  `roles/BOOT-PRINCIPAL.md`'s boot sequence. This note and the definition file
  change neither.
- **Not a grant of authority to whatever process loads it.** A bare Claude
  Code `Agent`-tool spawn of `zeo-principal` — with no packet, no
  Operator-confirmed handover, no ResumeReceipt — is not how a real binding
  is seated, regardless of which provider hosts it. That is a fact about the
  RITUAL being skipped, not about Claude Code being an unsanctioned provider:
  today's live binding happens to run on Codex, but a properly-handed-over
  binding on Claude Code would be equally real. Any spawn that has not gone
  through the ritual must treat itself as unseated until the Operator says
  otherwise — see the definition file's own first section.

## 3 — Procedure if an Operator decides to seat a Principal (unchanged from the kit; restated for clarity)

1. The project's Sparring (or Master, where no Sparring is seated) compiles a
   seating packet per `PRINCIPAL-SEATING-KIT.md`'s six sections (identity,
   durable-record anchors, ephemeral-layer reconstruction, blocked-decision
   register, authority boundaries, seating steps).
2. The Operator starts the runtime. Today's live binding happens to run on
   Codex, sessionless from every other seat — an observation about the
   current binding, not a rule confining a future one to that provider.
   Session, provider identity, and authority are three separate facts.
   `.claude/agents/zeo-principal.md` is documentation for this step, not the
   step itself.
3. The new binding reads the packet, `roles/BOOT-PRINCIPAL.md`, and — for
   house-form orientation — `.claude/agents/zeo-principal.md`.
4. It re-fetches every anchor the packet names; anchors orient, bytes rule.
5. It files a ResumeReceipt (envelope, fresh msg id) on the packet's PR/issue:
   binding identity, packet digest consumed, observations re-verified,
   discrepancies, queue position.
6. It works the blocked-decision register in order, one enveloped durable
   message per disposition.

## 4 — Named runtime support gaps (summary; full citations live in the definition file)

The full, file:line-cited enumeration lives in
`.claude/agents/zeo-principal.md`'s own "RUNTIME SUPPORT GAPS" section — not
duplicated here in full, to avoid the two copies drifting apart. Summary,
corrected against Master's read — the Go native runtime is operative now, not
"not yet operative"; the real gap is narrower:

1. **The old Python relay's `SeatKind` has no `"principal"` value**
   (`zero-employee` repo: `src/zero_employee/schemas/relay.py:10`,
   `src/zero_employee/relay.py:44-48`) and must not be read as authority over
   the running managed instances it predates — it only means that ONE
   registry cannot hold or discover a Principal.
2. **The actual open gap: Principal provisioning and discovery through the
   now-running Go managed runtime.** That runtime is accepted and operative,
   already running managed project plans, the Master seat, and this
   session's own Claude panes. It already declares `"principal"` a canonical
   seat type (`internal/organization/organization.go:23`) with
   admission/supervision code and tests naming a Principal endpoint
   (`internal/lifecycle/admission_effect.go:133`, `admission_test.go`,
   `supervision_test.go`) — but whether it currently provisions a Principal
   binding end-to-end and makes it discoverable the way it already does for
   Master is unverified by this stream and needs a direct check against the
   running instance, not another reading of source or test files.
3. **No console/grant-profile allocation found for Principal**, analogous to
   Master/Sparring's permission-mode posture.
4. **`BOOT-PRINCIPAL.md`'s own step-1 glob may already undercount** the live
   `projects/zero-employee/handover/` directory (a later-dated
   `PRINCIPAL-SEAT-HANDOVER-*.md` and three later-dated subdirectories exist
   alongside the `PRINCIPAL-SEAT-MEMORY-*.md` family the glob names) — which
   is exactly why the definition file orients from the handed-over packet
   itself, not from a directory scan.

## 5 — Scope note on this session's ownership

Authored under `runtime-principal-definition` (project `zero-employee`). Owns,
exclusively: `.claude/agents/zeo-principal.md`, this file, and the
`SUPERSEDED-BY` stub left at the original note's name. Did not edit
`roles/BOOT-PRINCIPAL.md`, `roles/PRINCIPAL-SEATING-KIT.md`, any other
`.claude/agents/*.md`, or anything under `internal/`, `cmd/`, `scripts/`, or a
`Makefile` — the last four paths do not exist in this stream's `work_repo`
(`rodriveracom/org-zeroemployeeorg`, this worktree); they are real in the
sibling `rodriveracom/zero-employee` (Go) repo, on different worktrees than
this stream's (`master-zeoruntime-repo1`), where the peer streams
`runtime-fleet-ci`, `runtime-native-worker`, and `runtime-seat-replacement`
operate under RULING-431's file-ownership boundary. No executable code was
added by this session; RULING-435's host-execution boundary was read and is
not implicated.
