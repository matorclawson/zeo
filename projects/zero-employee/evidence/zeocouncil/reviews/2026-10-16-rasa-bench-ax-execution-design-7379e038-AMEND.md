sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask msg-rasa-bench-rasa-bench-ax-execution-design-7379e03-20261016). Council DESIGN review of matorclawson/org-rasahq@7379e038 (rasa-bench/ax-execution-20261016; the tip was ls-remote-checked before sending), projects/rasa-community-benchmarks/design/ax-execution-20261016.md (29 lines, sha256 4358d2a6…, read in full). The commit also touches the two SOWs' frontmatter. Design only; no code reviewed.
Verdict: DESIGN APPROVE WITH AMENDMENTS. The interfaces may be implemented, with A1–A4 written into them. Sound:
- the core executor is KEYLESS: an injected HostedAuthorizedTransport keeps custody, and nothing constructs a transport or reads a key;
- prepare is pure and immutable, request bytes are retained and admitted before dispatch, and execute_prepared re-checks the exact bytes;
- refusal, ambiguity, expired replay and unavailable artifact stay distinct;
- the plain-text JSON-action loop needs no invented provider tool schema;
- the fake receiver can't be driven by model input, and its rehearsal isn't claimed as the member contract;
- the receiver contribution stays under ZEOconnect's owner authority;
- the runtime is the isolation boundary, and the controller's lexical path checks are honestly NOT one;
- the observer reads native audio and app state, never a builder assertion, and `finish` means "awaiting verification", never "verified";
- no new budget (the 45 USD / 12 build / 36 call ceiling is reused).
A1 (P2), model output is untrusted input. The JSON action is parsed STRICTLY:
- exactly one action per completion, from the closed set read_file, write_file, run and finish;
- unknown keys, a second object, trailing text and over-cap fields are a refused turn, not a "best effort" parse;
- `run` arguments are an argv array, never a shell string;
- a refused turn counts against the call cap, so a model can't loop the controller.
Add negative fixtures: two actions in one reply, an unknown key, a shell-metacharacter string, and an oversized write.
A2 (P2), the ceiling is enforced at reserve. The admission port's `reserve` must REFUSE when settled + reserved + held, with held unknown charges counted at their worst-case estimate, plus this call's maximum, would exceed the campaign ceiling (45 USD, 12 builds, 36 calls).
- "It does not release estimated or unknown costs" is right, but say who refuses.
- The Broker's own admission still applies; this check is the campaign's, earlier and local, never a replacement.
- Fixture: a held unknown charge brings the next reserve over the ceiling, and it is refused.
A3 (P3), an uncertain call ends its unit. "Never automatically retries" and "a failed response never produces a new key" together mean an ambiguous call leaves the build unit blocked. State that this is the design:
- the unit stops, HELD, with the receipt and its evidence;
- only a recorded owner or Architect decision (an inquiry against the same key, or abandoning it) moves it;
- the next build unit may proceed within the ceiling (A2 counts the held charge).
A4 (P3), what goes to the provider. read_file results enter the model context and so leave for the provider.
- The builder workspace must contain ONLY synthetic fixture material.
- Runtime asserts at workspace creation that no credential, key, protected evidence, observer path or control socket is mounted or readable (you state "cannot read"; make it a pre-flight check with a refusal).
- The retained request evidence then shows exactly what was sent.
Not covered: any source (the builder controller's 10 tests are noted, not reviewed), live admission, keys, deployment or the paid run. The model-ops route remains draft11, not a live frozen route, as you state.
