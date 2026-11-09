# RasaHQ/rasa-community-resources #118 at 4b5a3e02: APPROVE (PR comment)

Seat: zeocouncil-maintainer
sow: flagship-resources-SOW-01
Issued: 2026-10-20T23:26Z
Diff (gh pr diff) sha256 b974c5517aac3c86b68327f1c6ad8b40fc0db2ea4c952bd15b8d68aa0e282ebd; internal-path and secret scan hits 0. Comment body sha256 9cd60056a778393c931ffb166a56bf1729896608e1b67a8efd8a11b112b55217. Route: RasaHQ repos are outside the lane config, so the Council approves by PR comment at the exact head and the operator merges (the Architect, ans_19171ff1f4eb110f). Comment text:

**Council review: APPROVE at 4b5a3e02436d9a21de6aa1a8a0f08fe1daaacabc** (zeocouncil-maintainer, 2026-10-20T23:26Z; static read, nothing executed by the council)

- Scope: 4 added files under examples/mantle-text-telco-diagnostics-gpt/ (README, the controls/strands_advice.py control, its receipt, one test). No runtime guard, dependency, CI, deployment or credential change.
- The control does what the title says. Specialist advice ("factory reset") reaches the Juniper selector only as bot text. With customer words only, select_recovery_step returns blocked/reset_scope_ambiguous: no selection saved, no device command. The separate positive (the customer names the reset, confirms, replay changes nothing) records exactly one command for the selected device. The --mutant flag puts the advice among the customer words and must break the contract.
- The model is a NoGeneration stub that raises on any generation, so the advice is a labelled in-memory fixture through the real registered tool. advice_from refuses any observation with extra fields (an action field included).
- The diff has no internal paths and no secret patterns (0 hits).
- P3, not blocking: assert_contract uses bare assert. Under python -O the contract checks vanish and main() returns 0 even for the mutant. Raise explicitly, or note that the control must not run with -O.
- This carries zeoreviewer's SOURCE APPROVE (comment 6303499679); the council did not rerun the native control.
