**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** IMPLEMENTED — isolated validation and actual mirror execution pending

# Protected policy mirror publication namespace revision 2

This revision supersedes only the bootstrap branch description in step 4 of [revision 1](ci-policy-mirror-bootstrap-20260912-v1.md). Publish a newly versioned reviewed mirror workflow on `principal/ci-policy-mirror/...`. The generated push trigger is now `principal/ci-policy-mirror/**`.

The original `ci-policy-mirror/**` trigger was unreachable through the installed publisher: its compiled `publish.AllowedRefPattern` admits session refs under `master/`, `sparring/` or `principal/`. Using the principal namespace aligns the renderer with that existing constraint, following the equivalent release namespace correction in `945011d`. No publisher policy, credential, protected environment, workflow permission or other authority is changed.

`TestMirrorPushTriggerUsesAdmittedPublisherNamespace` parses actual `RenderWorkflow` YAML, requires exactly the intended branch filter and checks both simple and nested concrete matching refs against the existing publisher's compiled pattern. It also confirms that the old namespace is still refused, so the test cannot pass through a broader publisher policy.

The other revision-1 requirements remain in force: exact qualified source/artifact identities, protected environment/ref admission, scoped reader custody, no execution of mirrored payload, independent receiving and complete actual-run evidence. A publisher-compatible branch shape does not itself qualify the protected environment or grant permission to publish. Changing the rendered workflow changes its bytes and Git blob identity; the concrete rendered revision must be independently reviewed and pinned before execution.

The author performed source inspection, formatting and diff checks only. Principal will run the structural test and the full mirror package in the approved isolated venue, followed by the integrated gate. No host test/build or publication occurred in this correction.
