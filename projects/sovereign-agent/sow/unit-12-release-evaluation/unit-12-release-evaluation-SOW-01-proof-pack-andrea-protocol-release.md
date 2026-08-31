---
sow: unit-12-release-evaluation
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
created: 2026-08-31
updated: 2026-08-31
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-12/release-evaluation
last_head_work_repo: e58eae7
requested_by: "spawn message citing docs/sows/sovereign-agent-v1-unit12-release-evaluation.md on sovereign-agent, merged Unit 12 SOW commit a17a01a6926168234ebf9622076ac2cf258da5ed (spawn-provided SHA had a single transcription glitch, ea vs eb at position 20; resolved and confirmed via git as the exact merge-base of unit-12/release-evaluation with main)"
done_when: "uv lock --check clean; make verify green (358 passed, 9 deselected); verify_curriculum.py twice consecutive -> 13 chapters/13 exercises/all links resolve; verify_source_budget.py -> 27/40|6208/6250|7/30 unchanged; verify_proof_pack.py -> valid; verify_release_candidate.py -> all six stages pass; git diff --check clean"
restaufwand: "Master independently reads the implementation and reproduces every mutation check from scratch; Master opens the PR (this stream does not); Sparring reviews against the SOW and governing ruling; eventual real Andrea live evaluation, 1.0.0rc1 release-candidate publication, and final v1.0.0 release all remain separately-authorized future work outside this stream's own scope"
next_three_acts: ["Master independently reads the implementation diff (scripts/proof_pack_schema.py, scripts/verify_proof_pack.py, scripts/verify_release_candidate.py, scripts/evaluate_andrea_chapters_0_12.py, docs/andrea-chapters-0-12-evaluation.md, docs/evidence/unit12/, the two additive correction notes) and re-runs the full gate from a clean clone of sovereign-agent@e58eae7", "Master independently reproduces all mutation checks from scratch (missing field, unbacked LIVE_PASS incl. nonexistent evidence_path, path escape, digest mismatch, the decisive valid-manifest-with-real-SHAs-passes plus injected-secret-fails pair, unknown status value, NOT_RUN-means-PASS lie, installed-wheel silent-fallback, local-pilot non-claim boundary) before treating any of them as settled", "Master opens the PR naming this exact head (sovereign-agent@e58eae7) and routes it through Sparring review per the governing SOW's own ritual -- not opened by this stream"]
ledger:
  - claim: proof-pack-manifest-schema-and-field-schema-aware-verifier
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "docs/evidence/unit12/proof-pack.json exists with real source_commit (40-char SHA), real wheel_sha256 (64-char digest), real deterministic-gate/installed-wheel/local-pilot evidence, and honest NOT_RUN states for the Andrea live evaluation and all three providers; scripts/verify_proof_pack.py reports 'proof pack valid'; the valid manifest containing real commit SHAs and real SHA-256 digests PASSES (not rejected as secret-shaped) -- the decisive falsification the SOW's own contract was rewritten twice to guarantee, proven for real"
    gate: "python scripts/verify_proof_pack.py"
  - claim: andrea-evaluation-extended-chapters-0-12-tasks-8-9-10
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "docs/andrea-chapters-0-12-evaluation.md retains Tasks 1-7 verbatim (max 14), adds Task 8 (multi-SKU isolation), Task 9 (pilot-start structured evidence/replay/refusal), Task 10 (local mechanism vs. real deployment, ZEO Go); new max 20, pass >=17/20 with no zero on Tasks 2/7/8/9/10; scripts/evaluate_andrea_chapters_0_12.py covers Tasks 8-9's own machine-checkable portions and explicitly declines to score Task 10"
    gate: "python scripts/evaluate_andrea_chapters_0_7.py && python scripts/evaluate_andrea_chapters_0_12.py"
  - claim: distinct-release-candidate-gate-installed-wheel-path
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "scripts/verify_release_candidate.py: 13 exercises run twice from fresh roots; wheel built and installed into a clean Python 3.14 venv outside the source tree; every exercise re-run against that installed artifact; isolation PROVEN (not assumed) by asking the venv's own interpreter where the package resolves from; new Andrea rubric machine-checkable portions validated; verify_proof_pack.py invoked; no unbacked LIVE_PASS; local-pilot non-claim boundary checked. verify_curriculum.py's own scope (chapter structure/sequence/instructor-notes/frontmatter/rulings-index) is untouched -- confirmed by diff, zero lines changed in that file"
    gate: "python scripts/verify_release_candidate.py"
  - claim: truthful-conditional-provider-status-reporting
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "env | grep -Ei 'ANTHROPIC|CLAUDE_CODE_OAUTH|CODEX_API|CURSOR_API' confirmed empty; all three provider executables present (doctor shows claude/codex/cursor available); manifest correctly records NOT_RUN_UNAUTHENTICATED (not NOT_RUN_UNAVAILABLE) for all three, since executables exist but no credential does; tests/test_providers_live.py confirmed still 9 tests collected, deselected, unrun"
    gate: "uv run --python 3.14 pytest tests/test_providers_live.py --collect-only -q -m live"
  - claim: soak-terminology-corrected-additively
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "docs/andrea-chapters-0-7-evaluation.md's stale 'Unit 12 Andrea soak' line (line 168) preserved unedited; dated terminology-correction note added directly below it citing docs/rulings/2026-08-31-unit12-scope.md Holding 7; docs/v0.6-soak.md and all historical accepted SOWs/acceptance records untouched (zero diff); new docs/andrea-chapters-0-12-evaluation.md uses only 'Andrea live evaluation' throughout"
    gate: "grep -n 'Unit 12 Andrea soak' docs/andrea-chapters-0-7-evaluation.md && grep -n 'Terminology correction (2026-08-31)' docs/andrea-chapters-0-7-evaluation.md"
  - claim: design-memo-done-when-corrected-additively
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "docs/sows/sovereign-agent-v1-educational-control-plane.md's original done_when line (line 21, '30-day Sovereign Store pilot -> redacted proof pack accepted') and amendment 6's original text (lines 87-88) both preserved unedited; dated additive correction note inserted after the intro paragraph citing both governing rulings and quoting Holding 1's exact replacement text verbatim"
    gate: "grep -n '30-day Sovereign Store pilot -> redacted proof pack accepted' docs/sows/sovereign-agent-v1-educational-control-plane.md && grep -n 'Correction (2026-08-31), additive' docs/sows/sovereign-agent-v1-educational-control-plane.md"
  - claim: zero-src-sovereign-agent-changes-budget-unchanged
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "scripts/verify_source_budget.py -> modules=27/40 nonblank_lines=6208/6250 root_exports=7/30, byte-identical to this SOW's own base commit; confirmed by git diff showing zero touched files under src/sovereign_agent/; every new deliverable lives in scripts/, docs/, docs/evidence/unit12/"
    gate: "python scripts/verify_source_budget.py"
  - claim: mutation-checks-for-every-new-guarantee-falsified-and-restored
    state: SHIPPED
    commit: sovereign-agent@e58eae7
    check: "ten mutation cycles, each broken, confirmed landed via diff against a pristine backup, confirmed caught with a specific named reason, restored to byte-identical, gate reconfirmed green: (1) missing required field (andrea_live_evaluation deleted) caught by verify_proof_pack.py; (2) LIVE_PASS with no evidence_path, then with a nonexistent evidence_path -- the second case exposed a genuine gap in verify_proof_pack.py's own original form (only the release gate caught it), closed by adding a file-existence check to the verifier itself; (3) path-escaping evidence reference (../../../etc/passwd, then /etc/passwd) both caught; (4) mismatched digest caught; (5) the decisive pair -- a valid manifest with real 40-char commit SHA and real 64-char SHA-256 digest PASSES, proven directly, not merely asserted; (6) the SAME valid manifest with an injected credential assignment (ANTHROPIC_API_KEY=...) and separately a Bearer-token shape both FAIL with named reasons; (7) unknown provider status value caught; (8) the 'NOT_RUN means PASS' lie caught; (9) installed-wheel silent source-tree fallback, simulated via a PYTHONPATH leak into the venv-interpreter probe, caught by verify_release_candidate.py's own isolation-proof stage -- this falsification also surfaced and fixed a real secondary control-flow bug (double-reporting) in that same check; (10) the local-pilot non-claim boundary, a fabricated real-pilot claim string injected into committed evidence, caught independently by BOTH the digest-mismatch check and the release gate's own Stage 5 pattern, proving Stage 5 genuinely load-bearing"
    gate: "python scripts/verify_proof_pack.py && python scripts/verify_release_candidate.py"
