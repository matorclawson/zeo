Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-26

# zeomessenger #64 at cb3e33f8 (four live Codex seats in the wake map): APPROVE

Written 2026-10-21T01:37Z. Head cb3e33f832eab30291d8a32dfd44bc1a2cafbdd1, OPEN, not draft, rebased on main 8ef2ab5; 3 data files; precheck RESULT PASS; repo private.
- deploy/codex-seats.json, deploy/seats.json, deploy/zmsgd-nodes.proposed.json each add exactly the four live seats dt-comic-slides-maintainer, dt-hud-maintainer, dt-animated-comics-maintainer and profrod-site-design (the mailbox id; the canonical seat name profrod-site-designer is routing-only per the Architect's naming decision), on node mac-mini, with their cwd. All four are listed by zmsg seats, and all four cwd directories exist (checked by me). No other entry changes; seats.json only gains a comma on the operator line.
- Why it matters: the owner's install pre-check refuses to stage a map that drops live wakers; main lacks these four.
- Gate: owner log /Volumes/ZeoWork/zeomessenger/tmp/verify-pr64-cb3e33f.log (sha256 4fb334ae6f04b5abf29aed7ba93193a0f88ae4971ab1d72d5a5e407f41ec752b): HEAD cb3e33f8 on line 1, DIRTY 0, all gates passed, EXIT 0 (not rerun by me; data-only change).
No conditions.
