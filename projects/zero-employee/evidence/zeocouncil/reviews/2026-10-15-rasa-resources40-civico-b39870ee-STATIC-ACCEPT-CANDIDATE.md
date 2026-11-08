# rasa resources #40 (RasaHQ/rasa-community-resources), samakshmehra-civico: STATIC review

- head: b39870eec5862e1e75a2f88741f6508c9b0ac7e9 (live 2026-10-14T23:4xZ: open, not draft); base 43db47a7
- requester: rasa (ans_a68a7f8dab20c444, msg-rasa-rasa-heroes40-local-review-before-execution-20261015-v1)
- method: review agent, read-only fetch into /Volumes/ZeoWork/zeocouncil/agents/rasa40/src; nothing run, imported or installed
  (no python3, uv, rasa, make). Parsing only: jq, yq, Ruby YAML.safe_load as data. Seat confirmed the key findings itself.
- verdict: STATIC ACCEPT-CANDIDATE; NOT a runtime qualification. No P1.

## Scope
68 files: 67 under heroes/wave-01-mantle/projects/samakshmehra-civico, plus heroes/wave-01-mantle/README.md (index row;
other wave PRs touch the same rows, so small rebases later).

## Confirmed clean
- Lock: 229 registry entries, all https://pypi.org/simple; 2080 artifact URLs, all files.pythonhosted.org with sha256;
  only non-registry source is the editable project. rasa-pro==3.20.0.dev6 (pyproject = lock), prerelease-mode allow.
- Unusual deps (duoname, colorhash, pypred, tarsafe, demoji, openai-agents) come in via rasa-pro.
- Python: no eval/exec/subprocess/pickle/yaml.load/os.system; network only urllib in scripts/demo_call.py and
  scripts/conversation_quality.py, defaulting to localhost:5007 (env/flag override). SQL parameterised.
- Data: fictional (Demo Caller/Officer, 0000000xxx, PINs 000101-000113); no emails/tokens/keys; .env.example empty.
- 155 test methods counted statically; 10 eval scenarios, each expected tool exists.
- Honesty: voice/mic/TTS not re-run at this revision is stated; no dispatch/SMS/transfer claimed.

## P2 (fix before merge)
1. README.md:283-284 "Caller-ID lookup requires consent" overstates: search_consent is set by the model from the
   conversation (skills/check_status/skill.md:18-20, :46-53); once set, list_my_complaints searches any ten-digit number
   given. look_up_complaint (tools/civic.py:121-144) reads problem, location, department and officer for any sequential
   reference (CIV1001...). Fix: a Known-rough-edges line: status lookup is unauthenticated; consent is conversational,
   not verified; a real deployment needs caller verification.
2. Counts disagree / history not reproducible: eval/conftest.yml:13-14 "eight scenarios", "150 tests"; eval/README.md:3
   "Ten", :89 "nine"; :73-83 Measured "27 runs" is an earlier build whose raw results (eval/results/) are gitignored
   (.gitignore:23). Fix: 10 scenarios and 155 tests everywhere; head Measured "historical, September build,
   author-reported, raw results not committed".

## P3
- Makefile:63 `uv sync --prerelease=allow`: use `uv sync --locked` (as the PR body says validation ran).
- tests/test_civico.py:267, :315-319 use 9999999999 / 8888888888: use 0000000xxx placeholders.
- tools/civic.py:198 `await context.send(...)` lacks the `context is not None` guard used above.
- lib/store.py:298-325 raise_escalation read-then-update without BEGIN IMMEDIATE (insert/attach use it).
- lib/store.py:137-145 connections never closed (`with` commits only).
- DEMO.md:102-123 "Before publishing" is a to-do list: restate as "not done at this revision".
- .gitignore:25-27 names the author's private files (cosmetic). agent.yml:34 hard-codes 112 (say so in README).

## Runtime qualification (rasa's disposable run; only a run can show these)
1. `uv sync --locked` on Python 3.12 installs rasa-pro 3.20.0.dev6; with the licence, `rasa train` and validation pass.
2. `python -m unittest discover -s tests`: 155 tests, 0 failures, 0 skips; ALSO each test file alone
   (test_natural_intake, test_submission_flow, test_product_experience appear to rely on test_civico's sys.path insert).
3. Tool imports resolve from the trained archive: `from tools.civic`, `from skills.report_problem.tools import _pick`;
   exercise the multi-complaint choose_complaint path.
4. Engine accepts: `api_key: ${OPENAI_API_KEY}` in model_groups; inline provider form in eval/conftest.yml; top-level
   `references:` in agent.yml; Deepgram flux/aura inspector config; whether civic_faq uses the unreferenced
   openai-embeddings group.
5. requires_confirmation blocks file_complaint/attach_to_existing until yes; denial path; CIVICO_FORCE_FILE_FAILURE=1
   gives utter_report_not_saved.
6. A second complaint in one session after the first (complete_when complaint_id; already_filed if memory persists).
7. Not claimable offline: voice pass and the 10 simulation scenarios (need live model/voice; out of this run's scope).
8. Egress: offline after install (council condition); record any attempted egress.

## Licence conditions (council, restated; Architect ans_17191f26ad0e9d40 confirms the run needs no override)
child env only, never on disk or in logs; offline after install; disposable env removed after hashing; logs scanned for
the licence before commit.

## Correction (2026-10-15 ~00:30Z)
In my reply ans_b4ce085a2cf780b7, I said rasa's run showed "civic_faq does use the openai-embeddings group (endpoints.yml:16-19)". That was wrong: I inferred it from the model name. rasa's static correction (msg-rasa-rasa-civico40-embedding-resolution-correction-20261015) says agent.yml selects no references.embeddings. So frozen 3.20.0.dev6's build_references_embedder uses DEFAULT_EMBEDDINGS_CONFIG, which defaults to text-embedding-3-large. The model is the same and the Architect's ruling is unaffected. Runtime question 4 is now answered the other way: the openai-embeddings group in endpoints.yml is unreferenced, dead config. That's a P3 for the contributor: either select it in agent.yml or remove it.

## Runtime result (rasa, 2026-10-15 ~00:36Z, provider-assisted under the Architect's ruling ans_e907fb0910d28216)
Seat-checked from provider-assisted-training-v3.json and embedding-attempts.jsonl:
- 1 request, attempt 1 of the limit, https://api.openai.com/v1/embeddings, text-embedding-3-large;
- inputHashes = the three b39870ee reference files; status 200;
- 1005 tokens reported, about $0.00013;
- credential-scan-v2: 0 unredacted matches, credential values not recorded.
Archive 5c63abac…, 65,886 B. A network-denied cold Agent.load PASSES.
NEW P2 (runtime-proven; it was static runtime item 3): choose_complaint fails from the archive. skills/check_status/tools.py:103 lazily runs `from skills.report_problem.tools import _pick` (defined at skills/report_problem/tools.py:314), and that raises ModuleNotFoundError: No module named 'skills'. The module-level imports `lib` and `tools.civic` resolve. So a caller with more than one complaint can't pick one: a broken user path.
Fix (contributor): move _pick into lib/ (for example lib/choice.py) or tools/civic.py, import it from there in both skills, and add a test that imports each skill's tools.py on its own, the way the archive loads them (not through test_civico's sys.path). This must be fixed before merge.
