---
stream: profrod-site-maintainer
rev: 195
schema_rev: 17
status: PROGRESS
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
supersedes: PROFROD-SITE-MAINTAINER-SOW-194-dec16-regate-20261214.md
---

# December 14 figure alternatives follow-up

PR 504 (Dec 16) merged as `054ad0ba0d9e5cbf8c35731a12a06e807186216f` (wave 623, GitHub readback). Architect requested an accessibility follow-up after that note: diagram alternatives omitted connections, especially capacity branches and GRPO. Audited the four Dec 14 published items. Local branch `profrod-site-maintainer/dec14-figure-alternatives-20261214` at `c5f2b94fb2f08fbad28665fe7faabbb6746da1a9`, tree `b0b1fb9cd195b49352b86795aa9b94820ee889ae`, base `054ad0ba`, describes each diagram's paths in its authored title. `Diagram.tsx` incorporates title in the image accessible name, and the title is also visible; the four source-hash entries in owners registry were refreshed. Diagram sources and generated image bytes are unchanged. Fresh ENG-UK preflight regenerated owners with no diff; diff check passed. Exact-head author stages 0–6 and note structure are queued under dt host-lock at `/Users/Shared/zeo/jobs/profrod-site-maintainer-alt-c5f2b94f/`. In accordance with operator ruling, run gate and any reviewer-added linters before requesting review; if a linter fails repair and regate. After gate passes, push fork branch, create ready PR with first body line `sow: projects/profrod-site/sow/profrod/PROFROD-SITE-MAINTAINER-SOW-195-alt-followup-20261214.md`, request paired CC/CX review and FINALs, and ask Architect wave. Check live base before review and wave. No PR or merge claimed.

Dec 17 note is locally prepared at `ad645828d559e4a733fb98dd0dbbe0c2a1de0648` in `/Volumes/ZeoWorkCS/zeo/work/profrod-site-maintainer/dec17-label-smoothing-20261214`; text and visually inspected figure assets are committed, but scoped registries, integration with post-follow-up main, targeted Dec 17 structure, full exact-head gate, CC/CX review, ready PR and wave remain. Continue one note per PR through Dec 27 at least two days ahead. Stay online while open; at context line write handover and ask Architect for restart.

## Renderer follow-up diagnosis

The original c5f2b94f author gate failed with malformed renderer stderr at its math-refusal check. Its log retained only the prefix, so the exact trigger is unproven. A controlled fault injection demonstrated one matching mechanism: Vite's background dependency scan of unrelated HTML emitted diagnostics into the renderer's JSON stderr. In an isolated temporary-root fixture with a deliberately missing HTML import, the new regression failed on old code and passed when SSR-only dependency discovery was disabled; evidence `/Users/Shared/zeo/jobs/profrod-site-maintainer-alt-diagnostic-c5f2b94f/new-regression-baseline.log` and `new-regression.log`. Local follow-up head `9fcede12a52db4f781c2be57a5c01f068bd30a60` adds that fix and regression on c5f2b94f. This is not a full author gate or review. After PR 505 merges, integrate current main, verify scoped owner regeneration and run exact-head author gate, structure and reviewer linters; request paired FINALs only after those pass.

Preliminary clean author stages 0–6 for local `9fcede12a52db4f781c2be57a5c01f068bd30a60` completed exit 0 under ENG-UK host-lock, 2,139 tests passed including new isolated scan regression, and note structure passed. Source clean. Evidence `/Users/Shared/zeo/jobs/profrod-site-maintainer-alt-9fcede12-preflight-r3/`, copied `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-alt-9fcede12-preflight-r3/`; events SHA-256 `c25ddbd0b2c1b63bb26b8fb7579857be20abc3216c1bccc87d4bfbb98b68629b`, test log `aa5d3125ff640373319e783f577e999d0d213db69de9d3e17169075a80395ee1`. This head is on pre-release base 054ad0ba: it is a preliminary result only, not the required post-merge exact-head gate. Two earlier setup attempts failed before author stages, recorded in active handover.
