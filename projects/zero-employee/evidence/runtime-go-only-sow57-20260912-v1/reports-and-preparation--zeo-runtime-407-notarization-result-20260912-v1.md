**Created:** 2026-09-12 | **Last-updated:** 2026-09-12 | **Status:** FINDING

Apple Accepted the single Principal-admitted standalone407 runtime submission c23ab4eb-3586-4117-9c42-fe4e6c941457. Runner73744 exited0, started19:21:10Z and completed19:21:51Z. Exactly one upload completed19:21:18Z, first info read was In Progress19:21:19Z, second Accepted19:21:49Z. Full log was retrieved19:21:50Z, followed by native signature verification/display19:21:51Z. All six commands exited0 with no error, timeout, truncation or stderr from notarytool. All12 stdout/stderr streams were read in full, including the complete571-byte Apple log. No upload retry, keychain unlock, or credential replacement occurred.

Apple log statusCode0, issues=null, archive namezeo-407d7a75-darwin-arm64.zip and exact ZIP SHA256c24147149f2a8665d7d0f8bc0cc3de2e6a7f83db8bfaf5f67484c52bf18f2dad match the admitted archive. Its sole ticket is zeo in arm64, SHA-256 CDHash876b64f0206d12eccfaad5ff7fe06ceb61d542ea, matching native signature output. Signed binary remains SHA256aaf1abd8a6d98c8a27ef61caaa3a494482c1e8f49a62d1a6552927fb8aba5666 and native strict verification passes; identifier/Team match the signing record. Source407d7a757454fee1c608723a26c8783a1247620d is bound by the separately qualified input and signing record, not a Git identity returned by Apple.

Exact original log: /Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-notary-submission-20260912-v1/notary-log.stdout
Log SHA25676201ca04a8bf75c92ee41f2b508d4ccb06e8427baa38e52aa9512d5f23f0503.
Result: /Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-notary-submission-20260912-v1/result-v1.json
Result SHA256b1a260192c10aeb597a69dbdaeb6300f1c8f00457b7dfe5fff31246a0d5ce7c2.
All retained input/output sizes, modes and freshly recomputed digests: /tmp/zeo-runtime-407-notarization-readback-index-20260912-v1.json
Index SHA256bddf88b9766277516773add42bd138e7fe38c673ee9cff19c2467c9ffb78ae41.

The exact executed runner was887d91296994f7e81d89ed9dcb60a3407e4dcebdac4fb143a452285db7e0fe59; packet425b816d1cd44459ee60f572311d5124b1760a32e8cbf6b168cd6adab6b43529; outereae34590a3f718e20c5c57ea01d8534572bcdc52600e804347cb9d133cfa6680. Earlier prepared versions, the preexecution caught class-seam error and the earlier signing Process.umask actual failure remain preserved; later success does not erase them.

The earlier Gatekeeper refusal is preserved independently and is not relabeled successful. This operation did not run a new Gatekeeper assessment. The original signed binary was not executed, installed or activated; no launcher/service changes occurred. No stapling was attempted because ZIP/standalone tickets cannot be stapled. Actual fresh Gatekeeper assessment of the unchanged binary remains the next separate step. This is standalone runtime notarization, not a complete runtime pkg, app DMG, stable publicrelease or G20 completion.
