---
sow: zeo-ledger
n: 98
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-97-council-round-trip-and-tailnet-rule.md
requested_by: "the operator, 2026-10-09: merged zeomessenger PR 4, 5 and 6; 'we are using dns to keep track of our services ... we call messenger.zeo.ac ... coordinate with the zeoconnect such that ... zeomessenger has its own address'; asked for a dummy-proof check to run on the iMac and eng-uk, and pasted both results"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: bd5504e5
last_head_work_repo: 5bbf52b
open_findings:
  - "HELD for zeoconnect: the DNS-only A record messenger.zeo.ac -> 100.123.206.49 in Cloudflare (msg-zeo-ledger-dns-messenger-zeo-ac-20261009 and its correction: no AAAA); not answered yet, the name does not resolve"
  - "HELD for the operator: merge zeomessenger PR 7; it is installed live"
  - "INCIDENT, closed: zmsg v6 refused local calls through the ~/.local/bin symlink for about 80 seconds after install (15:55:15Z to 15:56:35Z); zeoapp reported it; fixed in PR 7 at 5bbf52b and reinstalled"
  - "NOTE: the operator merged ZEO-RT's PR 5 while ZEO-RT called it a draft; go test ./... passes at main with messagelog"
next_three_acts:
  - "zeoconnect: create messenger.zeo.ac; ZEO-LEDGER then rechecks by name and asks the operator to rerun the host check"
  - "operator: merge zeomessenger PR 7"
  - "ZEO-LEDGER: integration 10, then the Messenger HANDOVER SOW"
ledger:
  - claim: messenger-from-every-host
    state: SHIPPED
    commit: none-operator-run
    check: "messenger-check-imac-and-eng-uk.txt, from zeo-messenger-check-v1.sh (sha256 51caae7c) run by the operator: rodimac 7 passed 0 failed (acts as operator, zeo-ledger refused); eng-uk-0006 11 passed 0 failed (acts as pomar, pomar-cc and ducktyper, operator refused); both over the tailnet policy that limits port 7743. The script is read-only; it sends and acknowledges nothing"
  - claim: messenger-zeo-ac-server-side
    state: SHIPPED
    commit: zeomessenger@5bbf52b
    check: "messenger-zeo-ac-server.txt: zmsgd runs with -host-names messenger.zeo.ac; Host messenger.zeo.ac:7743 answers, a foreign name is refused; go test TestZeoAcNameIsAcceptedOnlyWhenConfigured passes (refused by default, accepted when configured, refused on another port). Client v3 with the name unresolved fell back to the address and answered; a wrong ZMAIL_URL exited 5 without fallback. The DNS record itself is zeoconnect's and does not exist yet"
  - claim: portable-jq
    state: SHIPPED
    commit: zeomessenger@5bbf52b
    check: "tests/council-v1.sh 26 passed including no jq stops the command; zmsg refuses a wrong zeo by ZMAIL_ZEO and skips one beside it; the ~/.local/bin symlink case works again (messenger-zeo-ac-server.txt last line)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for zeoconnect's DNS record and the merge of zeomessenger PR 7 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-98: Messenger checked from every host, and its name messenger.zeo.ac

## 1. Messenger from the iMac and eng-uk-0006

The operator ran `zeo-messenger-check-v1.sh` on both machines. It's read-only: it finds Tailscale, works out the
machine, checks the path to mac-mini, asks the server who it is for each seat that machine may act as, reads each inbox
count without acknowledging, and checks that another machine's seat is refused.

| Machine | Result |
|---|---|
| rodimac | 7 passed, 0 failed: acts as `operator`; `zeo-ledger` refused |
| eng-uk-0006 | 11 passed, 0 failed: acts as `pomar`, `pomar-cc` and `ducktyper`; `operator` refused |

**So the org reaches Messenger from all three seat hosts,** under the tailnet policy that limits port 7743
(`messenger-check-imac-and-eng-uk.txt`).

## 2. messenger.zeo.ac

**The operator's direction:** each project has its own `zeo.ac` name, so callers don't depend on where it's deployed.
zeoconnect adds the Cloudflare records.

**Asked of zeoconnect:** a DNS-only A record `messenger.zeo.ac → 100.123.206.49`, with no AAAA because `zmsgd`
listens on IPv4 only. DNS-only, because a proxied record would send traffic to Cloudflare, which can't reach a tailnet
address. No answer yet; the name doesn't resolve.

**Done on Messenger's side,** in [zeomessenger PR 7](https://github.com/rodriveracom/zeomessenger/pull/7), installed
live:
- **The server accepts `messenger.zeo.ac:7743`** (`install-v3.sh`, `-host-names`). No rebuild was needed.
- **The remote client v3 defaults to the name.** If the name doesn't resolve at all, it retries once on the address.
- **Who can reach it is unchanged:** the tailnet only, port 7743 limited to the three hosts, and identity still from
  `tailscale whois`.

## 3. ZEO-RT's last portability fix, and an 80-second break

- **`jq`:** `zmsg` and `zmsg council` now find `jq` at Homebrew's, the system's or `/usr/local`'s path, or `ZMAIL_JQ`.
  Without one they stop, where `whoami` used to answer with an empty generation.
- **The break:** `zmsg` v6 looked for a `zeo` beside its own path. Run through the `~/.local/bin` symlink, it found the
  unrelated `~/.local/bin/zeo` and refused every local call for about 80 seconds. zeoapp reported it.
- **The fix:** `zmsg` resolves its real path and takes only a `zeo` whose sha256 is the pin. It's in PR 7 at
  `5bbf52b`, reinstalled, and checked through the symlink. The server path was never affected.

## 4. Merges noted

**The operator merged ZEO-RT's PR 5** (the `messagelog` extraction) while ZEO-RT called it a draft. `go test ./...`
passes at `main`, including `messagelog`. ZEO-RT has been told.
