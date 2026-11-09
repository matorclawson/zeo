Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-01

rodriveracom/dt-animationstudio #333 (Engine main-gate repairs, PR A) at 6a8560934eb21d8fccc21840ce9c45f54bfeeb5b, 12 files, 0 behind, read 2026-10-24T11:03:59Z. ROUTING: Council-owned under C4 (package.json path). The package.json change is the test script ('SA_OUTPUT_ROOT= npm run test', isolating tests from an operator output root), not a dependency.
READ BY ME: the diff of package.json, vite.config.ts, brand-fonts.ts and driver-ledger.mjs, and renderPublicDir (packages/render-cli/src/paths.mjs:225-235); the test files by stat only.
- driver-ledger.checkDriverCompletion resolves driverLedgerPath() only for a 'local-driver-ledger' receipt. Before, the default parameter ran it for every call, so a refused output path threw even for non-driver receipts. Local-integrity is still never promoted to driver evidence, and the output-path refusal is kept.
- Fonts are served from renderPublicDir(repoRoot)/fonts: the repo's packages/assets/public as before, or <configured output root>/.ducktyper/public/<sha256 of the repo realpath>, through assertOutputPathAllowed or joinOutputRoot. The sha256 digest check against the manifest is unchanged. The vite DEV server's fs.allow adds that same directory (dev only), not an arbitrary path.
- No new dependency, signing or profile authority, test skip or timeout increase.
GATE: full-verify-6a856093-clean.log (/Volumes/ZeoWork/zeo-evidence/ducktyper/main-gate-repairs-20261024/, sha256 3a23fc2714a7cf895188fbd920b231ef7f32c7b7249335c92910315dfee9ea27, read by me): HEAD 6a856093, DIRTY 0, DIRTY_AFTER 0, EXIT 0. Its 'failed' lines are fixtures' expected negatives (narrate-code 'boom' fallbacks, an ffmpeg failure case, a pre-push FAIL inside a temporary unbound-gate fixture). Not re-run by me.
AUTHOR: ducktyper (it cannot self-approve). REVIEWER: a37e1942.
VERDICT: APPROVE at 6a856093. verdict/v1 sha256 f8188815c895d534a554cf026e05e54aeef8c958f049fc474271a60f9cf45f7e.