mutation_check_ledger:
  - guarantee: verify_proof_pack.py field-schema-aware secret detection
    broken: "real commit SHA / SHA-256 digest fields (already present, unmodified) confirmed to PASS; a credential NAME=value assignment and a Bearer-token shape were each separately injected into free-text fields"
    landed: "diff against pristine proof-pack.json backup confirmed each mutation"
    caught: "credential assignment: 'contains an unredacted credential assignment (ANTHROPIC_API_KEY=...)'; Bearer shape: 'contains a literal Bearer-token shape'"
    restored: "diff against pristine backup byte-identical; verify_proof_pack.py reconfirmed valid"
  - guarantee: verify_release_candidate.py installed-wheel isolation proof
    broken: "PYTHONPATH=<repo>/src injected into the venv-interpreter package-resolution probe, reproducing the silent source-tree-fallback defect class"
    landed: "diff against pristine verify_release_candidate.py confirmed the injected mutation"
    caught: "'installed-wheel exercise path is NOT isolated from the source tree: sovereign_agent resolved to .../src/sovereign_agent/__init__.py ... this is exactly the silent source-tree fallback this gate exists to catch' (and identically for reference_organizations); this run also exposed a real double-reporting bug in the same check's control flow, fixed while the mutation was still active"
    restored: "PYTHONPATH mutation reverted; diff against pristine confirmed only the legitimate bugfix remained; verify_release_candidate.py reconfirmed passing all six stages"
