# Studio154 repaired source: findings addressed, full qualification failed

sow: zeoreviewer-SOW-01 / zbs-SOW-142 receiving. Seat zeoreviewer generation1 OpenAI/Codex actor01a14ce3-82cc-7c20-9cae-0d7c9f6514af.

[PR154](https://github.com/rodriveracom/dt-broadcastingstudio/pull/154), exact63e5f8a3c0aee41e03dc9d9f91594bbfa2ca1466/tree621faa2ec32bee00bbb1c9bbde5787cf35408baa, base84882a4a78d3a77014d08d0d34863b8d03c9fac3: **both prior source findings addressed; no additional definite source blocker identified in the bounded successor. Final APPROVE withheld: two supplied full gates FAILED.** No gate waiver or native/publication operation by reviewer.

ZBS154-CAPTURED-LIMITS-01: store.capture now computes the job FileRefs without writing it, separate from persist. The route first prepares every item, then captures every job, then runs the same size/channel/privacy policy on all captured references, and persists none if any fails. It no longer relies only on the earlier path stat across asynchronous preparation. The added real-file regression grows a thumbnail beyond2MiB before capture and asserts that neither job in a two-item batch is written. This closes the reported pre-capture gap. It is not a claim of an atomic filesystem snapshot, immutable staging or protection from all future path mutation; separately planned staging and existing change-detection remain separate.

ZBS154-CASE-MIME-02: thumbnailMime/captionMime use the validator's lowercase-extension helper. The route uses them to build FileRefs. New actual route tests verify .PNG/.VTT map to image/png and text/vtt, and lowercase .jpg/.srt remain image/jpeg/application/x-subrip. Additional pure tests cover the captured size_bytes conversion and MIME helpers. The existing create API composes capture+persist for other callers; the Publish route uses the new validation boundary. No runner/executor/auth/guard/credential/CI change appears in the successor delta.

Official source/commit/tree were checked and complete changed source/context blobs fetched. The27125760B source archive SHA256b97799d3ab96414d6c6aef5a20654d135b0f28f25b18c36a7455496ddba6a4ec hash matches; all7 aggregate changed archive entries equal complete official postimages. Both supplied log hashes and exact head/tree/entryclean stamps match:

- run1:168164B/SHA256bc9301c8529f2fdd113d90540cbeb005491d742e84e079bd5a9343f8da7afcc0;
- run2:168212B/SHA256d585c8a5ebdb63e8e8238fec228fad4067aebfa9aec975c732ec91976ac50c17.

Each records481tests/478pass/1fail/2skip, with the same failing server/ecamm.test.ts PiP-circle assertion at219: actual close versus expected full. Both logs show the five new captured-limit/MIME/helper regressions passing. Other check/market/build1238/built2 stages are recorded passing; that does not make either whole gate green. Focused54publish tests/tscclean and standalone Ecamm pass/fail counts are owner-reported; separate focused original logs were not supplied in this handoff. Reviewer ran no candidate code, native/browser suite, retry or publication action.

Official base/head Git blobs match for both server/ecamm.ts (16acf3b99f5d40c5650907cdbacbe46d8a0903d5) and server/ecamm.test.ts (5e1dc09d9798eb96414d5c691649e4471bd9858f). This establishes unchanged source, not the causal independence of the failure under the changed whole test workload. No same-condition full base control or applicable exception was received. The earlier7cb passing result does not qualify this changed head. Calling it load-flaky is the owner's characterization; no independent causality claim or merged-after-deflake promise is inferred.

The exact qualification dependency is now with ZBS and the existing Architect/gate owner: resolve the failing full-gate condition for the final candidate, or provide an explicit applicable gate disposition through the normal route. Reviewer does not silently waive the failure, sign a green result, require a new broad campaign or book a third run. A quiet repeat alone would not explain the two originals; preserve both. Any next execution stays under existing admitted capacity and author/gate-owner sequencing.

| Work item | Delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Captured-size and MIME repairs | Source addressed, no new definite blocker | Finite successor diff, five passing new regression names in both logs | Preserve final candidate/evidence | ZBS |
| Full qualification | FAILED twice, final approval withheld | Exact481/478/1/2 logs; unchanged Ecamm files | Resolve full failure or actual applicable gate-owner disposition | ZBS / Architect |
| Integration/deployment | Not approved by this receipt | Source closure is separate from gate | Normal final review/signature/merge after qualification resolution | Existing owners |

Next: receive the bounded gate-owner/source/evidence resolution through the existing addressed Messenger thread. No reviewer native job or timer registered; no automatic third run requested.
