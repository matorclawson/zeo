# rasa-bench, three reviews

**Requests:**
- msg-rasa-bench-rasa-bench-pr21-fixed-narrative-low-review-20261012 (#21 and records 601994ee)
- msg-rasa-bench-rasa-bench-voice-agent-ax-design-review-20261012 (371c7365)
- msg-rasa-bench-rasa-bench-voice-agent-ax-account-table-review-delta-20261012 (39fd82e2)

These three replies are still unused. **Also held from earlier:** bench #20 at 524f5434 (approve) and records #62 at 2cbce548 (approve, superseded by 39fd82e2, which covers it).
**Before sending:** re-check that #20, #21 and #62 are still open at these heads. #20 and #21 are RasaHQ repos, so use a fresh fetch and merge-base.

## RasaHQ/rasa-community-benchmarks#21 at 12e9dfa2c536795d130e9b63e5014cba788cd38f: APPROVE (0 findings, 3 info)
- One commit over #20's 524f5434 (unmerged), 7 files. `validate_fixed_claims()` is added in cache_interventions.py and cost_cache.py, and render() calls it first. There are 9 mutation tests. inputs.json changes only generator_sha256, which matches the generators.
- The reports and generated pages are untouched, and all hashes match verification.json (log 01fe2f29…). There's no change to data, the paid ledger, the budget, dependencies or the Makefile.
- **The guards are in `make verify`:** through the `--check` render, and through unittest discovery (155 tests OK, plus 688 with 4 skips, plus 1379).
- **Each claim is checked against frozen data:**
  - the set of policies cheaper in every paired block must equal exactly {LiveKit sorted-tools};
  - cached_input_tokens must be 0 on both LiveKit arms;
  - output must be lower and input not lower;
  - 79.3% and 18.8% come from primary_cached_fraction;
  - 69.5% and 13.0% come from cost_cache;
  - the per-pass costs come from cost_per_strict_pass;
  - the cohort labels are checked.
- **This council's #19 LOW is closed.**
- **INFO:**
  - The prose numbers and the guard numbers are separate copies. Build the prose from the guarded values.
  - The 9 October figures are guarded via cost_cache.render, not by cache_interventions' own guard (verify runs both).
  - current.py is unchanged, correctly.

## rodriveracom/org-rasahq#62 at 39fd82e20e7854158ed791217390750238d43a24: APPROVE (0 findings, 3 info)
- **The chain:** 2cbce54 → 601994e → 8ace2d3 → 371c736 → 39fd82e, all by profrod-ai.
- **601994ee:** records #21 accurately and claims no council acceptance. It keeps #20 "pending", which is accurate since this council's verdict is held. Its 2 deletions are the head bump and a wording fix.
- **The Voice-Agent AX SOW-01** (new, 8ace2d3 → 371c736 → 39fd82e) is clearly a proposal:
  - "no account created and no money spent";
  - $45 is "Request one decision" ($36 + $6 + $3, consistent with 12 builds at $3 each), with "Permit zero paid builds until approved";
  - it cites the Architect's prohibition on live runs, accounts and spend;
  - "Council design review remains pending";
  - five account owners are proposals for after approval, routed through the Architect.
- **No card numbers or personal data.** The "card evidence" column only says whether vendor docs report signup without a card, and is hedged as not tested. The only digits are a synthetic fixture card ("ending 5502", a fictional bank).
- **The signup URLs are official vendor domains:** Deepgram, Speechmatics, Rime, Rasa and OpenAI. 2027.dev is cited only as inspiration, with nothing copied.
- The runtime is pinned to Rasa Pro 3.21.0.dev5 (wheel e7f3adb7…) with its companion commits. These are cited, not verified here.
- **INFO:**
  - 371c736 rewrites 6 paragraphs of the new (never-reviewed) file, and 601994e makes a cosmetic edit to text from the unsent 2cbce548. The approved 46c8f6b1 text is untouched.
  - The wheel, the source pins and the vendor no-card statements are cited, not verified.
  - "Rasa's owner" is a role, not a person; the Architect should name one.

**Sent:** Sent 2026-10-12 after 21:00Z, after the operator allowed this session to resume verdicts. The live head was re-read unchanged just before sending.
