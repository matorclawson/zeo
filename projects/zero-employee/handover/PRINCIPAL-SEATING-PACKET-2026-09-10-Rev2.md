# PRINCIPAL SEATING PACKET — zero-employee — 2026-09-10 (Rev 2)

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

> Compiled by `runtime-principal-definition`, item 4 of Principal continuation
> `msg_6c0f2683`, per `roles/PRINCIPAL-SEATING-KIT.md`'s six-section schema.
>
> **Supersedes** `PRINCIPAL-SEATING-PACKET-2026-09-10.md` (Rev 1, already
> consumed by Principal — corrections land as this new file per CLAUDE.md
> §5, not an in-place edit; Rev 1's own bytes are preserved by git history
> at `org@d07e1c0982827800746d2ed969e925278dde1091` and now carry a
> `SUPERSEDED-BY` stub at their path). **The one correction from Rev 1
> (Principal `msg_d374e904`):** item 4 of §4's register suggested a party
> "whose classifier permits" a refused TCC query perform it instead — the
> standing prohibited bypass, removed below; the underlying gap it named
> is answered, not merely rephrased, by the companion grant profile Rev2
> (which cites the real, already-held receipt: `SystemPolicyAllFiles`
> granted at cdhash `47dd89aee11ee283fba9cd6f2f1ae3dc06775e57`,
> ad-hoc-signed `zeo-35b7d99`, no TeamID, no stable successor inheritance).
> **The law of the kit applies: this packet COMPILES and EQUIPS; it does not
> DECIDE.** It reconstructs the ephemeral layer and points at the durable
> one. It resolves nothing in §4's register. Shape modeled on
> `runtime-master-delivery-SOW-05` (`org@c87f0f29`) as a reference for
> density and precision, not copied for content — that document checkpoints
> a Master seat; this one seats a Principal, and the sections differ
> accordingly, per the kit's own schema rather than the Master doc's shape.
> **This packet must be sufficient alone**: a successor holding only this
> file and repo access should reconstitute the authority boundary and the
> open decisions without any conversational context from this session.

## 1 — Identity

- **Project:** `zero-employee`.
- **Org repo (sow_repo):** `rodriveracom/org-zeroemployeeorg`, canonical
  checkout `/Users/rodbot/code/zeroemployeeorg/org`; this packet's own
  worktree is `master-zeoruntime-repo1` (branch `master/zeoruntime-repo1`).
- **Work repo:** `rodriveracom/zero-employee` (the Go/Python ZEO tool itself),
  canonical checkout `/Users/rodbot/code/zeroemployeeorg/zero-employee`;
  active worktree this session `master-zeoruntime-repo2`
  (branch `master/zeoruntime-repo2`).
- **Seat being filled:** PRINCIPAL, project-scoped, per
  `roles/BOOT-PRINCIPAL.md`.
- **Compiling seat:** this stream (`runtime-principal-definition`), acting
  under Master `zeoruntime-master-g5`'s coordination, per Principal's own
  item-4 commission (`msg_6c0f2683`) — the kit's "Master where no Sparring is
  seated" clause; no zero-employee-scoped Sparring compiled this round.
- **Sender-vs-durable rule:** per `authoring/message-envelope-SKILL.md` — a
  decision exists only when filed as a durable artifact (ruling, SOW, org
  issue/PR comment) in the fleet envelope. A message id alone
  (`msg_xxxxxxxx`) is a pointer into a channel this packet's reader may not
  be able to reach; where this packet cites one, it also restates the
  substance inline so the citation is not load-bearing on its own.

## 2 — Durable-record anchors (re-fetch on boot; anchors orient, bytes rule)

- **Governance docs (read-only sources for this seat):** `roles/BOOT-PRINCIPAL.md`
  (6,329 bytes as of this session), `roles/PRINCIPAL-SEATING-KIT.md`
  (4,273 bytes), both in the org repo, unedited by this stream.
- **Org repo head at compile time:** `076afc1ef99e9e667cb069d2e8bd55446d333905`
  on `master/zeoruntime-repo1` — read live via `git rev-parse HEAD` this
  session, NOT recalled from memory (CLAUDE.md §15, shared-main freshness).
  **Re-fetch this on your own boot** — this is a busy, multi-stream trunk and
  the head will have moved.
