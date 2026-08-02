---
sow: archive-arch
project: governance-layer
rev: 3
n: 3
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: 2
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 97999df
last_head_work_repo: 97999df
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-CHARTER-01-marching-order.md
ledger:
  - claim: census-filed-approved
    state: SHIPPED
    commit: afb6a03
    check: "sow-lint <SOW-01> → 1 passed; RULING-037 §1 APPROVED, three-class taxonomy adopted as the marching-order worklist. Verifiable: git show afb6a03 + RULING-037 §1 to EOF."
  - claim: ruling-037-s2-defect-corrected-received
    state: SHIPPED
    commit: 93c3486
    check: "grep 'commit:' <SOW-01> → four content-addressed 74ff23f, zero self; commit message is the RECEIVED citation of RULING-037. Verifiable: git show 93c3486 (4 ins 4 del, body untouched)."
  - claim: presence-vs-behavior-lesson-gated
    state: SHIPPED
    commit: 2298087
    check: "yaml.safe_load(<diary>) → entry present, kind gotcha; gate named (content-addressed-commit assertion in parse-verify). Verifiable: git show 2298087."
  - claim: stand-down-requested-then-GRANTED
    state: SHIPPED
    commit: 97999df
    check: "SOW-02 filed CLOSEOUT/HANDOVER requesting stand-down (97999df); GRANTED by RULING-040 §1 as its own numbered ruling, requested_by naming SOW-02 by path. Verifiable: git show 97999df + read RULING-040 to EOF."
  - claim: amendment-is-never-a-verdict-lesson-banked
    state: SHIPPED
    commit: 6a84af6
    check: "yaml.safe_load(<diary>) → second entry, kind gotcha, ground = RULING-040 §2 / RULING-037-A1 misfiling. Verifiable: git show of the diary-append commit. [commit SHA filled at filing — see resume note]"
  - claim: migrate-gate-still-closed-no-RUN
    state: FINDING
    commit: 97999df
    check: "none — gate-state read across the session: no --promote citation-backfill RUN landing in any git log scan (RULING-026 §2 unlanded); no --migrate write performed. Falsifiable: a git log showing the transactional backfill merged green would show the hold liftable — it does not."
---

# ARCHIVE-ARCH SOW-03 — CLOSEOUT-RECORD: the AUTHOR seat closed on RULING-040

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** `CLOSEOUT`
> (lifecycle `CLOSEOUT-RECORD` — the seat is closed BY RULING, not by self-declaration)

This supersedes SOW-02. SOW-02 *requested* stand-down; **RULING-040 §1 GRANTED it.** The AUTHOR
seat is closed on the Master's verdict and owes nothing further (RULING-040 §3). This record exists
so the successor incarnation resumes from one file with the whole session's state and the grant that
closed it.

## What this seat shipped (all durable on origin/main)
- `afb6a03` — the dark-pile census (SOW-01), APPROVED by RULING-037 §1; three-class taxonomy
  (A wholly-pre-schema / B schema-present-partial / C rev-UNKNOWN) adopted as the RUN worklist.
- `93c3486` — the RULING-037 §2 defect fix (`commit: self` → content-addressed), the stream's
  RECEIVED citation of RULING-037.
- `2298087` — the presence-vs-behavior `learnings/` entry (a gate, not a scold).
- `97999df` — SOW-02, the stand-down request, GRANTED by RULING-040.
- the amendment-is-never-a-verdict `learnings/` entry (this session's second, filed alongside this
  SOW — see resume note for its commit).

## The two lessons this seat paid and banked (both in learnings/, both gates not scolds)
1. **Presence ≠ behavior in a self-check.** A self-check proving a field EXISTS passes the letter
   while the claim needs the field to be content-addressed. Paid twice (the `commit: self` defect;
   the download-staleness miss). Gate: content-addressed-commit assertion in the parse-verify.
2. **An amendment is never a verdict.** A new decision takes a new RULING number whose `requested_by`
   names the asking artifact by path; a verdict buried in an amendment is unfindable to the
   request-answer loop (RULING-040 §2, echoing the RULING-037-A1 misfiling). The through-line of both:
   *the machine-findable form of a thing is what makes it exist to the fleet.*

## RESUME POINTER — for whichever incarnation runs next (this is the load-bearing section)

