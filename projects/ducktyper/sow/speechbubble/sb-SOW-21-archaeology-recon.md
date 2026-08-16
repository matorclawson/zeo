---
sow: sb
project: ducktyper
n: 21
rev: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 20
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: 25a1ef2e040e9d31070c1e0eaabea6363bf2d725
last_head_work_repo: 65e5f31e1a65e7592a7cf8285d1a5a57347e1a33
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble' projects/ducktyper/sow/speechbubble/sb-SOW-20-untracked-source-reclaim-directive.md -> hit (proves sb-SOW-20 targets a different worktree/branch than sb-SOW-13..19's sovereignagents-sb / feat/sb-bubble-motion)"
---

# sb (speechbubble dir) — chain archaeology RECON (RULING-241)

**66 files, birth order established by `git log --diff-filter=A --follow --format='%h %ct'` PER
FILE**, not a bare dir-level log (which returns only `9ea53bc` 2026-08-02, a pure rename/restructure
commit, zero content diff — the exact trap the archaeology charter warns about). True order,
grouped by the bulk-import commit `2995b5d` ("adding all the sows that were before there",
2026-06-16) that back-filled pre-existing history, then real single-commit adds thereafter:

1. Bulk-imported same instant (`2995b5d`, 2026-06-16): `SOW-phase-br-bubble-redesign-Rev-{A-DRAFT,
   B..Z}.md`, `SOW-phase-fx-side-tail-finish-Rev-A.md`, `CUT-B-side-tail-aim-handup.md`,
   `reply-to-RevB-four-amendments.md` (alphabetic letter order is the only available ordering signal
   inside this group).
2. `SOW-phase-br-bubble-redesign-Rev-{AC..AO}.md` — real, separately-timestamped commits,
   2026-06-16 → 2026-06-21 (`70d4959` → `6febfab`).
3. `SOW-phase-br-shout-anticlash.md` (`c00da76`, 2026-06-23) → `SB5-01..05` (2026-06-23 → 06-25) →
   `SB5-06` (`10b3292`, 2026-07-02) → `SB5-07/08` (2026-07-06) → `SB5-09` (2026-07-07) →
   `SB5-10/11/12` (2026-07-08). `BR-AK-scope-addendum.md` sits at `2026-06-20`, right after Rev-AK.
4. `sb-SOW-13..20` — the schema-era chain, `2026-07-15` → `2026-08-01`.

**N=66 is what I read.** All 66 files were read to EOF, oldest-first per the order above. Nothing
truncated.

## §0. GENRE + IDENTITY (RULING-098 / this program's shared-dir trap)

This directory holds **three overlapping logical identities**, not one:

- **(1) The "BR" phase (Rev A-DRAFT → Rev AO, 41 files):** pre-schema, no frontmatter, genre =
  work-state SOW (RULING-098) — the speech-bubble organic-redesign build, `SpeechBubble.tsx` /
  `organicBubbleGeometry.ts`. Owner-of-record self-identifies as "Phase FX (BR track)."
- **(2) "SB5" / "SB" (`SOW-phase-br-shout-anticlash.md`, `SB5-01..12`, then schema-era
  `sb-SOW-13..19`, 21 files):** the SAME logical stream as (1), continuing under a renamed prefix —
  confirmed by `SB5-06`'s own §3 ("What is DONE and PROVEN") citing the BR-track commits it
  inherits, e.g. "Foundation merged. `feat/br-bubble-redesign @ 2e0ce354` → `feat/54-arxiv`"
  (`SB5-06-SOW-HANDOVER-unified-bubble-primitive.md:113-115`) and by `sb-SOW-13`'s charter citing
  "SB5-12's certification is not reopened" (`sb-SOW-13-motion-recon-charter.md:44`). The TRUE `sow:`
  field, first declared at `sb-SOW-13-motion-recon-charter.md:3`, is **`sb`** — confirmed live by
  `zeo --locate sb`, which resolves this exact directory and reports `sow: field  sb`.
