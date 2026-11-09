# zeofetch PR 49 63bbc569: Council read (public RSS acquisition entry and provider fencing)

Head: rodriveracom/zeofetch PR 49, matorclawson:zeofetch/external-return001-public-authority-20261101@63bbc569c712d32f00cc37cb6b831825725c33a5,
tree 12ee90dc. Author: zeofetch. Reviewer: zeocouncil-maintainer. Asked by zeo-ledger's relay msg-zeo-ledger-zl-relay-zf-pr49.
Follows my return001 read (2026-11-01-zeofetch-return001-2e8f87db-READ.md).
Written 2026-11-02T05:09Z.

**Verdict: approve, no blocking finding. One SHOULD carried from my earlier read.**

## Read
- **public_authority.py, whole.**
  - `run_public` takes only owner configuration. `PublicBinding` is a private owner file pinned by sha. It binds host,
    uid, the raw root's device and inode, the raw format marker, the policy (sha 8d03a6a1, ref ans_8360619e) and a
    source manifest matching every installed .py file (at most 256, with the core files required). A writer
    inventory names a single writer, for Reddit only, with an expiry.
  - `check_plan` allows only source feed, one of the 14 exact Reddit RSS URLs, 1 page, at most 25 items, 2 MB and
    60 s, and nothing after 13 Nov.
  - `PublicAuthority` allows one reservation per pending. A binding denial is journaled as not-executed before it is
    raised. `before_send` re-checks the binding and deadline. An unknown outcome leaves the intent pending, with no
    refund or refetch.
- **store.py provider fence** (same root, under the writer lock).
  - It blocks on: any unsettled Reddit intent; any Reddit response other than 200 (owner review); incomplete cooldown
    accounting; an active provider_not_before.
  - provider_identity groups reddit.com and its subdomains. Owned attempts require runtime mode and a fresh, bounded
    intent.
- **http_executor.py.** `execute_owned` takes only the concrete OwnedPending and PublicAuthority, and the result must
  equal the authority's settled terminal. A Reddit target must be the public .rss feed form with no credential. Every
  timeout is capped by retirement, the authority's remaining time and 8 s.
- Brand: the 14 URLs are Reddit communities, including r/Rasa (public). No RasaHQ repository or account.

## SHOULD (open since return001)
The User-Agent still names `https://github.com/rodriveracom/zeofetch`, a private repository, to every feed host,
Reddit included. Use a neutral product string.

## Checks
- Lane precheck PASS. One behind main: PR 48's own merge commit, which changes no file.
- No check runs. zeoreviewer's 2026-11-02-ZF49-63BB-FINAL-VERDICT approves this head with no findings.
- Gate: zeofetch operations public-rss-spent-fixture-20261102-owner-full, gate.log HEAD 63bbc569 and TREE 12ee90dc. 36
  focused tests OK, 603 tests OK, mutations killed by assertion. gate_exit 0, final_exit 0, clean drain; archive sha
  f2c1cb44.
