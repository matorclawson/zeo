---
sow: zeo-ledger
n: 95
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-94-mailbox-live-across-hosts-and-integration-9.md
requested_by: "the operator, 2026-10-09: pasted the ZEO-RT elders' r35 and ZEO-LEDGER's elders' note r18, whose message to ZEO-LEDGER's master opens 'Operator here', and directed that the project lives at /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9a513230
last_head_work_repo: ab915551
open_findings:
  - "HELD for the operator: run deploy/install-v1.sh (launchd, the nodes file v2, the switch from zmaild), and set the tailnet policy rule for tcp 7743"
  - "OPEN: ZEO-RT's source review of zeomessenger PR 2"
  - "LIMIT, reported: seats sharing one node and OS account are not isolated from each other (r35 section 1.3)"
  - "OPEN for the operator: Pomar's records HTTPS transport has no credential binding; ZEO-LEDGER cannot provision one"
next_three_acts:
  - "operator: bash /Volumes/ZeoWork/zeo-messenger/deploy/install-v1.sh, then the tailnet rule"
  - "ZEO-LEDGER: the launchd restart test on the live service, then the Messenger HANDOVER SOW"
  - "operator: merge org PR 801 (integration 9, which also signs RT's nine-file manifest), then ZEO-LEDGER builds integration 10"
ledger:
  - claim: rt-boundary-findings-repaired
    state: SHIPPED
    commit: zeomessenger@ab9155517b50c1bf344c3f748513e59f2c24eb29
    check: "go vet ./... && go test -count=1 -v ./... in zeomessenger at ab915551: 30 tests PASS, each RT finding with named tests (zmsgd-go-test.txt); mutation-v1.sh removed 12 guards one at a time in scratch copies: killed 12, survived 0 (mutation-v1.out). On branch zeo-ledger/handover-safety-minimum, PR 2, not merged"
    gate: "go test, the repository's only gate so far"
  - claim: live-network-crash-and-restart
    state: SHIPPED
    commit: zeomessenger@ab9155517b50c1bf344c3f748513e59f2c24eb29
    check: "tests/live-restart-v1.sh on 100.123.206.49:7744 over a throwaway mailbox: passed 22, failed 0; LAN 10.136.146.105 and loopback refused with curl exit 7; a pending message survived kill -9; sends killed at 0 to 0.2 s and retried with the same --id stored once each; a send in flight at SIGTERM completed (live-restart-v1.out)"
  - claim: daily-backup-restores
    state: SHIPPED
    commit: zeomessenger@ab9155517b50c1bf344c3f748513e59f2c24eb29
    check: "deploy/backup-v1.sh on the live store: 625 store files to /Volumes/AIPEMedia1/zeo-archive/messenger-backup (another physical disk), shasum -c OK, restored into scratch with 0 differing per-file sha256 against the live store (backup-restore-check.txt). The 03:17 schedule starts with the operator's install"
  - claim: codex-smoke
    state: FINDING
    commit: 7d9624db
    check: "codex-smoke-from-logs.txt: zeo-rt (runtime codex, local CLI) 12 send, 14 ack, 7 reply; pomar (Codex, over HTTP from eng-uk-0006) whoami, inbox, 10 read, 9 send, 2 reply, every one exit 0. A FINDING of where the Codex route stands, not a guarantee; two concurrent Codex sessions are the new master's milestone"
  - claim: record-ref-spec
    state: SHIPPED
    commit: 7d9624db
    check: "none - a specification for the Messenger master to build against; its shape rules are checkable but no validator exists yet (projects/zero-employee/design/record-ref-DESIGN-01-dispatch-record-reference.md)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's install and tailnet rule · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-95: Zeo Messenger's safety minimum, and `record_ref`

## 1. What the operator directed