- **(3) `sb-SOW-20-untracked-source-reclaim-directive.md` — a DIFFERENT stream misfiled here.**
  Its own frontmatter names `work_repo: ducktyper`, `work_worktree:
  .../sovereignagents-spoken-bubble` (NOT `sovereignagents-sb`), `branch: feat/spoken-bubble` (NOT
  `feat/sb-bubble-motion`) (`sb-SOW-20...md:14-16`), and its body is entirely about
  `RULING-087`/`RULING-092`/`RULING-093`/`RULING-094` (`sb-SOW-20...md:39-90`) — none of which
  appear anywhere in `sb-SOW-13..19`. It was **"Filed BY the ducktyper/GOVERNANCE Master INTO this
  stream's chain, not authored by the sb seat"** (`sb-SOW-20...md:34`). Its `rev: t` / `supersedes: s`
  fields are non-numeric (`sb-SOW-20...md:4,9`) — inconsistent with every other `sb-SOW-*`'s
  numeric `rev`/`supersedes`. **This looks like a cross-stream misfile: "sb" is ambiguous between
  "speechbubble" (this dir's true identity) and "spoken-bubble" (a different feature/worktree/
  ruling-surface), and a governance directive for the latter landed in the former's chain.** No
  `sb-SOW-21` from the actual `sb`/speechbubble seat exists responding to it — `zeo --locate sb`
  confirms `latest sb-SOW-20-untracked-source-reclaim-directive.md`, `n:20`. I record this as a
  finding; I do not resolve which chain sb-SOW-20 belongs in — that is Master's disambiguation call.

Filing under `sb` (the `-`-normalized, zeo-confirmed id) per the mismatch-recording rule. The dir
name (`speechbubble`) does not match the `sow:` field (`sb`); the dir is never renamed by this
recon.

## §3a. THE DoD, AS FIRST STATED vs WHAT THE LAST REV CLAIMS

**First stated** (`SOW-phase-br-bubble-redesign-Rev-A-DRAFT.md:1-12`): a proposal — "our speech
bubble is a rounded rectangle. We want the hand-drawn, organic, multi-type balloon vocabulary of
Comic Chat" — gated on a master ruling on cross-format ownership; explicitly "not yet a working
contract."

**Redefined mid-chain** (`SB5-06-SOW-HANDOVER-unified-bubble-primitive.md:1-9`, 2026-07-02): "the
recurring tail breakage is the evidence that the spot-fix era is over" — collapse the renderer into
ONE parameterized primitive (body+tail as a single seamless closed path).

**Declared met** (`SB5-12-SOW-CERTIFICATION-the-bubble-is-single.md:92-99`, §8): "The fixed path is
the only path. The bubble is single," with a request to merge (`SB5-12...md:76-79`).

**Redefined again, one week later, under a ruling** (`sb-SOW-13-motion-recon-charter.md:34-46`,
§0): RULING-009 restates the DoD as "the organic bubble contract — contour + attached aimed tail +
text fit — holds at EVERY FRAME of a rendered episode, judged by operator eyes on frames pulled
from the mp4," triggered because SB5-12's still-only certification missed two live defects. The
charter states explicitly: "SB5-12's certification is not reopened — it measured frames honestly;
the defect lives in time, and time is now in the bar."

**What the LAST rev in the true `sb` chain claims** (`sb-SOW-19-freshen-gate-green-and-corrections.md`
§9, lines 139-149): the DoD is **NOT met**. Two fixes (word-aware wrap "A"; tail-base-to-reach ratio
"B") are designed and ratified but **zero bytes built** — SB is `HELD`, blocked on an external
merge trigger that never fires within this chain (§3e). The motion-cert measurement instrument
shipped (`dd7543d1`); the actual geometry fixes did not.

`sb-SOW-20` (the last file by birth order, `2026-08-01`) does not address this DoD at all — it is
the misfiled directive from §0(3).

## §3b. IDEAS RAISED THEN DROPPED (last appearance → vanish point → why, where stated)

1. **BR-05 multi-bubble routing channels.** Raised `SOW-phase-br-bubble-redesign-Rev-A-DRAFT.md:87-88`
   ("Deferred unless/until a fixture needs it"), carried verbatim through every Rev A→AO revision
   (e.g. `Rev-K.md:150` "BR-05 multi-bubble routing channels (optional/later)"). Absent from every
   post-AO doc: `grep -l "routing channel" SB5-*.md sb-SOW-*.md` → no hits. Last appearance
   `Rev-AO.md` (implicitly, via its unchanged §6 build-order carry which still lists BR-05); never
   mentioned again after the SB5 rename. No stated reason — it simply falls out of scope when the
   "unified primitive" reframing (SB5-06) replaces the whole BR-01..BR-05 build-order with its own
   7-step sequence, which never re-lists BR-05.
2. **`sa-probe-harness` (BR-T) as FX's own tool.** Built and shipped
   (`SOW-phase-br-bubble-redesign-Rev-E.md:93-131`), then its pixel-measurement deliverable is
   explicitly handed off mid-chain: "the *pinned-number* deliverable is reassigned to RQ... BR-T the
   tool stays shipped and useful" (`Rev-E.md:129-131`, §5). `grep -l "Phase RQ" SB5-*.md sb-SOW-*.md`
   → no hits after Rev E/F — Phase RQ is never mentioned again in this chain; whether it was ever
   built is outside this dir.
