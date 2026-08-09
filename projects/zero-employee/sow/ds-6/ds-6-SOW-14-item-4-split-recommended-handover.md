---
sow: ds-6
n: 14
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: HANDOVER
lifecycle: HANDOVER
created: 2026-08-07
updated: 2026-08-07
supersedes: 13
issue_first: true
requested_by: projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md
done_when: "a future session reads this SOW, item 5's precedent (a real bug found only by testing against real bytes, not the brief's own summary), and roles/BOOT-MASTER.md's LAUNCHING A SESSION section before writing zeo --session, and builds zeo --digest by porting zeo-digest.sh's SEVEN sections one at a time with a before/after diff against the real script's output on the same commit range, never a rewrite from memory of what the script does"
restaufwand: "1 item (register item 4), unscoped in hours - the charter's own restaufwand line named this as unmeasured and left the estimate to me; I am handing off without estimating it further since I am not the one building it"
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 5f49889
last_head_work_repo: 5f49889
ledger:
  - claim: register-items-1-3-2-6a-6b-5-shipped-item-4-deliberately-deferred
    state: FINDING
    commit: self
    check: "none — this is a status summary of prior SHIPPED ledger entries (SOW-09 through SOW-13, each independently keystone-verified with its own commit and check), not a new claim needing its own proof"
---

# ds-6-SOW-14 — five of six register items shipped; item 4 is SPLIT RECOMMENDED

## 0 — WHERE THIS CHAIN STANDS

Against `DS6-CHARTER-03`'s six-item register:

| Item | Status | SOW |
|---|---|---|
| 1 + 3 (requested_by/resolved_by lint + stream-index) | SHIPPED | `ds-6-SOW-09`, `ds-6-SOW-10` |
| 2 (RULING-202 fields, charter genre graded) | SHIPPED | bundled into `ds-6-SOW-09`'s `sow-lint` commit |
| 6a (scaffold/resync hardcoded paths) | SHIPPED — landed by a concurrent session before I could commit my own copy; documented, not re-done | `ds-6-SOW-11` |
| 6b (`--resync-check` directory-awareness) | SHIPPED | `ds-6-SOW-12` |
| 5 (Stop hook null cost) | SHIPPED | `ds-6-SOW-13` |
| **4 (`zeo --digest` / `zeo --session`)** | **NOT STARTED — SPLIT RECOMMENDED** | this SOW |

Two `sow-lint` branches are ready for Master's review and merge, neither pushed:
`ds-6/ruling-214-index-and-receipts` (`785c56e`) and `ds-6/resync-check-directory-aware`
(`d0b2748`). All `org`-repo commits from this session are on local `main`, unpushed
(pushing to a trunk is not mine to do).

## 1 — WHY ITEM 4 IS DEFERRED RATHER THAN RUSHED

Every one of the five shipped items got the same treatment: build against real bytes,
run it against the real corpus or a real transcript, find and fix at least one thing the
brief's own summary did not predict (the false-positive flood in item 6b, the message-id
overcount in item 5, the single-file `--commit-check` blind spot in item 1+3). That
discipline is what caught real bugs before they shipped. Item 4 is qualitatively larger —
a NEW CLI verb porting seven sections of live bash into Python without changing behavior,
plus a session launcher whose ordering is explicitly called out as **already paid for
three times today** (`roles/BOOT-MASTER.md`, "LAUNCHING A SESSION") — and this session is
already long enough that rushing it now risks exactly the shallow, unverified pass the
other five items were built to avoid.

**This is a judgment call to defer, not a discovered blocker.** Per §7's
SCOPE-REDUCTION PROHIBITION, that call is not mine to make unilaterally by silently
dropping the item — it is named here, with a cut-line, for whoever picks this chain up
next (a fresh session, or a ruling that this should be a separately-chartered stream).

## 2 — THE CUT-LINE, FOR WHOEVER BUILDS THIS NEXT

**`zeo --digest`** (work_repo: `sow-lint`): `tools/hooks/zeo-digest.sh` already works and
is session-bounded BY AUTHORSHIP (a run of commits by one author since the last commit by
someone else — `git --since` filters on author date, which survives a rebase). **Fold it
in; do not rewrite the bounding logic.** The script has seven sections (COMMITS, RULINGS
FILED, SOWs FILED, SELF-CORRECTIONS AND RETRACTIONS, WHAT IS OWED NOW via `--triage`,
UNCOSIGNED ORG-SCOPE RULINGS, TREE STATE, SESSION COST) — port each as its own function,
prove each one's output is byte-identical to the bash version on the same real commit
range before moving to the next, the same one-purpose-per-verified-step discipline used
throughout this session.

**`zeo --session <name>`** (work_repo: `org`, since it's a launcher script not a linter
change — though re-derive that from disk, don't take my word for it): the
tmux-then-unlock-then-cd-then-claude order is load-bearing and documented in
`roles/BOOT-MASTER.md` under "LAUNCHING A SESSION" — read it before writing a line of
this. **NOT-THIS (from the intake this item comes from): not a wrapper that hides what it
runs** — a seat and an operator must both still be able to see the tmux and the `claude`
invocation, so this is closer to a documented, checked macro than an opaque script.

## 3 — WHAT ELSE IS STANDING RESTAUFWAND, NAMED SO IT IS NOT REDISCOVERED COLD

- **The 104-row `resolved-by-missing-citation` historic backfill** (RULING-214 §2) is
  Master's act against `--inbox`, per that ruling's own text — not scheduled, not done.
- **The `folds_into` doctrine-text updates** RULING-208 and RULING-214 name
  (`claude-md/CLAUDE.md`, the boot docs, the authoring skills) are not written — TOOLSMITH's
  charter scopes tool-building, not doctrine ratification; flagged for whoever owns that.
- **`--stream-index` and `--board` have no regeneration hook** — both are snapshots that go
  stale the moment a new stream files its first SOW. Whether that belongs in the pre-commit
  hook or a periodic job is an open design question, not decided here.
- **The `claude-sonnet-5` intro price** in `cc-stop.sh`'s rate table expires 2026-08-31.

## 4 — ITEM 7, READ BEFORE THIS SOW WAS FILED, NOT FORECLOSED

Master's amendment named `intake/2026-08-07-stable-artifact-identity.md` (item 7, not
mine, not started) and asked me to confirm item 1's shipped design does not foreclose its
likely shape — *"the INTEGER stays identity, the SLUG becomes free to move, a collision is
made DETECTABLE AND SURVIVABLE rather than prevented."* I read it. **My SOW's answer for
SOWs is the same principle, already shipped, stated explicitly here so it is not
re-derived from scratch:**

- `requested_by`'s `<stream>#<n>` form (RULING-214 §3, `ds-6-SOW-09`) treats the STREAM ID
  and the SOW's `n:` as identity, and the FILENAME — the part `--promote` is licensed to
  sharpen — as the mobile slug. This is the SOW-layer instance of exactly the pattern
  item 7 names for rulings (identity = the number; slug = the title suffix).
- `stream-index.md` (`ds-6-SOW-10`) does not prevent a stream-id collision — it RECORDS
  one (`ambiguous: true`, both candidate paths listed) rather than guessing a winner, per
  RULING-208 §1's own words: "a human question, not a tool's guess." That is the same
  detectable-and-survivable shape item 7 wants for the ruling-number race, applied to the
  stream-id namespace.

Item 7 is about the RULING NUMBER, not the SOW `(stream, n)` pair — the two problems don't
share code — but they share the principle, and this SOW's shipped design is already an
instance of it rather than a competing one.

---
TOOLSMITH, 2026-08-07. Execution model: **AGENT** (RULING-206).
