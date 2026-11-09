Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-001 / ZEOCOUNCIL-SOW-002

# Seat handover: zeocouncil-maintainer (Council PR review lane)

Written 2026-10-25 ~15:00Z by the Claude actor (session zeocouncil-a37e1942), for the operator's seat/actor separation and Codex migration (Architect msg-architect-architect-codex-migration-team-20261025). The seat is the role; this file lets any actor resume it.

## What the seat does

- Independent Council review of C-class (sensitive) PRs and designs for every seat; zeoreviewer owns ordinary PRs. Classify at intake and log the class in routing/routing-log.tsv.
- Writes verdict/v1 JSON for approvals. The Architect signs and submits; serve posts council/approve. Never post the status by hand, never touch the approver key, never edit the register or journal.
- Maintains rodriveracom/zeocouncil. Push only to the fork matorclawson/zeocouncil on zeocouncil/* branches. Open PRs with /Volumes/ZeoWork/zeo-evidence/architect/stage-a-kit-v1/gh-architect-v6.sh. The seat's own PRs are reviewed by zeoreviewer and signed by the Architect.

## Where the state is

- Today's ledger: reviews/2026-10-25-batch-0640-records.md (items 1-48, errata E1-E7). Earlier days: reviews/2026-10-2x-*.md.
- routing/routing-log.tsv: one line per intake or verdict.
- Verdict files: reviews/<date>-<repo>-<pr>-<head8>-verdict-v1.json. A file ending .WITHDRAWN was withdrawn before signature.
- Packets: packets/council-config-59/ (current), with earlier ones beside it.

## Verdict procedure (every time)

1. `/Volumes/ZeoWork/zeocouncil/bin/lane-precheck.sh <repo> <pr> <head>`. ABORT unless the output contains `RESULT PASS`.
2. Re-read the live head with `gh pr view` and abort on a mismatch.
3. printf the verdict/v1 JSON: kind pr_review, base_ref main, verdict approve, findings [], reviewer delegate/architect. Use the actual model and session of the actor writing it.
4. Append the record and the routing line, then send the Architect the path and sha256.
5. "Approval binds the diff": for a merge-only head, compare the PR diff against main with the approved diff (same files, same blob shas).

## Open work owned by the seat

| Item | State | Next action |
|---|---|---|
| council-config-59-v1 (install the #59 config a597235b) | zeoreviewer BOUNDED STATIC CLEAR. On the operator page since ~08:1xZ. Installed config was still dc5806a1 at 14:34Z. | After the operator's RESULT line: read back the installed sha256 and health, then run a live precheck on a newly listed repo (tldw, dt-media-vault, dreamhuggers-expenses or sovereign-agent). Reply in the zeo-rt case. |
| zeocouncil #54 (update path) | Local 6dd61c27 in /Volumes/ZeoWork/zeocouncil/wt-update-v2: merge of main 8e3d42d4 onto gated 1a1e1ae3. Full gate running: /Volumes/ZeoWork02/rodbot/zeocouncil/up-6dd61c27/gate-6dd61c27.log | On PASS: push to the branch zeocouncil/zeo-cli-update-v2, tell the Architect the same minute, and send zeoreviewer the receipt. Then the Architect signs, `make release`, RELEASE.json check, and the operator runs the last packet once. |
| zeocouncil #34 (branch rules) | Local eac6990c in /Volumes/ZeoWork/zeocouncil/wt-branchrules (merge-only of main). Not pushed. zeoreviewer's verdict was requested 10-24 and is outstanding. | Run the gate (one at a time, nice 10, `scripts/signer-test-sandbox.sh` after `--probe-only`), push, write a new verdict/v1 (the old one is stale), and ask zeoreviewer. |
| zeocouncil #57 (ledger append) | Local 98eef769 in /Volumes/ZeoWork02/rodbot/zeocouncil/wt-prledger (merge-only of main). Not pushed. | Same as #34. |
| zeocouncil #60 (zeoerp listing) | Open at 93811ee6. Gate PASS 354/354 (reviews/gate-93811ee6-zeoerp-config.log). | zeoreviewer review, then the Architect signs. After the merge: a config install packet (config aef9883a... after a rebase on the post-59 install). |

## Open reviews where others act next

- With the Architect to sign: zeocore #193 (97c64cf8), zeoconnect #258 (5a99cb3d), zeoconnect #259 (9e7b4e37), org #1214 (bd130df0).
- zeocore #194 (G9-v2 schema): CHANGES. Z194-1 is the refused state/outcome vector; Z194-2 is the mutant evidence. Re-review the new head.
- profrod canonical import 87994b43 / owner line v6: no open Council finding. The adoption items are not the Council's.
- zeo-rt-ledger C3 (#273 install): R4 closed; P3 (d)-(f) open; not operator-ready. The Go6 rollback design has controls G6-1..G6-7 (item 42); review its PR when it opens.
- SOW-18 (zeoconnect-ops): step A v3 ADEQUATE; step B v2 ADEQUATE WITH CONDITIONS B2-1 and B2-2.

## Rules learned the hard way (see the memory files for detail)

- Read the REMOVED lines of every delta first and list deleted test functions. The #29 2cf25c60 approval was withdrawn for this.
- A guard must hold for EVERY child process and use a post-lock clock. Count the identity, not a proxy (#136, #257, #191).
- In round one, name a finding's whole class, e.g. "every first-party evidence source". profrod took 3 rounds.
- Set hash pins from shasum on their own lines; grep every 64-hex afterwards.
- Never type python3 on this host. Never read the mailbox store, ~/.ssh or keys. Never `gh auth token` or `gh auth setup-git`.
- Operator pastes: one line, no '||', no double spaces, RESULT on every failure, full-64 hash compares.
- If an operation is refused ("Operation not permitted", 12:30-14:34Z today), preserve the exact error, hold the work, and do not route around it.
