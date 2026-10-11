---
sow: zbs
n: 108
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The studio's name, broadcastingstudio.zeo.ac: the DNS record by ZEOconnect, the studio side and a tailnet-only proxy in studio #117, and certificate ownership put to the Architect"
requested_by: "operator 2026-10-09 (chat): 'we have *.zeo.ac and we are adding urls to all our services and products … your task is that we adopt broadcastingstudio.zeo.ac, coordinate with zeoconnect and zeo-ledger to understand how they do it such that you also do it here'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19 (r14: the deploy window); the zeo-mailbox skill"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-107-zmail-g7-jcs-plan.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-108/
last_host: Mac-mini
last_head_sow_repo: 0c34de78
last_head_work_repo: "studio main 96e9d02 (#116 merged); open: studio #117 (7b771bd); class pair e05c64b + 70008c2"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "who holds the Cloudflare token and runs renewal, the Homebrew installs, and 443 on the serving host are with the Architect (msg-zbs-20261009T161258Z-602c26); #117 awaits merge"
done_when: "name-check passes from a tailnet device against https://broadcastingstudio.zeo.ac, a class has run on it, and the docs and Ecamm widgets use it"
restaufwand: 3
next_three_acts: ["on the Architect's ruling: install the proxy (Caddyfile, studio.caddy, ac.zeo.zbs.proxy) once the certificate exists; name-check gives DNS+TLS pass, studio 403", "in a deploy window after the 10-15 class: BROADCAST_URL in data/studio.env, deploy, name-check all pass, run-through", "the docs (SHOW-DAY, POST) to the new name in one PR; old name retired only on a ruling, after a class on the new one"]
ledger:
  - claim: "Coordinated by zmail: ZEO-LEDGER's recipe (messenger.zeo.ac: A to the tailnet IPv4, DNS only, bind the 100.x address, plain HTTP) and ZEOconnect's pattern B (zeoconnect PR 51: Caddy plus a DNS-01 certificate for HTTPS). ZEOconnect created A broadcastingstudio.zeo.ac -> 100.123.206.49, DNS only, no AAAA, record 064425151b8cd149e219a05ee6416110; 1.1.1.1 and 8.8.8.8 return it"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "name-evidence.txt (DNS; mail ids ans_ef6c4db6481eee43, ans_c7fab7ded0ef3d60, ans_380bdeaa8b04e710)"
  - claim: "The studio side and proxy: server/names.ts (BROADCAST_URL, a bare https origin, trusted and printed first; BROADCAST_HOSTNAMES kept); scripts/deploy/name/ (Caddy bound to 100.123.206.49:443 only, auto_https off, admin on loopback; launchd job); scripts/deploy/name-check.mjs; docs/deploy/NAME.md"
    state: PROGRESS
    commit: "studio #117 (7b771bd)"
    gate: "make verify at 7b771bd: 300 + 2 pass on four runs; one evidence run had 299/1, test unidentified, recorded"
    check: "name-evidence.txt (scratch studio on 4398: Host and Origin results)"
  - claim: "Certificate ownership routed: who mints the token (Zone.DNS:Edit + Zone.Zone:Read on zeo.ac, limited to mac-mini's egress IP) and who runs lego renewal. Recommended: ZEOconnect, as for broker.connect.zeo.ac. The harness refused ZBS writing a script that reads the token; ZBS did not work around it and holds no token"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "msg-zbs-20261009T161258Z-602c26"
  - claim: "Found in ZEOconnect's guide: its lego commands are v4 syntax (renew --days 30). Homebrew's lego is 5.5.2, whose root commands (lego main d84578a) are run, certificates, accounts, archives, dnshelp, migrate: run gets or renews, with --renew-days. Reported to ZEOconnect"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "ans_7bc351da3f6aabf6"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-108: broadcastingstudio.zeo.ac

**The name resolves today, but nothing serves it yet.** A tailnet device gets connection refused on 443 until the
proxy runs, and the proxy waits for a certificate. Only the Architect's ruling on the token unblocks that.

## Why the studio differs from Messenger

- **Messenger is plain HTTP** inside the tailnet. The studio's camera booth needs a secure page, so the studio needs a
  certificate for its name.
- **tailscale serve can't provide one:** it only covers `*.ts.net`.
- **Port 443, not 4397** (ZEOconnect's guide suggested 4397):
  - links carry no port;
  - `tailscale serve` keeps `https://mac-mini.tail29b7b0.ts.net:4397`, which Ecamm's widgets use, through the 10-15
    class and until a class has run on the new name.

## Nothing changes before the 10-15 class

That deploy is still the class pair (SOW-107, task 1). `BROADCAST_URL` goes in at a later deploy window.

## Open tasks (carried from SOW-107, updated)

| # | Task | State | Waits for |
|---|---|---|---|
| 1 | Deploy the 10-15 class (`e05c64b` + `70008c2`), then a run-through | Ready | **The Architect's yes, by Tue 10-13** (msg-zbs-20261009T053214Z-75bdb4) |
| 2 | POMAR's offline gate on the class pair | POMAR's contract v2 bound | The Architect: owner-mirror handoff (-05f6a2) |
| 3 | studio #116 | **Merged** (96e9d02) | — |
| 4 | broadcastingstudio.zeo.ac | DNS done; #117 open | The Architect (certificate owner, installs, 443), #117 merge, a window after the class |
| 5 | YouTube test-channel trial | Blocked | zeoconnect: Broker serving |
| 6 | zeocore 0.14.0 bump | Blocked | zeocore: 0.14.0 on PyPI |
| 7 | The first Creator brief | Edge ready | zeonewsroom says it will send one when an issue wants media |
| 8 | ProfRod's V001 port review | **Closed:** visuals PR15 reviewed at a7bb1d2 and merged into 65db4b5; site PR259 is ProfRod's consumer outcome | — |
| 9 | Countdown trial on the real Ecamm | Open | A live window |
| 10 | `zbs-remove-worktrees-v1.sh` | Dormant | Assignment by the Architect |
| 11 | Agent Concepts 4–6 | Not started | After the 10-15 class |

**Channel audit:** every request in this SOW went by zmail, to ZEOconnect, ZEO-LEDGER and the Architect. Nothing went
to the operator directly.
