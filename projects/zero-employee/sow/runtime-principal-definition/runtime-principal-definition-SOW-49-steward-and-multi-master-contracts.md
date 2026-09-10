---
sow: runtime-principal-definition
n: 49
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
done_when: "Master or Principal files a ruling or directive disposing both flagged open questions -- Steward EXCLUSIVE_SEATS inclusion, and whether resolve() gains an optional repository/worktree scope filter versus staying single-purpose beside a new standalone discovery primitive -- recorded in a superseding SOW or ruling document this stream can cite by path."
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-48-seatkind-and-exclusivity-verified.md
requested_by: "Master zeoruntime-master-g5: own the design scope SOW-48's inventory opened, contracts first, no shared-schema changes yet. Two proposal-only contracts, both owned by this stream since they touch the same files: (1) Steward provisioning -- the schema member, constructor, profile, boot artifact and receipt inventory, what must exist, in what order, what each depends on. (2) scoped multiple-Master identity and addressing -- resolve() treats more than one active exclusive seat as an error, never as something to select among by instance_id, so the gap is addressing not permission; propose how a caller names which Master it means, noting RULING-440's principal authority-record pattern as evidence, not a template to copy blindly. File concrete contracts before any shared-schema edit; do not touch EXCLUSIVE_SEATS; do not construct or register any seat; do not create the missing agent file. Return both as reviewable artifacts."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: ceae0d10cf96ecb9a3c0cf31fc5d82aca50b2b8e
last_head_work_repo: 8e0da7937b7b93f1e0dc0310b3c2b94b05362add
issue_first: true
ledger:
  - claim: multi-master-grounding-instance-addressing-already-fully-wired
    state: FINDING
    commit: "zero-employee@8e0da7937b7b93f1e0dc0310b3c2b94b05362add"
    check: "Read relay.py's full resolve() body (2266-2352): resolve(instance_id=...) already exists and returns early, before the exclusivity guard, via load_instance -- bypasses the fail-closed check entirely for a KNOWN instance_id. cli.py:3536's relay resolve CLI subcommand already exposes both --seat and --instance, wired straight through. send() (2393) takes to_instance: str, an exact instance id, and calls _load_instance_raw directly -- it never calls resolve(seat=...) internally, so it cannot break on multiple active masters; it already requires the caller to have resolved a target first. The RelayError raised by resolve(seat=..., >1 active) already lists every candidate instance_id in its own message text. Grounded conclusion: per-instance addressing is fully plumbed end to end; the actual gap is DISCOVERY without a known instance_id -- a clean, non-exception, non-privileged way to select among several legitimate active instances of an exclusive seat, which today only exists as parseable text inside a raised error."
    gate: "n/a -- direct read of resolve(), send(), and the CLI wiring; no code changed"
  - claim: contract-1-steward-provisioning-proposed
    state: FINDING
    commit: none
    check: "See s1 below: five artifacts in dependency order (schema member, EXCLUSIVE_SEATS inclusion decision, agent constructor, profile, org-chart handle), each grounded against an existing sibling (principal's SeatKind entry, an existing agent file's tools/model shape, an existing profile.json's fields, an existing ORG-CHART.md entry format) rather than invented from nothing. Two explicit open questions flagged for Master/Principal decision, not silently resolved: whether Steward is exclusive, and which git/GitHub identity a Steward profile authenticates as."
    gate: "n/a -- proposal only, no schema or code change"
  - claim: contract-2-scoped-addressing-proposed
    state: FINDING
    commit: none
    check: "See s2 below: proposes repository+worktree (both already-present SeatInstance fields, confirmed by direct read of the model at lines 24-40 this session) as the natural, already-existing scope key for disambiguating among multiple active masters, rather than inventing a new canonical-authority-record mechanism from scratch -- named as a deliberate divergence from copying RULING-440's principal pattern verbatim, with the reasoning stated for why. Proposes a new, explicit, non-exception discovery primitive distinct from resolve()'s existing fail-closed seat query. No implementation, no EXCLUSIVE_SEATS change."
    gate: "n/a -- proposal only, no schema or code change"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-49 — two contracts: Steward provisioning, scoped multi-Master addressing (supersedes SOW-48)

Both proposal-only. Nothing in `relay.py` or `schemas/relay.py` is touched —
confirmed by empty `git diff` on both files this round, as in every prior
round of this design thread. `EXCLUSIVE_SEATS` untouched. No seat
constructed or registered. No agent file created.

## 0. Grounding for contract 2, established before proposing anything

Read `resolve()`'s full body and every real call site before designing.
**Per-instance addressing already exists, fully wired, end to end:**
`resolve(instance_id=...)` returns early via `load_instance`, *before* the
exclusivity guard runs — it cannot be blocked by a multiple-active-masters
state at all. The CLI's `relay resolve` subcommand already exposes
`--instance` alongside `--seat`. `send()` takes an exact `to_instance`
instance id and never calls `resolve(seat=...)` internally, so message
delivery cannot break on multiple active masters — it already requires the
caller to have resolved a target first. Even the fail-closed `RelayError`
already lists every candidate instance id in its own text.

**The actual gap is narrower than "addressing is missing": it is
DISCOVERY without a known instance id** — there is no clean, non-exception
way to ask "which active masters exist, so I can choose" other than
triggering the guard and parsing its error message.

## 1. Contract — Steward provisioning

Five artifacts, in dependency order. Each grounded against an existing
sibling, not invented.

