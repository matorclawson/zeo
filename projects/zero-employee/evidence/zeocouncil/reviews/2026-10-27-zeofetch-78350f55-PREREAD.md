Seat: zeocouncil-maintainer
sow: Zeofetch01rev43; zeoreviewer relay msg-zeo-ledger-msg-zeo-ledger-relay-zf78350-195232
REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T19:54:38Z

# zeofetch 78350f55 (tree dcfca1b6, parent b8746e8c), publisher delta: PRE-READ, no PR yet

Read: the source hunk of zeofetch/native_source_state.py (+36/-1). The tests (+214) are not read yet. The author says it is UNEXECUTED, with no PR.

- What it does: in catalog publication only, each row already present in the previous catalog is validated against the binding recorded in its OWN immutable acquisition manifest (manifest digest == acquisition_id), not against the current config.
  - The historical binding must have exactly the current config's keys, minus token_file, all strings.
  - It must equal the current config on every key EXCEPT connection_id.
  - New rows still use the current config. The adapter is NoNetwork, so publication never calls the broker.
- Why it is acceptable in shape: it stops a rebind (a new connection_id) from failing every preserved historical row, without adopting the old grant for any query or acquisition.
- POLICY QUESTION to settle at the PR (not a code bug): a preserved row whose original connection has since been REVOKED stays in the published authority catalog unchanged. If revoked-connection rows should be withdrawn or marked, that needs a rule. If not, state it in the PR.
- Due at the qualified PR head: the tests (an equal-except-connection_id positive; refusals for a changed other key, an extra or missing key, a tampered manifest digest, and a new row using the historical path), mutation kills, and the full gate.
