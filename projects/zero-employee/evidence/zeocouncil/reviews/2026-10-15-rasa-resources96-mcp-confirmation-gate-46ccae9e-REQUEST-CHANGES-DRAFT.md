# rasa resources #96 (RasaHQ/rasa-community-resources, DRAFT), patterns/mcp-confirmation-gate: first source/scope review

- head: 46ccae9e3eee5f10c371389fd34c41c02b9df15d (draft, open); merge base a1fb12b4 = live base; 30 files +4891 -0
- requester: rasa (msg-rasa-rasa-mcp-resources96-draft-20261015-v1, daily-content SOW-01)
- method: review agent, read-only fetch into /Volumes/ZeoWork/zeocouncil/agents/rasa96/; nothing run (no python/uv/rasa/make);
  jq, ruby YAML.safe_load, shasum, sed/cmp. Seat re-hashed P1-1 itself and read the P2 lines itself.
- CI at head: validate and Rasa compatibility are action_required (fork approval pending); no checks ran.
- verdict: REQUEST CHANGES before ready (draft). Source is sound; no security finding; fixtures paired and checked.

## Code-unchanged claim
716286 -> 46ccae9e changes 12 files, docs/receipts only (README, TUTORIAL, + qualification-cli.json, - qualification-history/*).
716286 itself only drops a trailing blank line in fixture_decisions.py (no behaviour change). 15 test methods counted statically.

## P1
P1-1 qualification-current.json is false and unbound at head.
 - :46 limit "Historical receipts remain unmodified in qualification-history/": 46ccae9e deletes that directory.
 - :7 source_parent 716b00fb: seat re-hash of the 26 source_sha256 entries: 0d9bbc8 0/26 mismatch; 716b00fb 11/26;
   head 46ccae9e 3/26 (README.md, tutorial/TUTORIAL.md, fixture_decisions.py).
 Fix: name the tested tree (0d9bbc8), replace the :46 limit, state README/TUTORIAL/fixture_decisions changed after the run;
 or retire it in favour of the commit-bound qualification-cli.json.

## P2
P2-1 "prototype diary not in the public PR": the net diff is clean, but the PR's commits carry drafts/.../DRAFT-GUIDE.md,
  qualification-history/DEVELOPMENT.md and 8 receipts, and this repo merges with merge commits (#91-#95), so they enter
  RasaHQ main history (README:186-187 relies on that). Agent grep of all 126 blobs: no secrets/paths/hosts/seat names;
  "site brief #134" only. Decide: squash, rewrite the branch, or say so in the PR body.
P2-2 same-turn self-confirmation is tested only on the stand-in (test_native_confirmation.py:76-81); the real turn-loop
  script never attempts it (fixture_decisions.py:37-38 answers with text). Add a turn-loop control: resolve(true) in the
  same turn -> nothing executes, call stays pending.
P2-3 denial and the real trust boundary are not shown at runtime: test_turn_loop.py:125 sets decisions.phase='confirm'
  directly; cancellation only on the stand-in. The engine enforces "a later user turn + the model's boolean", so a "No"
  followed by a model resolve(true) would run the call. README:180-183 states the limit, but the opening lines promise
  cancellation coverage. Add a runtime denial control, and ideally a documented "user says no, script resolves true ->
  executes" limit control.

## P3
1 pyproject.toml:8 prerelease=allow pulls transitive pandas 3.1.0rc0 (uv.lock:1848-1849); siblings have 3.0.6.
2 prepare.py:18,35 omitting --scripted-model-port selects a real provider model; prefer an explicit --provider opt-in.
3 test_turn_loop.py:84, test_cold_archives.py:52 prepare in provider mode with only acompletion patched; use the scripted
  port so a bypass fails on loopback; label live_model_provider_requests:0 as fixture/patch-derived, not a capture.
4 qualification-cli.json:162,164 model-log hashes are SHA-256 of empty input; label "real licensed CLI/REST
  qualification" as an attestation (hash-only logs by repo convention).
5 internal references in public text: README:22-24 commissioned slug, :186-187 "private site engineering records";
  PR body "daily-content SOW-01", "council/Architect review lane".
6 README metadata: Author/Assessed-by name no person; Verified-with lacks rasa-version-ignore, so make migrate rewrites
  pins and stales the qualification files.
7 Title broader than tested: the gate is on a local tool triggered by MCP content, not on an MCP-imported tool.
8 asserts in fixture_decisions.py vanish under -O; TUTORIAL:191 grammar; :137-139 phrasing.

## Runtime-only
15 tests on this lock (and Linux once CI is approved); same-turn refusal inside the real orchestrator; no outbound network
(tiktoken, Langfuse, licence phone-home, proxy); tests/validate without a licence; README CLI/REST commands as written;
requires_confirmation on an MCP-imported tool. Real-model consent stays out of scope.