---

# unit-12-release-evaluation SOW-01: proof pack, Andrea protocol, release gate implementation

## What this stream did

Implemented Unit 12 of the sovereign-agent educational control-plane on
branch `unit-12/release-evaluation`, from the exact authorized commit
`a17a01a6926168234ebf9622076ac2cf258da5ed` (merged Unit 12 SOW on `main`),
per the governing SOW at
`sovereign-agent:docs/sows/sovereign-agent-v1-unit12-release-evaluation.md`
and the governing ruling at
`sovereign-agent:docs/rulings/2026-08-31-unit12-scope.md`.

Six required-implementation components, all delivered:

1. **Proof-pack manifest schema and verifier**
   (`docs/evidence/unit12/proof-pack.json`,
   `scripts/proof_pack_schema.py`, `scripts/verify_proof_pack.py`) —
   field-schema-aware secret detection (known-shape fields validated by
   shape, free-text fields scanned for exactly two narrow patterns, no
   entropy heuristic), path-escape protection mirroring
   `sovereign_agent.workspace.safe_join`'s own discipline, and the
   "NOT_RUN means PASS" lie detector Holding 2 names explicitly. A real,
   genuinely partial manifest was produced: real evidence for everything
   this unit's own gate can produce, honest `NOT_RUN` for the rest.
2. **Andrea evaluation extended to Chapters 0-12**
   (`docs/andrea-chapters-0-12-evaluation.md`,
   `scripts/evaluate_andrea_chapters_0_12.py`) — three new scored tasks
   (multi-SKU isolation, pilot-start structured evidence/replay/refusal,
   local-mechanism-vs-real-deployment), new maximum 20, machine-checkable
   pre-check for Tasks 8-9 only.
3. **A distinct release-candidate gate**
   (`scripts/verify_release_candidate.py`) — 13 exercises twice from fresh
   roots, wheel build/install/run outside the source tree with isolation
   proven directly, Andrea rubric validation, proof-pack verification,
   unbacked-LIVE_PASS and local-pilot non-claim checks.
   `scripts/verify_curriculum.py` is untouched (zero-line diff).
4. **Truthful provider-status reporting** — reused the existing capability
   probe and `tests/test_providers_live.py`; this environment has all
   three provider executables but no credentials, so the manifest honestly
   records `NOT_RUN_UNAUTHENTICATED` for Claude, Codex, and Cursor.
5. **Additive soak-terminology correction** in
   `docs/andrea-chapters-0-7-evaluation.md`.
