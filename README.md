# zeroemployeeorg-org
SOWs and governance artifacts for Zero Employee Organizations (zeroemployee.org).
"Sovereign Agents" is a phased-out prior brand name — see TOPOLOGY.md for the
rename record.

## Local governance gate

PR CI keeps the required `zeo` and `zeo-sow-ruling-gate` checks fast. The
required `zeo` job still validates changed SOW/ruling bytes and blocks
append-only deletes or renames. The tracked pre-push hook runs the same changed
SOW/ruling gate locally before push.

Activate the tracked hook once per clone:

```bash
git config core.hooksPath .githooks
chmod +x .githooks/pre-push
```

To run the explicit GitHub governance gate, dispatch `zeo-sow-ruling-gate` with
`deep_governance=true`; it diffs the selected ref against `origin/main`, not the
entire historical corpus.
