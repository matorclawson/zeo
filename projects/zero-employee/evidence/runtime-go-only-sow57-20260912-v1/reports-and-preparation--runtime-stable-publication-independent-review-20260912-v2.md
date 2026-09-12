**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** SOURCE REVIEW PASS — ISOLATED QUALIFICATION PENDING

# RP1 descriptor ownership correction review

This is an incremental review of correction 862d398772749d2ebb643a53be82c8dd2f052e07 and release-fragment-only follow-up 2669c10977c4cc03b201c412ed4d83d573a4ccce. The latter is the observed clean worktree HEAD. The original full review remains unchanged at /tmp/runtime-stable-publication-independent-review-20260912-v1.md, SHA256 1049038d2a6db12e4d5132fb2e3cb673d12f2b7b9353d379aae49f5a5a7f26f6. This review read the complete four-file delta from 137cd256 and every new document/test/fragment byte. Static diff whitespace validation passed. No candidate tests, builds, payload programs or provider actions were executed.

RP1 is closed at source level. The sole production behavior change replaces the upload's bare *os.File with io.NewSectionReader(f, 0, a.Size). SectionReader exposes no Close method; HTTP therefore wraps the reader without acquiring the held file's Close operation. Its bounded ReadAt-based view reads only the approved range and does not share the offset used by the pre/post-upload hash. All original post-upload verification, draft readback, publication and immutable readback gates remain. inputs.close retains ownership. This is grounded in the public Go contracts at https://pkg.go.dev/io#SectionReader and https://pkg.go.dev/net/http#NewRequestWithContext, not a new provider assumption.

The new TestPublicationRetainsHeldDescriptorsUntilInputOwnerCloses invokes complete publication through the existing real local HTTP fixture, requires PUBLISHED, checks every input descriptor with Stat and independent verifyFile after all uploads, then invokes inputs.close and requires every descriptor to be closed. It exercises actual resource lifetime rather than merely inspecting the chosen wrapper type. The existing full HTTP publication, uncertain-effect and refusal tests remain unchanged. Its pass/fail result remains for the Principal's isolated execution; this reviewer has not run it.

The immutable v3 documentation accurately preserves the original finding and distinguishes GET-only reconciliation from credential visibility: draft discovery requires an already authorized credential able to see drafts, and NOT_OBSERVED never grants retry authority. The added release fragment records only this correction. No repository/API target, credential routing, protected-setting check, workflow job, helper admission, public asset inventory, expiry, provider write sequence or production activation scope changed.

Exact corrected file SHA256 values:

- internal/runtimepublication/publication.go: 9a911cc0f38ec7a80a3b0e1e67758022b9644e577e2221df24fdb00fe62ee344
- internal/runtimepublication/publication_test.go: f4248bb9ce38a69a151519cac5d9a56556f458b9b462d1a081ea7beb2be32ac3
- docs/runtime-stable-publication-20260912-v3.md: 4c3499c4208c547d6148a1a2befe3c5e93bafe530db49797bdc7aa3aae7a8c73

No remaining concrete source blocker was found within the commissioned publication review. Admit this source to isolated qualification, including the full publication HTTP tests, descriptor regression, race checks, actual command dispatch and full repository gate. This source verdict does not qualify the helper binary, admit arbitrary plan assertions, establish live protected settings, authorize publication, or prove receiving/signing/installation. The prior review's external authority and quiescent-writer limitations remain in force.