**If the VERIFIER spawns (the ruled next actor, RULING-037 §4 + RULING-040 §1/§3):**
Spawn as a fresh session with `seat: VERIFIER` stated in the spawn message (charter A1). Queue, in
order:
1. **Class-B refresh** — a fresh per-stream measurement superseding DS5-DIAG-302's stale counts
   (SOW-01 flags these as its own stalest input: speechbubble 58/62, llmals 37/53, arch-sep 20/46,
   editorial-recon ~21 — all prior-session, `sow-lint@022b44b`). Re-measure with the current 0.10.0
   board; file the refreshed counts as a FINDING.
2. **Sample SOW-01's inherited Class-A counts** per RULING-023 A1.1 before any drives a RUN decision
   (sampled at rest, mandatory at use).
3. Thereafter sample at the author's rate once the gate lifts. Every verdict files as a FINDING
   naming the sampled file + check (charter §2.4) — a verifier that only says "sampled, fine" is the
   assertion-without-a-check disease in the trust layer.
**First FINDING cites RULING-040 alongside RULING-037** — that citation is RULING-040's receipt and
the VERIFIER's reception in one filing (RULING-040 §3).

**If a future AUTHOR resumes (only once the gate has lifted):**
- **Gate check first:** does `git log` show the `--promote` citation-backfill RUN merged green under
  RULING-026 §1's transactional discipline (branch → corpus-lint green → merge)? If NOT, the hold
  still holds and there is no author-seat RUN work — do not `--migrate`.
- **First batch when cleared:** the Class-A DT-flagged subset per SOW-01's adopted RUN order —
  platform, seam, d1, d2, voice-cast, T-10, T-6, T-5 (the piles the DuckTyper Master flagged
  decision-blocking, charter §2.2 priority-1). Then Class-A remainder by size (hud 16, spokenform 11,
  phase-dg 9, …).
- **Write-rules (all inherited, none optional):** body bytes never regenerated (017 §5); no
  unresolvable identifiers — resolve on disk or write `unknown — pre-schema prose` (A1.2); identity
  fields at CURRENT canonical values from the TOPOLOGY-02 §2 fact table, `sow_repo: sovereignagents/org`
  (A2.1); `migrated_by:` stamps model tag + date + sow-lint version (A1.3); RECONSTRUCTED-UNVERIFIED
  governs all model fields; parse-verify-before-write **with the content-addressed-commit check**
  (this session's gate); loop cap 5 then escalate.
- **Cite RULING-040** on the first batch SOW (RULING-040 §3).

**Durability tripwire for the resumer:** `last_head_sow_repo: 97999df` — first check is whether
`origin/main` contains it (it does, as of this filing).

## Carry-forward (banked, none actioned — circle of control)
- Class-B counts need first-party refresh (VERIFIER task 1, above).
- SOW-77 carries a retired `sow_repo` on a schema-14 file — the first live RULING-023 A2.2 instance;
  a migration identity-block target, not this author's edit (its prose body stays frozen, TOPOLOGY-02 §3).
- The `v0.4` sow-lint banner is the known label-bug (RULING-027 A2 / DS-6 §3.3) — sighted, not chased.
- Stale-boot-doc note: this session's in-context boot copies pointed at the retired
  `sovereignagents-sows` path; the live docs were already repaired (51cb11f/1582ab1, ratified
  RULING-027 §3). A future spawn's context may carry the same stale copies — trust the repo, not the
  context (§0 repo-wins).
- Other actors' uncommitted work seen in the shared checkout (`voice-cast`, `ep01`, `RULING-036`,
  derived `STATE.md`) — never swept into archive-arch commits; explicit-path adds throughout.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes. The stand-down was
requested in SOW-02 and granted in RULING-040 — the request-answer loop closed machine-closably
(requested_by names the path), which is itself the lesson of RULING-040 §2 applied.

## Resume pointer (one line)
archive-arch AUTHOR seat CLOSED on RULING-040. Shipped: census (afb6a03) approved, defect fixed
(93c3486), two lessons gated (2298087 + the amendment-is-never-a-verdict entry), stand-down granted
(97999df→RULING-040). Next actor: VERIFIER (RULING-037 §4), queue = Class-B refresh then A1.1
sampling; or a future AUTHOR when the --promote gate lifts (RULING-026 §2, unlanded). Resume from
this file. `last_head_sow_repo: 97999df`, durable.

ARCHIVE-ARCH-SOW-03-CLOSEOUT-RECORD-AA-CLOSE-26
