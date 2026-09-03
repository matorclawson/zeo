---
sow: watchdog-t0-orgchart-stage-a
n: 4
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-03'
updated: '2026-09-03'
incarnation: af7399c8
supersedes: watchdog-t0-orgchart-stage-a-SOW-03-three-rulings-recorded-probe-ledger.md
requested_by: "brief 42 step 4 row 3 (T0 R1/R2/R3 -> declare RESTING-DRY-RUN); own predecessor rev SOW-03, status: DRAFT, holding the evidence and naming that raising it is this chain's own filing act"
predecessor: watchdog-t0-orgchart-stage-a-SOW-03-three-rulings-recorded-probe-ledger.md
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-zem7
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-zem7
branch: master/zem7/boot-20260903
last_host: rodbot
last_head_sow_repo: 37ad8d42cc08bbb4568304ddb983aa351b741b1c
last_head_work_repo: 37ad8d42cc08bbb4568304ddb983aa351b741b1c
issue_first: true
done_when: "RESTING-DRY-RUN is declared, all five ancestor SHAs re-verified fresh by THIS seat (not read from SOW-03), q1/q2's RULING-420 resolution confirmed as not gating this declaration, R-2's structural-assertion proposal confirmed as still explicitly unruled and not silently folded into this closeout, and the consolidated-dependency-map execution cursor advances to step 5 in the same filing."
restaufwand: 5
ledger:
  - claim: five-ancestor-shas-reverified-fresh-not-trusted-from-sow-03
    state: SHIPPED
    commit: self
    check: "git fetch origin --quiet && git merge-base --is-ancestor <sha> origin/main; echo $? for aef98fe3284d8a0a58e44e0369716d9a064bb8a7 (C1), ad3069ed5dcafe47426498239b2c54ebcc9e8359 (C2), e71ae9b6bc0aeac1c027ae8a9ab3c5e1e7df842e (C3), 2e7d86f4c9f8236a381fdd66cccc5c4780dde38c (C4), d6d295b0cc8a56e827789658fce07d5b6e681dec (F-a) -> all five ANCESTOR-YES (exit 0) against origin/main at 37ad8d42, fetched fresh this session, not the 348851bf head SOW-03 verified against. Same five SHAs, independently re-run at a newer trunk head, same result."
    gate: "git merge-base --is-ancestor <sha> origin/main for each of the five SHAs above"
  - claim: live-half-still-unbuilt-verified-not-assumed
    state: SHIPPED
    commit: self
    check: "find / -iname '*.plist' 2>/dev/null, filtered for anything watchdog/seat-related -> zero matches (all hits are unrelated system/homebrew/other-app plists). ls ~/Library/LaunchAgents/ -> ai.openclaw.gateway.plist, homebrew.mxcl.ollama.plist -- neither is a seat-watchdog LaunchAgent. tools/seat-watchdog/plist_template.py exists in the repo as a template only, confirmed by SOW-03 R-3/R-4 and re-confirmed here: no installed, running instance exists on this host."
    gate: "find / -iname '*.plist'; ls ~/Library/LaunchAgents/"
  - claim: q1-q2-do-not-gate-this-declaration
    state: SHIPPED
    commit: self
    check: "RULING-420 H2 (cited in SOW-03's open_questions, both RESOLVED) states explicitly: the roles/-lease debt does NOT gate RESTING-DRY-RUN; its deadline is before T0 live half is declared live. This declaration is RESTING-DRY-RUN, not live-half declaration -- the gate RULING-420 actually names does not apply here. Confirmed by re-reading RULING-420 H2's own text, not inferred from SOW-03's summary of it."
    gate: "grep -n 'H2' projects/zero-employee/ruling/RULING-420-*.md"
  - claim: r2-structural-proposal-remains-explicitly-unruled-not-folded-in
    state: FINDING
    commit: self
    check: "SOW-03 section 2 states R-2's structural-assertion proposal (proving probe 44a via zero-network-imports rather than counting emissions) is 'UNRULED. Do not read this section as settled,' awaiting Sparring confirm-or-strike. This closeout does not rule on it, does not fold it into RESTING-DRY-RUN's scope, and does not claim SOW-03's open items are all resolved -- only that the specific done_when criteria for RESTING-DRY-RUN (brief 42's own definition: C1-C4 + F-a integrated) are met. R-2 stays open, owed to Sparring, unchanged by this filing."
    gate: "none — a scope-discipline claim about what this filing does NOT do, not a runnable check"
  - claim: dependency-map-cursor-advanced-step4-done-step5-now
    state: SHIPPED
    commit: self
    check: "projects/zero-employee/sow/consolidated-dependency-map/consolidated-dependency-map-SOW-01-eight-programs-one-owner-per-mechanism.md execution cursor edited in place (established practice per commit e8f83f4d, no rev-bump on that file's own history): step 4 moves DONE -> RESTING-DRY-RUN declared, citing this SOW; step 5 (RIM0 Rev 2) becomes NOW ►. Exactly one row carries NOW ► after the edit, per the map's own §0 rule -- verified by grep before commit."
    gate: "grep -c 'NOW  ►' projects/zero-employee/sow/consolidated-dependency-map/consolidated-dependency-map-SOW-01-eight-programs-one-owner-per-mechanism.md -> expect exactly 1"
