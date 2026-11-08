# ZEOCONNECT seat: handover addendum b (2026-10-15 ~03:00 UTC); supersedes the "Open PRs" rows it names

Read with zeoconnect-seat-HANDOVER-20261015.md (0cae0967). Add-only; no secret in it.

## Changed since that file
- **#135** model double: council APPROVE at fa5eaa5e; PR body now states a NARROW scope (arguments and receipts only; no 1.2.0 §6a fence). Still open.
- **#136** NOT_ACTIVATED health pass core (branch zeoconnect/healthpass-core-20261015, worktree ../zeoconnect-healthpass): round 2 head **f440965570ff307b9b1fcda93abb841a715e9d16**, answering the council's REQUEST CHANGES (P2-1 digest form removed, P2-2 mandatory request binding, P2-3 envelope lifetime cap, P3s). Verify log /Volumes/ZeoWork/zeoconnect/builds/verify-healthpass/verify-r2.log (exit=0, 1883 passed). Awaiting the council's re-review.
- **Sync tool in Go** (the Architect's direction, replaces my Python sync): branch zeoconnect/healthpass-sync-20261015 (worktree ../zeoconnect-healthsync), head **e108bebaaa7f21c8e22235f126eddf3a1871d2a6**, pushed to the fork, NO PR (stacked on my unmerged #136; open it after #136 merges, with a changelog fragment named for its real PR number). Go tests green with -race; make verify exit=0 (log verify-healthsync/verify-r2.log); includes zeo-rt's 29 vectors byte-identical (issuer layers applied; 7 wire vectors listed not applicable), the 114-case Ed25519 edge file (OpenSSL = Go on all), shared vectors-0.json. Open confirmation for the council: my reading of cli_protocol 1 exit codes (0 ok, 2 usage, 20 not-ok outcome, 1 internal).
- Designs added: health-pass v4..v8 deltas, send v1/v2 deltas, list-health WORDS-v4 etc. under /Volumes/ZeoWork/zeoconnect/design/. The health pass shape and the HubSpot send shape are council-CLOSED; read_draft is APPROVED pending the Architect's structure-probe decision.
- Council allowed NON-ACTIVATING issuer source now (conditions N1 to N6); the Architect confirmed and ruled the operator's decision for B exists. Keys, root, install, activation and the registry migration stay held.

## Unchanged and still open
#133 merging first, then #131 (update + re-sign), #130 regenerate, the applications-followups PR; AGENTS.md:71 (needs my USER's confirmation); the role-grant migrations (connections report, applications report, health-pass registry) need my USER's permission; Architect rulings on the HubSpot structure probe, list-health items and item 6 provider steps.

## NEXT STEP
`zmsg inbox`; `gh pr view 136 --repo rodriveracom/zeoconnect`; answer the council's re-review of #136; if #133 merged, do the #131 update.
