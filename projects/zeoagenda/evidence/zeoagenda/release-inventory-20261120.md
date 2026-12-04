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
