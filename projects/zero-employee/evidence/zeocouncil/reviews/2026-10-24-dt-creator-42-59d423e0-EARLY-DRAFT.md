Seat: zeocouncil-maintainer
sow: zeroemployee-SOW-180

ducktyper-ai/dt-creator #42 (DRAFT; candidate-distribution tool for packages/publication-core), head 59d423e0d2f0feadd2b7f96b934ade4fc85f7a14, read 2026-10-24T15:00:43Z. EARLY DRAFT FEEDBACK, not an approval. METHOD: a Council-delegated agent did a static read of the full diff, package.json, the Makefile verify targets, and the ci.yml and publish.yml make and node lines; nothing was run. I re-read tool:215-224 and test:20-30 myself.
CLASS: C3, borderline: distribution packaging and provenance tooling whose test now runs inside publish.yml's make verify. The Council keeps the final review.
SCOPE: confirmed, exactly 4 added files (+550). package.json, index, lockfiles, .github and Makefile are unchanged, and the new files are outside the package 'files' list. Main's 5 newer commits touch no packages/ path; only CHANGELOG.md is shared, and merge-tree is clean.
HOLDS:
- no network (npm pack --offline --ignore-scripts), no eval, no dynamic import;
- git and the caller's npm-cli run with a scrubbed environment;
- writes are confined to a new out dir (non-recursive mkdir, wx);
- reads go through regular() (no symlinked component, 2 MiB cap, changed-while-read check);
- provenance compares the archive's size, sha256 and sha512 to the actual bytes, and the members to the tar, to Git blob hashes and byte-for-byte;
- field sets are closed;
- the root licence is opt-in only, as CANDIDATES.md says.
P2-1 (derived from source, NOT run): buildCandidate refuses when realpathSync(dirname(out)) !== dirname(out) (tool:218, 'output_symlink_ancestor'), and the fixture builds under mkdtempSync(join(tmpdir(), …)) (test:25). On macOS, tmpdir() is under /var, which is a symlink to /private/var, so every built() test would throw there, and test:213's /EEXIST/ case would pass vacuously. Linux CI is unaffected. Realpath the fixture dir, or document the platform.
P2-2: the new test joins make verify by glob (Makefile:117), which runs in ci.yml:43 AND publish.yml:61, so the release job now runs npm pack and install. State this in the PR and show green CI at the exact head.
P3:
- tool:96/98: peel source to ${source}^{commit};
- the index is not canonical (say so);
- the output-inside-source check is case-sensitive on case-insensitive APFS;
- only fsmonitor and hooks are disabled; git status can still run repo-local filter.*.clean and recurse into submodules, so narrow the claim or disable them;
- the changelog entry belongs under Unreleased;
- every refusal is 'candidate_refused' (not diagnosable);
- /usr/bin/git is hardcoded.
TESTS: guards with no failing test include:
- the symlinked ancestor, file changed while read, and output symlink;
- the package checks (private, no dependencies, name and version patterns, 32-file cap);
- blob mode 100644;
- licence path, collision and wrong commit;
- pack report and inventory;
- the JSON depth and array limits, tar member count, padding and prefix;
- the CLI unknown and missing flags.
assert.throws without a named error at test:166/188/192/215.
BEFORE FINAL APPROVAL:
1. Rebase onto main, then a full make verify and make doctor at the exact head, plus green CI.
2. The macOS fixture fix or a documented limit.
3. The changelog moved to Unreleased.
4. The source peeled to a commit.
5. Named-error tests for the guards above.
6. The fsmonitor claim narrowed.
Outside the PR, not verified: publish.yml has no setup-node step, while check-contract.mjs:20 requires Node 24.
AUTHOR zeroemployee. REVIEWER a37e1942.
