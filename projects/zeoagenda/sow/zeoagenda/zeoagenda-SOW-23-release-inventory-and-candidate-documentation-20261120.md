---
sow: zeoagenda
n: 23
rev: 40
supersedes: 39
schema_rev: 17
project: zeoagenda
status: PROGRESS
lifecycle: TASK
genre: sow
created: "2026-11-20"
updated: "2026-11-20"
seat: zeoagenda-maintainer
requested_by: "Architect approved go ans_ae1f1a7e5c7cd79b and final Agenda-only msg-architect-arch-no-buffer-agenda-20261120"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeoagenda-maintainer/zeoagenda-SOW-03
work_repo: rodriveracom/zeoagenda
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
branch: zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
last_host: mac-mini
last_head_sow_repo: f36336805bba27755661cf605e2532ed9a1df66e
last_head_work_repo: 18d96c9ec95a6a85cccdcc6af9247b2dfec61ccd
restaufwand: 4
restaufwand_unit: hours_estimate_source_and_review_not_deployment_or_spend_allowance
done_when: "Typed durable one-shot create/inspect plus fixed authenticated callback dispatch, replay/unknown/expiry/restart and meaningful controls; exact Linux fullgate; zeoreviewer and zeoreviewer-cc; signature/merge before installation claims"
your_next: "Receive exact native module/format preparation and focused tests, repair evidenced failures, then freeze for full Linux qualification and paired readers"
worktrees:
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
    branch: zeoagenda-maintainer/zeoagenda-SOW-17-one-shot-jobs
    purpose: Approved minimal Agenda-only job service source; no reschedule or social credentials
    status: active
  - path: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoagenda/worktrees/zeoagenda-maintainer/zeoagenda-SOW-21-makefile-review-fixes
    branch: zeoagenda-maintainer/zeoagenda-SOW-21-makefile-review-fixes
    purpose: Registered LOW follow-up preserved, PR and gate deferred until jobs by Architect20:20
    status: active
---

sow: zeoagenda-SOW-23, release inventory step 1. Evidence cutoff: November 20, 2026, 20:35 UTC.

# Agenda release inventory

This is an inventory, not a release request. No candidate, tag, upload, promotion or installation was performed. Current main is b1052c680a4acc1c3fb6c432e2e5b21fe4a18c34. The separate jobs candidate is draft PR16 at18d96c9; its full qualification is pending.

| Item | Checked result |
|---|---|
| 1. Class | Service, with the agenda client and zeoagenda daemon command binaries. It is not a public Go library API. |
| 2. Visibility and target | GitHub API confirms rodriveracom/zeoagenda is private and active, default branch main. The approved target is public under zeroemployeeorg after the readiness checklist, not a visibility change already made. |
| 3. Tags and versions | GitHub tags and releases APIs both return empty lists. No release version exists. go.mod pins the build toolchain to Go1.27.0; that is not the product version. |
| 4. Artifact and publication/deployment | No published release artifact or installed release manifest is held. Main can build unversioned command binaries. Its make release currently verifies and creates a clean source archive only; it neither publishes a GitHub release nor promotes an immutable candidate. Gate outputs are not releases. A service bundle and migration list are needed. |
| 5. Consumers | Task/planning clients and optional Runtime/reminder integrations are documented in main. The new publishing callback consumer is still a candidate integration, not an installed consumer. Whether a running ZEO currently depends on an installed Agenda release is unknown; no current installed-version manifest is held. |
| 6. Development surfaces | Own fork and feature branches, local worktrees, gate outputs and private evidence are development surfaces. Neither a development checkout nor a passed source gate is an approved running release. |
| 7. Public checklist | Standard MIT LICENSE and matching module metadata are integrated. README exists and documents Makefile entry points, but still includes old internal implementation context requiring a stranger's read before publication. Public scan returned PRIVATE, not a content/history clean result. A full secrets/history publication review has not been established. Organization transfer and Go module/import identity need to be addressed in the release plan. |
| 8. Changelog | CHANGELOG.md is integrated, with monthly history and a status block. The newly merged Makefile workflow needs its retrospective entry/status refresh. The jobs branch has its own unreleased behavior entry. No release section is invented. |
| 9. Release targets | Main has help, help-all, doctor, verify, hooks and release. It has NO release-candidate target. Its release target is a source archive, not the approved same-bytes promotion model. The initial Makefile directive is delivered; the later release-model requirement is not yet complete. |
| 10. Gaps and size | S: changelog workflow/status refresh and entry-point documentation. M: real candidate artifact manifest, checksums, semantic version and same-bytes promotion targets; public README/history review and module identity plan. L: first qualified release, staging/production installation, migration/restore and rollback evidence with an actual host version manifest. These are estimates, not an execution or spending authorization. |

Sources checked: live GitHub repository metadata, tags and releases; main's Makefile, README, LICENSE, go.mod, .gitignore and changelog; original reviewed Makefile merge and gate records. No live host or credential inspection was performed. Installed host, supervisor, binary/version/SHA and service root remain unknown here.

The release direction expressly places step 2 after the Architect's inventory roll-up and ordering, says that the merger cuts/promotes releases, and requires the running ZEO to use releases. Agenda's approved upcoming installation therefore needs a release-versus-staging disposition and a first candidate/promotion path; it must not silently install a development build as a release. Source implementation and the accepted jobs gate continue while that deployment ordering is resolved.


The jobs line remains active under SOW18/20/22 and its exact accepted18d96 gate; this inventory does not cancel or replace it. The LOW follow-up stays deferred under SOW21 and Architect20:20 direction. Both worktrees remain listed above.

Documentation scope amendment: README.md on the jobs branch must describe the newly pinned SQLite dependency and link the jobs-only mode. Main currently has no third-party module dependency, so its statement is accurate there; the new candidate changes that and needs the matching documentation. Exact proposed README bytes and preimage hash are preserved in the inventory evidence folder. Do not modify or replace the already accepted18d96 gate input while its original outcome is pending. After that outcome is preserved, apply this bounded documentation change before final source review and qualify its final exact head through the required path. No release target, tag or deployment is executed under this inventory scope.
