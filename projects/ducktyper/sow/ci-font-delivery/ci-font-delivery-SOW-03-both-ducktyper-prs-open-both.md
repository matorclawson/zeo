---
sow: ci-font-delivery
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-09-03
updated: 2026-09-03
supersedes: b
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-ci-font-delivery
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/ci-font-delivery
branch: "fix/dtm6/ci-font-delivery-20260903 (font-delivery PR); fix/dtm6/cancelrender-hygiene-20260903 (hygiene PR)"
last_host: rodrivera
last_head_sow_repo: 89f2adb2
last_head_work_repo: c3da054f18db8335d7c95bd5f67d5bc1300885af
issue_first: true
requested_by: "Master dtm6 disposition on org PR #407, 2026-09-03"
ledger:
  - claim: jetbrains-mono-font-delivery-pr-open
    state: SHIPPED
    commit: ducktyper@ab6ef0cc
    check: "make verify-ci green on the branch before push (full log this session); git push triggered the repo's .husky/pre-push hook (content-lint-changed, hygiene-check, sfx-enum-check, lint-ci, typecheck, test) which ran to completion and succeeded, confirmed by the push landing and PR opening cleanly rather than being rejected"
    gate: "make verify-ci + .husky/pre-push (both run, both green)"
  - claim: cancelrender-hygiene-pr-open-four-files
    state: SHIPPED
    commit: ducktyper@f3b52130
    check: "same as above — make verify-ci green pre-push, .husky/pre-push (incl. lint-staged eslint --fix + prettier --write, no additional changes needed beyond what was already staged) ran to completion and succeeded on push"
    gate: "make verify-ci + .husky/pre-push (both run, both green)"
  - claim: both-prs-confirmed-open-via-gh-api
    state: SHIPPED
    commit: "n/a — a live GitHub API read, not a code landing"
    check: "gh pr view 121 --repo rodriveracom/ducktyper --json url,state -> OPEN https://github.com/rodriveracom/ducktyper/pull/121; gh pr view 122 --repo rodriveracom/ducktyper --json url,state -> OPEN https://github.com/rodriveracom/ducktyper/pull/122"
    gate: "none — direct API read is the ground truth here, not a build gate"
done_when: "Master (or whoever reviews zeroemployeeorg/ducktyper) merges both PRs; a fresh engine tag is cut with #121 and #122 in its base; the tag's own verify-publish run is green including the compose-fixture-smoke assertion that originally failed"
restaufwand: "1) PR review/merge on both #121 and #122 (Master's call, this stream does not merge); 2) the Space Grotesk/Source Serif 4 brand-fidelity decision, routed by Master to Principal/Operator — this stream is not chasing it further per Master's explicit bound; 3) packages/image's remotion-stub.tsx fix, dispatched by Master to a different stream (remotion-stub-cancelrender-export) — not this stream's; 4) once both PRs merge and (2)/(3) resolve, a fresh engine/v0.1.4 tag can be cut and its verify-publish run is the final proof this stream's whole charter closes"
---

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** HELD

# ci-font-delivery SOW-03 — both ducktyper PRs open, gates green, holding for review

Supersedes SOW-02 (`rev: b`). Both pieces of work Master authorized on org PR
[#407](https://github.com/rodriveracom/org-zeroemployeeorg/pull/407) are now
real commits on real branches with real, green gate runs, each its own PR
against `zeroemployeeorg/ducktyper`, per the one-concern-per-commit /
one-purpose-per-PR discipline:

- **Font-delivery:** `zeroemployeeorg/ducktyper` PR
  [#121](https://github.com/rodriveracom/ducktyper/pull/121), branch
  `fix/dtm6/ci-font-delivery-20260903`, commit `ab6ef0cc`. JetBrains Mono
  fetch+3c-verify step in `release.yml`, exactly as cleared.
- **cancelRender hygiene:** `zeroemployeeorg/ducktyper` PR
  [#122](https://github.com/rodriveracom/ducktyper/pull/122), branch
  `fix/dtm6/cancelrender-hygiene-20260903`, commit `f3b52130`, cut fresh
  from `origin/main` (`c3da054f`) rather than sharing history with the
  font-delivery branch — the two concerns never shared a commit. Cites the
  `packages/image` finding in its own body per Master's explicit
  instruction, so a reviewer doesn't mistake that known-red for something
  this PR caused.

## Mechanical note — active polling, not passive resumption

Master's own mid-session correction, folded in here so the pattern is
recorded: a sibling stream (`remotion-stub-cancelrender-export`) ended its
turn assuming it would be passively resumed once its own backgrounded
`make` run finished, and it wasn't — a raw background shell PID a stream
starts itself is not tracked the way a spawned agent's own
`run_in_background` call is from its caller's side. Corrected here before it
recurred: `make verify-ci`'s second certification run, and both `git push`
calls (each one re-triggers the full gate via `.husky/pre-push`, which
timed out at the tool's default 2-minute limit on the first attempt), were
all polled with an explicit `until ! ps -p <pid>; do sleep 5; done` block in
the same tool call that started them, never a bare "wait for the
notification."

## Commit separation, done deliberately

The two PRs never shared a branch history. Working-tree changes for both
were present together after SOW-02's session (release.yml +
FontRegistry.tsx + BrandFont.tsx + MonoFont.tsx + SerifFont.tsx, all
uncommitted). Sequence: staged and committed `release.yml` alone on the
existing `fix/dtm6/ci-font-delivery-20260903` branch first; `git stash`d
the remaining four `.tsx` files; cut a brand new branch
`fix/dtm6/cancelrender-hygiene-20260903` from a freshly-fetched
`origin/main` (confirmed still at `c3da054f`, unchanged since this stream's
provisioning); `git stash pop`d the four files onto that clean base;
committed there. `git diff --stat` checked after each stage to confirm
exactly the intended file set before every commit — no accidental carry-over
in either direction.

## Verification, both branches

`make verify-ci` was already certified green (this stream's previous rev)
on the combined 5-file diff before any commit was made. Both `git push`
invocations independently re-ran the equivalent gate via
`.husky/pre-push` (`content-lint-changed`, `hygiene-check`,
`sfx-enum-check`, `lint-ci`, `typecheck`, `test`) and both completed
successfully — confirmed by the push landing cleanly rather than being
rejected, not inferred from the earlier run alone. Each push was run as a
background process with its own PID, polled to completion in the same
tool call rather than assumed.

## Carry-forward / resume pointer

This stream's own chartered work is now **HELD**, not blocked — everything
this stream can do without someone else's review or a different seat's
decision is done. Resume triggers:

1. Either PR (#121, #122) gets review comments needing a response — resume
   and address them, new rev.
2. Master or Principal/Operator resolves the Space Grotesk/Source Serif 4
   brand-fidelity question — if it comes back to this stream (rather than a
   dedicated new one), resume from `restaufwand` item 2.
3. `remotion-stub-cancelrender-export` lands — worth a one-line follow-up
   check that `make verify-full`'s `build` stage is now clean end to end on
   these branches, not required for either PR to merge.
4. Both PRs merge — the natural CLOSEOUT trigger for this chain; a future
   rev should record the merge commits and, if a fresh `engine` tag is cut
   afterward, cite its `verify-publish` run as the terminal proof.
