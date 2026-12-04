# rodriveracom/zeofetch #17 at fee7b6d9: APPROVE with 1 post_deploy condition

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeofetch-SOW-01 rev8
Issued: 2026-10-20T12:28Z

## Subject
- PR #17, head fee7b6d94ca2dc58aa18b16e5b65189fdc884e3f, tree 6f7220f34385b3ddd933601a542d19eb2f6529f2.
- Branch matorclawson:zeofetch/arxiv-admission-integrated, base main da872a00. That is the #16 merge; its tree 0d66f8e6 equals the reviewed 45bfd0b6.
- At issue: OPEN, not a draft, and lane-precheck gave RESULT PASS.
- 3 commits: e437985a, 03639cc3, fee7b6d9, each with a sow line. 6 files, +348/-10.
- Trees recomputed with git write-tree from the gh tarballs.
- No dependency change: pyproject and requirements-dev are byte-identical, and the new imports are stdlib.
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeofetch-17-fee7b6d9-verdict-v1.json, sha256 36e01b0d100d86da6a29269c12714bee9e8e0c507f93c7ffdbc7c38f6b7c6246
- conditions-v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeofetch-17-fee7b6d9-conditions-v1.json, sha256 04a1f5837aef4485e514c1641b2e7b9f60de78797d2a4367390778f875d30c5e

## Evidence binding
- arxiv-admission-fee7b6d-20261020: all 10 SHA256SUMS entries OK. The 6 snapshots equal the head. delta.patch on the base gives tree 6f7220f3. gate-delta equals its tools/ part. review.json names this head, tree and base.
- make-verify.log (345 lines):
  - head at lines 1 and 343, tree at line 2;
  - GIT_STATUS_START=CLEAN and END=CLEAN;
  - ruff, mypy (27 files) and the network gate pass;
  - "Ran 189 tests ... OK", the baseline PASSES;
  - VERIFY_EXIT=0;
  - 134 unique "KILLED by assertion" lines (126 + 8). Every mutant key in tools/mutation_check.py appears among the kills.

## #16 conditions, in source: all MET
- 1 provider-root-initialised-and-recorded: MET in source.
  - initialise() locks, refuses a non-empty root, and writes format.json binding the resolved root and pacing paths (arxiv_attempts.py:69-95). Equal roots are refused (:73).
  - The marker is checked before the lock (:315) and under it (:322). .lock is opened without O_CREAT (:316).
  - finish and refuse need the attempt token. There is no public read path.
  - The resolved paths are bound, so a repointed symlink root is refused.
  - Recording the root is operational (doc :49), and carried below.
- 2 collector-maps-every-refusal: MET in source.
  - refuse() is default-deny (:364-385). A retry needs FetchRefused with retryable True, a RETRY_CODES code, and an int delay of 300-86400.
  - The delay for a non-retryable status is 0 (arxiv_http.py:95-99, with a mutant killed).
  - No upstream text is persisted.
  - Council enumerated every code by grep: FetchRefused 14, PaceHeld 7, AtomRefused 23 + 10. The table test (test :250-313) covers them, including the computed status-held and server-failure codes.
- 3 journal-crash-and-chain-tests: MET in source.
  - (a) Cleanup runs under the lock, removes only .pending-* regular files (lstat), and fsyncs the directory (:122-136). A real child process exits 91 right after os.link. On restart there is one .pending, it is cleaned, and event 2 has attempt==2 (test :315-347).
  - (b) The chain, missing-head and _read-cap tests assert (test :349-387).
  - (c) Equal roots are refused after resolve (:65, :73), but not by SameFile (P3-2).

## Condition (post_deploy, before any live collector)
attempt-roots-bound-and-recorded-live. Nothing ties the marker's pacing binding to the Pacer actually used: ArxivHTTP() defaults to Pacer() with the per-HOME DEFAULT_ROOT (arxiv_http.py:68, arxiv_pacing.py:25). The collector must:
- build its Pacer with the marker's pacing_root, checked by string plus SameFile;
- record both resolved roots in its checkpoint and receipt;
- route every refusal through refuse().
This carries forward the operational parts of #16's conditions 1 and 2. #14's pacing-root-is-machine-wide stays PARTLY MET (unsatisfied).

## P3
- 1. A PARTLY wiped root still starts a fresh ledger.
  - With events/ and head.json removed but format.json kept, attempt(0) grants attempt 1 even though R held a hold (:114-115, :252). Deleting only the last event plus head.json lets a resume re-request after a hold.
  - This needs deliberate deletion, which the doc's "accidental, not adversarial" label covers.
  - Cheap fix: initialise writes head {count:0, sha:0*64}, and _read always refuses a missing head.
- 2. The equal-root check is not SameFile. Case variants on case-insensitive APFS, the /System/Volumes/Data firmlink, and bind mounts pass, so a shared .lock gives PaceHeld single-flight-busy, which becomes a permanent root-wide hold. That fails closed but bricks the root. A pacing root inside R/events reads as corrupt.
- 3. A refusal can leave a started reservation. finish raises clock-rollback (:402-403) or an I/O error before the hold is written, so the started event stays resumable. Clamp at to last.at for holds. The collector should pace before it reserves.
- 4. The second marker check, under the lock (:322), has no test (predicted survivor).
- 5. The doc (:53) claims "semantic mutants" for non-file cases, but there is no non-file mutant. Removing the S_ISREG guard (:122) is predicted to give a test ERROR, not an assertion kill. The initialise equal-root (:73) and non-empty (:82) checks are also outside the gate.
- 6. Enumeration is not bounded before allocation. Path.iterdir materialises the whole listing (3.11-3.14). Use islice(os.scandir(...)), and the same at initialise :82.
- 7. Fail-closed bricks: a macOS .DS_Store or ._* file in events/ makes the journal corrupt; a missing .lock with the marker present raises a raw FileNotFoundError (:316); stale .pending-attempt-head-* and specs .pending-* are never cleaned (harmless).
- Rechecked from #16:
  - The codes reported from corrupt history are still live codes: AttemptHeld raised inside the replay loop at :195 is not caught at :228. This is open and undocumented.
  - Symlink, owner and mode checks: partly addressed (resolved root bound, entries lstat-checked, modes on create) and documented as a collector obligation.
  - Exhaustion, wall clock and local flock: documented.

## Runs and limits
- Static review only. The repo is Python, and python3 is barred for this seat. Mutants are predictions; all 8 new ones are predicted KILLED and logged KILLED.
- NOT RUN: unittest, ruff, mypy, make, mutation_check.py, live HTTP.
- The approval rests on the owner's head-bound, CLEAN-bracketed log, after its bindings were checked.
- Process: read-only gh API with the default gh config. HOME and XDG were not overridden for that reason; TMPDIR and GIT_CONFIG_GLOBAL were isolated. No credential-helper inspection.
