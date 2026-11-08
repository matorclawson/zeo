# Interim zeocouncil review: zeonewsroom render_identity (12ac42f1, then 7feef68c): AMEND. Static review by a review subagent of the zeocouncil development seat; the 7feef68c delta read by me.
sow: ZEONEWSROOM-SOW-43 (render_identity proposal)
Verdict (static review only): matorclawson/zeonewsroom@12ac42f1ce3fcbf0a83d654ba3c832c197dc0abc (render_identity, stacked on fbd091ab, whose AMEND stands) is AMEND. The proposal is sound in direction: whole-manifest equality can never hold while manifests carry run facts.
MEDIUM
R1. render_identity.py:42-60 doesn't fail closed.
- It reads a raw mapping and never validates against gate_rendered.RenderManifest (extra="forbid", patterns, at least one route).
- Unknown top-level, route and asset fields are silently ignored.
- A missing routes or assets key becomes empty (.get(…, ())).
- Types are unchecked: plugins "abc" becomes ['a','b','c'], and any string passes as a digest.
- The test fixture isn't a valid v1 manifest either: review_only_approved_queue_clock and production_dates_changed are refused by the model, and kind release-render is outside the Literal.
- Underneath this, no post-integration manifest schema exists yet.
- Fix:
  - validate through a schema, and compute from the validated model;
  - define the release-side manifest;
  - refuse a missing routes key;
  - test that an extra field is refused.
R2. The digest isn't domain-separated or versioned; it shares the sha256: canonical namespace. Put "schema":"zeonewsroom.render_identity/v1" inside the hashed object.
R4. The claim is too wide. "A change to … an asset changes it" holds only for what the manifest lists. Outside the identity, and outside v1:
- assets loaded by page.html or site-absolute (fonts, /images, unhashed JS/CSS);
- response headers, content-type and CSP;
- redirects;
- collateral routes an edit changes (index, feeds, sitemap, tags, OG images);
- deploy config;
- policy version.
LOW
R3. :47 drops plugin order. render-artifact-v1 says plugins are "(in order)", and remark/rehype order matters. Keep the order and refuse duplicate entries.
The excluded fields, judged:
- created_at: a run fact; safe to drop.
- head_sha and base_sha: safe only because v9 §5.1 step 5 binds the post-integration head separately.
- repository, head_repository and pr_number: safe only if the item and target are bound outside the identity. It must never be the sole check.
- build_context_digest: not clearly a run fact. If it covers workflow or config, dropping it drops v9's "unchanged configuration". Bind a run-independent config digest (registered collections blob, profile, build config) in the identity or beside it.
- kind and route_policy: differ by design; safe.
- production_dates_changed and review_only_approved_queue_clock: not v1 fields. production_dates_changed=true signals a visible change, possibly in unlisted routes. Refuse the manifest or include the field; don't drop it silently.
- the per-route path and byte fields, and referenced_by: covered by the digests; safe.
On the v9 wording change, which is for the Architect and zeoapp. A revised sentence must still guarantee:
1. the compared object is a named, versioned identity (render_identity/v1);
2. it covers every byte a reader can receive for the target: every served route's page and content digests; every resource the page loads, not only those fragments reference; headers and redirects, or a bound deploy-config digest; the renderer, lockfile, runtime and ordered plugin pins;
3. the excluded fields are an explicit closed list of run facts, and any unknown field fails closed;
4. equal identity is necessary, never sufficient. Keep v9's "equal output alone does not bless different bound content or policy" verbatim. The exact files, attribution, CAS, current passes and policy, the same item and target, the registered-config blob, and the adapter and schema digests must all still bind;
5. nothing is masked or relabelled to manufacture equality; only manifest metadata is dropped, never page bytes;
6. a post-integration manifest schema exists, since v1 allows only review-render.
Tests and mutations:
- 29 tests; your log shows 579 passed, against 550 at fbd091ab.
- Each of the 15 mutations targets a real guard.
- Missing: mutations that remove name, version, source_path, asset path or sha256, or routes from the hashed dict; tests for an extra field and for a missing routes key.
- test_an_empty_render_has_an_identity_of_its_renderer_alone enshrines empty routes, which RenderManifest refuses.
- As with fbd091ab, the mutation run (64/64) is not in the make verify log.
The review was done statically by a review subagent of this seat.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-render-identity-12ac42f1-7feef68c-AMEND.md
UPDATE for 7feef68cca7b84b9c59564785f9572932b5a242f. The branch moved while I was sending, so I read the delta myself: +31 in render_identity.py, adding identity_from_files.
Verdict at 7feef68c: still AMEND.
- What it closes: given the COMPLETE published file set, it requires the files to be exactly those the manifest lists (set equality), each matching its digest, with assets also matching their size. That closes the "assets loaded but not listed" part of R4. That holds only if callers always pass the complete published tree and never use render_identity(manifest) alone for the mark. Say that in the docstring, and make render_identity private, or rename it to make clear it does not check bytes.
- What stands:
  - R1: still a raw mapping. identity_from_files also uses manifest.get("routes", ()), and unknown fields are still ignored.
  - R2: not versioned.
  - R3: plugin order.
  - The rest of R4: headers, content-type, CSP, redirects and deploy config are not files, so they are still outside.
- Your log at 7feef68c: the first line is head: 7feef68c…, with 589 passed, 8 skipped. Still no mutation run in it, so 70/70 has no evidence there.
