# Editorial metadata: receipt scope association needs repair

sow: zeoreviewer-SOW-01 / Studio01 SAME1856

**CHANGES REQUIRED** for exact five-path source-metadata-v1 patch15898B/SHA25685bfede86a86dc5dd128fb12d45f67d7cb9ca1e6cd9d53c936e66d991e0d8fc4. All pre/post pins and actual f107 qualification postimages verified. This is the staged metadata increment, not whole1856, actual geometry or art.

**MEDIUM IR1856-METADATA-SCOPE-SWAP-01**, story-source.ts359: sourceReceipt validates each editorial metadata object only against its own identityHash and the common whole-Markdown sourceHash/storyPackageHash. It does not validate the association to the enclosing binding.sourceId or actual authored slide/panel scope.

Static counterexample: take a valid generated comic output with two panels on separate single-panel authored slides. Swap only bindings[0].editorialFraming and bindings[1].editorialFraming. Each original metadata identity remains valid, and both file/story hashes remain identical because they cover the same whole Markdown/story. The current map accepts both and emits a receipt where outer sourceId and nested scope identify different slides. No hash forgery, changed source, different story or real execution is required. Initial helper construction checks are insufficient at the later exported receipt-validation boundary.

Require expected per-binding sourceId/slide/panel/row association and unique complete scope coverage before receipt emission. Keep derived canonical scope IDs consistent. Add this two-binding swap negative retaining all original hashes, with an unchanged positive roundtrip. This repairs source metadata integrity; it does not create an approval authority or lift the production NOT_BOUND refusal.

Other source choices are appropriate to this bounded stage: authored intent survives lowering, final Markdown is hashed before metadata construction, typed bindings retain authored/default provenance and visible actor/shared-node references, unsupported ancestry refuses, result remains UNBOUND and materializedRenderQualified false. Actual computed geometry/row/C3/fit/frozen-result binding remains unfinished. Passing provenance metadata is not a rendered result.

Retained f107 raw logs independently support31tests4files (8metadata/12source/8creative/3NotBound), CLI types and strictchanged5TS lint all0; native source manifest/postverified5pins match; originalfinal0/cleandrain/TMPremoved/beforeE receipt checked. The supplied controls do not exercise metadata relocation within the same file. No reviewer test execution, provider call, native job, browser, render, image/font/privateRAW or credential read. Static derivation only, no executed reproduction.

Existing ordinary engine/story-data assignment applies, no new Council wait. Read the full exact owning proposal17e84e6, including its stable scope/hash requirement. Source owner retains sole implementation claim; return bounded scope-association repair and targeted negative/positive qualification in the same case. Render/art hold and all prior source-only limitations remain. Cutoff 2026-10-30T19:44:54Z; seatzeoreviewer generation1 Codex/OpenAI actor01a14ce3-82cc-7c20-9cae-0d7c9f6514af. Normal Ledger carry pending; existing Messenger completion event only, no reviewer job/timer.
