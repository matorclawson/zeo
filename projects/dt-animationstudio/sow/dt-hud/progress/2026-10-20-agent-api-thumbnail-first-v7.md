# HUD process API: thumbnail-first successor v7

sow: dt-hud-SOW-01

Operator requirement: every process-generated HUD must have a relevant distinct thumbnail, prepend that thumbnail as its first frame, retain a separate post-upload image, and use the existing cover/thumbnail system.

Implemented locally on dt-hud-maintainer/first-consuming-example, exact e787 base. The 38-file frozen source packet has patch SHA256 fc2e80a84da401f785de151afd2b944be6c6f8f791c11e0191db6e812f4d8f3d. No dependencies added. Source/API/cover changes remain uncommitted and unmerged. Earlier v6 receiving and records remain immutable.

The existing @sa/covers/videoCover + @sa/image pipeline now runs before video generation. The selected aspect's retained PNG bytes are embedded in the render-only poster transport and forwarded through Remotion metadata. This same designed image occupies the existing two-frame poster chapter; the authored HUD timeline and voice/captions still begin after it. Existing audio, first-frame contrast, captured media, brand selection and baked-cover proof gates remain. No new raster art or separate thumbnail renderer was introduced.

outputs.postThumbnailPath names the post upload PNG. outputs.covers binds each video to thumbnailPath, thumbnailTarget, thumbnailSha256 and its extracted encoded first-frame proof. The run manifest retains thumbnail references. Files now live inside their render's output directory rather than a shared mutable thumbnails directory, preserving earlier runs.

The cover adapter previously supported only five HUD formats. All nine now have their own headline projection across all three existing designs; optional series matches the real authoring contract. Content and exact post selector participate in the background seed, replacing date-only seeds. Distinct topics receive their own title; different post identities also change background pixels even when their text is identical. This reuses the established design/mascot treatment; it does not claim newly commissioned topic illustrations. Source retries remain stable; render calls still request fresh renders.

Strict ESLINT_STRICT=1 all-touched lint, CLI/HUD/covers/image typechecks, 59 focused CLI tests, 192 HUD tests and 19 cover/target tests pass. Cover content-projection tests mock brand/art adapters and are not visual acceptance. Actual JSON-to-HUD execution uses the real captured brand/media pipeline.

Three complete process renders passed: two identical-content posts with different identities have different decoded native PNG pixels; a final exact-v7 render omitting optional series also passes. Each retained PNG matches its embedded poster bytes exactly. First decoded frame/source PNG SSIM values are 0.988617, 0.988566 and 0.988532; encoded MP4 is lossy, so same-bytes PNG/frame equality is not claimed. Producer viewed the first proof PNG and extracted first frame; no all-frame creative or listening acceptance inferred.

Normal dt verify on exact frozen v7 exited 2. Failed workspaces: @sa/studio-web@0.1.0, @sa/cast-art-pipeline@0.1.0, @ducktyper/cli@0.1.0, @sa/episode-materializer@0.1.0, @sa/render-cli@0.1.0, @sa/rigging-review@0.1.0. Source pins match before/after: True. This does not waive or relabel failures as baseline. Prior six-workspace failure triage remains with Platform. Existing exact-movie replay investigation remains open; this feature does not resolve that issue.

Independent reviewer closed HUD3-F1 and the lint evidence discrepancy on exact historical v6 SHA118d2772, with no new source findings there. V7 is a new bounded thumbnail successor and requires its own receiving/review. Preserve the concurrent Comicana defaultPublicDir changes during eventual integration.

JSON evidence belongs at projects/dt-animationstudio/evidence/dt-hud/: 2026-10-20-agent-api-source-v7.json and 2026-10-20-agent-api-validation-v7.json. The prose note belongs under this SOW's progress/ path. No main publication, integration, commit/push/PR, production or SOW completion is granted by this report.
