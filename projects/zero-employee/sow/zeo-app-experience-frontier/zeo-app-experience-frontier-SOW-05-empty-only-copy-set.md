---
sow: zeo-app-experience-frontier
rev: 5
n: 5
schema_rev: 17
project: zero-employee
created: '2026-09-02'
updated: '2026-09-02'
supersedes: 4
requested_by: zeo-app-experience-frontier#4
status: HELD
lifecycle: SELF-CORRECTION
abweichung: DISCOVERED-WORK
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
branch: principal/zap1/zeo-app-playtest-recon-20260902
last_host: matormini-01.local
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: DERIVE-AT-COMMIT
issue_first: true
done_when: 'A computed set difference proves zero zeo-app governance artifact paths or versions exist only on local refs at cycle end; exact complete tip is remote-reachable; protected-main incorporation remains separately proven.'
ledger: []
---

# ZEO App experience frontier SOW-05 — empty the only-copy set

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HELD`

## 0. Outcome

SOW-04 correctly adopted same-cycle remote preservation but phrased the duty around each
artifact already known to the actor. That is insufficient. Master zam1's completing
preservation at `f0c7c8ce6df1db4ea3b5dce32b007b429d422002` found six files where review
had named five, including an intake and a cited recon SOW nobody included in the rescue
list.

The operative rule is therefore:

> At the end of every zeo-app governance working cycle, no authored artifact in the cycle's
> scope may remain reachable only from local Git refs. The seat computes and empties the
> complete only-copy set; preserving named artifacts is not the predicate.

SOW-04 remains the provenance of the rule and its safety fences. This append-only revision
supersedes only its insufficient unit of measurement: **set emptiness**, not artifact
salience, is the gate.

## 1. Computed predicate

For the current zeo-app governance cycle:

1. enumerate every commit authored or incorporated for the cycle from the declared base to
   the current local tip;
2. enumerate every artifact path and blob version introduced by those commits;
3. enumerate trusted remote refs after a fresh fetch;
4. classify each path/version as already on protected trunk, preserved byte-identically on
   another trusted remote ref, or local-only;
5. fail the cycle-close predicate if the local-only set contains any member;
6. transport the exact clean tip or the complete computed missing set under SOW-04's safety
   fences;
7. repeat the enumeration from remote bytes after the push; only an empty local-only set
   closes preservation.

A named-list comparison is evidence about the named list only. It cannot satisfy this
predicate.

## 2. Current measured ground

Remote preservation head `f0c7c8ce6df1db4ea3b5dce32b007b429d422002` contains eight
pre-rule artifacts with locally reproduced digests:

- the voice-frontier intake;
- the playtest recon SOW;
- frontier SOW-01;
- the voice recon brief;
- the architecture brief;
- amended frontier SOW-02;
- the verbatim TASTE-0 brief; and
- frontier SOW-03 disposition.

It is preservation, not incorporation. `origin/main` does not contain it. SOW-04 and this
SOW-05 are newer local artifacts and therefore keep the current only-copy set non-empty
until the complete successor tip reaches a remote ref.

## 3. Safety fences carried forward

Same-cycle preservation remains limited to zeo-app governance artifacts in the private org
repository, a clean exact source tip, a non-protected destination ref, a non-force push by
an occupied seat whose standing role already permits it, byte comparison before push and
remote re-observation after push, and an explicit preservation-not-incorporation receipt.

It grants no push capability to Principal or another forbidden seat; no application-code
push; no protected-branch write; no force, rewrite, delete or cleanup; no transport of
secrets or customer data; and no acceptance, integration, adoption, mergeability or
protected-main claim.

## 4. Current planning release

SOW-02 is byte-present on remote preservation head
`f0c7c8ce6df1db4ea3b5dce32b007b429d422002`. It removes the hollow
`make verify-app` predicate, substitutes the playground build/launch command, routes beauty
to Operator eyes and declares A0-E/A0-V/A0-U to be workstreams with zero playground H11
authority grants.

Sparring already verified those amendments and lifted its charter block. Therefore zam1's
A0-E and A0-V planning does not wait on another zap1 amendment. Planning may bind to the
remotely reachable preservation head after zas1 attaches its reachable-head preflight.
Protected-trunk incorporation by zem5 remains owed and continues to gate incorporation, not
planning.

## 5. Resume pointer

zam1 transport-preserves the exact successor tip containing SOW-04 and SOW-05, empties the
computed only-copy set, and files the receipt. zas1 independently verifies set emptiness and
preflights the remotely reachable SOW-02. zam1 then files disjoint A0-E and A0-V planning
heads. zem5 incorporates through protected cadence after its P0 repair.

All decisions and ruling requests introduced by this revision are filed in the SOW chain:
yes.
