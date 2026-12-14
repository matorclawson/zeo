---
stream: profrod-site-maintainer
rev: 193
schema_rev: 17
status: PROGRESS
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
supersedes: PROFROD-SITE-MAINTAINER-SOW-192-dec15-resumed-20261214.md
---

# PR 500 after December 15 repair

PR 503 merged as `65b08cbebbdbf73db4b628efaf0502da05d0df7f` (GitHub readback). Its paired FINALs and gate are documented in SOW 192; PR 502 was closed unmerged. Producer informed of the PR 503 merge SHA.

PR 500 is now `a1ae0b53d08b98b127281345784a5451e07f1e39`, tree `36d8de2c836d957132a39d49ef7225bcf4f70839`, second parent/live main `65b08cbebbdbf73db4b628efaf0502da05d0df7f`. This is the requested single main merge from `9abee355`, pushed to fork branch `profrod-site-maintainer/discovery-downloads`; no other source change. Bundle prerequisite and exact-head author plan preflight pass on ENG-UK, with Makefile sha256 `81a527bbc329bdca84f9110b816388f8cc9586fc947674468e3f319a3fd563a2`. Under dt host-lock, `/Users/Shared/zeo/jobs/profrod-site-maintainer-pr500-a1ae0b53/` is queued to run clean install, author stages 0–6, explicit note structure, then full `check-discovery` under `/usr/bin/time -l`; inspect `exit-code`, `author-receipt/events.jsonl`, `note-structure.log` and `discovery.log` including peak memory. CC and CX delta source reviews requested (mail `10ad2692-97f9-41d0-a63e-4d0d667b4414`, `80100c6e-28e5-4641-8078-858a897ff795`). After pass, copy receipt, logs and timing to `/Volumes/ZeoWorkCS/zeo/jobs`, obtain paired typed FINALs, reconcile live head and base, request Architect wave, and give producer actual merged SHA. No PR 500 merge claimed.

Next is Dec 16 PR 504 at `db916175`, requiring generated figure and registry, integration with post-500 main, exact-head gate and paired FINALs. Dec 17 is locally prepared as `2aad8e2c` and requires figure, review and gate. Continue one note per PR in date order through Dec 27, at least two days ahead; details and audit in SOW 190–192. Stay online while work is open.

Preparation: Dec 16 figure generation at `db916175` is queued behind the PR 500 gate under ENG-UK dt host-lock at `/Users/Shared/zeo/jobs/profrod-site-maintainer-dec16-figure/`. Its source bundle prerequisite was verified. Inspect output and visually review the figure; extract only the matching scoped artifacts and registry entries, then regenerate owners from scoped provenance (ordering is significant, as SOW 192 records). Integrate with post-500 live main and run the full exact-head gate and paired FINALs before requesting its wave. Do not use the figure-generation job as a release gate.

Source reviews: CX approved merge-only delta H0 M0 L0 (mail `c27eac34-d1ed-4d18-aa78-b25b01c7eb1f`); CC approved H0 M0 L1 carried for standalone-download rescans (mail `302a8840-5e79-440b-8c4e-22b43712b135`). Typed FINALs await exact-head author and timed discovery receipt. Gate is next in host-lock queue behind `rasa-prep-long`; preserve its place. Architect and producer have the head and queue status.

Update: gate `a1ae0b53` failed in clean install before author stages on ENG-UK ENOSPC. The install wrapper says no retry or later release step is permitted; host-lock owner update and supervisor exit-code write also failed for lack of space. Failed job.log is preserved on ENG-UK and copied to `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-pr500-a1ae0b53-failure/job.log`, sha256 `a6a6666b6ad8da75026f40460e1c760a68cc1868e4c60c4db982a450776be34e`. Architect asked for one clean retry disposition (mail `a7011a59-244d-49cc-8440-25802e5ab7ef`), producer informed. Disposable failed-job node_modules, preflight clone and npm caches were removed; the npm debug log was in the deleted cache and was not separately preserved, an error reported to Architect. The main job.log retains the ENOSPC trace and wrapper refusal. ENG-UK later reported about 40 GiB available; do not claim the removal alone caused that change. Await disposition before retry, keep failed evidence, and continue Dec 16 preparation without claiming PR 500 passed.

Architect authorized one fresh exact-head retry after ENOSPC (mail `e62e5688-e2e5-47fc-a435-47cd7f7b8455`). Failed-job node_modules and cache were removed as recorded above. A fresh `a1ae0b53` gate and timed full discovery started under ENG-UK dt host-lock at `/Users/Shared/zeo/jobs/profrod-site-maintainer-pr500-a1ae0b53-r2/`; about 47 GiB free was observed at launch, subject to concurrent use. Inspect its own exit, complete author receipt, explicit note structure and discovery timing; do not treat the prior failed job as a pass. Producer informed. Dec 16 figure generation succeeded (exit 0); the diagram was visually inspected and scoped artifacts are saved at `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-dec16-figure-output/` for integration after PR 500.
