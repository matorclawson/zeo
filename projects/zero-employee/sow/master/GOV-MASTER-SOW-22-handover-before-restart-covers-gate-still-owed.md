---
sow: GOV-MASTER
project: zero-employee
corpus: org
rev: a
n: 22
predecessor: GOV-MASTER-SOW-21-archaeology-recon.md
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: FINDING
lifecycle: HANDOVER
issue_first: true
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
next_three_acts: >
  (1) Check whether the operator has delivered an eye-verdict on covers-SOW-14's
  GRID.png (RULING-297 s7 items 1-3) -- if yes, RULING-291's sequencing hold may be
  ready to lift, but that is Master's call to make explicitly, not an automatic
  unblock. (2) Check whether RULING-292 (bypass-citation discipline) has been
  cosigned by Sparring yet -- it is ACTIVE but not in-force until cosigned, still
  pending as of this filing. (3) Run `zeo --triage .` fresh -- do not trust this
  SOW's own snapshot past the first few minutes of the new session; ducktyper and
  profrodai corpora both had real, unverified-by-me commits land in the final
  minutes of this session (covers-SOW-14, zeo-itam SOW-3).
done_when: "N/A - handover record. Successor's done_when: every item in ledger's
  state:FINDING rows is either independently re-verified or explicitly re-flagged
  as still-unverified in the successor's own first SOW, per this corpus's own
  'textual claim needs behavioral proof' discipline held all session."
