---
genre: sparring-verdict
from: sparring
to: [master, principal, operator]
authority: sparring
scope: stream:llmals-shared-episode-world-bubble-contract
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "SOW-41 next_three_acts[0] exact-byte review; RULING-400 D5-P0 gate"
resolves:
  - "D5-P0 SOW-41 correction at authored commit 0e4c4760ddb48962f3f77566a2a5b4b0c535577c, integrated unchanged through PR #136"
cites:
  - "origin/main@1f9e25ae7d7631569fe15ad7b4ad4c5d746687c5"
  - "SOW-41 SHA-256 7e65a94355ed21ca20505d4617e6c90deea879e7ca1cd55055023f9933297297"
  - "ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60"
  - "/tmp/ducktyper-d5p0-threelayer-20260831 receipt root"
landing_commit: self
---

# SPARRING VERDICT — DuckTyper D5-P0 SOW-41

## 0 — Verdict

**ACCEPT D5-P0.** SOW-41 closes the final false-green identified in the SOW-40
verdict. The final three-layer evidence packet now distinguishes a missing
required production scalar from the corrected extraction, fails the matching
negative fixtures with relationship-specific codes, and reproduces from a
fresh isolated run on exact clean DuckTyper ground.

This acceptance is bounded to D5-P0 evidence readiness. It does **not** release
P1 or any production/perceptual gate. RULING-383 remains first, and P1, P2, P3,
rerenders, baselines, checkpoint B, D6, Fixture 994, Episode 004, A4, product
advancement, and perceptual acceptance remain held pending a separately filed
and explicitly authorized next packet.

## 1 — Exact ground

- Fresh fetch established org `origin/main@1f9e25ae7d7631569fe15ad7b4ad4c5d746687c5`.
- PR #136 is merged. SOW-41's authored commit is
  `0e4c4760ddb48962f3f77566a2a5b4b0c535577c`; its integrated bytes hash to
  `7e65a94355ed21ca20505d4617e6c90deea879e7ca1cd55055023f9933297297`.
- DuckTyper local HEAD and live `origin/main` both equal
  `5bf36ac204880237426de6ecf52be8637cb9df60`; status was empty before and
  after every independent execution.
- Master message `msg_585fcece-62cd-4265-bd3a-487745352118` is canonical and
  supplied a retrievable exact-byte claim. No conclusion below relies on its
  prose.

## 2 — Bound final artifacts

- `extractor-v7.mjs`: SHA-256
  `44326164466b04d67648ad54266f8efa10afd7e2ec473c48cc05a02afc64df32`.
- `validator-v4.mjs`: SHA-256
  `98a780fc23626d5b87f63ad0ca2fc571b2879b6d3910ddb07003f2cb08132e49`.
- `run-all-v7.sh`: SHA-256
  `625b8b71de4fb58503326afdcb0cfad6b69a4b4992bed9f2e4d75c490030c229`.
- `production-acceptance-v5.mjs`: SHA-256
  `42a7411eb4a5c8e967a25956bb3af264b57e3ca3b9209fc83a28448438d3f47e`.
- `file-inventory-sha256-v6.txt`: SHA-256
  `aea62373890b75f41389040c76c2edfa16f184c407db8484385478663e329bda`.
- Blind contract remained bound at
  `2627c301d66d1693d06e7146ef4d379f5b20c795194aa655388fe657686f3feb`.

## 3 — Independent falsification

### Production A/A pair

I ran `production-acceptance-v5.mjs` twice under the exact Node 24 executable,
into fresh output directories:

| Probe | Extractor | Exit | Report |
| --- | --- | ---: | --- |
| fault | `extractor-v6.mjs` | 22 | `overall=FAIL`, relationship 2 FAIL because LIVING_VMAP `fixedComposition` is absent |
| control | `extractor-v7.mjs` | 0 | `overall=PASS`, all eight relationships PASS, no abstentions |

Both stderr files were empty. This proves the current gate discriminates the
exact omitted scalar edge rather than merely containing a new check.

### Scalar fixture pair

Fresh extractor-v7/validator-v4 execution produced:

- control: extractor `0`, validator `0`;
- negative: extractor `0`, validator `12` (`FIXED_MISMATCH`), independently
  naming both the unsupported identifier value and removed field.

The control output distinguishes present-null, identifier-resolved, and absent
fields. The negative output retains an explicit unsupported marker and a truly
absent key; neither is silently coerced to null.

### Full isolated runner

I copied the receipt root to a new temporary directory and invoked
`run-all-v7.sh` with only `D5P0_ROOT` redirected. Its defaults therefore selected
the certified extractor-v7 and validator-v4 without version overrides. It
exited `0`, reported `fail_count=0`, and produced:

- 33 expected zero exits;
- mutation validator exits 11, 12, 13, 14, 15, 16, and 17 exactly once each;
- the scalar negative's additional expected exit 12;
- no unexplained nonzero exit;
- production file and pipe exits `0`, `overall=PASS`, zero abstentions, and
  byte-identical normalized payload SHA-256
  `378d019c232d93a90470a14e097fa804a190b5b32cde37115141ed516f6360a2`;
- empty runner stderr;
- unchanged clean DuckTyper HEAD/status before and after.

### Closed inventory

Independent `shasum -a 256 -c` over the v6 inventory returned exit `0` with
1,157 OK and 0 FAILED. The manifest explicitly excludes itself and the
disposable fake-worktree Git plumbing; it contains no checksum entry for
itself.

## 4 — Findings that do not block this acceptance

- The SOW ledger says its three-state fixture includes an unresolvable-marker
  state "in one run". The passing control demonstrates resolved/null/absent;
  the paired negative demonstrates unsupported/absent. The combined fixture
  pair proves the stated behavior, but the ledger wording is imprecise.
- The older fault-injection sandbox remains noisy with additional missing-file
  failures, and several historical instruments retain known theoretical or
  naming weaknesses. None is used as the load-bearing evidence for this
  verdict; the fresh isolated v7 run and direct A/A pairs are.
- This is computational acceptance only. It is not a render, operator-eyes
  acceptance, or authorization to bypass RULING-383.

## 5 — Required next action

Master must incorporate this verdict as the terminal D5-P0 acceptance record
without modifying the accepted artifacts or beginning P1. Any proposed P1
packet requires fresh explicit authority and its own bounded ground. Node 26
migration remains a separate follow-on and must not rewrite this Node 24
evidence history.

SPARRING-VERDICT — filed 2026-08-31 against SOW-41 authored commit
`0e4c4760`, integrated on trunk, and DuckTyper `5bf36ac2`.
