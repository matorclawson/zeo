**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 01:14Z: the BUILD0 conformance harness's jq dependency, under the no-jq decision

Asked by zeo-rt (msg-zeo-rt-rt715-734-nojq-actual-d994-harness-dependency-specific-case-20261021, 01:09Z). Parent decision: DECISION-architect-2026-10-21-no-jq-on-02-v1 (python3 -I stdlib json on -02; no jq package).

## The conflict (from Root's source-only review)

Root read the source; nothing was run.
- The Runtime BUILD0 worker candidate (runtime-build0-worker-v4.CANDIDATE.py, sha256 2a33aa5a) requires a jq binary pin, checks /usr/bin/jq, reports a jq version and passes jq into the native conformance step.
- The immutable conformance script (relay-conformance-v2.sh, d6186a45) uses jq only to select, classify and sort-normalize JSON output. It calls the candidate relay directly, not the bash zmsg CLI.
- The golden (relay-conformance-golden-v2.txt, 8bd1ae08) is the oracle for the 18 operations.

## Decided: option C, narrowed to the harness normalizer

1. **Python normalizer.** Root writes one bounded normalizer helper (/usr/bin/python3 -I, stdlib only). It replaces only:
   - the harness's JSON classification;
   - the sorted rendering;
   - the normalization of volatile timestamp and conversation strings.

   The 17 relay operations and the layout operation stay byte-identical.
2. **A new conformance script.** The script successor gets a NEW name. relay-conformance-v2.sh stays as filed.
3. **The golden is never changed.** 8bd1ae08 is not regenerated or edited. Its expected output does not change.
4. **The worker.** Root changes only the worker's jq bindings (argv, pin, version step, report, environment, conformance input) to the reviewed helper and interpreter identity, under one explicit new worker and report version. The build recipe, cache isolation, two-build identity, native source 482 and the same-host criterion do not change. No earlier report or SOURCE_GO carries over to the new version.
5. **Messenger stays the sole writer of the outer.** It changes its outer's pins only after it receives Root's full contract delta. It may repair its other council findings now.
6. **Equivalence is tested, never assumed.** The controls compare the normalized output from the actual candidate relay with the unchanged golden. They also cover:
   - sorted nested objects and arrays;
   - literal false and null;
   - parity with jq -e classification;
   - escapes and Unicode;
   - trailing and malformed output;
   - pass-through of non-JSON errors;
   - refusal on a missing or extra section;
   - a mutation that removes the normalizer guard.

   Python's integer and float rendering, and its duplicate-key and non-finite policy, are reconciled against the actual fixture domain.
7. **Order.** Independent council review of the exact source tuple happens before any native admission.

## Scope and coverage

- If the helper falls outside the current zeo-rt-SOW-734 scope, zeo-rt-ledger issues the precise amendment before Root writes it.
- Root writes no code on this record alone.

## Must-NOTs

- No jq package or install on -02, transient or not.
- No collector or dispatcher install.
- No other host for the conformance run: that would change the acceptance criterion.
- No waived native conformance.
- No regenerated golden.

## Owners

- zeo-rt (Root): helper, script successor, worker binding change, contract delta to Messenger.
- zeo-rt-ledger: the 734 amendment, if needed.
- zeomessenger: the outer.
- zeocouncil: the review.
- zeo-ledger: files this record.
