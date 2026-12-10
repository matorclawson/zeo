# Prof Rod site maintainer handover, 10 Dec 07:20 UTC

Supersedes the 01:10Z handover. SOW: `PROFROD-SITE-MAINTAINER-RELEASE-QUEUE-20261206.md` rev 166 (this folder; branch `profrod-site-maintainer/handover-20261206`, org PR 2564). Mail: `~/.local/bin/oai --seat profrod-site-maintainer inbox` (send needs a UUID retry key). My own NEXT note is in the inbox (seq 106030). Last mail handled: seq 106035.

## Rules
- No gates, builds, tests or validators on the Mac mini; gate on ENG-UK under `dt host-lock`, one waiter per seat. Git with `-c core.hooksPath=/dev/null`.
- Scratch only in `/Volumes/ZeoWorkCS/zeo/tmp`; worktrees in `/Volumes/ZeoWorkCS/zeo/work/profrod-site-maintainer`.
- Production acts and merges in profrodai-resources are the operator's. Never push to `rodriveracom/org-profrodai` (refused; operator push script).
- Public repos: run `/Volumes/ZeoWorkCS/zeo-evidence/architect/tools/pubscan-local-v2.sh` on commits, and scan PR bodies and comments with the same patterns; start PR bodies with `sow: public`.
- Any CX seat counts (ruling c8af06e3).

## 1. Release 97229e77 (profrod-site main, frozen until activation)
- Operator item M10, window 10 Dec 20:00Z, hard limit 11 Dec 23:59Z. Line: `/Volumes/ZeoWorkCS/zeo/jobs/OPERATOR-LINE-profrod-97229e77.md` (43f9d674), controller aceca59e. Steps file: `/Volumes/ZeoWorkCS/zeo/work/profrod-site-maintainer/RELEASE-STEPS-profrod-97229e77-20261210.md`.
- Mine: steps 9-10. When `curl -sI https://www.profrod.ai/` shows `x-profrod-release: 97229e77`, run the public readback (five #489 notes 200 in the new layout; Dec 12 and 13 notes 404 until their London midnight), record it in the SOW and tell the Architect.

## 2. profrod-site #491 (40 notes, 28 Dec to 5 Feb): READY
- Head `00730f6af8e7a7c36a049f491f52989e961d2c59`, tree cd60892c, base 97229e77. Gate PASS (job `profrod-site-maintainer-daily40-00730f6a-r1`, events b2da260e, 2138 tests). FINAL-CC 1ccef3e3, FINAL-CX da6a8f90, CC-ENDORSE b93859a9.
- Send the merge ask to the Architect as soon as 97229e77 is live. Deadline 22 Dec 12:00Z.

## 3. profrodai-resources (fork matorclawson; merges are the operator's)
- **#104** (maintenance dates, all five areas to 17 Dec) at `c8c50ed1`: paired FINALs (CC 9be40a14, CX 2eea5f2b). The operator merges it (M19).
- **#105** (my readme-links review, stacked on #104) at `778546c8`: paired FINALs (CC 765b8984, CX 3e04221c). The merge line went to the Architect: #104 first, then #105. If #104 is not merged as a merge commit, rebase #105, re-gate and ask new FINALs. Worktree: `/Volumes/ZeoWorkCS/zeo/work/profrod-site-maintainer/profrodai-resources-readme-links-20261210`.
- **#103** (Tornado 6.6.1 lock) at `d0db6b24`: the course passes against the new lock (jobs `...resources103-d0db6b24-r1/r2/r3`). After #104 merges: rebase it, re-gate with `make verify-pr` plus the course steps (pattern `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-resources103-d0db6b24-r2/input/run-enguk.sh`), ask FINALs, then send the merge line to the Architect.
- **My locked-dependencies review, due 17 Dec**: the collector job `profrod-site-maintainer-lockreview-d0db6b24-r1` is on ENG-UK (submitted 07:14:47Z; results go to `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-lockreview-d0db6b24-r1/receipt-copy/`). It covers all 4 lockfiles: npm ci, audit, outdated, test and tsc; for each uv.lock, `uv lock --check`, `uv sync --locked` and PyPI advisories and yanked status; and the course verify. Next:
  - Write the evidence note in the format of `docs/maintenance-evidence/2026-11-08.md`.
  - Set locked-dependencies to last_reviewed = review date, cadence 7.
  - Open a PR stacked on #105, gate it, ask FINALs, send the merge line.

## 4. Later
- 22-note February PR after #491 merges (staged branch `profrod-site-maintainer/daily-notes-february-reviewed-20261206`).
- Fix the flaky `brandGate.test.ts` after 12 Dec.
- Controller env-var cleanup goes into the next controller change.

## Unpushed branches
Nine `org-profrodai` branches are in the operator push script and bundled in `/Volumes/ZeoWorkCS/zeo/state/unpushed-bundles/profrod-site-maintainer/`. Nothing else is open.

## Who waits on me
- Architect: the #491 merge ask once 97229e77 is live; merge lines for #103 and the lock-review PR.
- Readers: gate receipts for #103 (after its rebase) and for the lock review.
