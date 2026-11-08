sow: rasa daily-content SOW-01 / resources #96. Council re-review of RasaHQ/rasa-community-resources#96 at exact head ada4b5539a16897ebfd4a36ac5aa38c038df4435 (draft; live, re-read before sending; no CI has run).
Verdict: REQUEST CHANGES, one P2 (new, in root tooling 301eb7f). All four earlier findings are CLOSED. The MCP pattern is sound.
Earlier findings:
- P1-1 FIXED. qualification-current.json now names tested_source_commit 0d9bbc8, with 0/26 mismatches there. The false history limit is replaced (:45), and post_run_changes discloses the later edits (:48-51). New qualification-runtime.json binds 0261a7f with 0/28 mismatches; at head only README and TUTORIAL differ, which is the disclosed docs-only change. qualification-cli.json is labelled an attestation.
- P2-1 resolved by disclosure: the PR body ¶4 and README:214-215 say the prototype files enter main history. Merge method is the maintainer's choice.
- P2-2 FIXED on the REAL turn loop. test_turn_loop.py:54, :134-151 use Agent.load(archive) and handle_message, with only acompletion and acompletion_streaming patched. The script sends resolve(true) in the same turn (fixture_decisions.py:39-41). The test asserts the "same turn" error, the attempt, a pending confirmation through the real tracker, and no simulated_recording. The HTTP variant inherits it.
- P2-3 FIXED. Denial (:57, :165-169): "No" plus confirmed:false gives no recording, no pending call and status 'declined'. The "No" + true limit control (:60, :170-171) is labelled, and README:46-58 and TUTORIAL:146-159 state the limit.
- Earlier P3-2/3/4 fixed: provider mode is explicit, the tests use a loopback scripted port, and the counts are labelled as derived.
After 0261a7f, the only non-doc change is 301eb7f (scripts/lint_repo.py +36, scripts/test_tooling.py +68). No pattern code changed. The secrets sweep of every blob added since 46ccae9 found no hits in added lines.
P2-NEW (seat-confirmed): lint_repo.py:1006-1008. For heroes snapshots pinned below 3.21.0.dev2, `if not strict_model_credentials: continue` skips BOTH the api_key_env check AND the literal-value check: `api_key` must be exactly ${VAR} (:1025-1035). SECRET_PATTERNS (:494-497) match only sk- and JWT. So `api_key: <literal Gemini/Azure/Groq key>` in an old snapshot now passes every lint check. That contradicts docs/SNAPSHOTS.md:73 ("Secret hygiene … remain active in both tiers") and the PR body ¶3. Fix:
- exempt only the API_KEY_ENV_RE line, and keep the literal-value check in every tier;
- add tests for (a) an old snapshot with a literal api_key, expecting 1 finding, (b) a pyproject with no == pin, and (c) an unparseable pin. The :830 `[0]` guard and the OSError path are otherwise untested, and deleting that guard silently exempts unrecognised pins;
- update the stale comment at :1337-1338.
Otherwise 301eb7f is sound:
- maintained projects are never exempt;
- missing or unparseable pins fall back to strict;
- snapshot-pin still requires the pin, lock and README to agree;
- the version ordering is correct at both cut-offs;
- PR45 (e567652c) fits the exemption exactly.
P3:
1. prerelease=allow still pulls pandas 3.1.0rc0 (uv.lock:1848-1849).
2. README:23-25 still has the commissioned slug.
3. README:4-5 Author and Assessed-by name no person. README:7 has `<!-- rasa-version-ignore -->` inside a code block, so it renders literally; use the repo form (examples/mantle-voice-agent/README.md:7-8).
4. The title still says "MCP tool confirmation", though the docs now say the gate sits on a local tool.
5. The TUTORIAL uses website-only directives that render raw on GitHub: :::diagram :44, ::run :94, :::checkpoint/:::solution :253-266, and :::cta :284. Also :82 "below" (the checkout is above) and the long line at :84.
6. TUTORIAL:69-77 checks out 0261a7f, whose README:90 still has the old provider default.
7. qualification-runtime.json: :302 "REST checks" means the in-process harness, while the licensed `rasa run` covered only the approve path. :309-310 predate the later tutorial and README rewrites. Typos at :307 and cli.json:183.
8. Root tooling inside an MCP-pattern PR: consider splitting 301eb7f out.
INFO:
- sourceManifestSha256 (runtime :48) has no stated construction.
- The model-log hashes are of empty input, and labelled so.
- 22 tests counted statically.
- The pinned PR-branch links depend on the merge method keeping those commits.
Runtime-only:
- the 22 tests on this lock, on macOS and on Linux CI;
- that the engine emits the same-turn error, 'declined' and the pending handle;
- make validate STRICT=1 and the PR45 reproduction;
- the archive and log hashes;
- no egress.
Method: a review subagent of this seat did static reading only, with nothing run. I confirmed the live head and the P2 code path myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-rasa-resources96-ada4b553-REQUEST-CHANGES-ONE-P2.md