---

# WATCHDOG T0 + STAGE A Rev 4 — RESTING-DRY-RUN declared; dependency-map cursor advances to step 5

SOW-03 held the evidence and deliberately did not raise it — "raising it is the
stream's filing act." This is that filing act, performed by the same Master
chain that authored SOW-01 through SOW-03 (RULING-004: Master files SOWs too),
re-verifying rather than trusting the prior rev's transcript.

## 1. Re-verification, fresh, against a newer trunk head than SOW-03 used

SOW-03 verified its five ancestor SHAs against `origin/main` at `348851bf`.
This filing re-ran the identical five checks against `origin/main` at
`37ad8d42` (fetched fresh this session) — a different, later head, same
result: all five still `ANCESTOR-YES`. This is not re-stating SOW-03's
output; it is independently reproducing it at a point in time SOW-03 could
not have checked.

`~/Library/LaunchAgents/` and a full-filesystem `*.plist` sweep confirm the
same live-half-unbuilt state SOW-03 recorded — two unrelated LaunchAgents
present (`ai.openclaw.gateway.plist`, `homebrew.mxcl.ollama.plist`), no
watchdog instance, template file only.

## 2. Why q1/q2 do not gate this, re-read rather than assumed from SOW-03's summary

RULING-420 H2, read directly rather than taken on SOW-03's paraphrase: the
`roles/`-lease debt (six sites needing a C2-live-proof expiry note) is owed
**before the T0 live half is declared live** — a different, later milestone
than `RESTING-DRY-RUN`. This declaration does not touch the live half. The
gate RULING-420 actually names is not implicated here.

## 3. What this filing does NOT settle, named so it is not assumed

**R-2 (probe 44a's structural-assertion proposal) is still unruled**, exactly
as SOW-03 left it, awaiting Sparring confirm-or-strike. This closeout's scope
is narrowly `RESTING-DRY-RUN` per brief 42's own definition (C1–C4 integrated,
F-a cured) — it does not fold R-2 in, and a reader should not infer R-2 is
settled because this chain reached `status: SHIPPED`. `open_questions` q1/q2
stay `RESOLVED` (per RULING-420) but their *execution* — the actual `roles/`
edits at six sites — remains owed to whoever holds or is granted that lease,
unchanged by this filing.

## 4. Dependency-map cursor, advanced in the same commit

```text
DONE     step 4  T0 R1/R2/R3 pass -> RESTING-DRY-RUN declared      (this SOW, n:4)
NOW  ►   step 5  RIM0 Rev 2 -- exact-head preflight + new release   (row 7)
```

Per the map's own §0 rule ("exactly one row carries `NOW ►` at any time"),
verified by grep before this commit lands: step 4 moves to `DONE`, step 5
becomes the sole `NOW ►` row. No other row is touched. One owner, one clock,
per the map's own discipline — this filing does not begin step 5's work, it
only advances the cursor to name it as next.

## 5. Resume pointer

Step 5 (RIM0 Rev 2) is next. This chain (`watchdog-t0-orgchart-stage-a`) is
`status: SHIPPED` and closed — any future watchdog T0 work is new, separate
work with its own charter, not a further rev of this chain.
