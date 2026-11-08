sow: masterclass (operator deadline Fri 16 Oct). Council STATIC review of rodriveracom/profrod-site#295 at ffaed8101ef8c0e9d4c87ad18b382d1b8ce12a7d: the DELTA 22dbe3fe..ffaed810 (7 commits, 179 files: 176 A and 3 M; Mantle lessons 10-14, workshops/mantle-factory-v1, 18 agent-run folders, 5 receipts, mantle-factory.zip). Asks: rasa-ops (msg-rasa-ops-rasa-ops-pr295-council-ask-20261015) and the Architect (msg-architect-20261015T052716Z-61117b).
NOT A REPRODUCTION: no Python here (rasa-ops' receipts are the run record, as for #292). Seat-checked: the head and factory.py:70. The rest is agent-checked: a review agent, static plus node, with python, uv and pip shadowed.
Bytes and tests:
- The bundle a62637a7… verifies and its ref = ffaed810 = GitHub.
- The zip 0bf338ac… (= the claim and all 5 receipts) has 158 entries under mantle-factory/, no traversal or symlinks, and is byte-identical to workshops/mantle-factory-v1.
- npm: head and base both have the SAME 20 failing files (no new failure); receipts 71/71 (+25 new); checkpoints 249→259; catalog regenerates byte-identical; diagrams 416 (+5); market lint 0.
- The receipts report allMatched with CPython 3.12.13 and rasa-pro 3.21.0.dev5. Lesson commands and outputs appear verbatim except the noted descriptive lines.
- Recomputed digests match (baseline 1f0ea9f35e35, trunk 86937606da6d, …).
ENGINE CLAIMS: VERIFIED by reading the pinned wheel. rasa-pro 3.21.0.dev5 was downloaded from the uv.lock URL; sha256 e7f3adb7… = the lock = PyPI.
- L10, "three gate edits compile with zero findings":
  - _parse_requires_confirmation (rasa/mantle/skills/markdown_skill_compiler.py:203-271) has enabled default False → None (237-251).
  - A deleted block gives _compile_tool_constraints [] (354-357), so it's absent from skill.tools.
  - validate_tool_references skips skills with no tools (tools/validation.py:296-299); the confirmation checks run only if a confirmation exists (skills/validation.py:1301, 1331); there is no unused-response or unreferenced-tool check.
- L12, "a nested rules key is silently dropped": _agent_spec_payload takes only id, language, persona and voice from agent: (config/agent_spec.py:396-401) and rules only from the top level (406, 413-414); AgentSpec is extra="ignore" (186); validate_agent raises no finding for unknown keys.
- The dev5 pin: pyproject.toml:7 pins ==3.21.0.dev5, and L10:38 explains why. dev10's source has the stricter orchestrator check (config/agent_spec.py:502-535 in dev10), supporting the two-findings claim. It was read, not run.
LESSON 14 HONESTY: VERIFIED against all 18 folders.
- 9 codex-cli 0.162.1 + 9 Claude Code 2.1.299; 18/18 ACCEPT; 6/6/6 per task, 9/9 per agent; Wilson 0.82-1.00; median 14 s, range 8-222 (A1 78-222; rules 8-17).
- All 6 A1 runs set enabled: true; all 12 rule runs put rules at column 0.
- The Claude builder tests' "NO TESTS RAN" ×3 and Codex run 2's claim vs the recorded import failure are reported correctly.
- Integrity: every change.patch matches review.json; final-message hashes match; each candidate rebuilt from its patch equals the decision's candidate_digest (18/18); acceptance and accept_lib hashes equal the current files.
- No omitted runs, no rejection shown as success. The Codex runs predate the final zip, but every grader file they used is byte-unchanged.
Verdict: APPROVE once P2-1..P2-4 are FIXED or STATED as limits in the lessons (stated limits are acceptable for a teaching course, as for #292). 0 P0/P1, 4 P2, 12 P3.
P2-1 (seat-checked factory.py:70 `passed = returncode == 0`): a candidate can FORGE its own ACCEPT. The protected suite loads the engine, and the engine imports the candidate's tools.py in that same process (tools/loader.py:103-114 exec_module, whose own TODO says "runs arbitrary Python", reached via findings() → validate_tool_references). So `os._exit(0)` at import records "protected acceptance passed". accept_lib.py:5 says "outside the candidate's reach": the file is, the process isn't. The #292 factory has the same pattern (factory-course-v1/factory.py:49). Fix: require "OK" plus the expected "Ran N tests", or keep the engine load out of the verdict process, or state the limit. None of the 18 patches does this.
P2-2: agents can read the grader. Work folders are inside the factory (work/<name>), so ../../acceptance is readable, and the run records show agents reading outside their folder (claude-a1-block-card-2/final-message.txt:19; -3:14 read .venv site-packages). L11:150, "A copied folder keeps an agent away from the grader", is contradicted, and L14 doesn't say so. Fix: scratch outside the factory tree, or state it and report the outside reads in L14.
P2-3: L14 omits that the agents were TOLD where rules go. builder/AGENTS.md:18 and CLAUDE.md:18 say rules: go at the top level (L11:40 discloses this), so L14:102's "in all twelve rule runs it put the rule at the top level" reads as capability when it's instruction-following. Add one sentence.
P2-4: #292's limits aren't restated where these units reuse the same code: integrate.py:41's self-reported base_digest (L12:89/:139 hold only for an honest manifest) and recover.py's POSIX-only killpg (L13 offers a Windows run block, L13:18, but no warning). One line each.
P3:
1. The run records were assembled after the run: meta.json's "human_interventions": 0 wasn't written by run_claude_experiment.sh, and agent-claim.txt was renamed to final-message.txt (review.json still says agent-claim.txt). "Nothing was edited by hand" (L14:79 and the READMEs) should say they were assembled and that field added by the operator.
2. L11:60 says both commands produced the recorded runs, but Claude used `PATH=$VENV:$PATH claude -p`; the Codex wrapper and run_claude_experiment.sh (a8ea01b8…, verified) aren't committed.
3. _course.md longDescription is stale ("except four recorded Codex runs").
4. L12:45 says "three lines"; it's 2.
5. L14:185 says "below"; it's above.
6. The public zip carries local paths (codex-a1-block-card-2/decision.json: /Volumes/ZeoWork/…, /var/folders/…).
7. L10:30 and README:8 say `uv sync`; use `uv sync --frozen`, as the receipt does.
8. The PR body says 7 diagrams; it's 5.
9. attempt-* and mantle-factory-* temp folders are left behind.
10. collect.py doesn't see deletions.
11. measure.py silently drops no-change runs (L14:47 says to record them).
12. Carried over: no per-step timeout in the receipt script; release.py:46 crashes on republishing a digest.
INFO: validate_agent may write agent.yml (a missing id); collect.py and factory.py follow symlinks; gate_paths still omits stats.py (stated in L09). The external "39 rules" and the "about 750 MB" download aren't checkable here.
Merge sequencing: per the Architect, after the operator's profrod-site seats decision.
