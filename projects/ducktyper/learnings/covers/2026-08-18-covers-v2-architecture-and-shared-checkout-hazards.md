- date: 2026-08-18
  stream: master (ducktyper Master seat, this session, covers arc + rename + hooks)
  sow-ref: RULING-290 through RULING-298; covers-SOW-7 through covers-SOW-14;
    rename-SOW-1/2; RULING-291 sec3
  kind: gotcha
  genre: learnings
  lesson: >
    A spec that says "uniqueness must come from X, not decoration" in prose is not a
    spec that produces uniqueness. Three consecutive real-render iterations
    (RULING-294's slot system, RULING-295's "one grammar" correction, RULING-297's
    architectural rewrite) all correctly diagnosed the SAME root failure differently
    each time before landing on the actual fix: a feed-distance gate that REJECTS a
    build as a build error when a new output is too close to recent outputs on multiple
    independent measured axes (archetype/hue/character-variant/perceptual-hash). The
    lesson generalizes past covers: any system whose correctness depends on "don't be
    the same as last time" needs a real, automated, build-time-enforced distance check
    against real history -- not a rule stated in a charter's own prose, however
    emphatically. A human (or an agent) filling a slot will always find the cheapest
    thing that satisfies the letter of the rule.
  ground: >
    Directly observed across 3 real merged iterations this session: RULING-294's
    "uniqueness comes from subject, not decoration" (prose rule, no mechanism) shipped
    and 24 real episodes collapsed to a 6-12-item reused glyph library, confirmed by
    viewing actual rendered PNGs, not assumed. RULING-297 named this explicitly and
    built packages/covers/src/coverFrame/feedGate.ts as the actual fix -- real-fixture-
    tested (2 committed PNG pairs proving the gate fires on a duplicate and clears a
    genuinely different frame), merged covers-SOW-13.

- date: 2026-08-18
  stream: master
  sow-ref: covers-SOW-11 sec10 (Master's correction note); covers-SOW-14's own
    escalated defaultCharactersDir() fix
  kind: gotcha
  genre: learnings
  lesson: >
    A merged batch's OWN code fix being correct does not mean the batch's OWN rendered
    artifacts reflect that fix. covers-SOW-11 fixed a real label-clipping bug in 6 of 12
    subject-device components, correctly re-rendered and re-verified 5 of the affected
    fixtures -- and left roughly half its 24-episode batch's committed PNGs genuinely
    stale (pre-fix bytes) in the shared media root, because "re-render the worst-hit
    ones to prove the fix" and "re-render every affected episode before shipping the
    batch" are different bars and the SOW's own claim only covered the first. Caught by
    directly viewing individual PNGs post-merge, not by re-reading the SOW's own ledger.
    Generalizes: when a stream ships a code fix AND a batch of pre-generated artifacts
    together, verify the artifacts independently of the code -- a correct fix and a
    stale artifact are not mutually exclusive, and a SOW's own honest, narrower claim
    ("re-rendered the 5 worst-hit") can still leave a false impression if the reader
    assumes it means "all affected."
  ground: >
    Verified directly: re-rendered 909-fixture-sidebar-coverage and
    919-fixture-grounding-matrix-3x9 fresh from the merged worktree's own current code
    and confirmed the label-clip fix genuinely works (clean output); the previously-
    committed PNGs for those same 2 episodes (plus 6 more: 901/910/912/925/947/981)
    were confirmed byte-different (sha256) from the freshly-rendered, fix-reflecting
    output. Fixed by re-rendering all 8 and overwriting the stale media-root copies
    before merging covers-SOW-11.

- date: 2026-08-18
  stream: master
  sow-ref: n/a (real-time incident, org repo)
  kind: gotcha
  genre: learnings
  lesson: >
    A shared git working-directory path used by two or more independently-acting
    sessions (not worktrees -- the literal same checkout) is a real, live hazard, not a
    theoretical one. One session's own overly-broad `git commit` (during governance-SOW
    filing) swept in another concurrent session's already-staged files, and a
    subsequent `git reset --soft HEAD^` briefly un-referenced a just-landed commit from
    that other session. No data was lost (git reflog recovers a soft/mixed reset
    trivially, and the underlying commit object is never destroyed by one) but a
    `reset --hard` or a stale force-push at the wrong moment could have. Mitigation
    adopted for the rest of the session: fetch + verify `git rev-parse HEAD` matches
    `origin/main` IMMEDIATELY before every commit in a shared checkout, and commit with
    an explicit trailing pathspec (`git commit ... -- <files>`), never a bare
    `git commit`/`git add -A`, so a concurrent writer's own staged-but-uncommitted files
    can never accidentally ride along.
  ground: >
    Directly reproduced via git reflog (`HEAD@{1}: reset: moving to HEAD^` immediately
    following Master's own successful commit of RULING-297), root-caused via a
    cross-session message from the peer session's own honest incident report (its
    dispatched stream's own SOW-filing commit had swept in Master's concurrently-staged
    files and self-recovered via reset --soft, also confirmed via reflog on that side).
    Both sessions independently confirmed the recovery was clean (origin/main ended up
    with both commits, correctly ordered, nothing lost) before either side moved on.

- date: 2026-08-18
  stream: master
  sow-ref: n/a (real-time incident, both repos)
  kind: gotcha
  genre: learnings
  lesson: >
    A governance/tooling CLI can be upgraded out from under a long-running session
    without any explicit action by that session, and the failure mode is silent-ish: the
    old pre-commit hook script calls a subcommand (`zeo hooks pre-commit`) that the new
    version (0.34.0, binary renamed to `sow-lint`) simply no longer exposes, so every
    commit attempt prints unrelated --help text and exits nonzero with no clear "the
    tool changed" signal. The temptation in this situation is `--no-verify`; the correct
    fix was to run the new version's own `hooks install` subcommand, which regenerates
    the hook template to match the new CLI's real interface (now: `sow-lint
    --commit-check <file>` per staged SOW/ruling, `sow-lint --commit-check-corpus` once
    if any staged file is a ruling). WARNING discovered the hard way, twice, by two
    independent sessions: `sow-lint hooks install --help` does NOT show help and abort
    -- it runs the real installation and overwrites `.git/hooks/pre-commit` and
    `tools/hooks/*` for real, silently, before you get to read anything.
  ground: >
    Reproduced directly: `zeo hooks pre-commit` (the exact command the installed git
    hook shells out to) printed sow-lint's own top-level --help and exited 2. Confirmed
    `zeo` resolves to `.../zero-employee/bin/zeo`, version 0.34.0 via
    importlib.metadata, versus the "0.3.2" seen in this same session's earlier commit
    output -- a real mid-session upgrade, not a pre-existing state. Fixed by running
    `zeo hooks install` for real in the org repo, diffing the regenerated
    `tools/hooks/pre-commit` (confirmed it now wires the new 2-call interface directly,
    inlined, no more subprocess-to-a-removed-subcommand), and verifying the exact
    commit that had been blocked now passes `sow-lint --commit-check` cleanly before
    committing for real.