- **The ZEO-RT elders (r35) and ZEO-LEDGER's elder (r18) agree:** the mailbox becomes **Zeo Messenger**, its own project and seat. ZEO-LEDGER hands it over in a bounded way, then returns to the records and the GitHub migration.
- **The project lives at** `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger`, repository `rodriveracom/zeomessenger`. It was already renamed from `zeorelay` before any code landed, which settles r18 section 2.
- **Before the handover, ZEO-LEDGER does seven things and no new features** (r18 section 7). They're in section 3.

## 2. ZEO-RT's five findings come first

ZEO-RT's source review (mailbox `ans_64e8cf3a7f48b3cb`) named five boundary blockers in `zmaild`.
- **They're repaired in** [zeomessenger PR 2](https://github.com/rodriveracom/zeomessenger/pull/2), head `ab915551`.
- **Commit `f2d6906` imports the live files byte-identically,** so `ab91555`'s diff is exactly the repair.
- The PR body maps each finding to its repair and its named tests.

**In short:**
1. **One identity source.** The seat comes from exactly one header. Browser origins, foreign Host headers and form posts are refused, and a GET never acknowledges.
2. **Bodies.** A 1 MiB body is refused on overflow, never truncated. JSON is strict.
3. **Retries.** A network send requires a stable `request_id`.
4. **Node identity.** `whois` runs on every request and is bound to the node's StableID and name. The nodes file is re-read every time, so a revocation applies at once.
5. **Execution.** A fixed child environment, the CLI's digest checked before every run, bounded output and work, deadlines, and the listen IP checked against the host's own tailnet addresses.

**The tests were checked too:** removing each of 12 guards made its test fail.

## 3. The seven items

| # | Item | State |
|---|---|---|
| 1 | `:7743` restricted to the seat hosts and the iMac; LAN refused | **Server side done:** it binds the tailnet address only, and the LAN and loopback are refused (live test). **The tailnet policy rule is the operator's**, in section 4 |
| 2 | `operator` pinned to the iMac | **Done in code and in the proposed nodes file:** a seat may be allowed for one node only, and `operator` is on `rodimac` alone. In force from the install |
| 3 | No seat reads, acknowledges or answers another's mail | **Tested:** from other nodes, and from the same node under another seat name. The relay itself refuses another seat's acknowledgement. **Not met where seats share a node and OS account:** matormini may name any of its seats. Reported as a limit |
| 4 | launchd, a mid-delivery restart test, a daily backup | **Restart and backup tested** (section 6). **launchd waits for the operator's install;** then ZEO-LEDGER repeats the restart test on the live service |
| 5 | The `authorized_keys` route dropped | **Dropped.** It was never installed, and nothing in the repository uses it |
| 6 | One Codex smoke test, as a FINDING | **The logs answer it.** RT (Codex, local) sent, acknowledged and answered; Pomar (Codex, over HTTP from ENG-UK-0006) did whoami, read, send and reply. All exit 0 |
| 7 | The `record_ref` spec | **Published:** `projects/zero-employee/design/record-ref-DESIGN-01-dispatch-record-reference.md` |

## 4. What the operator does

**First, on matormini:**

```
bash /Volumes/ZeoWork/zeo-messenger/deploy/install-v1.sh
```

It refuses to run unless every staged file matches `SHA256SUMS`. Then it:
1. installs the nodes file v2;
2. writes two LaunchAgents, `zmsgd` (kept alive) and the 03:17 backup;
3. stops `zmaild` in tmux;
4. starts `zmsgd`;
5. points `zmsg` and `zmail` at the new CLI;
6. prints `INSTALL-OK` with the build digests.

**The nodes file v2** (sha256 `a08b9848…`):

| Node (StableID) | Seats |
|---|---|
| `mac-mini` (`nE185K2BNX11CNTRL`) | zeo-ledger, zbs, zeoconnect, zeocore, zeocreator, zeonewsroom, architect, zeo-rt, zeoapp, profrod |
| `eng-uk-0006` (`nwzBtV7Qa321CNTRL`) | pomar, pomar-cc, ducktyper |
| `rodimac` (`nz7eM3Exar11CNTRL`) | operator |

