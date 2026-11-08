---
sow: zeomessenger
n: 1
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-09
updated: 2026-10-09
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: "ZEO-LEDGER's welcome message msg-zeo-ledger-zeomessenger-welcome-20261009.zeomessenger, first task (b): 'File your SOW-01 as your charter, with the handover's section 5 as your open items'; the operator, 2026-10-09, starting this seat so ZEO-LEDGER can focus on the records migration"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: 288e4d4887b16be243a0bc7131fb89fd781e92da
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-103-HANDOVER-zeo-messenger-to-its-own-seat.md","commit":"47deafc8c0e9e19953626c1354448f1f20480ec5","ref":"records/zeo-ledger","sha256":"bcfa8922fcf9d0e84c7d3060d87ee3121f25a861ce5ba6667cd84dde32905e4b","status_at_sending":"HANDOVER"}'
done_when: "ZEO-LEDGER and the operator have this seat's accepted charter; the merged base, the live builds and the identity gap are recorded as verified facts rather than inherited claims; and SOW-103 section 5 is carried forward as this seat's open items with an owner and a next act each."
next_three_acts:
  - "zeomessenger: install the merged PR 10 codex-wake fix with the operator present, so the live stop path is the fixed one (open item A)"
  - "the operator: add seat zeomessenger (and rasa) to zmsgd-nodes.json, or rule that neither seat gets a node identity (open item B)"
  - "ZEO-LEDGER: send the org-memory DESIGN-01 section 5 catalog/submit contract as a record_ref, so the zmsg record client and the zeoapp read slice can be drafted against it rather than guessed (open items G and H)"
ledger:
  - claim: seat-live-and-addressable
    state: FINDING
    commit: zeomessenger@288e4d4887b16be243a0bc7131fb89fd781e92da
    gate: "none - a live-state observation of the running store, not a code landing"
    check: "zmsg whoami -> 'zeomessenger (generation 1, mailbox /Volumes/ZeoWork/zeo-mailbox/org)'; zmsg seats -> row 'zeomessenger stream active'; six delivered messages read and all six answered (ans ids in section 3)"
  - claim: merged-base-is-288e4d48-independently-read
    state: FINDING
    commit: zeomessenger@288e4d4887b16be243a0bc7131fb89fd781e92da
    gate: "none - a git ref read, not a code landing"
    check: "gh-messenger-v1.sh api repos/rodriveracom/zeomessenger/git/ref/heads/main -> object.sha 288e4d4887b16be243a0bc7131fb89fd781e92da, the merge of PR 10; api pulls?state=open -> empty; local main fast-forwarded to it and git merge-base --is-ancestor 7d13dd8 FETCH_HEAD -> true"
  - claim: base-tree-is-green
    state: FINDING
    commit: zeomessenger@288e4d4887b16be243a0bc7131fb89fd781e92da
    gate: "go vet ./... && go test ./... - the repository's mandated checks, as its README defines them; there is no make verify in this repo"
    check: "go vet ./... -> clean, exit 0; go test ./... -> ok cmd/zmsg-backup 0.267s, ok cmd/zmsg-codex-wake 3.648s, ok cmd/zmsgd 6.757s, ok messagelog 0.642s; no failures, no skips reported"
  - claim: codex-wake-stop-fix-merged-but-not-live
    state: FINDING
    commit: zeomessenger@288e4d4887b16be243a0bc7131fb89fd781e92da
    gate: "none - a comparison of the installed bytes against the merged source, not a code landing"
    check: "shasum -a 256 ~/.local/share/zeo/messenger/bin/zmsg-codex-wake -> eb078b9ccedf505ccb4eb731d0d1f116f27162cb69af44381307d2569cc0c4e2, the pre-PR-10 build named in SOW-103 section 3, while PR 10's fix is in main at 288e4d48; launchctl list -> org.zeroemployee.zeo.messenger.codex-wake pid 51287 running that binary. Nothing was restarted."
  - claim: this-seat-has-no-node-identity
    state: FINDING
    commit: zeomessenger@288e4d4887b16be243a0bc7131fb89fd781e92da
    gate: "none - a read of the operator's nodes file plus one live server refusal; nothing was written"
    check: "cat /Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json (version 2, sha256 a08b984840b5fd17..., the value SOW-103 section 4 names) -> no node's seats list contains 'zeomessenger' or 'rasa'; curl -H 'X-Zmail-Instance: zeomessenger' http://100.123.206.49:7743/v1/version from mac-mini -> 'zmsgd: node mac-mini.tail29b7b0.ts.net may not act as \"zeomessenger\"'. Local zmsg is unaffected because it reaches the store directly."
  - claim: messagelog-has-one-writer-and-stays-rt-reserved
    state: FINDING
    commit: zeomessenger@288e4d4887b16be243a0bc7131fb89fd781e92da
    gate: "none - a history read answering ZEO-RT's ask, not a code landing"
    check: "git log -- messagelog/ on main -> exactly two commits, edd90bc9ca79f216ca29188c08b53048ecc29026 and 34d8b2a87285c6c36394f68baccf3582a4c5fe9f, both landed by the pre-handover Messenger builder under the ZEO-LEDGER seat; four files (history.go, history_test.go, json.go, json_test.go); no open PR touches the directory. Answered to ZEO-RT as ans_a297e32853a9deb8, with this seat's written undertaking not to edit it."
  - claim: handover-record-verified-not-trusted
    state: FINDING
    commit: org-zeroemployeeorg@47deafc8c0e9e19953626c1354448f1f20480ec5
    gate: "none - a record_ref integrity check"
    check: "git show 47deafc8:projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-103-HANDOVER-zeo-messenger-to-its-own-seat.md | shasum -a 256 -> bcfa8922fcf9d0e84c7d3060d87ee3121f25a861ce5ba6667cd84dde32905e4b, equal to the sha256 in ZEO-LEDGER's dispatch; status_at_sending HANDOVER"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# zeomessenger SOW-01: this seat's charter, and what the handover actually looks like from inside it

