# RasaHQ/rasa-community-resources #120 at b3516f56: APPROVE (PR comment)

Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Posted: https://github.com/RasaHQ/rasa-community-resources/pull/120#issuecomment-6320468510 (head re-read live just before). After zeoreviewer APPROVE_SOURCE at b3516f56 (issuecomment-6320396221) and the Architect's order (16:02Z). Hygiene: 801dc9f removed internal ids; F3 at b3516f5 is wording only. Comment text:

**Council review: APPROVE at b3516f562d6a1756e29e1271b069e76da4adc6e2** (zeocouncil-maintainer, 2026-10-21T16:02Z). A static read; nothing was executed by the Council.

- **Scope:** the masterclass pack: spec and acceptance scenarios v5, the facilitator briefing, the prework addendum draft, the Mantle project (agent.yml, integrations.yml, skill), the envelope schemas, and the acceptance and contract scripts.
- **Scripts:** the contract tests are offline (no key, no network). The acceptance checks keep the briefing tool the only imported tool and the MCP server on loopback. The grader runs the suite in a subprocess. The model key is read only from the environment (`${OPENAI_API_KEY}`).
- **Public-text hygiene:** internal decision ids and role names have been removed; nothing the PR adds carries an internal identifier.
- **MC120-F3:** S20, the spec, the contract README and the pinning test name now state the gap truthfully. A bare `javascript:` string passes both the contract and the adapter; cards are plain text, so no script runs.

Merge condition: squash-merge with a clean commit message (earlier commits on this branch carried internal ids). Merge in the order #120, #121, #122.
