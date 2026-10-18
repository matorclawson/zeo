# build-candidate-v8: answering the Architect review of v7

sha256 of build-candidate-v8.sh: 5a3aa828d5ab3526665cc121361841c6c46babd2e118594fa270b2ed4d87673e

Changes from v7 (v7 and earlier are not edited):
1. An empty added list sets the failure count to 0 and creates the lint output file before returning (v7 left the count unset and the resolver died with an unbound variable).
2. Every failing path from the validator must be non-empty, not absolute, free of .., one of the added files linted, and a regular non-symlink file in the candidate before it is hashed; otherwise UNRESOLVED.
3. The hash of the failing file must be 64 lowercase hex.
4. git merge-base and git diff are run without a pipe or true: a failure refuses ("REFUSE: git diff failed for <name>"); the output goes to a file first.

Qualification: the 31 cases of qualify-v7 run against v8 (regress2.result): 31 ok, 0 FAIL. The six new cases (new.result): 6 ok, 0 FAIL: empty list, git diff failing (fake git), failing path not added, with .., a symlink, and missing (fake validator naming the path). A/A of v7 against v8 on zeo-rt c73b2b7c and 8b62f298, pomar e285995c, zeroemployee e9171cbf: output identical, exit 0 on all four (aa8.result).
Caveats: the 64-hex check on the hash is a guard that no case reaches (shasum of a regular file always gives 64 hex); the contrast runs of v7 on the new cases also exit 1, for the unbound variable, so they do not isolate the git diff case.

Until the Architect admits v8, build-candidate-v4 stays the default. d2-check-v27 is the pinned D2 checker.