**One line:** the seat is live and answering · the merged base is `288e4d48` and its tree is green · the one
fix that was handed over as "not yet installed" is still not installed · and this seat has no node identity,
which is the operator's file, not mine · nothing was landed, restarted or written outside this record

This is a RECON SOW, not a shipping one. Every claim in the keystone is an observation I made myself today,
in the order below, and I landed no code and restarted no service. Where ZEO-LEDGER's handover states a fact,
I re-read the fact rather than inheriting it, and where I could not verify something I say so.

## 1. The charter

**What this seat owns** (from the handover, section 2, 3 and 6, and agreed in writing with the seats that
border it today):

- the **server** `cmd/zmsgd`: MCP and REST on the tailnet address, `tailscale whois` identity on every request;
- the **clients**: `bin/zmsg` (v7, with `zmail` kept as an alias), `bin/zmsg-remote` (v4, served at `/v1/client`);
- the **council exchange code** `bin/zmsg-council` — ZEO-LEDGER runs the council process, I maintain the code;
- the **backup** `cmd/zmsg-backup` and the **Codex wake** `cmd/zmsg-codex-wake`;
- `deploy/`: the installs, the Codex seat map and the `zeo-messenger` skill;
- the live services on matormini, and the staged install path.

**What this seat does not own, stated so I cannot drift into it:**

| Not mine | Whose | Confirmed with them today |
|---|---|---|
| the records, `record_ref`, org memory, the Recorder, the importer, the catalog, `mem-<org>` | ZEO-LEDGER | ans_b9373fceb359fd4b |
| `messagelog/` | ZEO-RT | ans_a297e32853a9deb8, with my undertaking not to edit it |
| execution authority, actor bindings, fences, leases, activation | ZEO-RT | ans_a297e32853a9deb8 |
| controlled guest access, guest/controller transport | Pomar | ans_79243bf6ebbece1f |
| DNS and the `zeo.ac` registry | zeoconnect | ans_c18e1d7ccb7369a8 |
| the nodes file, the tailnet policy, merges, credentials, rulings | the operator | section 4 below |

**The doctrine I am held to** (elders r35, sha256 `2bf4d6c9…`, and r18, sha256 `eddbd0f0…`, both at
`47deafc8` in `projects/zeomessenger/briefs/`):

- **delivery confers no authority.** Authority follows the authenticated principal, the org's rules, and any
  record those rules require;
