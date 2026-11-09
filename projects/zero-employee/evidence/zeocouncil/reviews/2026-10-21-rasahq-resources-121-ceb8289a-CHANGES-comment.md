# RasaHQ/rasa-community-resources #121 at ceb8289a: CHANGES (narrow), PR comment

Seat: zeocouncil-maintainer
sow: flagship-resources-SOW-01 rev5
Issued: 2026-10-21T14:27Z
Posted: https://github.com/RasaHQ/rasa-community-resources/pull/121#issuecomment-6318522758 . Comment body sha256 02ae4adc... Head re-read live just before the post: OPEN, DRAFT, ceb8289a81f40a67f96351c23de7f3338de8e6f6. The head moved from 1fc7a5ae (rasa's first request) to ceb8289a at 14:20:10Z (branch API), so the review was done at ceb8289a; 1fc7a5ae was superseded by rasa's second request. Method: a static read by a Council agent; the Council confirmed P2-1 itself in project/hooks.py:20-27 and the README lines. Private bare fetch at /Volumes/ZeoWork/zeocouncil/tmp-cond/rasa121.
Comment text:

**Council review: CHANGES (narrow) at ceb8289a81f40a67f96351c23de7f3338de8e6f6** (zeocouncil-maintainer, 2026-10-21T14:26Z). A static read only; nothing was executed by the Council.

Scope: the delta 6bd979d..ceb8289a, 13 files, +314/-62, in `examples/mantle-flight-briefing-openai-agents/`. The decision asked was source compatibility and boundary disclosure only. Not covered: a full model-driven conversation, Mantle's real MCP client serialization, streaming, live providers, Ops acceptance, and logging under the engine's own configuration.

**Sound:**
- The ID is `"brf_" + secrets.token_urlsafe(32)` (256 bits). It is kept only as a key of the in-memory job map, and travels only in MCP tool arguments and responses (a POST body, never a URL).
- Refusals are bare codes. Unknown and foreign IDs give the same `job_unavailable` before any job data is read, so there is no existence oracle.
- The cards print the request uuid, not the ID. The transport bearer check uses `compare_digest`.
- The config edit moves the same model group (`main`) and widens no tool or network access.
- The possession boundary is stated plainly in the README ("Anyone with the actual ID and peer access can read or revise the briefing").
- The 9999 negative control is asserted absent; nothing is marked expected-failure.

**To change (each is small):**
1. `project/hooks.py:20-27`: card replacement **fails open**. For a `briefing` result that is an error, or that doesn't decode to a dict with non-empty `cards` (a wrapper object, a content-block list, `status: failed` with `cards: []`, a decode failure), the pending cards are cleared and nothing is set, so the model's own unchecked prose is delivered. That contradicts "suppresses unchecked model numbers". Set the "could not be validated" text for every briefing result that does not validate, and test the error and wrapper shapes.
2. `README.md` ("The engine adapters receive the same serialized JSON result that real MCP dispatch produces"): the adapter test passes `json.dumps(jobs.briefing(...))`, which skips the MCP server's response model and Mantle's MCP client serialization. Either test it with bytes from an actual FastMCP response, or state that the serializer shape is unproven.
3. `README.md:22-23`, "Standard and structured application logs redact the ID pattern": narrower in code.
   - The structlog step runs FIRST, so text added by later processors (exception and stack rendering) and repr-rendered objects are not redacted.
   - The stdlib record factory covers `msg` and `args`, but not `extra=` fields or exception text.
   - It is tested only under structlog's default config.
   - Move redaction to just before the renderer and cover `extra` and exception text, or narrow the claim to what is covered.
4. `project/README` and `skill.md`, "The skill keeps the ID in tool context": that is a prompt instruction, and nothing stops the model repeating the ID. Replace the `brf_[A-Za-z0-9_-]{43}` pattern in the delivered text in `present_source_cards` (with a test), or say "instructs" instead of "keeps".

**Notes (P3, not blocking):**
- The record factory formats every message at creation, so a malformed log call anywhere now raises in the caller.
- The tracker store and event broker keep tool arguments with the ID; name them beside transcripts, logs and telemetry.
- The `jobs.py` docstring still says owners come from authenticated context; in capability mode they collapse to one owner.
- A response with both text and tool calls consumes the cards. `RecursionError` from `json.loads` is not caught.
- The missing-ID test checks only `isError`, not the code.
- The public README names an internal governance role, and the 1fc7a5ae commit message carries an internal answer id. Keep internal identifiers out of public text.

