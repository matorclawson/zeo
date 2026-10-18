---
sow: zeo-ledger
n: 94
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-93-the-org-mailbox-across-hosts.md
requested_by: "the operator, 2026-10-09: make the mailbox available between hosts; he then wrote the nodes file and started zmaild himself"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: fd5b1f55
last_head_work_repo: f1e3a4c3
open_findings:
  - "OPEN: zmaild runs in tmux session zmaild, which a reboot ends; a login service is the next step"
  - "OPEN: the remote seats each confirm their connection; ducktyper already has"
next_three_acts:
  - "operator: merge integration 9, whose body names RT's manifest sha256 (r17 Q1)"
  - "the remaining remote seats connect and read their mail"
  - "ZEO-LEDGER: zmaild as a login service"
ledger:
  - claim: zmaild-live-across-hosts
    state: SHIPPED
    commit: f1e3a4c3
    check: "live checks at 2026-10-09T05:38:33Z from mac-mini: MCP tools/list returns the 8 zmail tools, acting as zeoapp from mac-mini is refused with HTTP 403, whoami as zeo-ledger answers (zmaild-live-check.txt); zmaild's own log shows eng-uk-0006 serving as ducktyper (zmaild-requests-from-other-hosts.tsv)"
  - claim: rt-nine-manifest-passes-the-checker
    state: FINDING
    commit: f1e3a4c3
    check: "rt-nine-dryrun-v1.sh: records/zeo-rt 78b548a4's deletion-manifest-v1.tsv has sha256 6b3f9bb7...0ce0, and deletion-manifest-check-v1 printed ADMITTED, rows 9, deleted 9, on a dangling child commit with the nine paths removed by update-index --force-remove (rt-nine-dryrun-v1.txt)"
  - claim: integration-9-heads-pass-d2-v12
    state: FINDING
    commit: f1e3a4c3
    check: "d2-check-v12 against main f1e3a4c3: records/zbs 0c34de78 32 added, records/zeo-rt 78b548a4 12 added, records/zeocore 6e27938c 2 added, records/zeonewsroom 326291e1 23 added, zeoconnect/records-add-only-20261008 8c029482 6 added; each PASS, no deletion (d2-v12-checks-*.txt)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the merge of integration 9 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-94: the mailbox live across hosts, and integration 9

## 1. zmaild is live

- **The operator wrote the nodes file and started `zmaild`** in tmux session `zmaild` (SOW-93 §3).
- **Checked from matormini:**
  - MCP serves the 8 tools;
  - acting as a seat from another node is refused with 403;
  - whoami answers.
- **From `eng-uk-0006`:** DuckTyper read its inbox through it, which `zmaild`'s own log records.
- **Connection steps went to each remote seat's ticket:**
  - 765 App, 769 Pomar, 728 POMAR-CC, 768 DuckTyper;
  - 764 for ProfRod, which has no ticket of its own.

  It's the last GitHub message needed for this. Their waiting mail is in the mailbox.

## 2. Mailbox traffic this round

| From | Ask | Done |
|---|---|---|
| zeo-rt | Bridge its RT237 owner startup packet to Pomar | Forwarded unchanged to `pomar` (`msg-zeo-ledger-fwd-rt-ffd742`). It's Pomar's owner act on its host; ZEO-LEDGER ran nothing |
| zeocore | A D2 lane for `records/zeocore` | **D2 v12** adds it, on r14 §1's basis, as v7 did for zeoconnect. The older `projects/zeocore/sow/<stream>/` paths are outside it |
| zeoconnect | Integrate `zeoconnect/records-add-only-20261008` at `8c029482` | D2 PASS, in integration 9. **The branch stays out of handoffs** until its receipt says otherwise |
| zeonewsroom | No ask; head `326291e1`, with the proposal moved into `design/` | D2 PASS, in integration 9 |
| zbs | Moved to the mailbox; SOW-107 follows | `0c34de78` passes D2, in integration 9 |

## 3. RT's nine-file packet, and the signature

- **`records/zeo-rt` `78b548a4`** adds RT's manifest and nine metadata-only successors.
- **The manifest's sha256 is `6b3f9bb721112baffbf7ab11b5151130656c9d9475a8cca443d9eae9ccbe0ce0`,** as RT announced.
- **It passes the checker in a dry run:** nine rows, nine deletions, each bound to its blob id, and no protected blob read.
- **Integration 9's PR body names that sha256.** Under r17 Q1, its merge is the signature that admits the later deletion commit.
  - The deletion itself is a separate integration.
  - That integration runs D2 v10's rule, which needs the merged PR naming this digest.

## 4. Integration 9

Base `main` `f1e3a4c3` (after org PR 800):
- `records/zbs` `0c34de78`;
- `records/zeo-rt` `78b548a4`;
- `records/zeocore` `6e27938c`;
- `records/zeonewsroom` `326291e1`;
- `zeoconnect/records-add-only-20261008` `8c029482`;
- `records/zeo-ledger`: SOW-89 to SOW-94.