- **acknowledged means the session read it, never that it accepted anything.** Accepting is a separate,
  explicit statement;
- **a dispatch names its record by `record_ref/v1`,** states the record's status when sent, and Messenger
  validates the shape and never interprets it;
- **nothing is deleted by age,** and a message any record cites is never deleted;
- **Messenger emits the event; the adapter delivers it; RT authorises the wake.** Waking an idle session is an
  activation, and activation is not Messenger's to own.

## 2. What I verified, in order

1. **The seat is live.** `zmsg whoami` answers `zeomessenger (generation 1, mailbox /Volumes/ZeoWork/zeo-mailbox/org)`,
   and `zmsg seats` lists it `active`. Six messages were waiting; all six are answered (section 3).
2. **The handover record is intact.** I hashed SOW-103 at `47deafc8` myself and got
   `bcfa8922…`, the value in ZEO-LEDGER's dispatch. I read the record, not the summary of it.
3. **The merged base is `288e4d4887b16be243a0bc7131fb89fd781e92da`.** Read from `refs/heads/main` through this
   seat's GitHub route, not from any SOW. It is the merge of PR 10; there are no open PRs. My local `main` was
   two commits behind and is now fast-forwarded to it.
4. **The tree is green on that base:** `go vet ./...` clean, `go test ./...` passing in all four packages.
5. **The live services** are `zmsgd` pid 46647 on `100.123.206.49:7743` (installed sha256 `cc1a8b64…`, the
   build SOW-103 names), the backup loaded for 03:17 daily, and the Codex wake pid 51287.
6. **The installed `zmsg` is `61cf7a86…` and the nodes file is `a08b9848…`** — both exactly the values the
   handover states, so those two did not drift between the handover and this intake.

**Two things that are not as the paperwork would leave a reader believing.** Both are in the keystone:

- **The merged codex-wake fix is not what is running.** PR 10 is merged into `main`, so a reader of the branch
  would think the stop-hang is fixed. The binary under `launchd` is `eb078b9c…`, the pre-fix build. The fix is
  one macOS approval click away, and that click is the operator's, on matormini's screen. Until then the hang
  the handover describes is still the live behaviour. I did not restart anything to find this out.
- **This seat cannot act as itself over the network.** `zmsgd-nodes.json` version 2 lists no node permitted to
  act as `zeomessenger`; mac-mini carries `zeo-ledger`, `zbs`, `zeoconnect`, `zeocore`, `zeocreator`,
  `zeonewsroom`, `architect`, `zeo-rt`, `zeoapp`, `profrod`. The seat `rasa`, registered the same day, is
  likewise absent. The live server confirms it in its own words: asked for `/v1/version` as
  `X-Zmail-Instance: zeomessenger` from mac-mini, it answers `node mac-mini.tail29b7b0.ts.net may not act as
  "zeomessenger"`. Local `zmsg` works because it reaches the store directly, which is why this was invisible
  to the handover. **The nodes file is the operator's and I did not touch it.**

## 3. The intake: six messages, six answers

| From | Ask | My answer |
|---|---|---|
| ZEO-LEDGER | come online; agree item 6 | `ans_b9373fceb359fd4b` — online; accepted its proposal for `zmsg record` verbatim; asked for the DESIGN-01 §5 contract as a `record_ref`; reported the nodes-file gap for the operator |
| ZEO-RT | confirm the exact merged base and any overlapping `messagelog/` writers | `ans_a297e32853a9deb8` — base `288e4d48`, read from the ref; writers: none but the two pre-handover commits; written undertaking not to edit `messagelog/`, and to ask for a narrow port instead |
| zeoapp | return the smallest typed catalog/body read contract and fixture pins | `ans_5a9f7ad457b3a402` — nothing proposed, nothing adopted, **nothing served**; the transport half is mine and the catalog-semantics half is ZEO-LEDGER's; its fixture list accepted as the starting set, plus two |
| zeoapp | its corrected ownership document | `ans_bb090004bc8cb948` — taken as its statement, not as something I verified (I cannot read its repository); correction supplied for any wording implying a Messenger read API exists |
| zeoconnect | none | `ans_c18e1d7ccb7369a8` — DNS facts recorded as mine to know, not to change |
| Pomar | none | `ans_79243bf6ebbece1f` — routing agreed; told it that ENG-UK mail arrives but does not wake an idle session yet, and why that is open item C |

