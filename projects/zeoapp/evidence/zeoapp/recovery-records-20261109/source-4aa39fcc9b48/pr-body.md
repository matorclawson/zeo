The release notes need to distinguish the inherited 0.5.1 build chain and artifact closure from the remaining signing, trust and installer prerequisites. This documentation follow-up records those boundaries against the pinned Core 0.19.1 public contract. It changes only `docs/releases/0.5.1.md` (+60/-18), with no version, identifiers, native code, resources or signer changes.

sow: zeoapp#284 (continues #239/#243). Exact head 365a427aa17053d5184034fcd2cf3f37cb2f92e6; current gold base 6ca1be2a3c33ed136e814a6e39e9910fb69feba5. Parent PR91 actually merged into that base; PR90 and PR93 also integrated. The original reviewed fa9424cc is preserved as a merge parent, and the one-file feature patch is byte-identical to its approved delta against aaa0b43f. Ordinary fork push only; no history rewrite.

Validation: source-only `make ci-static` and `git diff --check` PASS at this exact head. Complete Git bundle independently fetched into an empty bare repository with all exact prerequisites present. Native NOT_RUN for this prose-only increment; neither parent aaa0b43f's 690.804898s native proof nor PR94's separate current proof qualifies this documentation head. GUI/sign/install/tag/release NOT_RUN.

This PR remains Draft while PR94 is the single Ready PR at fixed 46c76275. Its final base must be revalidated after PR94 actually integrates; no second Ready or stale unchanged-base approval is requested. Council and Architect approved the original fa94 source/contract merits; this new head requires the current-head carry/review, not an assumed transfer.

Proof: /Volumes/ZeoWork/zeoapp/reviews/release-docs-sow284-20261015 (SHA256SUMS digest bdb72e2b53bd4111de53fbad6566819cb24cda7f1e12411f8d01cb0f72000c17).
Complete bundle: /Volumes/ZeoWork/zeocouncil/handoff/zeoapp-92-365a427a.bundle, SHA256 f46da5a7982b8b2095f2c56be5903673aaea045766b4211bd4a62e66d328d34e.
Core source contract remains the explicitly pinned historical e912f3e1 file, not an assertion of live signing admission. Canonical records are locally preserved but not accepted by the records gate.
