Preserve the runtime Principal records left on its recovery branch after PR599: elder feedback and correction packets for the merged restoration work, continuous capacity evidence, the client/server recon, and the completed issue641 runtime gateway handoff. All prior filings remain append-only and remotely traceable.

The new runtime implementation is separately reviewed in rodriveracom/zero-employee#99. Its complete source, diff and verification packet is included here as one downloadable Markdown file. Local and CI runtime gates are green; actual two-Mac/app/provider acceptance remains explicit integration work.

Publication also exposed the corpus hook launching a fresh validator for every SOW. Wire the fixed hook to a versioned implementation using the already supported canonical multi-path validator. Keep brief-number and destructive-history guards; preserve all paths and refusal behavior. The installer verifies its implementation is present.

Validation: corpus make verify passed 92 tests and all configured gates. The full real publication batch passed 130 SOWs with no failures or ungradable files. New tests cover a single call containing all paths including spaces, validator failure, missing implementation, and governed deletion refusal. No --no-verify or protected-trunk bypass was used.
