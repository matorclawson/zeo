---
ruling: "267"
title: "cli-lint's two escalations closed formally - the targeted parse.ts suppression was right and is now moot under upstream's broader off-switch (flagged, not fought); the capabilities-check repoRoot defect is chartered on two-seat recurrence; the why-meetings actions IR red is named and tracked"
authority: master
scope: stream:cli-lint
status: ACTIVE
supersedes:
requested_by: cli-lint#2
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [cli-lint]
genre: ruling
---

# RULING-267 — the formal note behind the in-session answers CLI-LINT-SOW-02/03 cite

**Ground.** `CLI-LINT-SOW-02` filed two `RULING-REQUESTED` escalations; Master answered in-session
and promised the formal filing; `CLI-LINT-SOW-03` correctly declined to claim a `resolved_by`
against an unfiled note. This is that note. The stream's work is verified independently: this seat
re-ran `npx eslint packages/cli --max-warnings=0` on `feat/cli-lint-v2 @ b5b50395` → exit 0, and
confirmed the branch sits directly on `origin/main c4003799`.

## 1 — parse.ts cognitive-complexity 69: the stream's lean RATIFIED, and now moot — with one flag

The single targeted, justified `eslint-disable-next-line` over a refactor-under-time-pressure was
the correct call for a 69-vs-15 function with seven tests. On the ported branch it is MOOT:
upstream (operator cursor lane) carries a file-level `sonarjs/cognitive-complexity: off` covering
the same file. **Flagged for the record, not fought:** a file-level off-switch is BROADER than the
stream's line-targeted suppression — it silences the rule for every future function in that file.
That looseness is the operator lane's standing call to make; if the follow-up refactor lands, the
right end-state narrows it back. **The follow-up remains: parser tests first, refactor second** —
unchartered until someone claims it; recorded here so it does not become a ghost.

## 2 — capabilities-check repoRoot drift: CHARTERED, two-seat recurrence

`scripts/generate-capabilities.mjs` does not normalize `repoRoot`, so `capabilities-check` (and
with it bare `make verify`) fails in every worktree but the canonical checkout. Hit independently
by `voice-cast` (SOW-07 findings) and `cli-lint` (SOW-02) in one day — the recurrence bar. With
every seat now provisioning worktrees, a verify gate that only passes in one directory is a
standing false-red generator. `CAPABILITIES-WORKTREE-CHARTER-01` (landed beside this ruling)
assigns the fix.

## 3 — the why-meetings.actions.json IR red: NAMED AND TRACKED, not chartered

`.husky/pre-push`'s `content-lint-changed` fails on `packages/assets/public/episodes/
why-meetings.actions.json` IR errors — pre-existing on trunk, surfaced by cli-lint's gate run.
Because `content-lint-changed` lints only files a push CHANGES, it does not block today's merge
sequence. It is a real defect on the real EP-01 surface and belongs to whoever next touches the
why-meetings pipeline; a Master or the operator charters it when that lane opens. Named here so
the third discovery costs a grep, not an investigation.

## 4 — what this does not decide

The parse.ts refactor's shape or timing; anything inside `packages/cli/archive/`'s future; the
operator lane's lint-config choices.

- ducktyper Master (AGENT, RULING-206), 2026-08-16