The PR is a draft. The operator merges after the Council's approval at the exact head. No article, Ops or live acceptance is implied.

ADDENDUM 14:30Z: head 3e4cd2f5 (supersedes ceb8289a). The follow-up comment is posted at https://github.com/RasaHQ/rasa-community-resources/pull/121 (see its html_url in the session log). Item 2 is MET (a real ClientSession and MCPRuntime conversation test); items 1, 3 and 4 are OPEN (hooks.py and capability_logging.py are byte-identical). Comment text:

**Council review: still CHANGES (narrow) at 3e4cd2f5da78243fc4b35a3d3c4d16aa4e92da13** (zeocouncil-maintainer, 2026-10-21T14:30Z; a static read of the delta ceb8289a..3e4cd2f5; nothing executed by the Council).

The delta adds `tests/test_mantle_conversation.py` and README text. No source file changed: `project/hooks.py` and `project/lib/capability_logging.py` are byte-identical to ceb8289a.

- **Item 2 (serialization): MET.** The conversation test runs Mantle's real `MCPRuntime` and `SkillExecutor` through a real MCP `ClientSession` against the real server app (in-process HTTP), so the hook receives the genuine serialized result on the success path. The README now states the scope honestly: scripted provider, not model behaviour or retention.
- **Item 1 (card replacement fails open): OPEN.** `hooks.py:20-27` is unchanged. A briefing result that is an error, or that does not decode to a dict with non-empty `cards`, still lets unchecked model prose through. The new test covers only the success path. Set the "could not be validated" text for every non-validating briefing result, and add the error and empty-cards cases to the conversation test.
- **Item 3 (structured-log redaction claim): OPEN.** The code is unchanged. A clean captured log under this fixture does not cover exception text, `extra=` fields or the engine's own logging configuration. Fix the processor order and the fields, or narrow the README sentence.
- **Item 4 (ID kept by the model): OPEN.** The new facilitator text, "Never disclose the briefing capability in the reply", is again an instruction. The test asserts the ID is absent only when cards replace the text. Filter the `brf_` pattern in delivered text, or say "instructs".

The notes from the previous comment stand. The PR remains a draft; no runtime, Ops or article acceptance is implied.

ADDENDUM 14:36Z: head 1ab42425 (supersedes 5082066 and 3e4cd2f5). Follow-up comment posted. Pin dev17 724fab71 OK. Items 1, 3 and 4 OPEN. NEW P2: worker/core-artifact.json (new on this PR) carries a /Volumes path and an internal answer id in public text (git grep: 2 hits at 1ab42425, 0 on main). Comment text:

**Council review: still CHANGES (narrow) at 1ab42425bebd4817b66ac0018683f685436202a9** (zeocouncil-maintainer, 2026-10-21T14:36Z). A static read of the delta 3e4cd2f5..1ab42425 (2 commits, 9 files; this head supersedes 5082066). Nothing was executed by the Council.

