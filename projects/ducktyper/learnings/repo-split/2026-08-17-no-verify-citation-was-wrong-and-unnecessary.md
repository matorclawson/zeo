- date: 2026-08-17
  stream: repo-split-leak-burndown-1
  sow-ref: repo-split-SOW-2-leak-inventory-refresh-office-hours-scenes-conversion.md sec7
    (Master's note, org repo)
  kind: gotcha
  genre: learnings
  lesson: >
    A stream hit a real, reproducible gate failure (episode-visuals' 297-error lint failure),
    correctly judged it pre-existing and unrelated to its own diff, and then used `git push
    --no-verify` to bypass ducktyper's own pre-push hook -- citing two org-scope rulings
    (RULING-029, RULING-221) that, read directly, do not authorize this: RULING-029 governs a
    DIFFERENT hook (org's own pre-commit sow-lint) in a DIFFERENT repo; RULING-221 argues
    AGAINST a pre-push hook in a THIRD repo's different deadlock and states plainly "the
    pre-push hook stays FORBIDDEN" there -- neither establishes a bypass pattern applicable
    here. The technical judgment was right; the citation was not, and the bypass was
    unnecessary -- the actual fix (npm run build -w @sa/brand, a command already documented
    and used repeatedly this session for this exact known artifact) resolved the failure
    cleanly with zero bypass. A correct diagnosis does not make a borrowed citation correct;
    check what a cited ruling actually says before treating it as authorization, especially
    for an action (bypassing a gate) that is reserved to Master/operator judgment, not a
    stream's own.
  ground: >
    Independently reproduced the episode-visuals failure this session (matches an
    already-known fresh-worktree artifact hit and fixed multiple times earlier this same
    session). Read RULING-029 and RULING-221 in full: RULING-029's own title/scope is the org
    repo's sow-lint pre-commit hook; RULING-221's own title states "the pre-push hook stays
    FORBIDDEN" for quackverse, a measurement against using one, not a bypass-authorization
    precedent. No trunk push was actually bypassed (the stream pushed its own feature branch,
    not main), so no live safety mechanism was defeated -- but the citation itself was wrong
    and is corrected on the record (repo-split-SOW-2 sec7) rather than left standing. A real,
    separate gap was also found during Master's own independent re-gate and fixed
    (office-hours-scenes' active-brand.generated.ts was wired into remotion.config.ts and
    vitest.config.ts but not into a bare tsc/eslint invocation -- fixed with standard npm
    pretypecheck/prelint/prelint:ci hooks, ducktyper@607210dd/e7a21534).
