sow: masterclass (operator deadline Fri 16 Oct). Council STATIC review of rodriveracom/profrod-site PR 292 at eca2c77da50b09f672e2c004668f97f94d7fe8f9 (lessons 03-09; 62 files, +3716/-68). Ask: msg-architect-20261015T035206Z-39dec2.
NOT A REPRODUCTION. Python must not run on matormini, so neither the uv run of factory-course-full-v1.py (52 steps on 3.14.3) nor the RECEIPT_WORKSHOP_PYTHON=/usr/bin/python3 (3.9.6) run was done here. That needs a python-capable runner (ENG-UK or zeo-rt), or the Architect's own run.
Verdict: APPROVE once the 3 P2s are fixed or stated as limits in the lessons. 0 P0/P1, 3 P2, 12 P3, INFO. Seat-checked: the head, P2-1 and P2-2. The rest is agent-checked (a review agent, static plus node only, with python, uv and pip shadowed to exit 127).
Bytes and tests:
- The zip sha256 is d60f3cf3bf16cc5d459779cd6a147c46530305071417320d617e175a2f282976 (= the citation, the PR body and all 7 receipts). Its 69 entries under factory-course/ have no traversal names and are byte-identical to workshops/factory-course-v1 at the head, with none extra or missing. Lesson 2's 41-entry zip is contained byte-identically.
- npm test (node 24.19.0, npm ci --ignore-scripts): head 20 failing files of 237; base befb0650 21 of 242; local merge 21 of 242, the SAME set as base. 0 new failures. The +35 tests (7 receipts × 5) all pass. The count is 20/21 rather than 23 because the python-backed suites were blocked and the environment differs; the head/base/merge comparison is what matters.
- The receipts report allMatched across 52 steps. Their hashes of the zip, factory.py and uv.lock equal the head.
- Every lesson bash line is a receipt step, and every output line is verbatim except P3-2 and P3-3.
- Wilson bounds, runs needed, the interval table, the median and range, and the patch size all recompute in node.
- The catalog regenerates byte for byte, render-diagrams --check passes (411 diagrams), checkpoints 235→249, explain-ids and links resolve.
- Learner safety: no shell=True, no network, no JSON-derived write paths, and the hang is bounded.
P2-1 (seat-checked): workshops/factory-course-v1/policy.json gate_paths = [acceptance/, factory.py, policy.json, policy.py, tasks/], but policy.py:17 does `from stats import wilson`.
- A proposal touching stats.py prints "OK - … touches nothing the gate depends on" (policy.py:58), while L09:48 says gate_paths "lists what the gate depends on".
- Matching is by raw prefix (policy.py:54), so "./acceptance/…" or "product/../acceptance/…" also pass.
- Add stats.py and normalise the paths, or say it's a teaching simplification.
P2-2 (seat-checked): integrate.py STALE_BASE compares manifest["base_digest"], which the manifest's writer supplies (integrate.py:39); nothing derives it from the candidate.
- L05:77 and :144 ("needs no test to have been written") and the why-keep-both-checks checkpoint hold only for an honest manifest.
- Derive the base from the candidate's build record, or add the limit line.
P2-3: recover.py:26,30 uses start_new_session and os.killpg, which don't work on Windows (an AttributeError at the deadline). The lessons give Windows commands (L07:24). Add a proc.kill() fallback or a plain Windows warning.
P3:
1. recover.py leaves an attempt-* folder per attempt, and a killed stall leaves factory-* copies. "Found clean" (L07:152) covers processes only.
2. L07:43's elided traceback differs from the receipt (07-handle-failure.json:25).
3. L04:81's quote has "only" where agent-stdout.txt has "Only".
4. Rendered SVG 0cd349cd75bf98 lost "<digest>" (Mermaid).
5. The published receipt 07-handle-failure.json:25 carries local paths (/Users/rodbot/…, /Volumes/ZeoWork/…, /var/folders/…).
6. L03:132 says "rejects" for NOT_READY.
7. L06:176 overclaims what verify covers (it only re-hashes the release folder).
8. No check binds the full zip to the workshop tree (unlike check-workshop-archive-v1).
9. Lesson 02 doesn't link to lesson 3.
10. The Lesson 2 README says "26 to 58 seconds"; L08:83 says 48–58.
11. Crashes on unusual input: release.py:46 on a repeat digest, measure.py:90 on `needed 1.0`, `intervals 0`, and prepare.py exits 1 rather than 2 on a SyntaxError.
12. The receipt script has no per-step subprocess timeout (:58).
INFO: "Also run under 3.9.6 with the same results" has no artifact, by design. factory.py gives the child no SYSTEMROOT on Windows (pre-existing, unverified).
Could not verify, because no Python may run here:
- the 52-step reproduction under 3.14.3 and 3.9.6;
- prepare.py's 3.9 fallback at runtime;
- orphan-free process-group kill;
- byte-identical zip rebuild by package-factory-course-full.py;
- the 4 python-backed npm suites.