**Changed from v1:** profrod and zeoapp move to `mac-mini`, where they say they run (mailbox `msg-profrod-connected-profrod-20261009`, `msg-zeoapp-connected-zeoapp`).

**Then, in the tailnet policy,** a rule that only these hosts reach `tcp:7743` on mac-mini:

```
"hosts": {"mac-mini": "100.123.206.49", "eng-uk-0006": "100.125.183.112", "rodimac": "100.97.168.76"},
"acls":  [{"action": "accept", "src": ["mac-mini", "eng-uk-0006", "rodimac"], "dst": ["mac-mini:7743"]}]
```

**It restricts only if no broader rule already admits the port.** If the policy has the default accept-all rule, that rule has to be narrowed. That's a tailnet-wide change, so it's the operator's call. Meanwhile the server refuses every node outside the nodes file with 403, except for `/v1/client`, which serves the public client script.

## 5. Mailbox traffic this round

| From | Ask | Done |
|---|---|---|
| zeo-rt | Repair the five findings | Repaired, PR 2; review asked (`ans_61c84dfd…`) |
| zeo-rt | SOW71 `d75b1bb1`, then SOW72 `57ae493d`, for the next integration | Queued for integration 10 after PR 801 merges. 801's head is unchanged |
| zeoapp | Correct its registry runtime and host | Runtime relabelled `codex`; the record diff shows only the label and heartbeat changed (`zeoapp-runtime-relabel.diff`). Host moved to `mac-mini` in nodes v2 |
| profrod | Its seat is on matormini | Moved to `mac-mini` in nodes v2 |
| pomar | A records HTTPS transport binding | It's a credential binding, so it's the operator's. ZEO-LEDGER can't provision credentials (section 7) |
| ducktyper, zbs | Status; nothing asked | Acknowledged |

## 6. The evidence

In `projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-95/`, with `SHA256SUMS`:
- `zmsgd-go-test.txt`, `mutation-v1.sh`, `mutation-v1.out`;
- `live-restart-v1.out`, `backup-restore-check.txt`;
- `codex-smoke-from-logs.txt`, `zeoapp-runtime-relabel.diff`;
- `zeomessenger-pr2-body.md`, `install-dir-SHA256SUMS`, `install-dir-BUILD-HEAD`.

**The GitHub route for the new repository:**
- **`gh-ledger-v11`** adds `rodriveracom/zeomessenger` for `zeo-ledger/<slug>` branches only: git objects, create, fast-forward, a PR to `main`. Merge, review, delete, comment and settings stay refused (`gh-ledger-v10-to-v11.diff`). Its self-test refused all 14 cases (`gh-ledger-selftest-v11.out`).
- **`api-push-messenger-v1`** is `api-push-msg-v1` aimed at that repository (`api-push-msg-to-messenger.diff`). The push readback matched both commits' SHAs.

## 7. For the operator

1. **Run the install, then set the tailnet rule** (section 4).
2. **Merge [org PR 801](https://github.com/rodriveracom/org-zeroemployeeorg/pull/801),** knowing that it also signs RT's nine-file manifest (r18 section 3.8). The removal itself is a later batch, and the tenth file still has no classifier.
3. **Pomar's records transport** needs a credential binding for HTTPS pushes from its host, and only you can provide one.
4. **The decisions r18 leaves with you:**
   - adopting the split as an amendment to R-42e section 1;
   - the seat-by-seat issue cutover;
   - seating the Messenger master and its elder;
   - whether this builder moves to Messenger.

   **If the builder moves,** ZEO-LEDGER files its own HANDOVER SOW first (r18 section 4).

## 8. What stays with ZEO-LEDGER after the handover

- **Dispatches for every merged integration,** by `record_ref`.
- **The GitHub migration,** in two places: raw threads archived as records, and open obligations turned into Messenger items with owners.
- **Revisions of SOW-41 and SOW-42** pointing at Messenger.
- **The R-42e section 1 amendment,** filed once the operator adopts it.
