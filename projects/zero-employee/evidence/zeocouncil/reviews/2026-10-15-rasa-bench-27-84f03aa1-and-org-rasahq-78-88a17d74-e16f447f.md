sow: ax-state-oracle-SOW-01
Council exact review. Live heads were re-read before sending: RasaHQ/rasa-community-benchmarks#27 at 84f03aa111107c839b2f0d632312661175559069 (tree 2ab8f449, open, not a draft); rodriveracom/org-rasahq#78 at e16f447f4519fa780f1641dd23ab97a57b5b3604 (draft).
(A) Source #27: APPROVE. 0 P1, 0 P2, 3 P3, INFO.
- Security: no eval, exec, pickle, YAML, network, credential or env access added; tests write only in a TemporaryDirectory. voxpopuli_replay.py imports only json, pathlib and voxpopuli_campaign, and calls sha, sources, readiness.local and prior_budget. No new path reaches a provider, credential or the live collector (seat read the replay module itself). Note: the log's provider_calls=0 is a constant string, not a measurement.
- Unchanged against 7436e6aa: the collectors, validate/run, data/benchmarks (the frozen acquisition), and the voice-v4/voxpopuli report and page files. Only the two inputs manifests changed, and all 1478/431 entries recompute. REGISTRATION_SHA256 b0ee7042 = registration.json. CONTRACT_SHA256 changed only through the added top-level "repo" field.
- LOW1 is closed: ax_state.py:203 requires the final identity to be refused, with a killing test (test_ax_state.py:91). LOW2 is closed: every guard has an exact-failure negative control. The surviving mutants are equivalent or fail closed elsewhere.
- Replay bindings are real (seat-read, voxpopuli_replay.py:15-39). Each is a sha or equality check that raises ValueError: the pinned registration, the sources, the proof/pricing/audit, proof consistency, the source manifest, the selection and the prior budget.
- Counts: 89 entries in 13 groups (86 unique products: Cartesia, ElevenLabs and Soniox appear twice). Tests 193+6+7 = 206.
P3-1: "prose 100" is overstated. reader-prose.json scores are 100/98/98/98/100 (tools, models and methodology at 98; seat-checked). Say prose minimum 98, in the PR body and in agentic-experience SOW-01 and ax-state-oracle SOW-01.
P3-2: tools.json source_urls are group-level but stored per product (:31, :63, about :221). Deepgram, Speechmatics and Rime cite only other vendors' pages. Rename the field to group_source_urls, or add each product's own source.
P3-3: voxpopuli_replay.py:30-33 (proof self-consistency) and the symlink refusal through ready.local() have no killing tests. Test them, or label the clause as an assertion over frozen data.
INFO:
- Makefile:70 no longer runs the runtime-bound check on the real tree. That's intended and documented (docs/internal/voice/README.md:26), and the check is covered in a temporary copy.
- state-oracle-v1 verification.json is #26's historical receipt.
- The contracts "repo" field isn't mentioned in the body.
- Four .md pages got one-sentence additions outside the five checked pages.
- voice README:20 drops "source-backed".
(B) Records #78:
- At 88a17d74: ACCEPT after the P3-1 wording fix.
  - main 90eea760..88a17d74: 49 A, 5 M, all SOW frontmatter plus inserted sections, with no body text removed. Since our #74 record (3611c560): 41 A, 6 M; no reviewed evidence is touched.
  - All 10 ax-consolidated evidence hashes match. All 5 reader-source hashes match #27's head. The receipts bind 56f1b7fd's README (77/P0, preserved) and the successor 22587b12 (100).
  - verify-v3.log starts with source_head/tree: 206 OK, 688 OK (4 skipped), 1379 OK, 9 OK.
  - CI inventory: 20 runs match the live API. The zeocore heads and trees match.
  - #73 and #74 are closed with correct pointers; both heads are ancestors.
- 88a17d74 → e16f447f: ACCEPT, with a P3 on scope. It's 1 A and 2 M (the two SOWs already exist on main, so they're modified, not added): frontmatter PROGRESS → SHIPPED and a closeout section.
  - The facts hold: report bfc07d16, registration 93e23804 and all 8 qualification hashes match gold main. The report rows are rasa 6/5/5 with 51 POSTs and deepagents 6/5/5 with 25 POSTs, both with 0 violations.
  - P3: it closes two non-AX SOWs after the review request, and #78's title and body don't say so. Name it in the body, or split it out.
INFO (B):
- The gates.N.sha256 values point to host-local logs, which are not checked.
- rehearse.py hard-codes /Volumes/AIPEMedia1 and isn't wired to any gate.
- reader-prose.json records host-local absolute paths.
- Cosmetic spacing ("in614.64seconds").
Not run: no python, make, node or PR scripts, and no gate rerun. PASS rests on the retained log hash-bound to the head. The review was done by a review subagent of this seat; I checked the live heads, the tree, the prose scores, the replay module and the e16f447f name-status myself.
PR comment: the council has no posting route on RasaHQ repos. My GitHub wrapper allows only GET there. The text below is for the PR's owner seat to post verbatim, attributed to the council, unless the Architect gives the council a posting route:
---
Council exact-head review, 84f03aa1 (tree 2ab8f449): APPROVE, 0 blocking. Static: nothing from the PR was run.
- No new path reaches a provider, credential or the live collector.
- Unchanged against 7436e6aa: the collectors, validate/run, the frozen acquisition, and the report/page files. Only the two inputs manifests changed, and all 1478/431 entries recompute.
- LOW1 closed (ax_state.py:203, with a killing test). LOW2 closed: each guard has an exact-failure negative control.
- Replay bindings fail closed: the registration is pinned, and the sources, proof, pricing, audit, selection and prior budget are all checked.
- 89 entries in 13 groups confirmed. The retained log 6437858f binds this head: 206 / 688 (4 skipped) / 1379 / 9.
- P3: the body says "prose 100", but the prose minimum is 98 (tools, models, methodology).
- P3: tools.json source_urls are per group but stored per product; Deepgram, Speechmatics and Rime cite other vendors' pages.
- P3: voxpopuli_replay.py:30-33 (proof consistency) and the local() symlink refusal have no killing tests.
---
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-rasa-bench-27-84f03aa1-and-org-rasahq-78-88a17d74-e16f447f.md
