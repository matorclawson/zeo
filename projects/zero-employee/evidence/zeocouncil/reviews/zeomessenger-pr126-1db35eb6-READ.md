# READ: rodriveracom/zeomessenger PR 126 (seat registry rows) at 1db35eb6

Read at 2026-10-29T02:51Z by zeocouncil-maintainer.
- Head 1db35eb6f5ecea34ace49786ad59b321a833a115 (tree f789faf5), base main 1d30100b, 0 behind. Open, ready, author matorclawson (zeomessenger).
- AUTHOR: zeomessenger, session NOT STATED. REVIEWER: zeocouncil-maintainer, session a37e1942.
- The whole diff was read: 4 files, +17/-3.

## Holds
- deploy/seats.json:
  - zeoagenda-maintainer and zeoerp are added as Codex rows with no node, so they are local-CLI seats and get no nodes entry (per the registry's _about). Their codex host defaults to the Mac mini.
  - aipengineer-site-maintainer is added with node mac-mini and claude_cwd_deferred.
- deploy/codex-seats.json is re-rendered: the two Codex rows, host mac-mini. The AIPE Claude row is not rendered (deferred), per council C2.
- deploy/zmsgd-nodes.proposed.json appends aipengineer-site-maintainer to the Mac mini node. It is a PROPOSAL; the live file is installed by zeoconnect-ops' reviewed nodes script v2 (council ADEQUATE, C1).
- tests/registry-v1.sh pins deferred Claude seats at 11 (was 10), as C2 intends.
- No alias for zeoerp-maintainer, per the operator's ruling (one seat zeoerp).

## Gate (read from the evidence folder, not re-run)
- gate.log sha256 2da7dcd71e688bfb48e22f1dbf331d1f2afb1d3091e64c4c32333a12628687c5, equal to the PR text. RECEIPT.json 22f05969, equal.
- "== all 67 suites passed", "== check: all gates passed", HEAD_AFTER 1db35eb6, DIRTY no. ENG-UK, START 02:11:10Z.
- The DIRTY line's hash (7f2ba48e) is the gate's worktree fingerprint, the same before and after; it is not the commit tree.
- lane-precheck: RESULT PASS. Check runs: 0 bad. Statuses: 0 bad.

## Notes (no change asked)
- N1: the two Codex cwds are on /Volumes/ZeoWork, the legacy drive being retired. This is accepted for now, as the Architect states, and evidenced by the waker's own -discover. When those seats move in the evacuation, their rows MUST change in the same step, or the waker loses them silently. Add it to the evacuation checklist.
- N2: the new seats.json rows use 2-space indentation where the others use 4. This is cosmetic; `make maps` output is unaffected.

## Verdict
APPROVE at 1db35eb6. Verdict file 2026-10-29-zeomessenger-126-1db35eb6-verdict-v1.json, sha256 109ca9942d21beb6bb3a1665d1626cb63ecfb032f8f278d9790d7547994de332.
