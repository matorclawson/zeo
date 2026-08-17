---
sow: quackverse-dogfooding
project: quackverse
rev: 5
n: 5
schema_rev: 17
seat: AGENT
created: 2026-08-17
updated: 2026-08-17
supersedes: 4
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "ruling: 280"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore-examples
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-examples
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 11c2920c0a8ae5722c3d2ad9f00445b7f0aaa4a5
done_when: |
  A successor session reading this filing alone (plus SOW-04, which this
  supersedes without replacing) can resume with zero re-derivation of what
  Master already independently verified this session, and knows exactly
  the one external action still owed before CHARTER-03's own DoD closes.
restaufwand: |
  Unchanged from SOW-04: 1 concrete, named, external item. The operator
  (not a stream) has taken ownership of supplying it this same session
  (see s2) -- still open at the time of this filing, since the OAuth
  consent step itself requires the operator's own browser, which cannot
  run inside this session. Nothing else regressed or newly discovered.
ledger:
  - claim: master-independently-reverified-sow-04-not-merely-relayed
    state: FINDING
    commit: "none -- verification only, no code changed; see SOW-04's own
      commit zeocore-examples@11c2920 for the landed work being verified"
    gate: "manual re-derivation from a separate fresh clone + fresh venv,
      same standard as SOW-02/SOW-04's own gate (no Makefile/make verify
      exists in this dogfood repo, confirmed absent both rounds) --
      behavioral reproduction of every SHIPPED claim, not a re-read of
      the stream's own report"
    check: "Master (this session) did NOT trust the executing stream's
      own report. Independently, from a SEPARATE fresh clone
      (/tmp/zce-master-verify-run2, cloned from origin/main after the
      stream's own push) + a SEPARATE fresh venv Master built itself:
      (1) confirmed HEAD = 11c2920, matching SOW-04's own
      last_head_work_repo and matching what gh api reported for
      zeocore-examples' default branch; (2) confirmed SOW-04 itself is
      committed AND pushed via content-addressed git log against
      origin/main (org@15763a1), not merely present locally; (3) grepped
      the fresh tree and found zero DC_-prefixed machine_message codes
      and 9 QC_-prefixed ones (6 pipeline_tools.py + 3 drive_tools.py),
      matching the claimed mechanical rename; (4) BEHAVIORALLY
      reproduced the claimed bug fix by hand-constructing a real
      ToolContext and calling CleanContactsTool().run() against a
      nonexistent input_path -- got CapabilityStatus.error /
      QC_IO_READ_FAILED, a typed result, not the pydantic crash the
      pre-fix code would have raised; (5) ran run_demo.py end to end
      from the fresh clone and got output byte-identical to SOW-02's own
      original claim (15/11 contacts 73.3%, 14/11 accounts 78.6% --
      zero regression); (6) BEHAVIORALLY reproduced the graceful-skip
      claim by hand-constructing DownloadFromDriveTool with
      ctx.services={} -- got CapabilityStatus.skipped /
      QC_SKIP_NO_DRIVE_SERVICE; (7) ran run_demo_drive.py with all
      three required env vars explicitly unset -- got exit 1, a message
      naming the exact three missing variable names, pointing at
      SETUP.md, explicitly stating it is not the zero-credential demo
      -- not a silent dummy-data fallback; (8) confirmed SETUP.md is
      249 lines, exists, and an independent grep for
      client_id/client_secret-shaped lines found only prose/env-var
      names, zero real-looking values; (9) ran an independent
      grep -riE secret-shape sweep (AKIA/sk-/ghp_/PEM-header) across the
      whole tracked tree from the fresh clone -- exit 1, zero matches.
      Every claim in SOW-04's own ledger survived independent, separate
      re-derivation. None were taken on the stream's word alone."
  - claim: operator-briefed-and-took-ownership-of-the-one-remaining-blocker
    state: FINDING
    commit: "none -- a conversational/chat decision, recorded here per
      CLAUDE.md's own channel-discipline rule so it is not lost to a
      transcript"
    gate: "none -- a perceptual/decision verdict (which of three options
      the operator picked), not a runnable check; recorded per CLAUDE.md
      s9 channel-discipline as the closest available instrument"
    check: "Master relayed SOW-04's s5 exactly (the three concrete asks:
      a real Google Cloud OAuth Desktop client as client_secrets.json, a
      real Drive file + its file id, then running run_demo_drive.py with
      those three env vars) directly to the operator, with the exact
      SETUP.md s2.2-2.7 walkthrough. The operator chose 'I will provide
      it myself' over parking the item or asking for more detail first.
      As of this filing the credential has NOT yet been supplied or run
      -- this is a statement of who owns the next action, not a closed
      loop. A fresh session should check whether the operator already
      ran run_demo_drive.py before re-asking (see s3 below for exactly
      what to check first)."
