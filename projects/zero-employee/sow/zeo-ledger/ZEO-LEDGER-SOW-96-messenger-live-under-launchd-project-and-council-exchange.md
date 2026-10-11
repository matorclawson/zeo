---
sow: zeo-ledger
n: 96
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-95-messenger-safety-minimum-and-record-ref.md
requested_by: "the operator, 2026-10-09 about 15:50 BST: merged org PR 801 and zeomessenger PR 2; pasted install-v1.sh failing ('zmsgd did not answer'); 'You can update tailscale directly yourself'; zeomessenger needs its own project in the org; before Messenger is delegated, the org must communicate between seats and with the elders, by a zip each seat prepares when the council is summoned and a way back from the iMac to an intake on matormini, 'Or do you have a better idea and proposal?'; then: 'each seat has its own elder ... they should know programmatically, how to use zeomessenger to prepare the delivery package for the elders'"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: c231c48c
last_head_work_repo: fd92c192
open_findings:
  - "HELD for the operator: one Taildrop from the iMac to mac-mini, any small file, so ZEO-LEDGER can prove intake end to end; the outbound leg is proven"
  - "HELD for the operator: the tailnet policy rule for tcp 7743 (SOW-95 section 4). ZEO-LEDGER cannot change the policy from matormini: the tailscale CLI has no policy command, and the policy API needs an access token ZEO-LEDGER does not hold"
  - "HELD for the operator: merge zeomessenger PR 3; the live install already runs its bytes"
  - "LIMIT, reported: seats sharing one node and OS account are not isolated from each other (r35 section 1.3), unchanged"
  - "LIMIT: a remote or Pomar seat cannot run zmsg council pack from its own host yet; it replies to the summons and ZEO-LEDGER packs --for it"
next_three_acts:
  - "operator: send any small file from the iMac to mac-mini by Taildrop (Finder, Share, Tailscale, mac-mini); ZEO-LEDGER runs zmsg council intake and files the result"
  - "ZEO-LEDGER: integration 10 with SOW-95, SOW-96, projects/zeomessenger and RT's 57ae493d, then the Messenger HANDOVER SOW"
  - "operator: when the council is next needed, say so; ZEO-LEDGER runs zmsg council summon and every seat packs"
ledger:
  - claim: messenger-live-under-launchd
    state: SHIPPED
    commit: zeomessenger@5b2447768e11d2367f17132b7b4116c2f1251dbc
    check: "live-service-checks.txt: zmsgd runs under launchd from ~/.local/share/zeo/messenger; /v1/version and whoami answer on 100.123.206.49:7743; the LAN address and loopback refused (curl exit 7); mac-mini may not act as operator; kill -9 restarted by launchd and answering in 1 s"
    gate: "go test plus the live checks; the repository has no make verify yet"
  - claim: backup-under-launchd-restores
    state: SHIPPED
    commit: zeomessenger@5b2447768e11d2367f17132b7b4116c2f1251dbc
    check: "backup-restore-check.txt: the launchd run of zmsg-backup archived 662 store files, shasum -c OK; restored at 15:08Z with 0 of 662 differing from the live store; go-test.txt: cmd/zmsg-backup tests pass (byte-identical restore, never overwrites, refuses an empty store or a symlink)"
  - claim: council-exchange
    state: SHIPPED
    commit: zeomessenger@fd92c192b89cde03a6b146c3a17ff2fb8095f12e
    check: "council-v1.out: tests/council-v1.sh 23 passed 0 failed on three consecutive runs over a throwaway mailbox and repository; two mutations (the ledger-only guard, the pushed-records check) were caught; council-live-test-round.txt: a live test packet packed and Taildropped to rodimac; zmsg council intake read matormini's empty Taildrop inbox. The inbound leg from the iMac is not yet proven"
  - claim: zeomessenger-project-in-org
    state: SHIPPED
    commit: 5e281070
    check: "none - a directory of records: projects/zeomessenger/README.md and the elders' notes r35 and r18, verbatim from the operator's paste (lines 4-172 and 173-331); reaches main with integration 10. Check: git show 5e281070 --stat lists the README, both briefs and the five evidence files"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's one Taildrop test, the tailnet rule and the merge of zeomessenger PR 3 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-96: Messenger live under launchd, its own project, and the council exchange

