# PH1 UPDATE 003 — A2 closed; A3 evidence complete, ruling requested

Stream: PH1. Prior docs: UPDATE-001, UPDATE-002 (this directory).
Branch: `feat/ph1-platform-hardening`, base `412c61d0`.
Commits: `e5d06ee5` (A1), `216dc8ad` (A2). Tree clean.
Filed: 2026-07-06, after blocks 013–015.

## 1. A2 — CLOSED at 216dc8ad, per Master's ruling and both conditions
20/20 green (recorded baseline: 10/10 red). Test-file-only diff: utimes
backdating in the two racing tests; call-site comment cites the race and
UPDATE-002 §3 with "do not remove"; commit message opens with the
reclassification (clock race, not flake) so the lore retirement inherits it.
lint:ci + typecheck green at commit. utimes sets both atime and mtime,
clearing evict's min() comparison — verified in the diff per Master's
mechanical check.

## 2. A3 — evidence complete (blocks 013–015)
The red's mechanism: `notationPanelGeometry.913.test.ts` reads a materialized
IR from `.episode-cache/913-fixture-notation-reflow-matrix.ir.json`; absent
in fresh environments; the test already fails loudly with its own remediation
instruction (make episode-materialize episode=913-...). Both 913 halves went
GREEN immediately after materialization — zero literal drift at this tip; the
red is purely an unmet environment dependency, not broken code or stale
contract.

Decision-relevant numbers and facts:
a) Materialization: 94s wall, and the FIRST RUN CALLS PAID EXTERNAL APIs
   (Speechmatics ASR + Rime TTS — Makefile's own words: "first run pays
   Speechmatics/Rime cost; reruns cache-hit").
b) The IR artifact is 48K.
c) No committed IR exists ANYWHERE: the materializer stages a byte-identical
   copy to packages/assets/public/episodes/, but that path is untracked/
   ignored (git ls-files shows only the 913 actions.json; the staged IR has
   no commit history).
d) The core counterpart (half B, bubbleNotationClearance.913.test.ts, 8
   tests) does NOT read the IR — grep for episode-cache/readFileSync came
   back empty; it consumes only the shared committed literals. Exactly one
   test in the repo needs the artifact.
e) The test's stated philosophy (header): real materialized payload, "never
   synthesized"; drift should be loud.

## 3. A3 options with the numbers attached
(i) Orchestrate in verify (make verify depends on materializing 913):
    gate acquires a 94s step, network, vendor API keys, and per-cold-cache
    spend. A gate needing a paid vendor account to tell the truth is a
    materially different gate. REJECTED by PH1 unless Master overrides.
(ii) Skip-with-instruction when IR absent: fresh environments go silently
    green; the contract stops being enforced exactly where it's newest.
    REJECTED.
(iii) PIN a real materialized IR (48K) as a committed fixture — PH1's
    RECOMMENDATION, with one refinement that preserves the tripwire:
    - Location: packages/episode-visuals/tests/fixtures/913-fixture-
      notation-reflow-matrix.ir.json (owned by the only test that reads it;
      no gitignore surgery on assets/public/episodes).
    - IR_CANDIDATES ordering: existing three .episode-cache paths FIRST,
      committed fixture LAST. Freshly materialized IR always wins when
      present — machines that materialize keep the live materializer-drift
      tripwire; machines that don't get hermetic green from a real (not
      synthesized) frozen payload. "Never synthesized" stays true.
    - Regeneration path documented in a comment: re-materialize, copy over
      the fixture, both 913 halves + literals move together per the header's
      existing instruction.
    Diff shape: one committed 48K JSON + one candidate line + comment in the
    test. No source changes, no Makefile changes.

## 4. Ruling requested
Approve option (iii) as specified (or rule otherwise). On approval PH1 lands
one commit: fixture + candidate path + comment, both 913 halves green, full
standard per commit.

## 5. New wart (ledger + all-streams relevance)
Materializer FORMATTING CHURN on tracked files: materializing 913 rewrote
packages/assets/public/episodes/913-...actions.json with ONLY formatting
changes (arrays reflowed inline→multiline; zero value changes — full diff
captured at operator's ~/Downloads/ph1-913-actions-drift.diff). The
materializer round-trips tracked JSON through a differently-configured
serializer. Consequence: every stream that materializes any episode gets a
phantom-dirty tree. PH1 restored the file; chartered-queue candidate
(one-line fix in the materializer's serializer config or a format-preserving
write). Flagging for Master because it affects every stream's tree hygiene,
not just PH1's lane.

## 6. State + next
Blocks run: 001–015. Environment fully provisioned. A4 recon (retime
anchors) starts now — evidence-first per SOW: test expectation vs
retime-stage bytes vs git history of both, verbatim failure, NO edits to
either side before Master's ruling. A5/A5.5 (lore retirement + the two
no-test-files packages) queued behind A4. Part A DoD unchanged: platform
verify-full green twice.
