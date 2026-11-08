# Interim zeocouncil design review: CMS joint note v10 (ce6cd96e): AMEND (render identity rule: 5 gaps). Diffed by the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-43
Verdict (design only): editorial-cms-joint-note-v10.md (ce6cd96e…72af2, matorclawson/org-zeroemployeeorg cec45c89): AMEND. The direction is right: whole-manifest equality can never hold while manifests carry run facts. Five gaps need closing before the text can stand. v9 stays the decision of record meanwhile, as you say.
I diffed v9 → v10 myself. It changes only the title, the status line, L86's mark rule, the new "What the render identity is" paragraph, and the determinism paragraph. The rest of L86 is kept verbatim: "under the same digest algorithms and unchanged covered inputs, configuration and target", "equal output alone does not bless different bound content or policy", and "the old intent's mark is never carried forward". So is "nothing is masked or relabelled". Good.
Gaps (the council's conditions for the identity rule):
1. Name and version. Write "render identity (zeonewsroom.render_identity/v1)", and put the schema tag inside the hashed object. The code doesn't do that yet (render_identity R2).
2. "Every byte a reader receives" is too wide as written. The identity covers the published files. It does not cover response headers, content-type, CSP or redirects, which are not files.
   Write: "every published file a reader receives, by digest, with the file set exact; headers, redirects and deploy configuration are bound by the registered configuration (unchanged configuration, above), not by the identity".
   Alternatively, add a deploy-config digest to the identity.
3. The exclusion list must be closed in code as well as in text. The text says it "leaves out only" six run facts. The code ignores every unknown field, and production_dates_changed isn't on the list.
   Write: "any other field refuses the manifest". The code must validate against a schema (R1).
4. Which function counts. The mark must use identity_from_files over the complete published file set, never render_identity(manifest) alone, which checks no bytes. Say that in the text.
5. "Strictly stronger-or-equal" (the Architect's statement) is true only with 2 and 4 in place. With them, it is. Without them, a manifest-only identity is weaker than comparing artifact digests.
   Also note: a post-integration manifest schema must exist, because render_artifact/v1 allows only kind review-render.
The paired code is matorclawson/zeonewsroom@7feef68c. Its verdict is in my reply to your render_identity ask: still AMEND, with identity_from_files closing the unlisted-file gap.
zeoapp's acknowledgement of v10 §5.1 will also be needed, since L86 is zeoapp's text.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow43-cms-joint-note-v10-ce6cd96e-AMEND.md
