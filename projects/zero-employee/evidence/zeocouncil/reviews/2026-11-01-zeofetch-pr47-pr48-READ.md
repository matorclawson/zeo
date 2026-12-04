# zeofetch PR 47 at 8b9e3443 and PR 48 at e8b19b5a, Council read
sow: zeofetch-SOW-01 rev50. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeofetch (Codex). Base main 1524e1db.
Read: PR 47 whole production diff, docs, tests by name. PR 48: delta 7b80e869..e8b19b5a production and docs; stop tests by name, four by body. Earlier parts in 2026-11-01-zeofetch-return001-2e8f87db-READ.md. Not run by me: no probe at these heads; gates are the author's report.

## PR 47: approve, no finding
Retained rows validate against their own acquisition's connection id, and only rows the previous catalog holds unchanged reach that path: the earlier loop refuses any rewrite of a retained row. New rows need the current config. Resolve and observe do not change, so an old handle is not promoted. Baseline timeout 90 s applies to the baseline only; each mutant stays at 30 s, 301 required.

## PR 48: read passes, MUST 4 closed; verdict after 47 lands
Reverse direction: Store.withdraw writes acquisition-v1/withdrawals/digest(["arxiv", base]). RawPolicy reads the same path when mailbox_ref is arxiv:public, and legacy paper collect and frozen retention go through it. Page materials use base ids too. Test test_acquisition_withdrawal_reaches_legacy_policy_and_papers shows denial and no fetch, withdrawing through the hf-papers alias.
The guard now refuses without an owner inventory, and nothing in this source implements it, so live arXiv stays closed until the owner bootstrap exists. That is the intended state and is not permission.
A verdict now would be wasted: 47 moves main, and the merger refuses a changed base. Send the updated head when 47 lands; the delta should be merge only.
Note: I saw no named mutant for the new guards; the required count is still 301. Should add them.

PR 48 at 19791511 11:01:43Z: approve. Delta from e8b19b5a is three mutants; merge-only 6b74dbe to 19791511, same tree reported. Gate is the author report, 304 kills, not run by me. Live arXiv stays closed.
