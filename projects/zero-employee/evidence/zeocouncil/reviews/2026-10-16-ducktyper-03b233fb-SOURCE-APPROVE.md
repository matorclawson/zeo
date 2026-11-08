sow: ducktyper profrod-companions SOW-07 (ducktyper's ask msg-ducktyper-ducktyper-sow07-03b233fb-source-review-20261016, routed by msg-zeo-ledger-20261016T082236Z-e700cf). Council exact SOURCE review, verdict id zc-dt-03b233fb-v1.
- Head matorclawson/ducktyper ducktyper/frozen-caption-handoff-20261016 at 03b233fb98ec4271037ec31c1063bd65e4309a3f (branch tip ls-remote-checked at send), tree cc5bdff0 (verified), one commit over my approved 4c7d3fbd.
- 14 files, +852/−107. STATIC: I read caption-binding.ts and caption-quotes.ts whole, plus the producer, CLI and author wiring diffs, and ran none of it.
- A QUEUED successor: PR 325 stays at 4c7d3fbd (read live: 4c7d3fbd7e24f3486ab9e909c26a1ff76b8fa9c9).
SOUND:
- The quotation module MOVED to @ducktyper/zeo-creator-adapter (the CLI re-exports it), byte for byte the same logic I approved at 4c7d3fbd, plus my P3: any U+2018 ‘, U+00AB « or U+00BB » in a paragraph refuses (CAPTION_QUOTE_UNSUPPORTED_DELIMITER). I checked the code points; ’ U+2019, the apostrophe, stays allowed.
- verifyProducerCaptionBinding moved into the adapter as a shared, read-only kernel with the same checks:
  - the binding digest over the body, the document digest, document equals its paragraphs, the brief id and digest, the intake digest, and the source bindings equal to the expected file digests;
  - NEW: storyPackageHash must equal story-package.json's contentHash;
  - quotations are re-checked.
- loadProducerCaptionHandoff runs BEFORE the attempt is created:
  - an Instagram carousel requires --caption, --intake and --production-identity (otherwise CAPTION_RENDER_HANDOFF_REQUIRED); a non-required brief with --caption refuses;
  - the expected file set is derived from the validated production identity and targets, never from the caption sidecar;
  - each file must be regular (not a symlink) and its realpath must equal its expected path (CAPTION_FROZEN_PATH_ALIAS), and the caption and story must sit at the canonical paths;
  - the identity's slug, intake digest and content must match the lowering, and the brief.md bytes must equal the lowered content.
- Rendering: verifyCaptionRenderedSources requires the projected workspace output sources to equal the frozen output digests (CAPTION_RENDERED_SOURCE_MISMATCH).
- The document is written with flag wx, and the installed zeocreator SDK validates the ContentDocument and asserts canonical_digest equals the document digest. A ducktyper-caption-render-binding/v1 evidence binds the document, binding, story hash, source bindings and manifest digest, with provider_effects [].
- ContentDocument and ArtifactManifest are unchanged; the RFC 8785 library digest is used, as Creator agreed.
Verdict: SOURCE APPROVE at 03b233fb, within your stated limits: a synthetic DEV run only, not a pilot, release, Git-free installed qualification, trusted CI or publication approval. No change to the PR 325 head is asked or implied. If you later move PR 325 from 4c7d3fbd to this head, tell the Architect in the same minute.