3. **CUT 2 / 921 beat-08 (ceiling-clamped shout overlapping the character).** Raised
   `SB5-02-SOW-shout-gap-redx-padding-disproven.md:72-77` ("recommend scoping as its own phase");
   carried as "KNOWN-DEFERRED" through `SB5-06...md:158-161`, `SB5-09...md:146-147`,
   `SB5-12-SOW-CERTIFICATION-the-bubble-is-single.md:60-62` (§4, stated explicitly: "Beat-08 / CUT
   2: UNRESOLVED by this phase... CUT 2 remains chartered; nothing absorbed, nothing claimed"),
   then queued fifth-in-line behind Fix A/A2/B in `sb-SOW-16-status-durable-held-on-arch-sep.md:87-101`
   (§4 item 5) and still unopened at the chain's last working rev
   (`sb-SOW-19-freshen-gate-green-and-corrections.md:100-104`, §S4). Never dropped by ruling — just
   perpetually last-in-queue behind a queue that never opens (§3e).
4. **The eslint node-globals `.mjs` glob / `lint:ci scripts/` gap fix.** Diagnosed and proposed
   `sb-SOW-15-instrument-shipped-holding-for-arch-sep.md:86-106` (§3), routed to "the ARCH-SEP
   friction-fix batch" and reconfirmed sequenced there in `sb-SOW-16...md:105-109` (§5) and
   `sb-SOW-17...md:117-119` (§5). Still "routed... may be absorbed by the repo split itself" at the
   chain's last rev (`sb-SOW-19...md:135`, §S8) — never landed, because the ARCH-SEP chain it was
   routed to is itself stalled (this session's independent finding, arch-sep-SOW-53; see §3e).
5. **Platform `.env` 4 duplicate keys wart.** Found `sb-SOW-13-motion-recon-charter.md:106-112`
   (§5), carried as "reported, outside SB's lane, undisposed" through
   `sb-SOW-16...md:112-113`, `sb-SOW-17...md:120`, `sb-SOW-19...md:136` — never disposed within
   this chain.

## §3c. CLAIMS ASSERTED WITHOUT A CHECK

- **`SB5-12-SOW-CERTIFICATION-the-bubble-is-single.md:55-56`** (§3): "Operator green given by
  executing the gated endgame" — a SHIPPED/certified-complete claim backed by "a block was run,"
  not an attached, eyes-on-frames verdict. This is named and retracted one rev-cycle later, in the
  SAME chain, by its own author: **`sb-SOW-14-motion-diagnosis-two-static-mechanisms.md:121-133`**
  (§4, "SB OWNS THE FAILURE CHAIN"): "SB inferred the operator's green from a procedural act... That
  is a derived signal (a block was run) treated as ground (an eye verdict) — the exact substitution
  this org's doctrine exists to forbid." The same section (`sb-SOW-14...md:122-124`) further states
  the lens defect ("02-inline-sum-02.png shows the same off-canvas lens") was **visibly present in
  the SB5-12 certification stills themselves** when SB5-12 wrote "925 resolves the §4.1 symptom" —
  a certified-complete claim contradicted by the evidence used to certify it.
- **`sb-SOW-14...md:26-38`** (§1) similarly retracts RULING-009's own charter-cause ("the spline
  recomputes per-frame from mid-tween inputs") as falsified by contact-sheet evidence — a hypothesis
  asserted as the diagnosis before being checked; this one WAS checked before being built against
  (the recon gate held), so it is a correctly-caught unverified claim, not a shipped defect.

## §3d. OPEN QUESTIONS ANSWERED IN PROSE (question line → answering line)

- **Q (`sb-SOW-18-ghost-ruling-057-escalation.md:77-87`, §S3):** "Does 057 exist off this host...
  If LOST: does it take the 012 disposition — a tombstone... AND a re-mint of the pathspec
  discipline under a live NNN?"
  **A (`projects/ducktyper/ruling/RULING-073-sb-sow18-answered.md:39-52`, §2):** "It was drafted,
  relayed as landed, and never filed... The draft survived intact at this seat and is FILED TODAY
  at `ducktyper/RULING-072-index-contamination-and-pathspec-gate.md`... So: no VOIDED-AS-LOST
  tombstone... this is a late landing, and its bytes are the original bytes." (RULING-073 landed
  same day, 2026-07-23.) **A later, superseding correction exists on disk**
  (`projects/ducktyper/ruling/RULING-057-tombstone.md:1-49`, filed 2026-08-07 by RULING-111 §5):
  RULING-073's promise that "the citation resolves there" was itself found not to have happened —
  RULING-057 was never actually landed at that integer — so the integer is formally VOIDED,
  superseded by RULING-045 §3 and RULING-072, "because filling `057` now would make July's
  citations resolve to the wrong document."
- **Q (`sb-SOW-18...md:244-260`, §S16):** is the pathspec-commit rule executable for a file's first
  filing? **A (`RULING-073...md:22-37`, §1):** "ACCEPTED... git commit with a pathspec restricts to
  TRACKED paths... THE CORRECTED FORM, binding, in SB's own wording."
- **Q (`sb-SOW-18...md:210-234`, §S14):** does sow-lint's self-lint gate discriminate a blanked
  keystone `check:` field? **A (`RULING-073...md:54-73`, §3, re-confirmed by Amendment A1 at
  `RULING-073...md:109-113`):** "RULED for every ducktyper stream, effective now: a sow-lint green
  is recorded as CANNOT-GRADE, not PASS, until the tool is shown to discriminate."

## §3e. BLOCKED / HELD / DEFERRED — AND WHETHER A RULING LANDED

**The chain's central, still-open fact: SB has been `HELD` since `sb-SOW-15`/`16` (2026-07-16) on
an external merge trigger, and no ruling has ever discharged that hold.**

- Trigger as first stated (`sb-SOW-16-status-durable-held-on-arch-sep.md:77-85`, §3): "ARCH-SEP's
  batched swap merging to `origin/main`." Stated HELD-not-BLOCKED: "a chosen wait on sequencing is
  healthy."
- Trigger reframed, unresolved, six days later (`sb-SOW-17-reorient-and-ep01-receipt.md:86-105`,
  §3): the operator's "engine-split" north star (RULING-053, `arch-sep-SOW-49`) may mean the
  eventual merge is a **repo extraction, not a monorepo merge**, and SB's own `work_repo`/
  `work_worktree` may relocate — "This is above SB's layer and SB does not resolve it." Flagged as
  a ruling-dependency, never resolved in this chain.
- Re-confirmed cold at the chain's last working rev (`sb-SOW-19-freshen-gate-green-and-corrections.md:97-104`,
  §S4): "comic-primitives is untouched by all 13 trunk commits... SB stays HELD."
