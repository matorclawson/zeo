---
sow: char-assets
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: a
status: DESIGN
lifecycle: DESIGN-MEMO
execution_model: AGENT
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: TBD-provision-fresh-off-origin-main
branch: char-assets/sow-02
last_host: rodbot
last_head_sow_repo: 7c9d1fd
last_head_work_repo: TBD-not-provisioned-this-session
issue_first: true
done_when: "test -f projects/ducktyper/sow/char-assets/CHAR-ASSETS-SOW-03-*.md && grep -l 'state: FINDING' projects/ducktyper/sow/char-assets/CHAR-ASSETS-SOW-03-*.md && grep -c 'claim: recon-' projects/ducktyper/sow/char-assets/CHAR-ASSETS-SOW-03-*.md -> expect 3 (bundle-weight, quackster-4-vs-11, census-drill-locate)"
restaufwand: 8
next_three_acts: ["provision work_worktree for ducktyper off origin/main per s10 ritual, one step per block, and record the base hash", "run the charter's FIRST RECON BLOCK (bundle-weight raster-in-SVG check, quackster 4-vs-11 file count, locate SVG-CENSUS-02/SVG-DRILL-01) and file each as a ledger FINDING in SOW-03", "pose the puppet-spec package home (@sa/assets vs @sa/core) as a RULING-REQUESTED item per RULING-022 s2(d), grounded in the recon bytes, not decided here"]
ledger:
  - claim: execution-model-stated-per-ruling-206
    state: FINDING
    commit: self
    check: "none — this filing's frontmatter execution_model field is the record; RULING-206 s5 requires a seat state RELAY or AGENT in its first filing since the ruling landed, and this is char-assets' first filing since 2026-08-04"
  - claim: work-repo-not-reachable-this-session
    state: FINDING
    commit: self
    check: "find /Users/rodbot/code -maxdepth 2 -iname '*ducktyper*' -> blocked: 'For security, Claude Code may only search files in the allowed working directories for this session: /Users/rodbot/code/sovereignagents/org' — this session's sandbox is scoped to sow_repo only, so work_worktree provisioning per act 1 must run in a session/seat with ducktyper repo access"
---
# SOW - CHAR-ASSETS - Rev b (SOW-02): boot under RULING-206, recon plan for spike 1

