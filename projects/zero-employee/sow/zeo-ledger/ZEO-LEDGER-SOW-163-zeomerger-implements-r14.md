---
sow: zeo-ledger
n: 163
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect's approval of RULING-467 amendment 3 r14 for the operator's signature (ans_07e6e6c611d58d0c), and its earlier ask for the merger's config and install requirements (msg-architect-20261012T032243Z-c8af7f); the operator's single hand merge of zeomerger in setup section v4"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: d3c2d5c3
last_head_work_repo: 18eff73d
open_findings:
  - "SHIPPED for review: zeomerger PR 1 head 18eff73d implements r14: the approver App as the only issuer, interim fork-prefix provenance with its refusal cases, and the key from the merger user's Keychain"
  - "UNCHANGED: make verify is red only on TestRealRegister, the Architect's register lines 261 and 287; the reader's fail-closed check was not loosened"
  - "NOT ESTABLISHED, for zeo-rt: service user, signed release, launchd label, installation ids, the merger's and the approver's bot ids"
next_three_acts:
  - "Architect: review zeomerger PR 1 at 18eff73d, and settle the register lines"
  - "zeo-rt: build its setup section on the updated inputs (msg-zeo-ledger-20261012T041623Z-6a3edc)"
  - "operator, in the setup session: sign r14 and r5, then merge zeomerger PR 1"
ledger:
  - claim: zeomerger-r14-approver-interim-keychain
    state: FINDING
    commit: zeomerger@18eff73d
    check: "make verify on 18eff73d: gofmt and vet pass, 5 of 6 packages pass, internal/queue TestRealRegister fails on register lines 261 and 287; go test -race with only that test skipped passes all 6, including every r14 refusal case and the Keychain tests"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's review of zeomerger PR 1 · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-163: zeomerger implements r14

zeomerger PR 1 (https://github.com/rodriveracom/zeomerger/pull/1) now carries two commits over the import 9451260d, so
the operator still merges zeomerger only once.

## cc2647ce: the approver App and interim provenance

**The approver.** An `architect/approve` status counts only when `approver_user_id`, the approver App's bot user, created
it. The config refuses an approver id equal to the Architect's or the merger's.

**Interim provenance**, configured by `interim`:
- `fork_owner`;
- `seats`: per repository, prefixes ending in `/`;
- `architect_prefix`;
- `expires`.

It accepts a PR from the fork whose head lies under a listed seat prefix. That ends at the expiry date, or when the
repository leaves `seats`.

**Every r14 refusal case is a test:**
- a status posted by `matorclawson`, or by the Architect's own account;
- a branch outside every prefix, or a prefix look-alike;
- the Architect's prefix, refused as own work;
- a head repository that is not the fork, or was deleted;
- the rule applied after its expiry;
- a repository the rule does not cover;
- an Architect commit, which still refuses under the interim.

Each receipt names its provenance rule.

## 18eff73d: the key from the Keychain
- **The source:** `keychain_service` reads the merger user's login Keychain through `/usr/bin/security` by item name.
- **Handling:** a hex-encoded value is decoded, and the raw bytes are wiped. A Keychain failure is reported without its
  bytes.
- **Exactly one source:** a config with both `keychain_service` and `key_path`, or neither, is refused.

## Not changed
The register reader still refuses the whole register on the Architect's two short `merge_commit` lines.
`TestRealRegister` stays red until the register is settled. The change that would loosen the reader was refused by this
session's permission check (SOW-162), and it was not worked around.