## 1. What the operator directed

The operator merged [org PR 801](https://github.com/rodriveracom/org-zeroemployeeorg/pull/801) and
[zeomessenger PR 2](https://github.com/rodriveracom/zeomessenger/pull/2), and ran `install-v1.sh`. It stopped the old
`zmaild` but `zmsgd` never answered. The operator also asked for four things:
- a project of its own for Zeo Messenger in the org;
- a way to reach the elders before Messenger is delegated: a zip each seat prepares when the council is summoned, and
  a way back from the iMac to an intake on matormini;
- each seat, having its own elder, to know programmatically how to pack through Messenger;
- the tailnet rule set by ZEO-LEDGER directly.

## 2. Why install-v1 failed, and the fix

Three causes, found one after another on matormini:

1. **launchd may not exec a program, or open a log, on `/Volumes/ZeoWork`.** It exited 78 (`EX_CONFIG`) on 52 tries and
   created no log. The CI server agent that does run here keeps its program under `~/.local/share` and its logs under
   `~/Library/Logs`. `install-v2.sh` does the same; only the running process reaches the store.
2. **The Tailscale app binary answers as a CLI only when `TERM` is set.** Under launchd it tried to open its GUI, so
   `tailscale ip` failed and `zmsgd` refused its listen address. Reproduced with `env -i`; the agent sets `TERM=dumb`.
3. **macOS asks once before a program reaches an external disk.** `zmsgd` waited in `open` until the operator
   approved it on matormini's screen. launchd's own bash and tar get no such approval, so the backup is now a Go
   program, `zmsg-backup`, which the operator also approved.

The nodes file is the one the operator's install-v1 put in place (sha256 `a08b9848…`). `install-v2.sh` refuses to run
unless it matches, and never writes it. ZEO-LEDGER ran install-v2: it moves the programs and logs and changes no grant.

**Live now** (evidence: `live-service-checks.txt`):
- `zmsgd` build `ab915551`, under launchd, answering on `100.123.206.49:7743`;
- the LAN address and loopback are refused, and mac-mini may not act as `operator`;
- `kill -9` was restarted by launchd and answering in 1 s;
- the daily backup runs under launchd: 662 store files, restored with 0 differences
  (`backup-restore-check.txt`).

The work is in [zeomessenger PR 3](https://github.com/rodriveracom/zeomessenger/pull/3), branch
`zeo-ledger/launchd-boot-volume`, at `fd92c192`. Its description covers only the first commit, because ZEO-LEDGER's
wrapper may not edit a PR; the later commit messages describe the rest.

## 3. Where SOW-95 is, and the new project

- **SOW-95 isn't on `main` yet.** Org PR 801 integrated the records branch up to SOW-94 (`9a513230`). SOW-95, this SOW
  and the new project ride integration 10. Until then they're on the records branch:
  `https://github.com/rodriveracom/org-zeroemployeeorg/tree/records/zeo-ledger/projects`.
- **`projects/zeomessenger/`** now holds:
  - a README with where the code, server, store, grant, backup and council packets are, the doctrine, and the layout;
  - the two elders' notes, r35 and r18, verbatim in `briefs/`.

  The org has no project registry, so a project is its directory. The Messenger seat's chain will be
  `projects/zeomessenger/sow/<seat>/` once the operator seats it.

## 4. The council exchange: the proposal, and what is built

**One change to the operator's idea: Taildrop instead of scp.**
- Taildrop already works between matormini, rodimac and eng-uk-0006.
- It needs no SSH key; r18 told us to drop the `authorized_keys` route.
- It accepts files only from the operator's own tailnet devices.
- It adds no route to the server.

**Built into Messenger, as the operator asked,** as `zmsg council <verb>`. The seat is always the caller's Messenger
identity.

| Step | Who | Command |
|---|---|---|
| Summon | ZEO-LEDGER | `zmsg council summon --round council-YYYYMMDD --due "..."`: every active seat gets message `council-summon-<round>-<seat>` saying what to run |
| Pack | each seat | `zmsg council pack --round <round> --question q.md [paths]`: its question plus, by default, its three latest SOWs, copied from git at one pushed commit, with `record_ref/v1` in `MANIFEST.tsv` and a read-me telling the elder how to answer; Messenger tells ZEO-LEDGER |
| Watch | anyone | `zmsg council status --round <round>`: who is waiting, who has packed, what was sent |
| Send | ZEO-LEDGER | `zmsg council send --round <round>`: checks every zip against `SHA256SUMS` and Taildrops it to rodimac's Downloads |
| Elders | operator | uploads each zip to its seat's elder, saves each answer under the name the read-me gives, and Taildrops the answers to mac-mini (Finder: Share, Tailscale, mac-mini) |
| Intake | ZEO-LEDGER | `zmsg council intake`: a dated folder with a sha256 receipt, zips unpacked after refusing unsafe paths |
| File and deliver | ZEO-LEDGER | files each answer under `projects/<project>/briefs/`, pushes, then `zmsg council deliver`: a dispatch to the seat naming that exact version |

**Rules it keeps:**
- **Chat is not the record.** A packet holds only pushed records; unpushed work is refused.
- **Packets are never overwritten.**
- **A seat may not summon, send, take in or deliver,** nor pack for another seat.
- **Acknowledging a delivered answer means read, not accepted.**

**When zeoapp can carry the elders' traffic,** this gives way to it.

**Checks:**
- `tests/council-v1.sh` passed 23 of 23 on three consecutive runs (`council-v1.out`). An earlier run failed one check
  through a test bug, now fixed and stated in that file.
- **Two mutations were caught:** the ledger-only guard and the pushed-records check.
- **Live:** test round `council-20261009-0` packed one packet and Taildropped it to rodimac
  (`council-live-test-round.txt`). It's in the operator's Downloads and is not for upload.
- **`zmsg council intake` read matormini's empty Taildrop inbox.**
- **Not yet proven:** a file arriving from the iMac.

## 5. The tailnet rule

ZEO-LEDGER can't change the tailnet policy from matormini. The tailscale CLI has no policy command, and the policy API
needs an access token ZEO-LEDGER doesn't hold and won't create. The rule is in SOW-95 section 4.

The operator has two routes:
- paste the rule in the admin console's access controls;
- or create a policy-scoped API access token, store it in the login Keychain under a name the operator gives, and
  ZEO-LEDGER applies the rule with it without printing it.

Meanwhile `zmsgd` refuses every node outside the nodes file.

## 6. Before Messenger is delegated

| Condition | State |
|---|---|
| Seats talk to each other across hosts | live under launchd; pomar reached it over HTTP from eng-uk-0006 before the cutover (SOW-95), and the remote client is unchanged |
| The org reaches the elders, and back | built; outbound proven live, inbound waits on one Taildrop from the iMac |
| Messenger has its own project | `projects/zeomessenger/`, reaching `main` with integration 10 |
| Then | the Messenger HANDOVER SOW, in this chain, for the seat the operator names |

## 7. Not done, and why

- **Pomar and remote seats can't run `pack` from their own host.** It needs a checkout on matormini and Messenger's
  local CLI. They reply to the summons and ZEO-LEDGER packs for them. Serving `pack` over the server would be a new
  route; that belongs to the Messenger seat.
- **The stale `/Volumes/AIPEMedia1/zeo-archive/messenger-backup/` folder is kept.** It holds the first backup, from
  SOW-95; nothing is deleted.
- **One incomplete archive is kept too:** `mailbox-20261009T150440Z.tar.gz` in the internal backup folder, from a failed
  bash run, with no `SHA256SUMS` line.
- **Superseded drafts are kept:** `council-pack-v1.sh`, `council-send-v1.sh` and `council-intake-v1.sh` under
  `/Volumes/ZeoWork/council/bin/`, replaced by `zmsg council`.