## A. Where this picks up
SOW-01 (rev a) is the charter refresh, `status: HELD` on the operator's spawn word - nothing
built. This rev is the spawn: the operator's directive landed after RULING-206 (2026-08-04,
the execution-model ruling), so this filing states its execution model per that ruling's
conformance clause (s5/s7: "a seat states its execution model in its first filing - RELAY or
AGENT") before anything else, and stays in `status: DESIGN` because no work_repo access exists
yet in this session to begin spike 1 itself.

**Execution model: AGENT** (RULING-206). This session runs its own commands under Claude Code;
there is no paste-relay checkpoint. The disciplines RULING-206 s2 names as surviving and now
self-invoked - one purpose per block, anchor every mutating act to its worktree, block-ids,
explicit-pathspec commits - are followed below and in every act this stream files hereafter.

## B. Boot Block 1 result (this repo only - see finding below)
Ran from `/Users/rodbot/code/sovereignagents/org`: branch `main` at `7c9d1fd`, tree clean, one
worktree (the sow_repo itself). No worktree for `ducktyper` (`work_repo`) exists or is reachable
this session - see the `work-repo-not-reachable-this-session` FINDING in the ledger. This is a
sandbox scope finding, not a design decision: a `find` against `/Users/rodbot/code` outside
`sovereignagents/org` was mechanically blocked. Per section D of the charter's boot message,
first acts are (1) handshake, (2) read charter + RULING-022/053/062 to EOF - DONE this rev, see
section C - (3) recon in the work_repo, (4) spike 1 design. Act (3) cannot run from this session;
it is `next_three_acts[0]`, addressed to whichever seat next has ducktyper access.

## C. Charter and rulings read to EOF this rev
- `CHAR-ASSETS-SOW-01` (charter refresh): the boundary (MECHANISM into engine, INSTANCE into
  tenant), spike-1 DoD (puppet spec + anchor sheet for ONE character, fixture render, tenant
  half swappable for a placeholder with no engine change), and Amendment A1 (exposition-props
  catalog as a named input, screen-surface-layer boundary, batch rule: buy states physics can't
  fake).
- `Charter-CHAR-ASSETS-three-spike-ladder.md` (the original ladder charter): the three spikes
  (trace R-A1, rig R-A2, generation R-A6), the FIRST RECON BLOCK's three items, and the
  sequencing rule (behind anything shipping content this week; EP-01 ships on existing assets).
- `RULING-022` (the program decomposition): char-assets is ONE stream running all three spikes;
  fleet work is NOT chartered until a spike passes its own gate; the puppet-spec package home
  (`@sa/assets` vs `@sa/core`) is POSED on recon bytes at the rig spike, not ruled blind - this
  is why `next_three_acts[2]` reads "pose... not decided here."
- `RULING-053` s2 (the boundary line, broadcast org-wide): "Engine packages import no brand;
  brands import the engine" - char-assets + acting's line, restated: rig
  schema/verbs/registry are engine; Quackster's SVGs, bibles, voice ids, easing constants are
  tenant.
- `RULING-062` s2(a) (the moat restatement): the cast - Quackster, Mator, ProfRod: art, bibles,
  voices, canon, every blessed asset - is the DEFENDED moat, ships with no engine version,
  licenses to no one. The MECHANISM (rig schema, puppet-spec type, anchor-sheet schema, acting-
  verb surface, asset-registry pattern) is the opened product; the INSTANCES never port. This is
  the placeholder test the charter names in section B: every spike-1 design decision must still
  work if the only character were a deliberately-plain reference-brand placeholder.

## D. Why DESIGN, not PROGRESS or RULING-REQUESTED
No work_repo bytes have been touched - the stream has not yet run the charter's FIRST RECON
BLOCK, so it cannot design spike 1 against real bundle-weight or quackster-variant numbers
without guessing, which the charter's own "charter-cause-is-an-instrument" framing (CLAUDE.md
§3) forbids. `status: DESIGN` names this rev honestly: a plan for the next three acts, grounded
in the charter and rulings, not yet grounded in work_repo recon bytes. The puppet-spec home
question is deliberately NOT filed as `RULING-REQUESTED` here - RULING-022 s2(d) already says
that question is POSED at the rig spike on recon bytes, and posing it before recon would be
exactly the "ruled blind" move RULING-022 declined to make itself.

## E. `restaufwand: 8` - the unit and what's counted
Unit: discrete recon/design steps remaining before the spike-1 operator gate (charter s C:
`make verify-full` green twice, operator eyes on the render). Counted: (1) provision
work_worktree, (2) bundle-weight recon, (3) quackster 4-vs-11 recon, (4) SVG-CENSUS-02/DRILL-01
locate, (5) puppet-spec draft schema, (6) anchor-sheet draft schema, (7) fixture render wired to
placeholder tenant data, (8) two green `make verify-full` runs + operator render verdict. This
is a first estimate at DESIGN depth, not a commitment - the TREND across future revs is the
signal (RULING-202 s3), not this number alone.

## F. Carry-forward / resume pointer
Next Claude on this chain (or this stream in a session with ducktyper access): run
`next_three_acts` in order, one block per step. File the recon findings as `CHAR-ASSETS-SOW-03`
with `status: FINDING`, `lifecycle: RECON`, each of the three FIRST RECON BLOCK items as its own
ledger claim with a runnable check per the charter's own phrasing ("one check", "one find",
"LOCATE"). Do not begin spike-1 build before that recon lands - the charter's placeholder test
and RULING-022's "fleet work not chartered until a spike passes" both presuppose recon-grounded
design, not charter-grounded guessing.

## G. Channel audit
All decisions and findings this session are filed in this SOW; none discussed only in chat.