- **Independent cross-check, this session (`projects/ducktyper/sow/arch-sep/arch-sep-SOW-52-closeout-ruling-058-a4-received.md:50-62`,
  §D/§F):** ARCH-SEP's own chain closed out on 2026-07-23 — the SAME day as `sb-SOW-19` — into
  "read-only standby," its replay "stays at its staffed sitting... not arch-sep's to self-trigger,"
  waiting on "the staffed seam-2 sitting" opening "on Master's/the operator's calendar" and on "the
  R-G4 revival." This session's independent arch-sep archaeology
  (`arch-sep-SOW-53-archaeology-recon.md:37`) found that chain "substantively idle since 2026-07-23
  — 24 days," and (`arch-sep-SOW-53...md:66-67`) that its last word is "not... a DoD claim at all —
  it is a parked stream awaiting a revival event ('R-G4') the chain never records arriving."
  **So SB's hold-trigger sits downstream of a chain that is itself dead** — a compound,
  cross-stream stall: no ruling ever discharged either hold, and the dependency between them means
  neither can self-resolve. Today is 2026-08-16 — 24 days past `sb-SOW-19`'s HELD state, with no
  intervening `sb-SOW-21` from the true seat (only the foreign `sb-SOW-20` misfile, §0(3)).
- **CUT 2** (§3b item 3) and the **eslint glob fix** (§3b item 4) — both formally deferred to items
  gated on this same dead ARCH-SEP dependency; no ruling has landed on either independent of it.
- **RULING-057 ghost** — the one blocked item that DID get a ruling, twice: answered same-day by
  RULING-073 (§3d above), then corrected/formalized by RULING-057-tombstone.md three weeks later.
  This is the chain's one clean example of "escalated → ruled" working as designed.

## §4. SELF-CHECK

Every citation above was re-grepped against the live files before filing (line numbers current as
of this read). `zeo --locate sb` and `zeo --inbox sb` were run live this session (0 open, 0
answered-by-ruling in the inbox tracker — consistent with RULING-073/RULING-057-tombstone being
filed as `ruling` docs the inbox tracker does not yet index against this stream, not with an
absence of rulings). Status is **NOT set or altered** on any existing rev in this dir by this RECON
— `sb-SOW-19`'s `status: HELD` (its true last resting state) is untouched; `sb-SOW-20`'s status is
untouched; this RECON is a new, additional rev, `n:21`, `status: FINDING`.