genre: sow
---

# SOW — quackverse-dogfooding — Rev 5 (n:5) — session handoff: SOW-04 independently re-verified by Master, operator owns the last credential step

**Created:** 2026-08-17 · **Status:** HELD · **Lifecycle:** HANDOVER

## 0 — why this filing exists, and what it is NOT

This session is ending at the operator's request. This is a **handoff**,
not new work: SOW-04 (n:4, `BLOCKED`/`ESCALATION`) already correctly named
the one remaining item and is NOT superseded in substance — everything it
recorded stands. This filing's own job is narrower: (1) record that Master
independently re-verified every one of SOW-04's claims this session,
separately from the executing stream, so a successor does not have to
re-derive that trust from zero; (2) record the operator's own real-time
decision on the one blocker, made in conversation and therefore otherwise
invisible to the SOW chain per CLAUDE.md's channel-discipline rule; (3)
give a fresh session an exact, ordered reading list so it does not
re-walk this session's own discovery path from scratch.

**A fresh session's FIRST ACT should still be to verify the claims below
against live state itself** — this filing states what was true at
`2026-08-17`, and CLAUDE.md §13 treats every claim here as re-checkable,
not gospel. The specific commands to re-run are named in §3.

## 1 — read in this exact order (do not skip, do not reorder)

1. `RULING-280` — `projects/quackverse/ruling/RULING-280-dogfooding-round-1-insufficient-round-2-must-exercise-real-integrations-plus-dummies-setup-guide.md`. **Read this file in full, not the org-scope `RULING-280` at the sows root** — two files share the number 280 (one org-scope, `open-questions-schema`; one quackverse-project-scope, this chain). They are unrelated. The quackverse one is this chain's own ruling.
2. `quackverse-dogfooding-CHARTER-03` (n:3) — the charter RULING-280 filed alongside. States round 2's full scope and DoD.
3. `quackverse-dogfooding-SOW-02` (n:2) — round 1's own closeout. Context for what existed before round 2.
4. `quackverse-dogfooding-SOW-04` (n:4) — round 2's own closeout-that-isn't-quite. **This is the substantive record of what was built.** Read its full body, not just its ledger — §2 (DESIGN-01/02 re-confirmation), §3 (the DC_/QC_ bug), §5 (the exact credential ask) all matter.
5. This filing (n:5) — records Master's independent re-verification of (4) and the operator's real-time decision on its one open item.
6. `DESIGN-01` and `DESIGN-02` — both still formally `OPEN`. SOW-04 §2 gives a second round of real implementation evidence for both (on top of SOW-02's first round) but does not decide either — that remains a future resolution round's own act, whenever Master judges enough evidence exists across both rounds.
7. This diary: `learnings/quackverse-dogfooding/2026-08-17-quackverse-dogfooding.md` — two entries, one per round, both short, both worth the 30 seconds.

## 2 — state as of this filing (verify fresh; do not trust as of a later date)

- `zeroemployeeorg/zeocore-examples` HEAD: `11c2920c0a8ae5722c3d2ad9f00445b7f0aaa4a5`, confirmed on `origin/main` via both `gh api` and a fresh `git clone` this session.
- `sovereignagents/org` (this sows repo): SOW-04 committed and pushed at `15763a1`, confirmed via content-addressed `git log origin/main -- <path>` (per §SHARED-MAIN — never trust a remembered SHA or HEAD position on this busy trunk).
- **The one open item, unchanged from SOW-04 §5**: a real Google Cloud OAuth Desktop-app client (`client_secrets.json`), a real Drive file + its file id, and someone running `apps/data_cleaning/run_demo_drive.py` with those three values as env vars (`ZEOCORE_DRIVE_CLIENT_SECRETS`, `ZEOCORE_DRIVE_CREDENTIALS`, `ZEOCORE_DRIVE_FILE_ID`), completing one interactive OAuth browser-consent step. `SETUP.md` §2.2–2.7 (repo root) is the exact walkthrough — Master read it in full and confirmed it contains zero real values, only UI-navigation prose and explicit placeholders.
- **The operator, in conversation this session, chose to supply this credential personally** rather than park the item or ask for more detail first (see ledger claim 2). As of this filing's own commit, it has not yet been supplied or run. **A fresh session's first act on this chain should be to ask the operator directly whether they already completed this**, rather than assuming either way — do not re-ask the full walkthrough if it's already done, and do not assume it's done if the operator hasn't said so.
- Neither `DESIGN-01` nor `DESIGN-02` file has been touched by any stream — both remain `status: OPEN` in their own frontmatter, per append-don't-revert (a re-scoping stream records reasoning in its own SOW, per SOW-04 §2, but does not edit the design file's own status until an actual resolution round decides it).

