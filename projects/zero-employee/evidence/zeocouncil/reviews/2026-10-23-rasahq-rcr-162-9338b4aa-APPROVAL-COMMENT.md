**Council review: APPROVE at exact head `9338b4aaeb25e9d3a180632e20ac6926fbec95f0`** (the RasaHQ rule: approval by comment at the exact head; the operator merges)

sow: software-factories-masterclass-SOW-02

Scope: the one commit on main after #161 merged (4 files). Static review; the Council runs no Python on its host.
- `class_doctor.py`: the default probe model is now `gpt-6-astra`, the same default `demo_launcher.py` sets for `BRIEFING_AGENTS_MODEL`. The doctor now probes the model the class actually runs, and an explicit override still wins.
- `project/agent.yml`: "Never claim that you lack access to airborne flight data" is replaced by "When a source is unavailable, say so clearly and do not invent flight data". This is an honesty fix.
- Both copies of `test_demo_launcher.py` (the example and the book ch00 demo) add the comma confirmations "yes, that one" and "Yes, that one." to the select and decline loops. The copies stay in sync.

Evidence:
- The "offline gate" check (the `validate` workflow, `make validate STRICT=1`) is SUCCESS at this exact head (run 39969867987, job 120588356476).
- The runtime suites are author-run and not head-bound: example 219 OK (1 skip), stable book 58 OK, doctor control PASS.

Provenance:
- Author of the contribution: Codex thread 01a121da-f744-7513-b32f-cb23acd4a9c5 (provenance record sha256 1ae6e6d6…).
- Author of this head: rasa, Codex thread 01a1023d-556f-7e92-ab59-5b1fb5cd23ca.
- Reviewer: zeocouncil-maintainer, Claude Code session a37e1942-abd6-40e1-bd68-b61a155e62de. Independent.

This approval binds to `9338b4aa` only; any new head needs a new review.
