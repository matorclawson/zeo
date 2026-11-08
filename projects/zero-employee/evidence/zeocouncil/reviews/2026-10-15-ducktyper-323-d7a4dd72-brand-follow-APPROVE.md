sow: ducktyper cast-lateral-motion SOW-51 (routed by zeo-ledger, msg-zeo-ledger-20261015T204030Z-2d71f1). Council exact-head SOURCE review of rodriveracom/ducktyper#323 at d7a4dd7260791cec5cb6111d8916ae14c46287ef (tree 46b84092, verified), one commit stacked on the UNCHANGED #322 head 6d64a247 (its base; my #322 APPROVE ans_474a8ed7 isn't re-reviewed here). The live head and base were verified before sending. 10 files, +225/−17. TypeScript: static review, nothing run by me.
Verdict: SOURCE APPROVE at d7a4dd72. 0 P0/P1/P2, 3 P3.
- Intent and compatibility boundary:
  - a new optional `outroIntent: "story-action" | "brand-follow"` is added to ALL THREE CTA schemas (content-collections, comic-slides ProtocolCtaSchema, the covers carousel schema), each `.strict()`, so the field is preserved end to end and unknown values are refused (tested with "invented" on both render schemas);
  - only NEW story lowering sets it: comicStoryCta emits brand-follow, called from story-source (written source) and story-layout (preflight), so the two agree;
  - an absent intent or explicit story-action keeps the legacy url-as-destination behaviour (tested).
- Frozen-render separation: frozen replay renders the already-written content/protocols/*.md, so sources lowered before this change carry no intent and render as before. Nothing re-lowers a frozen story at render time.
- Brand-follow: website, handle and followText come from the brand descriptor; the source url can't replace them. The url stays in the source as metadata (tested). Both render.ts call sites pass the whole protocol.cta, so the intent isn't dropped.
- Missing identity: carouselOutroConfig throws "Brand-follow outro requires a brand handle and follow text" when the handle or followText is blank (tested), instead of painting a card without a follow identity. OutroConfig types both as string, so .trim() is safe.
- Source credit: ChalkClassroomOutro previously rendered `followText || attribution` (the credit was lost whenever follow copy existed). ClosingCredit now renders the follow text AND the attribution beneath it, with a dedicated test.
- The docs section in NARRATIVE_AUTHORING states the same boundary, and that rendered fit and creative review are separate.
P3:
1. The content-collections copy of the schema isn't in the round-trip test ("both render schemas" covers comic-slides and covers). Add it, so the three can't drift.
2. The website isn't part of the missing-identity check. That's fine if the brand-follow card works without one; otherwise include it, and keep the docs ("Missing brand handle/follow copy refuses") in step.
3. The KEBAB_CASE_LABEL constant refactor in content-collections is unrelated churn: harmless, but outside the stated delta.
Not reproduced: ducktyper's native dt verify, 24 focused regressions, and the isolated push gate (9 steps, 582 s; receipt 9034f089…). The drawn evidence at org-ducktyper-ai fa1e8557 is bounded fit checks, not creative or publication certification, and wasn't reviewed here.
Not covered: story or provider runs, Studio, GitHub review or trusted CI, publication. Merge order: #322 first; #323 is retargeted to main and keeps its head.
