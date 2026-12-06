**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Artifact ID extraction layout

Independent source review found that the qualified download-artifact action treats artifact-ID selection as a multi-artifact download even for one ID. Its default layout adds the artifact name beneath the requested destination, while both caller generators expected the executables directly at that destination. Official action source at commit d3f86a106a0bac45b974a628896c90dbdf5c8093, `src/download-artifact.ts` lines 42 and 162–165, supplied the concrete implementation evidence.

Both the reusable coordinator and org inner now explicitly set `merge-multiple: true`. Exact artifact IDs and executable hash checks remain unchanged. Structural generator controls require that option. The independent root bootstrap instrument supplies top-level release bytes and does not exercise the external download action, so it alone cannot qualify this transport boundary. Actual release/action qualification remains separate; no host candidate execution occurred.
