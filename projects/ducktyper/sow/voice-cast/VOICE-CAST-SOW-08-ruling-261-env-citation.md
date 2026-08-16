---
sow: voice-cast
project: ducktyper
rev: a
n: 8
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "7"
status: SHIPPED
lifecycle: HANDOVER
issue_first: true
standdown_cause: DOD-MET
standdown_ground: "no new work in this rev — a required citation-only addendum per an operator directive that landed after SOW-07 was filed. §5 forbids editing a filed SOW in place, so this is a new rev rather than a correction to SOW-07."
next_three_acts: ["Master or a fresh stream: merge feat/voice-cast-002 after review (unchanged from SOW-07)", "next worktree provisioning: use RULING-261's symlink ritual, not the copy-dedup one this session used", "whoever regenerates capabilities.generated.json/CAPABILITIES.md next: see SOW-07 Finding 1"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-voice-cast
branch: feat/voice-cast-002
last_host: rodbot
last_head_sow_repo: 8b524f4
last_head_work_repo: ducktyper@38490e35e339f8b4cd73bf351d47d25b4119574e
ledger:
  - claim: env-provisioning-method-cited-against-ruling-261
    state: FINDING
    commit: self
    check: "none — a citation record, not a runnable check. This session's worktree provisioning (before RULING-261 landed) followed the then-current CLAUDE.md 10 step 2 wording: copy root .env, deduplicated (duplicate KEY=VALUE lines collapsed to one, preferring the last non-empty value per key — done via a blind awk transform, never reading .env content, consistent with the never-read-.env rule). RULING-261 (org repo, projects/ducktyper/ruling/RULING-261-env-symlink-not-copy.md, landed as commit 7935700 concurrently with this session's own commits) supersedes that wording: ln -s <main-checkout>/.env <worktree>/.env, symlink not copy. No rework needed: make verify-full ran green twice (SOW-07 s5) and git push's pre-push gate ran green a third time under the copy-dedup .env this session provisioned, so the deviation was not load-bearing for anything already shipped. Recorded per the operator directive's own citation request."
---

# SOW-08 — citation-only addendum: RULING-261 (.env symlink, not copy)

No new code work in this revision. SOW-07 (n:7) already shipped and is the operative
record for the E305/E003 rider — this rev exists only because `RULING-261-env-symlink-
not-copy.md` landed in the org repo (commit `7935700`) after SOW-07 was filed, and the
operator directive asked for a citation if this session's `.env` handling deviated from
it. It did: this session's worktree provisioning (`ducktyper-voice-cast`, per the
then-current CLAUDE.md §10 step 2) copied root `.env` with a deduplication pass —
blind, via `awk`, never reading the file's contents (the never-read-.env rule held
throughout; the copy was byte-transform-only, no key/value ever appeared in this
session's output). RULING-261 supersedes that wording with a symlink
(`ln -s <main-checkout>/.env <worktree>/.env`).

**Why no rework:** the copy-dedup `.env` was never the thing under test. Both
`make verify-full` certification runs (SOW-07 §5) and the `git push` pre-push gate ran
green under it, and none of SOW-07's three shipped ledger claims depend on `.env`
contents in any way — the E305/E003 fixes are compiler-logic and content-file changes,
not env-configuration-dependent. Re-provisioning the worktree with a symlink now would
touch nothing this SOW's ledger claims about; it's next-provisioning guidance (see
`next_three_acts`), not a retroactive fix.

## Channel audit

All decisions/findings this session are filed in the SOW chain: yes. This addendum is
itself the citation the operator directive asked for — filed here rather than left in
chat, per §CHANNEL-DISCIPLINE.
