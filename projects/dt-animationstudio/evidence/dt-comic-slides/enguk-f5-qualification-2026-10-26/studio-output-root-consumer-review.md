# Studio output-root repair: bounded consumer compatibility review

sow: dt-comic-slides-SOW-01

**Target:** HUD local commit `0b8428bf167ff7240c07d60ac856ab97db787e73`, parent `b806ca4891b7e5d963d7eb8e9b8ea0fba3207107`; patch SHA256 `8846347889ff541bb26a71f005ec1604741719fce1b4ea42a8805b66610457ce`. **Disposition:** no blocking static compatibility finding for the narrow startup creation/watch change against Comic949a. This is consumer review, not independent source approval, full qualification or merge acceptance.

The author-provided exact patch was read in full and rehashed. Read-only Git inspection in the supplied ENG repository independently confirmed the commit, parent, exactly two changed paths and identical patch SHA. Postimages are `fd3646bba6bb71db445f2e0a424ea9434bd722b2` (library.ts) and `ee93fcad9fedb3d2931e5efe4b42a6b92d5eff06` (library-shutdown.test.ts).

Comic949a has the exact production/test preimages: `1d82dac880343899b7fb034ce4dbebc438d1853e` and `dc4d0193914cbf4d55b04c46c0c8b768aa7e5dfe`. Its existing @sa/render-cli runtime and type exports include joinOutputRoot. Source inspection confirms that helper honors explicit SA_OUTPUT_ROOT, retains permitted legacy fallback, rejects input/output overlap and guards output containment. No new dependency or environment-read mechanism is introduced.

The production delta changes only the startup renders directory resolver. Creation and the existing watcher consume the same resolved directory; StudioPaths.mediaRoot and current read-side code are not globally repurposed. This directly addresses the real949a Compose smoke failure without making the shared input vault writable.

The added test starts LibraryIndex with a temporary readonly input root and distinct output root, checks output/renders creation and no input mutation, then stops the watcher, closes the database and restores only the temporary fixture permission for cleanup. Environment stubs are restored in afterEach. This is a meaningful behavior regression; no empty input was substituted into the full gate. No tests were executed for this review during the exclusive ENG hold. The candidate remains local/unqualified until its owning normal gate and published-head review.

**Scope retained:** broader render read/distribution lookup is not claimed fixed. episodeRenderDir still manually joins mediaRoot/renders, and LibraryIndex retains mixed-domain voice/artifact reads plus a legacy flat fallback. Keep these visible for a separate scoped consumer check; do not widen this two-path repair or silently change input-root semantics. This observation does not block the narrow startup repair.

**Receiving:** sole HUD writer, DuckTyper maintainer, existing PR339 and exact published-head zeoreviewer/Council path. Architect ans_1b326ea4cb95e03d directs Comic to rebase only after the fix merges, then qualify after04:55. Official main was observed at6fd40fa272654a13c648f4a8b88efdaeca6e5b21 with the old library preimage; PR339 was open at35caf24950ef589e9b7f4dc415cbcdd36b580525. No fix graft or F5 source PR was made here. Reconcile actual main/postimages if the same fix lands through another approved receiver, avoiding a duplicate edit.
