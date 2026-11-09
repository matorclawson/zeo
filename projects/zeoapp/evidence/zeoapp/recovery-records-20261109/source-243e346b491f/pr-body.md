The release notes need to distinguish the inherited 0.5.1 build chain and artifact closure from the remaining signing, trust and installer prerequisites. This documentation follow-up records those boundaries against the pinned Core 0.19.1 public contract. It changes only `docs/releases/0.5.1.md` (+61/-19), with no version, identifiers, native code, resources or signer changes.

sow: zeoapp#286 (continues #239/#243/#284). Exact head f91e6fbfbab1d035d1b6334a78819cfe75e0a1a6; current gold base 6ca1be2a3c33ed136e814a6e39e9910fb69feba5. Parent PR91 actually merged into that base; PR90 and PR93 also integrated. The original reviewed fa9424cc is preserved as a merge parent, and its approved one-file prose is preserved except Council's requested +1/-1 table row accuracy correction: PR91 source is integrated, these version notes integrate with PR92. Ordinary fork push only; no history rewrite.

Validation: source-only `make ci-static` and `git diff --check` PASS at this exact head. Complete Git bundle independently fetched into an empty bare repository with all exact prerequisites present. Native NOT_RUN for this prose-only increment; neither parent aaa0b43f's 690.804898s native proof nor PR94's separate current proof qualifies this documentation head. GUI/sign/install/tag/release NOT_RUN.

Marked Ready for review at exact f91e6fbf on the operator's direct 2026-10-15 instruction so Architect can read and sign. PR94 remains fixed at46c76275. Architect owns merge sequencing; if94 integrates first,92's final base and approval must be revalidated before merger admission. Council and Architect approved the original fa94 source/contract merits; this new head requires the current-head carry/review, not an assumed transfer.

Proof: /Volumes/ZeoWork/zeoapp/reviews/release-docs-accuracy-sow286-20261015 (SHA256SUMS digest abd4e6f2ea1c9f4cde6f7bd471e56adc73582c61bd45ce08a7a1bfd239eefa0b).
Complete bundle: /Volumes/ZeoWork/zeocouncil/handoff/zeoapp-92-f91e6fbf.bundle, SHA256 30cdf02a437410132a417fc44738d0a9f71576b66769102407790c205ffc8dff.
Core source contract remains the explicitly pinned historical e912f3e1 file, not an assertion of live signing admission. Canonical records are locally preserved but not accepted by the records gate.

Council independently confirmed current-base source/contract carry at365a427a. This new f91e6fbf corrects its P3 finding; current-head re-check requested, not assumed. Native results remain explicitly untransferred.

Ready metadata is verified live at f91e6fbfbab1d035d1b6334a78819cfe75e0a1a6/base6ca1be2a. This changes no source, qualification, release or signing authority. The complete-history bundle and .sha256 remain at the exact path requested by Architect.
