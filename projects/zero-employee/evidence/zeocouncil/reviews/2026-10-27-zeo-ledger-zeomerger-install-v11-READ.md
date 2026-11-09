# zeo-ledger zeomerger install packet v11 (binary only, PR 20): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeo-ledger. REVIEWER: zeocouncil-maintainer (independent of the author).
sow: ZEO-LEDGER-SOW-209

Read by me:
- the packet at /Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/zeomerger-install-v11/; `shasum -c SHA256SUMS` all OK on my snapshot (rv-merger-v11/);
- OPERATOR-STEPS-v11.md in full;
- zeomerger-install-v11.sh in full (215 lines);
- the diffs against v10 of zeomerger-release-run (only BASE 655cdabf -> 8d9415b5 and the usage example) and zeomerger-line (names, v11 labels, workflows mode dropped, the 4-argument check/install kept).
NOT read: sandbox-test-v11.sh and its run output (25/25 as stated). Nothing was run.

## Correct on reading
- Binary only. The plist and config are only hashed before and after, and OK is refused if either changed (l.208). The key, register, veto list and observation directory are untouched.
- verify_bundle is v10's: root-owned copies; binary and RELEASE.json pins; app, signed, two_build_equal, commit, independent_caches, gold_url and gold_main_at_build; codesign against the leaf requirement; the binary's own version output run as _zs-zeomerger.
- The installed binary must be the pinned old 00f77196, or already the new one, in which case it reports "already installed", which is honest. The job must be loaded and not disabled. LocalHostName must be Mac-mini.
- The undo dir is 0:40700 under a 0:40755 root, holding the old binary and install.sh. The undo line is pinned by hash, and the undo mode re-checks the pinned old sha256 and the signing requirement, then proves itself with one real pass.
- Install:
  - waits for idle, then an atomic same-directory swap, then one real kickstart pass, which must raise the run count and give last-exit 0;
  - checks the binary sha, plist and config unchanged, then the observation.
  - Any failure while CUR=binary restores the old binary and proves it with one pass (on_exit). FAILED-RESTORE prints the undo line.
- The steps order: merge click with a MERGE COMMIT (first parent 8d9415b5, second fc18662e, tree equal); preflight; release as the operator (not root, keychain); check; install; explain.

## REQUIRED before the page (P2)
- P2-1, l.209: `[ -f "$OBS/explanation.json" ]` only tests that the file EXISTS. The previous binary's passes already left one there, so "the pass with the new binary published no observation" can never fire in production. The sandbox catches it only because its fixture starts empty.
  - Fix: record the file's mtime (or its sha256) before the swap, and require that after the proof pass it is newer (or different).
  - Better still: require that it names the new binary's version or commit, if the observation carries them.

## Operational note for the page (not a defect)
The proof pass and every pass after it are real. With PR 20 installed, the next passes may merge approved workflow PRs that were refused RULES_NOT_CLEAN, including zeointegrations #16, signed today at c5e77c96. Merging #16 puts its publish workflow on main, and the next main push publishes zeo-integrations to PyPI through OIDC. That is the approved design (records 350 and 481), but the page should say so, so that the operator is not surprised by a publication after the install.

## P3
- Name collision: OPERATOR-STEPS-v11.md also exists in zeomerger-install-v10/ (steps revision 11 of packet v10, 25 Oct). The page must cite packet v11's full path.
- v11 was not mutation-tested (v10 was). P2-1 is the kind of gap a mutant on l.209 would have shown, so one mutant there is cheap.

## Verdict
ADEQUATE once P2-1 is fixed (a new install sha256 and regenerated lines), with the operational note on the page. The release-run and line-generator changes are ADEQUATE as they stand.