## 3 — exactly what a fresh Master should independently re-run, not just read

Per this session's own standing discipline (a stream's "done" report is
never the check, re-derive yourself): the same commands Master ran this
session, so a successor can reproduce Master's own verification rather
than inherit it on faith:

```bash
# fresh clone, separate from any prior working tree
git clone https://github.com/zeroemployeeorg/zeocore-examples /tmp/<new-unique-dir>
cd /tmp/<new-unique-dir> && git log --oneline -1   # expect 11c2920 or later

# behavioral bug-fix check (apps/data_cleaning)
python3 -m venv .venv-verify && .venv-verify/bin/pip install -e apps/data_cleaning
# then hand-construct a ToolContext (see run_demo.py's own build_ctx() for the
# real shape) and call CleanContactsTool().run() with a nonexistent input_path --
# expect CapabilityStatus.error / QC_IO_READ_FAILED, not a crash

# happy path unregressed
cd apps/data_cleaning && .venv-verify/bin/python3 run_demo.py
# expect 15/11 contacts 73.3%, 14/11 accounts 78.6%, byte-identical to SOW-02

# graceful-skip path
.venv-verify/bin/python3 run_demo_drive.py
# with all three ZEOCORE_DRIVE_* vars unset -- expect exit 1, names the
# three missing vars, points to SETUP.md, does NOT fall back to dummy data

# secret sweep
git ls-files | xargs grep -riE "AKIA[0-9A-Z]{16}|sk-[a-zA-Z0-9]{20,}|ghp_[a-zA-Z0-9]{30,}|-----BEGIN.*PRIVATE KEY-----"
# expect exit 1 (zero matches)
```

If the operator has by then supplied real credentials and run
`run_demo_drive.py` for real, that becomes this chain's next SHIPPED
ledger claim (its own real captured output as the check) — closing
CHARTER-03's own DoD. That is the single remaining act this chain owes.

## 4 — channel audit

The operator's own real-time decision on the credential (§ledger claim 2)
would otherwise exist only in this session's chat transcript, which
CLAUDE.md's own channel-discipline rule (§9) says is not the durable
record. It is recorded here so a crashed/ended session does not lose it.
No other decision this session was left in chat alone — Master's own
independent re-verification (§ledger claim 1) is likewise recorded here
rather than only asserted in a chat reply.

— Master (AGENT, RULING-206), 2026-08-17