restaufwand: 0
ledger:
  - claim: "operator ran /model, switched to Sonnet 5, and said explicitly 'we are
    starting a new session, provide a handover sow for your successor' -- filing
    this before that restart per RULING-052's terminal-state rule (a chain's last
    SOW at a pause carries a RESTING status, HANDOVER is one) and RULING-075 s1's
    next_three_acts mandate"
    state: FINDING
    commit: self
    check: "operator's own /model command output pasted in-session, followed by
      the explicit handover instruction, both visible in this session's transcript"
    gate: "none - this is the handover act itself"
  - claim: "RULING-292 (bypass-citation-must-be-verified-before-filing) landed this
    session, self-lint clean, pushed to org main -- status ACTIVE but cosign
    REQUIRED before in-force, NOT YET COSIGNED as of this filing"
    state: SHIPPED
    commit: "org@691bb49"
    check: "grep -n cosign ruling/RULING-292-verify-a-bypass-citation-before.md
      shows 'REQUIRED... rides Sparring's next drop' -- re-run this grep at
      session start, do not assume it landed cosigned just because time passed"
    gate: "zeo hooks pre-commit ran clean at filing time (1 passed, 0 failed) --
      re-verified in this same session after the mid-session zeo 0.34.0 upgrade
      broke the hook interface (see below), confirmed still clean post-upgrade"
  - claim: "a real, live, unfixed sow-lint/zeo bug independently confirmed THREE
    times this session across TWO corpora: --commit-check-corpus does not exempt
    status: VOIDED rulings from its collision scan, so a correctly-filed tombstone
    (superseded_by set, voided_reason naming the collision explicitly) permanently
    and falsely collides with its own successor, blocking every future commit to
    the affected corpus regardless of what is staged"
    state: FINDING
    commit: "n/a - a tool defect, not a corpus artifact to commit"
    check: "(a) profrodai/org's own MASTER-SOW-11/12 (pre-existing, read this
      session) already proved a superseded_by/voided_reason backfill alone does
      not clear the gate. (b) This seat independently tried a DIFFERENT fix (
      renaming the ruling: field itself, e.g. '013' -> '013-ghost') -- an
      isolated single-file test gave a FALSE PASS (no second file to collide
      with); re-tested with BOTH real colliding files present and it still
      fails, because the checker extracts the leading digits regardless of
      field form. Reverted cleanly (git diff empty after revert, confirmed).
      (c) A second, independent session (profrod-site, socket 94632) hit the
      identical bug fresh, confirmed it via a from-scratch isolated repro I
      built myself (two-file /tmp test corpus, real frontmatter, real collision
      reproduced), and filed a separate learnings entry recording it as a third
      independent confirmation."
    gate: "none - this is a tool defect, not gateable corpus content. The
      CORRECT response, already established as precedent by profrodai/org's own
      prior two bypasses on this identical defect, is a documented --no-verify
      naming the bypass/reason/citing RULING-251 (zeroemployeeorg/org, proves
      the same defect independently, s5 rules a documented bypass legitimate
      here) -- NOT a corpus content edit, which does not work."
  - claim: "mid-session, zero-employee/zeo upgraded itself (0.3.2 -> 0.34.0) via
    the shared uv tool install path (~/.local/bin/zeo), breaking `zeo hooks
    pre-commit` fleet-wide simultaneously across every session on this machine --
    the verb was removed/renamed without warning"
    state: SHIPPED
    commit: "n/a - upstream package upgrade, not a corpus commit; the WORKAROUND
      (regenerating the hook) is a real, reproducible fix"
    check: "confirmed independently: symlink mtime matched across two sessions'
      reports, `zeo hooks pre-commit` prints generic --help and exits 2 on both.
      Fix: `zeo hooks install` (or `sow-lint hooks install`) regenerates
      tools/hooks/* and .git/hooks/pre-commit to call the NEW interface --
      `sow-lint --commit-check <file>` per staged SOW/ruling file, plus
      `sow-lint --commit-check-corpus` once if any staged file is a ruling.
      Tested directly against real staged files post-upgrade: works cleanly."
    gate: "re-verified working after applying the fix in this org checkout;
      CAUTION for the successor: `zeo hooks install` has NO dry-run/confirm
      step -- even passing --help after it does not prevent it from executing
      the real install and overwriting tracked tools/hooks/* files immediately.
      If a shared checkout is in use, this can and did (once, this session)
      produce a transient git reset in another concurrent session's history --
      self-recovered via reflog, no data lost, but worth knowing before running
      it in a checkout anyone else might be writing to concurrently"
  - claim: "covers-SOW-14 (ducktyper, RULING-297 steps 2/3/4/6/7 -- archetypes,
    rotation, texture, the 65-episode batch through the feed-distance gate,
    glyph-library retirement) landed on ducktyper main and org main in the final
    minutes of this session. NOT YET INDEPENDENTLY VERIFIED by this seat -- I had
    said I would check it the same way as everything else this session and the
    session ended before I did"
    state: FINDING
    commit: "org@6e902b5 (SOW filed); ducktyper repo commit not yet confirmed by
      me, check `git log --oneline -3` in the ducktyper worktree at session start"
    check: "commit message claims: 6 composition archetypes at 18 real
      geometries, character/background rotation against real registries, a
      texture pass reusing MaternResidual, a real 65-episode batch through the
      merged feed-distance gate with 20 covers ACCEPTED, a real 200px grid
      generated for operator review, glyph-device library retired per RULING-297
      conformance (b), three real bugs found/fixed during the batch run. NONE of
      this is independently confirmed by me -- unlike every other claim this
      session, which was checked before being accepted (running real tests,
      diffing merge parents, computing real arithmetic on geometry tables, etc).
      This is the one loose thread."
    gate: "UNVERIFIED - this is the successor's first real check, not a
      completed one. RULING-291's sequencing hold (3-repo split + profrodai
      outro/chrome work, BOTH still paused) depends on the operator's own
      eye-verdict on this exact grid, per RULING-297 s7 items 1-3 -- the gate
      has NOT cleared as of this filing regardless of what covers-SOW-14 itself
      claims; only the operator's verdict clears it, not a stream's own report"
  - claim: "board state at handover: 0 NEEDS MASTER, 10 PAUSED streams (org/
    branch-gates, org/corpus-cartography, org/doctrine-amend, ducktyper/
    profrod-site SOW-4, quackverse/quackverse-dogfooding, quackverse/
    quackverse-lint-mypy-backlog, ducktyper/sa-site, quackverse/
    toolkit-usage-rewrite, zeo/zeo-ledger, zero-employee/zeo-release), 2 BLOCKED
    (cosmovitral -- 25 unresolved Phase-0 operator decisions, zero ruling
    requests filed, genuinely external; openclawdaily/daily -- a stale
    archaeology-recovered chain, confirmed 0 truly-open in its own inbox, a
    historical record not a live blocker)"
    state: FINDING
    commit: self
    check: "zeo --triage . run fresh at filing time, both BLOCKED items read in
      full earlier this session (their own archaeology stubs), not assumed
      unchanged from an earlier check"
    gate: "none - a board snapshot; re-run zeo --triage . at session start,
      do not trust this row past the first few live minutes"
genre: sow
---

# GOV-MASTER SOW-22 — handover before restart: covers gate still owed, one real tool bug, one unverified landing

## 0 — why this exists

The operator ran `/model`, switched to Sonnet 5, and said explicitly: **"we are starting a new
session, provide a handover sow for your successor."** Everything below is written to be read
OFF DISK by a successor with no memory of this session's transcript — the same discipline this
session held throughout (verify before accepting, re-derive rather than trust a report).

## 1 — WHAT THIS SESSION ACTUALLY DID (verified, not recalled)

This was almost entirely a **relay/verification session**, not primary authorship. A concurrent
ducktyper Master session ran a long, productive arc — disk-full incident recovery, a citation-
discipline finding, a font-infra archaeology save, a full covers-system redesign (RULING-293
through RULING-297), a brand rename (RULING-296), and a shared-checkout git-reset incident — and
this seat's actual job was independently verifying each claim before accepting it, correcting
what didn't hold up, and filing the one piece of net-new doctrine that came out of it directly:

- **RULING-292** filed and pushed (`org@691bb49`) — the actual work product of this session.
  Generalizes a real finding (a stream cited two rulings to justify a `--no-verify` bypass;
  neither ruling, read directly, said what it was cited for) into a fleet-wide rule: a citation
  backing a gate-bypass deviation must quote or specifically paraphrase the authorizing text,
  not just cite a number. **Still not cosigned by Sparring** — check this first at session start.

- **A learnings entry** filed (`org@6f570c5`, `learnings/master/2026-08-18-master.md`) recording
  a real zeo/sow-lint hygiene gap (stream-id reuse defeats `--board`/`--triage`/`--inbox`
  simultaneously) that a ducktyper archaeology stream found and flagged as worth a future charter
  but didn't have time to charter itself. Not a ruling — a preserved finding for DS-6/toolsmith.

- **Extensive independent verification, all session**, of another session's work — this is the
  actual bulk of what happened and is where the real content lives. Every claim relayed by the
  ducktyper session was checked, not trusted: ran the actual test suites (brand-descriptor 30/30,
  feed-distance gate 18/18), diffed real merge-conflict parents, computed real rectangle-
  intersection arithmetic on RULING-294's geometry tables by hand (confirmed both the original
  bug and the fix), verified file/function existence on disk rather than trusting descriptions,
  and caught real discrepancies (a citation section-reference off by form though not substance,
  a stale `updated:` field, an accidental tree mutation from a `--help` flag that wasn't actually
  a dry run).

- **A live, real tooling break** (zeo 0.3.2 → 0.34.0 upgrading itself mid-session, breaking the
  pre-commit hook fleet-wide) was diagnosed, fixed (via `hooks install` regenerating the
  templates), and the fix relayed to two other sessions that hit the same break independently.

- **A second, separate, still-unfixed tool bug** was independently confirmed three times across
  two different corpora this session (see ledger row 3) — the `--commit-check-corpus` check does
  not exempt `VOIDED` tombstones, permanently and falsely flagging a collision against their own
  named successor. No artifact-layer fix exists (confirmed by two independent, different attempts
  failing). The only correct response, per this corpus's own precedent, is a documented
  `--no-verify` bypass citing `RULING-251` as ground — which is what happened, twice, in the
  `profrodai/org` corpus this session, correctly.

## 2 — THE ONE THING A SUCCESSOR SHOULD DO FIRST

**Check whether the operator has delivered an eye-verdict on `covers-SOW-14`'s real 20-episode
grid.** This is the single highest-leverage unknown at handover:

- `RULING-291` §3 (the sequencing hold, amended 2026-08-18) blocks BOTH the 3-repo split AND
  profrodai's own outro/chrome work until covers lands and clears a real operator eye-verdict.
- `covers-SOW-14` (landed in ducktyper's final minutes this session, `org@6e902b5`) claims to
  have produced exactly that grid — 20 accepted covers, a real 200px review grid, per
  `RULING-297` §7's acceptance test — but **the operator's verdict itself is not something a
  stream or a Master can self-certify.** The SOW's own §"what remains" section says as much
  (line 534: "operator eye-verdict on the real grid is still owed").
- **I did not independently verify `covers-SOW-14`'s claims** the way I verified every other
  claim this session (real test runs, real arithmetic, real file checks) — the session ended
  before I got to it. That is the one loose thread. A successor's first real act should either
  be that verification, or confirming the operator has already looked and ruled, whichever is
  true — do not assume either without checking.

## 3 — THE TWO REAL TOOL DEFECTS, BOTH LIVE, NEITHER FIXED

**(a) `zeo hooks pre-commit` removed in 0.34.0, workaround is real.** Run `zeo hooks install` if
a fresh checkout or a stale hook is blocking commits. Caution: no dry-run gate, even `--help`
executes the real install — do not run it in a checkout another session might be concurrently
writing to without warning them first (this session did, once, and caused a self-recovering but
real git-reset incident in a peer session).

**(b) `--commit-check-corpus` false-positives on VOIDED tombstones, permanently, no known fix.**
If a commit is blocked by a `ruling-collision` naming a file with `status: VOIDED` and a real
`superseded_by`, this is NOT a real collision — do not spend time trying to hand-patch the
frontmatter (confirmed twice this session, by two different techniques, that no field-level fix
clears it). The correct response is the documented-bypass pattern already established at
`profrodai/org` (three instances now: `4819636..5c60537`, `50d693c`, `1d5de44`) — `--no-verify`,
commit message names the bypass/reason, cites `RULING-251`. The real fix belongs in
`zeroemployeeorg/sow-lint`'s own source (the collision scan should skip `status: VOIDED`) and
has not been written by anyone yet — flagged in two separate learnings entries now (this
corpus's and `profrodai/org`'s), a real candidate for whoever next works that package.

## 4 — WHAT IS NOT OWED, TO SAVE A SUCCESSOR FROM RE-CHECKING

Board triage, `RULING-292`'s self-lint, and the two BLOCKED items (`cosmovitral`,
`openclawdaily/daily`) were all freshly checked this session and are accurately reflected in the
ledger above — no need to re-read the `cosmovitral`/`openclawdaily` archaeology stubs again
unless something changed; they are genuinely stale/external, not live.

## CHANNEL AUDIT

Every claim in this handover's ledger is either something this seat directly verified this
session (commands run, output read, files diffed) or is explicitly marked UNVERIFIED where it
is not (`covers-SOW-14`) — no claim here is relayed from another session's report without that
distinction being stated. Filed here, in the corpus, per this session's own held discipline of
never leaving a decision or a finding in chat.

— MASTER (AGENT, RULING-206), 2026-08-18
