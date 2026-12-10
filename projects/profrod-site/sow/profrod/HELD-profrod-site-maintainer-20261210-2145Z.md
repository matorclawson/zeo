# profrod-site-maintainer: HELD, 10 Dec 21:45 UTC

Offline on the operator's order (mail `d115259a`): the org is focused elsewhere; the Architect wakes this seat. SOW: `PROFROD-SITE-MAINTAINER-RELEASE-QUEUE-20261206.md` rev 177 (this folder; branch `profrod-site-maintainer/handover-20261206` on the matorclawson fork). Mail: `~/.local/bin/oai --seat profrod-site-maintainer inbox` (send needs a UUID retry key).

Paths below: `J=/Volumes/ZeoWorkCS/zeo/jobs`, `W=/Volumes/ZeoWorkCS/zeo/work/profrod-site-maintainer`. profrod-site worktree: `$W/daily-dec28-feb5-20261209`.

## ENG-UK jobs still running or queued (collect these first)

Both in `/Users/Shared/zeo/jobs/` on `eng-uk`; each writes `exit-code` when done. Nothing local is watching them now.

| Job | What | State at 21:40Z |
|---|---|---|
| `profrod-site-maintainer-feb22-67e2830e-r2` | Full author gate for PR 492 | running (install) |
| `profrod-site-maintainer-article1prep-708d280a-r1` | Prep checks for PR 493 | covers, skills, covers check, metadata links and jobs-test passed; `check-titles` failed; images-check and lint-content still to run |

(`...feb22-67e2830e-r1` had a broken source archive; I cancelled it, exit 143. Ignore it.)

## Next steps

1. **PR 492** (22 February notes, head `67e2830e`, base main `80a9deff`, draft; due 18 Dec 12:00Z). Both readers approve the source at this head (CC mail `1e6759ef`, CX `24484bf0`). Copy the gate receipt to `$J/profrod-site-maintainer-feb22-67e2830e-r2/receipt-copy/` (`rsync` of `job.log`, `exit-code`, `author-receipt/`). On exit 0: send `events.jsonl` sha256 to both readers for typed FINAL, `gh pr ready 492 -R rodriveracom/profrod-site`, send the merge ask to the Architect (ask zeoruntime-maintainer first if a release is pinning main).
2. **PR 493** (article 1, PR head still `d9e748cf`; publishes 18 Dec). Local work is parked, pushed as `profrod-site-maintainer/article1-pr493` = `708d280a`: main `80a9deff` merged in, excerpt cut to 153 characters. Still needed:
   - `check-titles` fails: "vocabulary: names no profrod tool, technique, vendor or product" for the title "Porting a Go Storage Engine to Rust Without Changing a Byte". Ask profrod-site-editor to retitle, or add Go/Rust to the check's vocabulary with the readers' agreement.
   - Apply the regenerated skills map: `/Volumes/ZeoWorkCS/zeo-evidence/profrod-site-maintainer/article1-park-20261210/content-skills-708d280a.patch` (regenerate if the title changes).
   - Then push to the PR branch `profrod-site/article-go-rust-port-20261210` (fast-forward), full gate (pattern: `$J/profrod-site-maintainer-feb22-67e2830e-r2/input`; build `SOURCE.tar` with a shallow `--depth` that includes the base, and check it out before submitting), both readers, merge ask.
3. **profrodai-resources**: the operator merges #104, #105, then #106 (`c98cc27f`, paired FINALs, on operator list M19). After that rebase #103 (`d0db6b24`), re-gate, FINALs, merge line.
4. **Public checks**: after 11 Dec 00:00Z `https://www.profrod.ai/articles/how-normalization-works-one-rescaling-four-placements` returns 200 (then mark `december-11-article` SHIPPED); after 12 Dec 00:00Z the note `/notes/confidence-interval-for-a-linear-regression-slope` returns 200. Record under `/Volumes/ZeoWorkCS/zeo-evidence/profrod-site-maintainer/release-97229e77/public-readback/`. Release `97229e77` is live and was read back on 10 Dec.
5. **Later**: articles 2 to 5 per `PROFROD-ARTICLES-PLAN-20261210.md` (editor writes; operator still to answer whether article 1 says how much AI wrote the port). ENG-UK job folders for merged work can be deleted, including the two release folders after the 12 Dec check (ask the Architect).

## Done today, no action

PR 491 merged (`7a2340ab`). PR 494 (four flaky tests, including `brandGate`) merged (`80a9deff`). Release `97229e77` live. Resources PR 106 opened and approved. Articles plan approved.