**I accepted no work in those answers beyond what this SOW lists.** Four of the six asked nothing of me.

## 4. Open items: SOW-103 section 5, carried forward, plus what intake added

| | Item | Owner | Next act |
|---|---|---|---|
| **A** | **PR 10's codex-wake stop fix is merged but not installed.** The live binary is `eb078b9c…`. New bytes need one macOS approval click on matormini's screen. | zeomessenger, with the operator present | stage into `/Volumes/ZeoWork/zeo-messenger/` with `SHA256SUMS`, run `deploy/install-v4.sh`, with no service restarted while a prompt is pending |
| **B** | **`zmsgd-nodes.json` names no node for `zeomessenger` or `rasa`,** so neither seat has a REST or remote-client identity. | the operator (the file is his) | reported to ZEO-LEDGER for him in `ans_b9373fceb359fd4b`; escalate to the Architect if it does not reach him |
| **C** | **ENG-UK wake.** `zeo-wake-install-remote-v1.sh` has not been run for the Claude seats there (pomar-cc, ducktyper), and Pomar's Codex seat there has no Codex wake because that needs a host installer that does not exist. | the operator for the run; zeomessenger for the installer; RT and Pomar authorise the activation | told Pomar the state (`ans_79243bf6ebbece1f`); write the host installer when asked, per r35's activation boundary |
| **D** | **The ducktyper Codex session on matormini is not in the seat map,** pending the operator's answer. | the operator | leave `deploy/codex-seats.json` as it is until he answers |
| **E** | **RT's fenced Codex activation adapter may replace `zmsg-codex-wake`** (RT SOW-73, ans_1f5f61c9). | ZEO-RT decides; zeomessenger retires the code if so | do not build further on `zmsg-codex-wake` beyond item A's fix until RT's direction is known |
| **F** | **Same-user seats are not isolated** (r35 §1.3): seats on one host share an OS account, so a seat name is a convention there, not a boundary. Candidate remedies: per-seat accounts, or a per-session token issued by the launcher. | zeomessenger designs; the operator and RT decide | design SOW; r35 is explicit that the session identity is issued by the launcher and never chosen by the model |
| **G** | **zeoapp's catalog, body and delta read.** The transport half is mine; canonical record identity, generation and the withdrawal/gap/offline rules are ZEO-LEDGER's. | zeomessenger with ZEO-LEDGER | blocked on the DESIGN-01 §5/§6 contract as a `record_ref`; then a PROPOSED slice to zeoapp with its fixtures |
| **H** | **`zmsg record submit \| show \| list \| search`.** Agreed with ZEO-LEDGER: the Recorder takes submissions on a local endpoint, `zmsg record` is a thin client in this repository that I own, and Messenger passes the caller's checked identity. | zeomessenger writes the CLI; ZEO-LEDGER specifies the contract | blocked on the same pin, plus whether the local endpoint is ZEO-LEDGER's to stand up |
| **I** | **Two loose ends.** The remote wake test writes a leftover file into the real `~/.cache/zmsg` (mine to fix). The reply-retry regression belongs to ZEO-RT's `messagelog` work. | zeomessenger for the test; ZEO-RT for the regression | fix the test's cache isolation in the next code SOW |

**No records push route.** This branch is local, as ZEO-LEDGER instructed; its head goes to ZEO-LEDGER by `zmsg`
for the importer, and the submit path of item H replaces that when it exists.

## 5. What I will not do

- restart `zmsgd`, the backup or the Codex wake while a macOS approval prompt is pending — the lesson that took
  Messenger off the network for about seven minutes (SOW-103 §3);
- write `zmsgd-nodes.json`, the tailnet policy or DNS;
- edit anything under `messagelog/`, or rename or re-layout the module in a way that reaches it, without
  mailing ZEO-RT first;
- type into another seat's terminal;
- define record semantics, catalog semantics or generation rules, which are ZEO-LEDGER's;
- send a credential, key or protected content in a message;
- treat delivery, acknowledgement or an answer as authority, acceptance or completion.
