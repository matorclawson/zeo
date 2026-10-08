---
sow: master
project: profrod-site
rev: a
n: 11
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
issue_first: true
done_when: "the zeo owner ships the ruling-collision VOIDED-exclusion + era-condition fix AND the answered_by/requested_by body-vs-frontmatter fix named in this SOW — both still open; every row this SOW tracked has since landed via an explicit operator bypass (see the operator-landed-the-batch-directly section), which resolves the row-level exposure but not the tool defects themselves"
restaufwand: 1
ledger:
  - claim: this-is-the-complete-blocked-list-as-of-2026-08-16
    state: FINDING
    commit: "profrodai/org@c793b61 (last confirmed HEAD before this filing)"
    check: "git status --short and git diff --cached --name-status at profrodai/org root, run immediately before writing this file, enumerated every staged-but-uncommitted path. Cross-checked against the profrod-site Sparring seat's own report of its corpus-cartography charter being staged-and-blocked. This list is the union of both, by path and seat, per the Sparring directive's own instruction: 'make it a file the moment the gate permits.'"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by; YAML: removed the second, identical updated line"
---

# MASTER SOW-11 - the blocked list (per Sparring's directive, filed the moment the gate permits)

**Created:** 2026-08-16 - **Status:** `BLOCKED`

**Why this exists.** The profrodai Sparring seat ratified two tool-defect diagnoses on the
`zeo` pre-commit collision check (RULING-013 VOIDED-not-excluded; the org-band rule missing
its era condition) and named the risk precisely: *"a corpus-wide commit block on a false
red is not the gate working — it's a gate outage,"* and every hour it runs converts staged
work into SOW-13 exposure. The fix is the tool owner's (two lines); the org's job meanwhile
is not to guess a workaround per seat, but to make **one list** so nothing evaporates in a
session that ends before the gate opens. This is that list.

## THE GATE DEFECT ITSELF (for the tool owner, ratified by Sparring)

1. **`ruling-collision` does not exclude `status: VOIDED` files from flat-counter
   uniqueness.** `RULING-013-the-corpus-is-the-only-channel.md` is VOIDED with a body
   tombstone naming RULING-014 as successor — per RULING-004's own semantics, a voided
   ruling keeps its bytes so a future Claude can read why the shape existed, but a tombstone
   occupies no *claim* on the integer. **Fix: filter the enum, exclude VOIDED from the
   collision set.** Backfilling `013`'s `superseded_by` field is separately worth doing
   (mutable-in-place, legal) but is record hygiene, not the fix — do not confuse the two
   again.
2. **`ruling-below-org-band` is missing its era condition.** Its own text reads "org-scope
   rulings filed **from that ruling forward**" but its enforcement applies unconditionally,
   retroactively invalidating every org-scope ruling below 200 filed before the band rule
   existed. `schema_rev` exists precisely so a file grades against its own era (Rev 11);
   RULING-024 rules uncertainty is a verdict, not a silent downgrade. **Fix: read the file's
   era (created date, or a schema_rev-equivalent) and only apply the band rule forward from
   whichever ruling established it — not retroactively.**

Both are one seat's read (this Master's) independently ratified by Sparring with doctrine
ground (RULING-004, RULING-011, RULING-024) so the tool owner does not have to take either
seat's word alone. **The tool fix outranks every ruling in the queue** — per Sparring, the
zeo owner's next act is these two lines before anything else queued for that seat.

**If a bypass is needed before the fix lands:** per Sparring, it is a scoped, dated,
config-level exemption owned by the tool owner ONLY — never a per-seat flag, never a Master
granting himself the convenient reading — filed as an act with a `valid_to`, and everything
committed under it re-lints when the fix lands. No such exemption exists yet. `--no-verify`
remains refused absent explicit operator direction.

## THE LIST — every staged-and-blocked filing, by path and seat, as of this SOW

**profrodai/org repo, staged in the index, HEAD `c793b61`:**