6. **Additive design-memo correction** in
   `docs/sows/sovereign-agent-v1-educational-control-plane.md`, quoting
   Holding 1's exact replacement text.

Documentation deliverables: `docs/v1-unit12-release-evaluation.md`
(status `PROPOSED`), `CHANGELOG.md` updated in the established per-unit
style. `book/README.md` checked and found already accurate (13 chapters
already listed, pilot language already correctly scoped) — no update made,
per the SOW's own instruction not to assume one is needed.

Ten mutation-check cycles performed and reported (see `ledger` and
`mutation_check_ledger` above), including the two decisive falsifications
the SOW named explicitly: a valid manifest with real commit SHAs and real
SHA-256 digests passes (not rejected as secret-shaped), and the same valid
manifest with an injected credential assignment or Bearer-token shape fails
with a named reason. Two genuine bugs were found and fixed during this
unit's own mutation testing (not merely simulated): `verify_proof_pack.py`
originally did not check LIVE_PASS evidence-file existence itself (only the
release gate did); and the installed-wheel isolation check had a
control-flow bug causing a misleading double-report on the exact defect it
exists to catch. Both are fixed and reconfirmed.

## Full gate, final head (`sovereign-agent@e58eae7`)

```
uv lock --check                          -> resolved, 20 packages
make verify                              -> lint/format/mypy clean; 358 passed, 9 deselected;
                                             runtime-deps pydantic only; budget 27/40|6208/6250|7/30;
                                             CLI --help/doctor/demo store all pass
verify_curriculum.py (x2 consecutive)    -> curriculum sound: 13 chapters, 13 exercises executed,
                                             all links resolve (both runs)
verify_source_budget.py                  -> 27/40|6208/6250|7/30 (unchanged from base)
verify_proof_pack.py                     -> proof pack valid
verify_release_candidate.py              -> all 6 stages pass
git diff --check                         -> clean
```

## Explicit stops / things NOT decided unilaterally

- **Corpus/stream registration gap**: at session start, `zeo work unit-12`
  (and every naming variant tried) reported `stream not found` in this
  associated corpus (`/Users/rodbot/code/zeroemployeeorg/org`) — no
  `unit-12` (or `unit-12-*`) stream directory existed anywhere under
  `projects/sovereign-agent/sow/` before this filing, unlike every other
  spawn message in this project's history, which named a full descriptive
  stream id (`unit-11-store-expansion-pilot-start`, etc.) that already
  existed on disk. The spawn message's own implementation-repo branch/commit
  claims all independently verified correct against `sovereign-agent`'s own
  git history (branch `unit-12/release-evaluation` exists, tracks origin,
  and its merge-base with `main` is exactly the cited commit, modulo one
  single-character transcription glitch in the spawn message's own SHA
  string that resolved unambiguously via git's short-hash matching). Per
  RULING-206 s0 ("the tool reads disk; a spawn message that disagrees with
  it is wrong") this gap is reported here rather than silently assumed
  away; it did not fence implementation work itself, since the
  implementation-repo state was independently confirmed correct. This
  filing itself closes the gap going forward.
- **Did not open or merge a PR** — per the SOW's own explicit non-scope,
  Master opens the PR after independently reproducing this stream's own
  mutation-testing evidence from scratch.
- **Did not flip the governing SOW's status to ACCEPTED, run the real
  Andrea live evaluation, obtain live provider credentials, or publish any
  release** — all explicitly out of scope per the SOW's own "Explicit
  non-scope" section, and explicitly named as not-done in
  `docs/v1-unit12-release-evaluation.md`'s own "What this unit did not do"
  section.
- **No `src/sovereign_agent/` budget question arose** — the unit's own
  implementation needed zero changes there, confirmed by
  `scripts/verify_source_budget.py` reporting byte-identical figures before
  and after.

## Related

- Governing SOW: `sovereign-agent:docs/sows/sovereign-agent-v1-unit12-release-evaluation.md`
- Governing ruling: `sovereign-agent:docs/rulings/2026-08-31-unit12-scope.md`
- New documentation deliverable: `sovereign-agent:docs/v1-unit12-release-evaluation.md`
- Prior unit SOW (shape precedent):
  `unit-11-store-expansion-pilot-start/unit-11-store-expansion-pilot-start-SOW-01-implementation-complete.md`
