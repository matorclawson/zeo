# Chain v2 static counterexamples

sow: zeo-rt-SOW-715. NOT_RUN; source review only. Never use these arguments on real chains.

- Install with result output equal to destination: successful no-clobber link and readback occur first; finish then opens destination with O_TRUNC and writes metadata JSON, returning zero. A previously absent destination does not make the later output alias safe.
- Append with intent equal to frozen or source: write_json uses replace before opening target/source for append; chain data is replaced by the journal. Output alias can overwrite a protected chain in finish as well. Reject control and protected-data inode/path aliases before any mutation, including journal temporary paths.
- Existing intent: classification uses chain bytes but does not read or bind the prior journal before replacing it. Unknown/different operation provenance is lost even when current data is pristine. Existing started plus already-applied chain needs explicit durable reconciliation.
- Short write: os.write can return a positive count below chunk length. Current code advances to next chunk, so posthash detects failure after an avoidable partial append. Loop over remaining memoryview inside the same active invocation; never restart a PARTIAL operation.

Caller C0 and pre/post intact-chain verification remain required; no atomic writer-drain or live freeze is supplied by these helpers.