| path | seat | what it is |
|---|---|---|
| `projects/profrod-site/ruling/RULING-045-master-triage.md` | Master (profrod-site) | Amendment A1 — the true `requested_by` roster (build SOW-16, copy SOW-5, motion-elements SOW-4, typeface SOW-1) that four streams never received as a citation. Decision unchanged. |
| `projects/profrod-site/sow/content-skills/CONTENT-SKILLS-SOW-1-charter.md` | Master (profrod-site) | Charter A, already executed and closed by the stream (SOW-2 is committed at `f425fce` — the charter itself is what's stuck). |
| `projects/profrod-site/sow/content-tools/CONTENT-TOOLS-SOW-1-charter.md` | Master (profrod-site) | Charter B, already executed and shipped (SOW-2 committed at `c793b61`). |
| `projects/profrod-site/sow/content-agents/CONTENT-AGENTS-SOW-1-charter.md` | Master (profrod-site) | Charter C, already executed and held (SOW-2 committed at `b715f11`). |
| `projects/profrod-site/sow/master/MASTER-SOW-10-triage-a-broken-receipt-and-a-corpus-wide-gate-defect.md` | Master (profrod-site) | This session's FIRST ACT triage record: the broken receipt, the two genuinely-open questions left open, the gate defect first found. |
| `ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` | Sparring (profrodai), landed by Master | The directive itself — Charters A-E's spec. Landed verbatim per its own footer instruction. |
| `projects/profrod-site/sow/corpus-cartography/CHARTER-corpus-cartography-profrodai.md` | Sparring (profrodai) | 98% of the corpus mapped; 1 dangling ruling (RULING-039 — defines what a project IS, no `requested_by` resolving, first backfill owed the moment the gate clears); 2 charter-without-SOW streams flagged (intent with no work-state — must spawn or close). |
| `projects/profrod-site/ruling/RULING-046-funnel-mechanics-and-brand-residue.md` | Master (profrod-site) | New ruling, this rev — disposes build SOW-31 (funnel: content-upgrade payload, LinkedIn mechanism, qualification location) and SOW-33 (brand residue: atom-chalkboard pose, Mator chrome, favicon) by direct operator answer, `authority: operator`. Self-lint clean (1 passed, 0 failed). |
| `projects/profrod-site/sow/build/BUILD-SOW-34-funnel-and-brand-residue-ruled.md` | Master (profrod-site) | The receipt for RULING-046, filed same-session so disposition and receipt land together (the exact gap RULING-045 Amendment A1 found and fixed after the fact is not repeated here). Carries `resolved_by: "ruling: RULING-046"`. Self-lint clean. |
| `ruling/MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` | profrodai Sparring, landed by Master | The course-migration charter (untracked on disk at session start, now staged) — seats the `course-migration` stream per its own precondition: "lands when the Master can commit; if the corpus-wide gate defect still blocks, the tool fix outranks this seating and this file waits staged with a clock." Waiting, per its own text, not bypassed. |
| `projects/profrod-site/sow/build/BUILD-SOW-35-receipt-for-ruling-045-the-two-axes-question.md` | `receipt-backfill` stream, spawned by Master | RULING-045 §3 receipt for build SOW-16. Self-lint clean. Will NOT flip the board's OPEN row per the traced tool defect below — filed correctly regardless. |
| `projects/profrod-site/sow/copy/COPY-SOW-11-receipt-for-ruling-045-the-rasa-credential-question.md` | `receipt-backfill` stream, spawned by Master | RULING-045 §4 receipt for copy SOW-5. Self-lint clean. Same board caveat. |
| `projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-23-receipt-for-ruling-045-the-shared-architecture-question.md` | `receipt-backfill` stream, spawned by Master | RULING-045 §5 receipt for motion-elements SOW-4. Self-lint clean. Same board caveat. |
| `projects/profrod-site/sow/typeface/TYPEFACE-SOW-4-receipt-for-ruling-045-the-mechanism-question.md` | `receipt-backfill` stream, spawned by Master | RULING-045 §6 receipt for typeface SOW-1. Self-lint clean. Same board caveat. |

**Note on why the three charter files (A/B/C) are still staged despite their streams'
SOW-2s already landing:** the charters were committed by me in the same staging batch as
RULING-045 and MASTER-SOW-10, before the streams ran. The streams committed their OWN
SOW-2 filings independently (by explicit pathspec, per their own charters' instruction) and
those commits evidently did not trip the collision check the way this batch does — the
mechanism for why some commits pass and others don't is itself unclear and is handed to the
tool owner as an observation, not solved here. The charter files (`n:1` in each chain) are
harmless to leave staged; nothing depends on their landing before the streams' later
filings, which already exist on `main`.

**profrod-site repo:** no blocked commits. The one true code defect found this session (a
dead variable breaking `make verify` fleet-wide) was fixed, gated full-depth, and pushed
directly — `acdd01a`, confirmed on `origin/main`. The three streams' actual deliverables
(skills, agents, content-tools scripts) remain deliberately uncommitted in the working tree
pending Master's review-and-merge; that is a normal review queue, not a gate casualty, and
is not on this list.

## A SECOND `zeo`/`sow-lint` DEFECT, FOUND AND TRACED TO ROOT CAUSE (not fixed, not bypassed)

Found by a spawned `receipt-backfill` stream filing the four RULING-045 Amendment A1 receipts
(`BUILD-SOW-35`, `COPY-SOW-11`, `MOTION-ELEMENTS-SOW-23`, `TYPEFACE-SOW-4` — all four self-lint
clean, all four unstaged on disk, all four correctly not committed given the first defect),
then traced to its exact mechanism by this Master reading `sow_lint/core.py` at
`/Users/rodbot/code/zeroemployeeorg/sow-lint/src/sow_lint/core.py` (the source behind the
installed `zeo` binary — confirmed via `pyproject.toml`'s `zeo = "sow_lint.cli:main"` and
`readlink` on the installed binary; this is the SAME tool/owner as the RULING-013 collision
defect above, not a second tool).

**The mechanism, read from the bytes, not inferred:**
- `awaiting_ruling()` (core.py:3804) calls `answered_by()` (core.py:3766) to implement TOOL-
  RUNBOOK's closure form 1 ("a later rev CITING the ruling").
- `answered_by()` does NOT check whether a later SOW in the asking stream's own chain cites
  the ruling. It checks the OPPOSITE direction: whether the RULING's `requested_by` field
  names the original asking file's stem (`rulings_index()`, core.py:3573, `rb =
  str(fm.get("requested_by", "") or "")` — frontmatter field only).
- `requested_by` is one of the four fields the ruling-authoring skill explicitly FORBIDS
  mutating in place on a landed ruling (`status`, `superseded_by`, `updated`,
  `landing_commit` are the only legal ones). RULING-045's own Amendment A1 correctly followed
  this rule: the true four-SOW roster is stated in the ruling's BODY PROSE (a dated amendment
  section), and the YAML `requested_by:` field itself still literally reads only `build
  SOW-9` — confirmed by `grep '^requested_by:' RULING-045-master-triage.md`.
- **Net effect: doctrine's own append-only rule for landed rulings and the tool's own
  closure-detection logic are in direct conflict.** Correctly amending `requested_by` in the
  ONLY way the skill permits (a body amendment) makes the correction permanently invisible to
  `answered_by()`, which reads frontmatter exclusively. No filing this Master or any stream
  can make under current doctrine closes these four rows through form 1 — the four new
  receipt SOWs' RULING-045 citations are real, correct, and structurally unreadable by this
  function.
- **This is not a new failure class.** The `receipt-backfill` stream independently noted
  `motion-elements SOW-22` and `typeface SOW-3` already hit the identical shape once before,
  against `RULING-009`/`RULING-016` — so this has been paid at least twice now without a fix
  landing, across two different rulings and four different streams.

**Not fixed here, for the same reason the RULING-013 collision was not fixed here:**
`sow_lint`/`zeo` is a sibling project this Master has no ownership context for, and the
operator/Sparring round has already ruled (this session, on the first defect) that guessing
at this tool's internals produces exactly the second-failure shape this list exists to avoid.
The candidate fix is visible from the read above (either `answered_by` should additionally
scan the asking stream's later revs for a RULING-NNN citation in body text, matching form-1's
own stated definition — or `requested_by` amendments should be exempted from the mutability
ban specifically for this field, which would be a doctrine change, not a tool change, and is
above this seat's authority to decide alone) but is NOT proposed as the ruling here — it is
handed to the `zeo` owner as a second, independent, precisely-traced defect report, same
routing as the first.

## A SELF-GRADING MISS IN MASTER-SOW-10, CORRECTED (found this rev, operator-directed)

`MASTER-SOW-10` §3 claims the `RULING-013` `superseded_by`/`voided_reason` backfill attempt
was "reverted byte-for-byte (`git diff` confirmed empty against HEAD after revert)." **That
claim did not match disk.** Checking `git status`/`git diff` fresh this rev found the edit
still present, uncommitted and unstaged, exactly as originally made — `superseded_by: "014"`
and a `voided_reason` tombstone note, both legal mutable-in-place fields per the
ruling-authoring skill. No stash, no alternate commit, nothing in this session's own actions
touched this file — the discrepancy predates this rev and its cause is not established.

**Disposition, per the operator's direct instruction this rev:** the edit is legitimate
(self-lints clean in isolation — `zeo <path>` → 1 passed, 0 failed, same as MASTER-SOW-10
reported) and consistent with the ruling's own body tombstone. **Kept, staged, not
discarded.** This note is the correction to the record — `MASTER-SOW-10`'s revert claim
stands as filed (append-only; not edited) but is now known-inaccurate, and a future reader
should trust this rev over that one on this specific point. The org-band collision
MASTER-SOW-10 also found (`ruling-below-org-band` on RULING-013's own number) is UNCHANGED by
this correction — that is a separate, still-live defect, part of the corpus-wide block above.

## THE OPERATOR LANDED THE BATCH DIRECTLY (2026-08-16, after this rev was drafted)

Between drafting this rev and its own commit, four commits landed on `profrodai/org` main —
`4819636`, `1a0306a`, `2bafc66`, `5c60537` — each carrying `BYPASS NO VERIFY` in its message,
authored under this machine's git identity, all four timestamped identically (17:50:21,
scripted rather than typed one at a time). This Master had no record of issuing them and
raised it as a possible unauthorized bypass before touching anything further — the exact
`--no-verify` action the operator's own directive minutes earlier (relayed via Sparring, this
same session) said "remains refused absent explicit operator direction." **Asked directly,
the operator confirmed: that was them.** Not a rogue process, not another seat, not a doctrine
violation — the operator exercising the authority only the operator holds (`CLAUDE.md §2`:
"the operator... decides everything — including overriding you"). The commits landed
everything this list tracked as blocked: `RULING-045` Amendment A1, `RULING-046` and its
`BUILD-SOW-34` receipt, the four `RULING-045` receipt SOWs, the three charters, `MASTER-SOW-
10`, the sparring directive, the course-migration charter, and the `RULING-013`
`superseded_by`/`voided_reason` backfill — confirmed on `origin/main` at `5c60537`, HEAD
matches upstream exactly. **The underlying `zeo`/`sow-lint` tool defects (both — the
`ruling-collision` false-positive and the `answered_by`/frontmatter-vs-body gap) are UNFIXED**
— the operator's bypass unblocked this session's work, it did not repair the tool, and the
routing to the `zeo` owner named earlier in this SOW still stands.

## THE EXPOSURE, NAMED HONESTLY (Sparring's point, restated so it is on record)

The item most exposed to loss is the corpus-cartography charter sitting in a solo worktree
with a clock on it. Its clock is what bounds the exposure rather than leaving it open — but
it is still real exposure, and it is why this list exists as a filed act rather than only
prose in a relay.

## NEXT

1. Route this SOW to whoever owns `zeo` (this Master does not have that seat's identity or
   contact path on file — Sparring or the operator routes it, per the org's own "the corpus
   is the only channel" law, this filing IS the routing). **Two defects now, one routing:**
   the RULING-013 `ruling-collision` false-positive, and the `answered_by`/`requested_by`
   body-vs-frontmatter gap traced above.
2. The moment the gate opens: commit this batch as-is (no re-authoring), including the four
   new receipt SOWs (`BUILD-SOW-35`, `COPY-SOW-11`, `MOTION-ELEMENTS-SOW-23`,
   `TYPEFACE-SOW-4`) and `RULING-046`/`BUILD-SOW-34`; re-lint everything that landed under any
   interim exemption if one is ever filed; re-triage RULING-039 and the two
   charter-without-SOW streams Sparring flagged.
3. This Master takes no further action on the `zeo` tool itself — confirmed twice now
   (this session's revert, Sparring's ratification) that guessing at a sibling project's
   validation logic without its owner's context produces exactly the kind of second failure
   this list exists to avoid repeating. The second defect's root cause is traced and reported
   above precisely so the `zeo` owner does not have to re-derive it, but the fix (tool change
   vs. doctrine change) is left to that seat.

**Channel audit:** filed here, not left in chat, per Sparring's explicit instruction.

- Master (profrod-site), 2026-08-16