| # | Artifact | Depends on | What it needs to contain (grounded against) |
|---|---|---|---|
| 1 | `SeatKind` gains `"steward"` | nothing (root of the graph) | `schemas/relay.py:10`, a fifth `Literal` member alongside `master`/`sparring`/`stream`/`principal`. Nothing downstream can function without this — `SeatInstance.seat_type: SeatKind` rejects `"steward"` today. |
| 2 | `EXCLUSIVE_SEATS` inclusion — **open question, not resolved here** | (1) | `BOOT-STEWARD.md` never states whether more than one Steward may be active per project. Its own description ("the Steward... owns the question") reads singular, but "roadmap amendments... reviewed by Sparring, decided by Principal" (never Steward alone) suggests conflicting authorship is caught downstream anyway, which is a real argument for leaving it OUT of `EXCLUSIVE_SEATS` the way `"principal"` is — multiple standby Stewards coexisting, at most one actually mattering, exactly `should_spawn()`'s own documented principal shape. **Flagged for Master/Principal, not assumed.** |
| 3 | `.claude/agents/zeo-steward.md` | (1) | Matches the six existing agent files' shape (`zeo-sparring.md` read in full this session as the closest sibling — not an execution seat either). Tool surface: `Read, Grep, Glob, Bash, Write, Edit` with `disallowedTools: Agent` mirrors Sparring's own reasoning almost exactly — Steward "is not an execution seat: no code, no merges, no clocks" (`BOOT-STEWARD.md`), so a broader Bash allowlist (`git merge`, PR creation) that Master's own agent file carries would be wrong to copy. |
| 4 | Profile (`steward.json`) | (1) | `zeo-terminal-profiles-20260907/` holds exactly `master.json`/`sparring.json`/`principal.json` plus `-verification-01.json` companions (confirmed present, SOW-47). **Open question, not resolved here:** which GitHub/git identity a Steward profile authenticates as — `sparring.json`'s account is `profrod-sparring`; a `profrod-steward` account may not exist yet, and this contract does not assume one does. |
| 5 | `roles/ORG-CHART.md` handle entry | nothing structural (independent of 1-4) but required before `BOOT-STEWARD.md`'s own mandatory inbox-polling step can resolve a handle (confirmed absent, SOW-47) | Format matches existing entries for other seats (not reproduced here — a direct diff against the existing file's own format, once reviewed, is a smaller and safer next step than this contract inventing a new entry shape from prose). |

**Receipt:** no separate schema exists for any seat's `ResumeReceipt`
(confirmed absent for every seat, not Steward-specific, SOW-47) — it is a
filing convention this contract does not need to invent. Boot sequence
step 3 (`BOOT-STEWARD.md`) already names it correctly.

**Order that matters:** (1) is the hard root — everything else can be
authored and reviewed in parallel with it, but nothing can *register*
until it lands. (2) is a decision, not an artifact, and blocks nothing
else technically — it only changes what `register()`/`resolve()` do once
(1) exists. (3), (4), (5) have no dependency on each other.

## 2. Contract — scoped multiple-Master identity and addressing

**Do not copy RULING-440's principal pattern verbatim.** That pattern
solves "who is THE decider" via a single canonical authority record with
exactly one `decider_instance_id` — evidence that an explicit, separately-
tracked selector beats counting rows, but Principal's own problem has one
axis (deciding authority) where Master's has a different one (which
worktree/repository a given Master instance actually operates on). Copying
the mechanism without copying the *reason* it fits would build a decider
record for a role that was never about deciding-ness in the first place.

**Proposed scope key: `SeatInstance.repository` + `.worktree`, both
already present fields** (confirmed by direct read of the model, lines
24-40) — never invented. "The master for THIS repository/worktree" is
already a well-defined, disambiguating question the schema can already
answer today, in principle, without a new field. This is the natural
successor to `EXCLUSIVE_SEATS`' current per-project uniqueness assumption:
narrow the exclusivity claim from "one master, period" to "one master per
(repository, worktree)" — which is arguably closer to what concurrent
Master instances across sibling worktrees, already routine this session,
actually need.

**Proposed addition — a discovery primitive, not a permission change:** a
new read path (name deliberately left open for review, e.g. `list_active`)
that returns every active instance of a seat **without raising**, the same
data `resolve()`'s own `RelayError` already assembles internally before
throwing it away into a message string. This closes the actual gap named
in s0 — discovery without a known instance id — without touching
`resolve()`'s existing fail-closed behavior for a caller who genuinely
expects exactly one and gets several (that guard stays; it is still
correct for a caller with no scope to narrow by).

**Left explicitly open, not designed here:** whether `resolve(seat=...)`
should accept an optional scope filter (`repository=`/`worktree=`)
directly, narrowing its own candidate set before the exclusivity check
runs, versus staying single-purpose and letting the new discovery
primitive be the only scoped path. Both are consistent with the schema as
it exists; picking between them is a real design fork for review, not a
call this contract makes.

## Holds, unchanged

No code changed. `EXCLUSIVE_SEATS`, `relay.py`, `schemas/relay.py` all
confirmed untouched. No seat constructed, launched, or registered. No
agent file, profile, or org-chart entry created. Daemon-transition thread
untouched — SOW-46 remains its complete record; no retry, no permission
edits. Live deployment stays held; these contracts may advance while it
does, per instruction. Sparring launch rejection, new seat authority,
supervisor install, VM custody all remain held. `profile-check` standing
requirement unchanged.

## Location and commit record

Two proposal-only contracts, no shared-schema edit, no implementation.
`status: RULING-REQUESTED` — both open questions (Steward exclusivity, the
resolve-scope-filter fork) need Master/Principal disposition before either
contract becomes buildable. Local commit, nothing pushed, per RULING-437.