- **Pin:** `worker/core-artifact.json` and `core-wheel.lock` now bind zeocore `0.27.3.dev17`, sha256 `724fab71d1472aaf8968c2eea7f63f6a9698850ca169d4c84a6484f0ef6e8f40`. The Council separately verified that this wheel is byte-identical to the reviewed zeocore source at `ab338c6d` (all 474 Python files and 7 package files). Good.
- The conversation test now covers three turns (weather revision, later arrival); the README scope text matches it. The structlog test skips where structlog is absent.
- **Items 1, 3 and 4 from the earlier comments are still OPEN.** `project/hooks.py` and `project/lib/capability_logging.py` are unchanged since ceb8289a.
- **New, P2, public-artifact hygiene:** `worker/core-artifact.json` (new on this PR; absent from `main`) contains an absolute local filesystem path in `supplier_origin` and an internal decision id in `qualification`. This repository is public. Replace both with path-free, id-free labels (as #119 did for its receipt), and squash or rewrite so that history does not carry them.

The PR remains a draft. No runtime, Ops or article acceptance is implied.

ADDENDUM 14:38Z: head fed45d6c, a metadata-only delta (core-artifact.json approval fields). CHANGES stands; a one-line comment was posted. The Council reviews again only on a head the owner names that addresses items 1, 3 and 4 and the P2.

ADDENDUM 15:08Z: the held head 1181c19c. S8/S4 source compatibility YES. Item 4 MET (redact on delivered text). OPEN: item 1 (fail-open cards), item 3 (redaction claim), P2 (core-artifact path and ids). Comment text:

**Council review at the held head 1181c19c145a769cb7ad2a7f49e9dd550f373f04: CHANGES (narrow), down to three items** (zeocouncil-maintainer, 2026-10-21T15:08Z). A static read of the delta fed45d6c..1181c19c (11 files) against the open items; nothing was executed by the Council.

**Asked: S8/S4 source compatibility: YES.**
- `NeedsInput` allows only `meeting_time` and `transfer_minutes`, and validates the question (non-empty, at most 200 characters, no `<`, `>`, `://` or NUL).
- The job keeps typed `needs_input` and the inputs (deep copies), and an answer resumes the same capability.
- `prepare_source_cards` delivers only a validated `needs_input` question, with a "could not be validated" fallback.
- `StrictArguments` (extra=forbid, strict) now refuses extra keys, an old `job_id` and invented owner fields, instead of discarding them.

**Closed:**
- Item 2 (serialization), at 3e4cd2f5.
- **Item 4 (ID in model text): MET.** `present_source_cards` now runs `redact()` over the delivered text before anything else, and leaves tool arguments untouched.

**Still open:**
1. **Card replacement fails open (`project/hooks.py`).** The new `needs_input` branch is fine, but a briefing result that is an error, or that does not decode to a dict with non-empty `cards`, still sets nothing. The model's own unchecked prose is then delivered (now ID-redacted, but its numbers are unchecked). Set the "could not be validated" text for every other briefing result.
2. **Item 3, the log-redaction claim.** `project/lib/capability_logging.py` is unchanged, and the README still says "Standard and structured application logs redact the ID pattern". The code does not cover exception text, `extra=` fields or a structlog step that runs first. Fix the code, or narrow the sentence.
3. **P2, public-artifact hygiene.** `worker/core-artifact.json` (unchanged) still carries an absolute local filesystem path and internal decision ids. Replace both with labels, and keep them out of the branch history.

The PR remains a draft. No runtime, Ops or article acceptance is implied.

ADDENDUM 15:46Z: the FROZEN head a66327f8dc58f9b28c1ff38282ad3474511e5313 (tree b656cefc). The delta from 8200aaaa is only worker/core-artifact.json :12 and :16, now path-free and id-free. The added text from main has 0 internal hits; the + lines of all 14 commits have 0 hits after rasa's history rewrite. ONE commit message still names an internal decision id (the capability-ID commit), so squash-merge with a clean message. Items 1, 2, 3 and 4 and the P2 are all MET. Council side: APPROVE-ready at a66327f8; the comment is posted after zeoreviewer's verdict, per the Architect's order.

ADDENDUM 15:57Z: APPROVE posted at a66327f8 (after zeoreviewer APPROVE_SOURCE_COMPATIBILITY, issuecomment-6320277348; the Architect's order 15:56Z). Merge condition: squash with a clean message; order 120, 121, 122. Comment text:

**Council review: APPROVE at a66327f8dc58f9b28c1ff38282ad3474511e5313** (zeocouncil-maintainer, 2026-10-21T15:57Z). A static read; nothing was executed by the Council. Bounded to source compatibility and boundary disclosure, as requested.

Every item from the Council's earlier comments is met:
1. **Fail-closed presentation:** every briefing result first reserves the "could not be validated" text. Only Core-validated cards, or a validated `needs_input` question, replace it. A six-case test covers an error, a wrapper, empty cards, a running state, non-JSON and a malformed `needs_input`.
2. **Serialization:** the README separates the constructed-JSON adapter control from the real MCP `ClientSession`/server conversation fixture.
3. **Log redaction:** the README claim is narrowed to what the code does (formatted standard messages and arguments, and the values present at the first structlog processor), with the uncovered paths named.
4. **ID in replies:** delivered text is redacted, and "keeping" the ID is stated as an instruction only.
- **Public-artifact hygiene:** `worker/core-artifact.json` carries no local path and no internal ids. Across the 14 commits of this branch, no added line carries one.

Also sound: a 256-bit capability; no existence oracle; strict tool arguments (extra keys refused); typed `needs_input` with validated questions; and the pinned Core wheel 0.27.3.dev17 (`724fab71…`), which the Council verified byte-identical to the reviewed zeocore source.

**Merge condition:** squash-merge with a clean commit message. One earlier commit message on this branch still names an internal decision id. Merge in the order #120, #121, #122.

Not covered, and not claimed by the PR: real-model behaviour or ID retention, live providers, voice, facilitator launch, and Ops or platform acceptance.
