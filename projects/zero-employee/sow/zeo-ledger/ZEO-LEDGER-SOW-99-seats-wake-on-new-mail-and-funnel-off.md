---
sow: zeo-ledger
n: 99
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-98-messenger-checked-from-every-host-and-messenger-zeo-ac.md
requested_by: "the operator, 2026-10-09: 'the various seats start acting when i tell them to check their inboxes, they don't seem to be getting the push notification, and we need that, we need autonomous and robust communication'; on the public Funnel: 'we should switch that off now, we don't use woodpecker and we don't want that exposed to the open internet'; and asked ZEO-LEDGER to explain the zeo.ac and tailnet recipe to ZBS"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ba66de0e
last_head_work_repo: ba59090
open_findings:
  - "HELD for the operator: merge zeomessenger PR 7 and PR 8 (both installed live); run zeo-wake-install-remote-v1.sh on eng-uk-0006 as the user that runs the Claude seats; prompt each running matormini Claude seat once (or restart it), so its Stop hook arms the watcher"
  - "OPEN for ZEO-RT: Codex seats (zeo-rt, zeoapp, and pomar if Codex) have no asyncRewake hook; waking them is terminal input, which r35 and RT SOW73 keep with Runtime; asked in ans_3df560dc102fdcf7"
  - "OPEN for the operator: the policy's nodeAttrs funnel block still lets any member turn Funnel on; remove it if Funnel is not wanted anywhere"
  - "DOCTRINE NOTE: r35 put waking an idle session with Runtime. For Claude seats the wake is the session's own hook acting on a Messenger event, by the operator's direction; Messenger types into no terminal"
next_three_acts:
  - "operator: merge PR 7 and PR 8, run the eng-uk installer, prompt each matormini Claude seat once"
  - "ZEO-LEDGER: confirm a watcher per seat (pgrep zmsg wake), then integration 10 (SOW-95 to SOW-99, projects/zeomessenger, RT 57ae493d and SOW73 077da878, zeoconnect SOW 06 542f8450)"
  - "ZEO-LEDGER: the Messenger HANDOVER SOW"
ledger:
  - claim: idle-claude-seats-wake-on-mail
    state: SHIPPED
    commit: zeomessenger@ba59090
    check: "live-wake.txt: a throwaway seat session with the exact hook woke with nobody typing; the call log shows send 16:12:31Z, wake 16:12:35Z, ack 16:12:53Z, reply 16:12:57Z. wake-tests.out: tests/wake-v1.sh 11 passed and tests/wake-remote-v1.sh 5 passed; wake-v1 also passed three runs in a row. Hook mechanics (SessionStart and Stop with asyncRewake) proven separately with a test hook"
  - claim: wake-installed-on-matormini
    state: SHIPPED
    commit: zeomessenger@ba59090
    check: "settings-hooks-diff.txt: ~/.claude/settings.json gained the SessionStart and Stop zmsg wake hooks with asyncRewake and nothing else changed (backup settings.json.bak-20261009T161926Z-before-wake); zmsg v7 and client v4 installed, the server serves client sha256 80bff845. Running seats arm at their next turn; not yet observed for a real seat"
  - claim: funnel-off
    state: SHIPPED
    commit: none-operator-directed-host-act
    check: "funnel-off.txt: tailscale serve on mac-mini lists only https://mac-mini.tail29b7b0.ts.net:4397 (tailnet only); no Funnel. Before, https://mac-mini.tail29b7b0.ts.net:8443 was public, to 127.0.0.1:48000, where nothing listened"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's merges, the eng-uk install and one prompt per running seat · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-99: seats wake on new mail, and the public Funnel is off

## 1. Why seats waited for the operator

The hooks from SOW-92 fire at session start and when a prompt is submitted. An idle seat never ran either, so it saw
mail only when the operator told it to look.

## 2. The fix for Claude seats

**Claude Code documents `asyncRewake`:** a background hook that exits 2 wakes the session, even when idle, and shows
its stderr to Claude. ZEO-LEDGER proved it twice:
- with a test hook, from both `SessionStart` and `Stop`;
- end to end, with a throwaway seat on a throwaway mailbox. It woke 4 s after the message was stored and answered
  22 s later, with nobody typing (`live-wake.txt`).

**`zmsg wake`** ([zeomessenger PR 8](https://github.com/rodriveracom/zeomessenger/pull/8)) is that hook:
- **It waits for mail the session hasn't been told about.** `notify` records what it told, so mail left unread never
  wakes a seat twice.
- **One watcher runs per seat;** a newer one replaces the older, which exits cleanly.
- **`SessionStart` arms it, and `Stop` re-arms it after every turn.** The remote client v4 has the same verb.

**Installed:**
- **matormini:** in the shared `~/.claude/settings.json`, with a dated backup.
- **eng-uk-0006:** waits on the operator's run of `zeo-wake-install-remote-v1.sh`. It's guarded against running on
  mac-mini, tested on a fake home, and running it twice adds nothing twice.

The seven local Claude seats each got a notice.

## 3. Codex seats

Codex has no such hook. Waking zeo-rt, zeoapp and pomar means typing into their terminal, which r35 and RT SOW73 keep
with Runtime. ZEO-RT has been asked to wake Codex seats on the same event: `zmsg wake` exits 2 on new mail.

## 4. The public Funnel

**The operator said it was the retired Woodpecker CI's, and asked to switch it off.** ZEO-LEDGER ran
`tailscale funnel --https=8443 off`. Only the studio's tailnet-only address on 4397 remains (`funnel-off.txt`).

**The policy's `nodeAttrs` funnel block still lets members re-enable it;** removing it is the operator's call.

## 5. ZBS and zeo.ac

**ZBS got the recipe** (`ans_ef6c4db6481eee43`): the Messenger pattern, plus a DNS-01 certificate and Caddy on the
tailnet address for the studio's HTTPS.

**zeoconnect created `broadcastingstudio.zeo.ac`.** Port 443 isn't limited by the policy; it's reachable from every
tailnet device. Limiting it waits on ZBS naming its callers.
