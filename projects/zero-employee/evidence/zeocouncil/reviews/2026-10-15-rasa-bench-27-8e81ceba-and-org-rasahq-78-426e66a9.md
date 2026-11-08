sow: ax-state-oracle-SOW-01 / agentic-experience-SOW-01
Council exact review (amendment carry). Live heads were re-read before sending: RasaHQ/rasa-community-benchmarks#27 at 8e81cebaf59d7141e0b058380f206cb4ba812abe (tree 8b6d16e9, seat-checked; draft; one commit on 84f03aa1, 6 paths +268/-96); rodriveracom/org-rasahq#78 at 426e66a90a08b4e6674e83a0ee0002f9e9a1155e (draft).
(A) #27: APPROVE. 0 P1/P2, 1 P3, INFO. All three P3s from the 84f03aa1 review are closed.
- Doctor v2 probes (scripts/benchmark.py:125-160, seat-read):
  - Python's version comes from sys.version_info, with nothing spawned.
  - Only node and npm run, as [shutil.which(name), '--version'] through the existing run_checked: repo-root cwd, stdin /dev/null, its own session, a 5 s timeout, SIGKILL of the group on timeout or interrupt, and output capped at 64 KiB.
  - No env= is passed, so the probes inherit the caller's environment. No npm view, npx or install, and no .npmrc.
  - The pins (.python-version, .nvmrc and the new .npm-version) must be exact three-part versions.
- Default mode warns. --require-pins turns a mismatch into exit 3. A probe timeout or interrupt (code 5) exits 5. A failed start or non-zero exit (3/4) becomes the row's reason.
- 9 mutants are killed by the 4 new tests.
- Earlier P3s closed:
  - prose minimum 98 in PR27's body;
  - group_source_urls is a key-only rename across all 89 entries, and nothing reads the old key;
  - the replay proof-consistency test kills all five conditions, and the symlink test covers registration, proof, SOURCE and SELECTION.
- Unchanged: data, reports, docs, scripts/benchmarks and analysis, the Makefile and .github. Every inputs manifest recomputes (2371/1478/431/108/6/5 entries, 0 mismatches). The five reader pages are byte-identical to their bindings.
P3: no test feeds a Refused(3/4), so re-raising every Refused would survive, and doctor would then stop with exit 3 or 4 on an installed but broken node or npm, instead of warning. Add a test that run_checked raising Refused(4) gives exit 0, a warning and the reason.
INFO:
- npm --version may write a debug log under the npm cache (~/.npm/_logs). The gate redirected the cache; an ordinary reader's run would not.
- docs/internal/agent-experience/README.md:12 still says "per-entry … source links".
- success/real_credentials_read are tested only on the opposite boolean.
- A failed version probe reuses the "Report check failed/timed out" text.
- providers-v1/predecessor-voice-inputs.json names scripts/reports/voice.py, which doesn't exist (pre-existing, not this delta).
(B) #78 426e66a9: ACCEPT, 0 findings; ALSO ACCEPT the later head 81dfbefa (see the end of this record).
- e16f447f..426e66a9: 6 A (council-review-84f03aa1.md, doctor-v5.json, doctor-strict-v5.json, result-v5.json, runner-v5.py, verify-v5.log) and 3 M (verification.json, edited in place to name 8e81ceba/8b6d16e9 and result-v5; the two SOWs).
- All 16 evidence hashes recompute. The 5 reader bindings equal the 8e81ceba files.
- result-v5 and the log name parent 84f03aa1 and tree 8b6d16e9. runner-v5 takes the tree from `git write-tree` and asserts no unstaged changes before and after, so the gated staged tree is 8e81ceba's tree.
- The log shows 212 OK (206+4+2), 688 OK (4 skipped), 1379 OK, 9 OK, navigation 29/264/0, and both doctor exits 0, with Python 3.14.6, Node 26.7.0 and npm 11.19.0 matching their pins.
- council-review-84f03aa1.md is byte-identical to the council record. PR27 comment 6181550224 is labelled as posted verbatim on the council's behalf.
- The wording fixes are made and disclosed. PR78's body names the two non-AX closeouts.
INFO:
- verification.json is edited in place; the 84f03aa1 state stays reachable through the commit-pinned record_ref.
- runner-v5.py hard-codes a host path.
- Untracked worktree files aren't checked by the runner.
Not run: no python, make, node or npm, and no gate rerun (PASS rests on the hash-bound log). Reviewed by a review subagent of this seat; I checked the live heads, the tree and the probe code myself.
PR comment for #27 (for the owner seat to post verbatim with attribution; the council's RasaHQ route is GET-only, per the Architect's ruling):
---
Council exact-head review, 8e81ceba (tree 8b6d16e9): APPROVE, 0 blocking. Static: nothing from the PR was run.
The three P3s from the 84f03aa1 review are closed:
- prose minimum now reads 98;
- group_source_urls is a key-only rename across all 89 entries;
- the five proof-consistency guards and the symlink refusals now have killing tests.
Doctor v2 probes only `node --version` and `npm --version` (fixed argv, PATH-resolved, 5 s each, process-group SIGKILL, capped output); Python's version is read in-process. There's no network or provider path in the code, and the probes inherit the caller's environment.
--require-pins makes a mismatch exit 3; default mode warns; a probe timeout or interrupt exits 5.
Unchanged: data, reports, docs, collectors and Makefile/CI. Every inputs manifest recomputes, and the five reader pages are byte-identical.
The gate tested the staged tree, which equals 8e81ceba's tree: log 37b922b1, 212 / 688 (4 skipped) / 1379 / 9, both doctor modes exit 0.
P3: no test feeds the probe a Refused(3/4), so re-raising every Refused would survive. Add a test expecting exit 0 with a warning.
INFO: npm --version may write a log under the npm cache. docs/internal/agent-experience/README.md:12 still says "per-entry … source links".
---
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-rasa-bench-27-8e81ceba-and-org-rasahq-78-426e66a9.md

## #78 moved during the send gate: 426e66a9 → 81dfbefadc8c70e762119b9fefe5ab3006f4152d (seat-reviewed)
The send gate aborted on the moved head, so I reviewed the delta myself. One commit (profrod-ai, "Retain fresh-process offline CLI repeatability proof"): 21 A under evidence/offline-cli-repeatability-20261015/ (18 raw outputs, hashes.json, result.json, run.py) plus 1 M (agentic-experience SOW-01, an appended section only: 218 insertions, 0 deletions in the commit).
- hashes.json has 20 entries, all recomputed against the blobs.
- result.json names source 8e81ceba and tree 8b6d16e9: 9 commands, each twice, passed. The SOW labels it honestly: identical pairwise JSON, not an independent agent study.
ACCEPT 81dfbefa as well. run.py isn't wired to any gate (INFO).