- **Work repo heads:** relayed, not independently re-derivable by this
  stream (`git` refused against that worktree from this stream's sandbox,
  `zeo: seatprofile.action_directory_unassigned`, reproduced twice this
  chain — SOW-2 §2 point 5, this packet's own compile attempt). Per
  `runtime-master-delivery-SOW-05` (`org@c87f0f29`, itself read live by
  Master): work_repo origin `2b9253459077738372b178535dfadecbf2ef00e5`
  (last isolated-gate GREEN); work_repo local
  `97463ec7eb3de0bc507d8e90e8fca7f522ca78ad`, four unpushed commits held
  under RULING-437's push halt. **A successor MUST re-read these live**,
  not trust this packet's copy — they are stated here only as the anchor
  this packet was compiled against.
- **Standing rulings currently governing this seat and its surroundings**
  (read to EOF by this stream, not merely cited): RULING-431 (concurrent
  file-ownership boundary, derived from live footprint, not asserted in
  advance), RULING-435 (no destructive host commands, no host test
  execution), RULING-436 (isolation claims are proven by enumerating
  channels, never by listing implemented properties), RULING-437 (no stream
  pushes the work repo; validation and publication are separate acts;
  `.husky/pre-push` runs 1,191 host tests and must never be triggered by a
  stream push again), RULING-362 (per-seat GitHub/SSH identity is the
  standing mechanism, confirmed live in the companion grant profile — read as
  identity evidence, not as a complete authority grant, per Rev2's own
  correction),
  RULING-371 (multiple active seat instances are valid; identity and scope,
  not seat type, govern exclusivity — does NOT license a second deciding
  Principal for one project).
- **SOW-53** is pushed on the Principal report branch at full SHA
  `45ff470c7d66f719bc47b08d8b67a4acec3aec7e` (resolved from the short form
  `45ff470c` this stream was given, per CLAUDE.md §15 — a short hash is not a
  binding). It carries the packet corrections and the relay-provisioning
  disposition this packet and its companion SOW-5 build against.
- **Companion artifacts from this same compile:**
  `projects/zero-employee/handover/PRINCIPAL-GRANT-PROFILE-2026-09-10.md`
  (what the live binding actually holds, mechanism-checkable) and
  `.claude/agents/zeo-principal.md` (the house-form seat definition, commit
  `b17349f79e01854eed2a2f34590ef84f4fcb26fe`, accepted by Principal at
  `msg_2e8353c3-5483-4921-928f-4aaf203085df`).
- **Live scopes as of this compile** (per SOW-05, relayed): `runtime-seat-replacement`
  (critical path), `runtime-native-worker`, `runtime-test-safety-guard` (the
  RULING-437 publisher), `runtime-replacement-design-review`,
  `runtime-native-design-review`, `runtime-unattended-bridge` (newly
  commissioned, item 5, owns the unattended-bridge unit — NOT this stream's
  scope; `lifecycle/codex.go` is a file both this seat's successor-transport
  work and that stream may reach for, boundary not yet negotiated — see §4).

## 3 — Ephemeral-layer reconstruction (explicitly labeled; UNVERIFIED marked as UNVERIFIED)

- **Demonstrated review standard:** the live Principal binding has, this
  session, corrected two of this stream's own filings on structural grounds
  (an unquoted YAML scalar that broke parsing despite passing a fence-count
  check; a false "not yet operative" characterization of the Go native
  coordinator) and independently re-verified this stream's fix rather than
  trusting its report (PyYAML 6.0.3 parse, all three import targets,
  matched sha256). **Pattern: verify before accepting; do not take a
  stream's own re-check as sufficient.**
- **In-flight intentions (relayed, UNVERIFIED beyond the citation given):**
  isolated-gate validation for the work repo's pending commits; the
  receipt-gated publisher build (owned by `runtime-test-safety-guard`); a
  daemon-transition rehearsal explicitly HELD pending a decoy-pane
  reattachment test landing in Phase C (SOW-05 §5) — **no live transition
  may proceed** until that lands, and this is a hard, standing block, not a
  preference.
- **Program state (relayed, cited):** nine rulings filed this session
  (429–437, per SOW-05's own ledger); org and work-repo heads as in §2.
  **UNVERIFIED by this stream:** the specific accepted Go build/commit and
  "31 Claude panes" figure Master cited for the native coordinator being
  operative — this stream could not independently git-verify it (sandbox
  boundary) and recorded it as Master's authority, not its own measurement,
  in this chain's SOW-2 §2 point 5. A successor should re-verify directly if
  it becomes load-bearing for a decision.

## 4 — Blocked-decision register (parked; NOT decided here)

| # | Decision | Held by | Object | Advisory on record |
|---|---|---|---|---|
| 1 | Whether/how to close GAP 1 (Python relay's `SeatKind` excludes `"principal"`) | Master/Sparring | `zero_employee/schemas/relay.py:10`, `relay.py:44-48` | Widen the Literal + alias table; decide `EXCLUSIVE_SEATS` membership and default `WriteAuthority` — not decided, per the original definition SOW |
| 2 | GAP 2 has a concrete disposition now (Principal `msg_611a9d1b`): implement `principal`/`zeo-principal` as a first-class SeatKind in the EXISTING Python relay (no new root), exclusive per-project, `write_authority` defaulting to `none` (standby), with the current Codex binding bound in explicitly BEFORE any code path trusts an absent registry row as vacancy. **File-ordering queue, binding on any successor:** `src/zero_employee/relay.py` is held by `runtime-seat-replacement` (mid-edit); `runtime-principal-definition` is SECOND; `runtime-unattended-bridge` is THIRD. Master owns the release sequencing — do not touch the file out of turn. | Master (sequencing + final ruling); this stream (the SECOND-in-queue implementation) | `src/zero_employee/relay.py`, `src/zero_employee/schemas/relay.py` | Full design spec: `projects/zero-employee/design/runtime-principal-definition-DESIGN-02-relay-principal-provisioning.md` |
| 3 | Whether a Claude successor's own scoped seat authority (never an automatic copy of Codex's `--yolo`/approval-policy flags — different provider surfaces) needs a distinct grant-profile allocation | Operator/Master | none yet — no such file found | Root's existing Codex posture is Operator-authorized and stands; this is about the SUCCESSOR's own grant, not a new checkpoint on root's |
| 4 | ~~The TCC-grant attribution gap~~ — **RESOLVED, not blocked.** ESTABLISHED: the grant (`kTCCServiceSystemPolicyAllFiles`, 2026-09-10 02:25:14 UTC) carries `CodeReq: cdhash H"47dd89aee11ee283fba9cd6f2f1ae3dc06775e57"`; the before-grant signature is `a.out`, ad-hoc/linker-signed, TeamIdentifier not set. NOT ESTABLISHED: any behaviorally proven successor inheritance (a rebuild gets a new cdhash and starts from zero). Read inline from `projects/zero-employee/recon/runtime-macos-consent-20260910-v2/grant-events.json` (Principal report branch, SOW-47), not from a fresh query. Rev 1's suggestion that another party's classifier run the refused query is struck as the standing prohibited bypass. | — (resolved) | grant profile Rev2 | Nothing further owed here; the open item is GAP-2-shaped (relay/coordinator provisioning), not TCC attribution |
| 5 | The successor-transport validation fork (full reasoning in the companion DESIGN doc) — who may safely execute a live rehearsal against real transport, and under what guard | Master (per Principal's own instruction: "if you cannot validate transport without briefly instantiating a second authority, do NOT do it: file that as the design fork") | `internal/lifecycle/codex.go`'s `Start`/`Allocate`/`Inject` | This stream performed no live resume/turn RPC against any thread and recommends none be performed without either a BOUND TUI ADAPTER check or a DELIBERATE OWNER HANDOFF record in place first |
| 6 | `lifecycle/codex.go` shared-file boundary with `runtime-unattended-bridge` | Master (per RULING-431, derived from live footprint, escalated for agreement) | `internal/lifecycle/codex.go` | Not yet negotiated; this stream has made no edit to that file and proposes none without that negotiation |

**Nothing on this register is decided by this packet.** Work not requiring a
Principal decision continues independently of it.

## 5 — Authority boundaries (the BOOT-PRINCIPAL model, restated)

Precedence: **Operator > (facts: Sparring's verified bytes; judgment:
Principal's decision) > Master execution.** Principal decides scope, packet
release and closure, design-fork resolution, incident disposition, and unit
progression; never rules against reachable bytes (that is Sparring's lane);
never executes, merges, or pushes; never invents or addresses an invented
seat; every decision exists only when filed durably (§1's sender-vs-durable
rule). **Exactly one live deciding Principal binding per project, always** —
this packet's own §4 item 5 exists precisely because closing GAP 1/2 or
validating transport could, if done carelessly, create a second one; that
outcome is named in `.claude/agents/zeo-principal.md` as the one thing "no
amount of validation value buys back," and this packet does not relax that.

## 6 — Seating steps (per the kit, restated for this compile)

1. **Operator starts the runtime.** Today's live binding runs on Codex
   (thread `01a088b7-67bf-7333-836c-de53dae8295b`, per the companion grant
   profile) — an observation about the current binding, not a restriction on
   a future one (`.claude/agents/zeo-principal.md`'s own framing).
2. **The new binding reads this packet, `roles/BOOT-PRINCIPAL.md`, and**
   (for house-form orientation) **`.claude/agents/zeo-principal.md`**, plus
   the companion grant profile for what is actually held today.
3. **Re-fetches every anchor in §2** — heads, rulings, live scopes — live,
   not from this packet's copy.
4. **Files a ResumeReceipt** (envelope, fresh msg id) naming: binding
   identity, this packet's digest consumed, which anchors were re-verified
   and what (if anything) had moved, and its position in §4's register.
5. **Works §4's register in order**, one enveloped durable message per
   disposition, never resolving more than one item per message, per the
   kit's general practice.

**Orientation-interval measurement (native-handover dogfood, per the kit):**
this packet's compile-to-availability interval is the time between this
file's `created` timestamp and its commit landing on `origin` — the SOW
filed alongside it records the exact commit and push confirmation.
