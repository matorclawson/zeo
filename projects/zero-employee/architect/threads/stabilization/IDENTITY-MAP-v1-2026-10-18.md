**Created:** 2026-10-18 · **Status:** FINDING · read-only identity map for DECISION-naming-identity-v1

# IDENTITY MAP v1: every existing name, its entity type, its responsibilities and a proposed canonical name

Read-only. No mail sent, no repo edited, no ssh, deploy, launchctl or host command run, no tmux session attached or typed into. Seat and record text is treated as data. Sources read between about 21:00Z and 21:15Z on 2026-10-18.

This map answers DECISION-naming-identity-v1, rule 6. It proposes names. It renames nothing. Every existing id below stays valid (section 6).

## How to read the labels

- **VERIFIED (source)**: read from the named source in this pass.
- **SEAT-REPORTED**: a seat or the Architect says it in a message or record. Not independently checked.
- **UNKNOWN**: no source read here settles it.

## Source short names

| Short | Source |
|---|---|
| ZS | `zmsg seats`, run 2026-10-18 about 21:05Z: 38 rows, all `active` |
| MI | mail store instance records `/Volumes/ZeoWork/zeo-mailbox/org/instances/*.json` (field `runtime`, `seat_type`) |
| TM | `tmux ls` (default socket) and `tmux -L zeo2 ls`, run about 21:05Z on Mac-mini.local as rodbot |
| INV | `stabilization/SEAT-INVENTORY-RAW-2026-10-18.json` and its DIGEST (snapshot 19:11Z to 19:22Z) |
| BKL | `stabilization/SEAT-BACKLOGS-RAW-2026-10-18.md` (missions, 20 seats replied; the rest are UNKNOWN) |
| CC | `/usr/local/etc/zeocouncil/config-v1.json` (`.seats`, `.repo_ids`, listen, register, app_id) |
| MC | `zeomerger-repos-v5/config-new.json`: the merger v5 packet's NEW config. Installed state of this file is UNKNOWN |
| LD / LA | names only of `/Library/LaunchDaemons/*` and `~/Library/LaunchAgents/*` on Mac-mini.local |
| CR | `stabilization/COMMITMENTS-REGISTER.md` rev 2 |
| RH | `stabilization/RECON-hetzner-deployments-v1-2026-10-18.md` |
| OV | `stabilization/ZEO-ORG-OVERVIEW-v1-2026-10-18.md` |
| ZAN | org repo `projects/zeoconnect/operator/zeo-ac-names.md` (the zeo.ac DNS registry) |
| ZP1 | org repo `projects/zeoconnect/evidence/zeoconnect-production-01-server-20261008.md` |
| PCC1 | org repo `projects/pomar/sow/pomar-cc/POMAR-CC-SOW-01-claude-code-adapter-reading-and-design.md` |
| RD | README and `git remote get-url origin` of local checkouts, read in this pass |
| BIN | `command -v`, `zeo version` (0.13.0, Go, 3c94130e) and `zmsg --version` on this host |

## Hosts (used by every section below)

| Canonical host id (proposed) | Existing names | Evidence | Label |
|---|---|---|---|
| `matormini` | Mac-mini.local; mac-mini.tail29b7b0.ts.net; 100.123.206.49 (tailnet); "the operations host"; "matormini"; user rodbot (UID 501) | `hostname`, `whoami` this pass; ZAN (messenger.zeo.ac row); RH A3 | VERIFIED (hostname, ZAN) |
| `rodimac` | the operator's iMac; rodimac.tail29b7b0.ts.net; user rodrivera | INV (doctor node for `operator`); RH A7 | VERIFIED (INV) for the node name; SEAT-REPORTED for the user |
| `eng-uk-0006` | ENG-UK; eng-uk-0006.tail29b7b0.ts.net | INV (doctor node for pomar, pomar-cc). zeo-rt says the supplied ENG-UK name fails DNS (BKL zeo-rt) | VERIFIED (INV) node name; SEAT-REPORTED reachability |
| `zeoconnect-production-01` | Hetzner CAX11, 167.233.92.24, labels app=zeoconnect environment=production | ZP1; ZAN | VERIFIED (ZP1, ZAN) |
| `zeo-internal-production-01` | Hetzner CAX11 fsn1, 2.31.38.53 | RH A3 | VERIFIED (RH) |
| `za-architect` (a Mac user, not a host) | planned Mac user for the Architect | this worktree's HEAD commit f5e3e557 message | SEAT-REPORTED |

---

# 1. The seven named first

## 1.1 zeofetch

**What exists.**
- Software: repo `rodriveracom/zeofetch` (repo id 1423654259). VERIFIED (CC).
- README: "Newsletter-first RAW collection for the zeo infrastructure layer." It freezes Gmail message ids and keeps original bytes with SHA-256 provenance. "dt-library owns cleaning, conversion, deduplication of clean items, and exceptions." The live ZEOconnect adapter was still pending in that README. VERIFIED (RD /Volumes/ZeoWork/zeofetch/zeofetch/README.md).
- Seat: `zeofetch`, codex runtime, stream. VERIFIED (ZS, MI). Session `zeofetch` on `-L zeo2`, cwd `/Volumes/ZeoWork/zeofetch/zeofetch`. VERIFIED (TM, INV).
- Mission: "Acquire the first consented Gmail Newsletters RAW in profrodai". SEAT-REPORTED (INV status). No backlog reply. UNKNOWN (BKL).
- A ZEOconnect device pairing for zeofetch (dev_206f6283, profrod.ai). SEAT-REPORTED (OV section 1, Architect's statement).
- Council lets `zeofetch` and `zeonewsroom` open PRs on the zeofetch repo. VERIFIED (CC).

**Relationships.**
- `zeofetch` maintains zeofetch. SEAT-REPORTED.
- `zeofetch` also operates it: it is the seat that will run the first real download (CR C6). SEAT-REPORTED.
- **One seat holds both maintenance and operations: YES.**
- zeofetch consumes ZEOconnect (connection and grants). dt-library consumes zeofetch's RAW. SEAT-REPORTED (RD, CR C6).
- `zeonewsroom` is listed on the zeofetch repo in CC. This sits uneasily with the rule that products draw only from dt-library and do not know the sources (OV section 2). VERIFIED (CC) for the listing; the conflict is the map's observation.

**Instance.** zeofetch is a library and CLI, not a service. The ingestion run is a job. No release, no install, no deploy record found. The session runs from a development checkout. The RAW storage root is outside the repo (README `storage_root()`); its path and host are UNKNOWN.

**Proposed canonical names.** Software `zeofetch`. Roles `zeofetch-maintainer` and `zeofetch-operator`, both held by seat `zeofetch` today. Run environment `zeofetch@production` (host UNKNOWN; the session is on matormini). Status form: "the zeofetch ingestion run has not started" (CR C6: first download pending).

**Unowned.** Deployment owner of zeofetch (it runs from a checkout). Custody owner of the RAW store (path, backup, retention).

## 1.2 dt-library

**What exists.**
- Software: repo `rodriveracom/dt-library` (id 1423665608). VERIFIED (CC).
- README: "The curated publishing knowledge base: items, labels, search and selection." It inspects retained email bytes, checks the RAW hash and keeps a SQLite intake ledger. "`IntakeLedger()` defaults to `~/.local/share/dt-library/intake.sqlite3`." "Do not put RAW, private newsletter content or runtime databases in this repo." VERIFIED (RD /Volumes/ZeoWork/dt-library/dt-library/README.md).
- Seat: `dt-library`, codex, stream. VERIFIED (ZS, MI). Session `dt-library` on `-L zeo2`. VERIFIED (TM).
- Mission line: "Qualify newsletter cleaning and the library-owned, quote-bounded outward content and proof views." SEAT-REPORTED (INV). No backlog reply. UNKNOWN (BKL).
- Council lists `dt-library` on dt-library, org-ducktyper-ai and zeocore. VERIFIED (CC).

**Relationships.**
- `dt-library` maintains the software. SEAT-REPORTED (PR6 on dt-library).
- `dt-library` operates the collection: cleaning real RAW, the exception queue, the durable pool (OV section 2; CR C6). SEAT-REPORTED.
- **One seat holds both maintenance and operations: YES.** The decision foresees a separate "library operational role" where needed (DECISION rule 1). Today it is the same seat.
- Consumers: `zeonewsroom` (newsletter selection), `rasa` (readiness), `rasa-ops` (issue 2 rebuilt from the download). SEAT-REPORTED (BKL rasa, rasa-ops; OV).
- dt-library consumes zeofetch (RAW) and zeocore (converter, pandoc seam). SEAT-REPORTED (BKL zeocore).

**Instance.** The library store. Path default from the README. VERIFIED (RD). Host, backup and which user runs it: UNKNOWN.

**Proposed canonical names.** Software `dt-library`. Roles `dt-library-maintainer` and `dt-library-operator` (collection upkeep), both on seat `dt-library` today. Instance `dt-library@production` for the store (host UNKNOWN).

**Unowned.** Storage and backup owner of the consented content pool. Deployment owner (none named).

## 1.3 zeonewsroom and dt-newsroom

**What exists.**
- One repository with two names: `rodriveracom/dt-newsroom` and `rodriveracom/zeonewsroom` share repo id 1358566111. VERIFIED (CC `.repo_ids`).
- The local checkout directory is named `zeonewsroom`; its origin is `matorclawson/dt-newsroom`. Its README title is "ZEO Newsroom": "Private, continuously deployed editorial intelligence, memory, and operations for multiple publications. Newsroom is a Zeocore application service." It "collects permitted source material into immutable, resumable runs". VERIFIED (RD /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom).
- Seat: `zeonewsroom`, claude, stream. VERIFIED (ZS, MI). Session `zeonewsroom` on `-L zeo2`. VERIFIED (TM).
- Mission: "The Rasa newsletter's editorial, approval and draft path: from dt-library's selection to an operator-approved HubSpot draft". SEAT-REPORTED (BKL).
- Principal of stream A (newsletter). VERIFIED as a recorded directive (OV section 2).
- SOW stream id is `ZEONEWSROOM` (ZEONEWSROOM-SOW-56). SEAT-REPORTED (BKL).
- Other seats call the repo `dt-newsroom` ("tell dt-newsroom the 0.6.0 tag", BKL zeocreator).

**Relationships.**
- `zeonewsroom` maintains dt-newsroom (PRs #57, #58 merged on dt-newsroom main). SEAT-REPORTED (BKL).
- `zeonewsroom` operates the Rasa newsletter run (stream A, CR C6 accountable owner). VERIFIED (CR C6) for the assignment.
- **One seat holds both maintenance and operations: YES.**
- Consumes: dt-library (selection), zeocore (contracts), zeocreator (0.6.0 pin), zeoconnect (HubSpot list 7378), zeoapp (renderer and review surface). SEAT-REPORTED (BKL zeonewsroom, zeocreator).

**Instance.** The README says "continuously deployed". No running dt-newsroom service, host or deploy record was found. UNKNOWN. The HubSpot draft target is external: rasahq portal 6711345, list 7378 (OV section 1, VERIFIED there by the Architect).

**Proposed canonical names.**
- Software `dt-newsroom` (alias `zeonewsroom`, its former repo name).
- Roles on seat `zeonewsroom`: `dt-newsroom-maintainer` and `zeonewsroom-operator` (the decision's own example name).
- **Open naming point for the Architect:** the operator role carries the old product prefix. Rule 1 also allows a mission name such as `rasa-newsletter-operator`. One ruling is needed. Both forms can be aliases; nothing routes on them today.

**Name collisions.** `zeonewsroom` names the seat, the old repo name, the SOW stream id and the README's product "ZEO Newsroom". The README's "collects permitted source material" overlaps zeofetch's job.

**Unowned.** Deployment owner for any dt-newsroom service (none exists or is planned in what I read).

## 1.4 pomar (pomar, pomar-cc, pomar-guest)

**What exists.**
- Software: repo `zeroemployeeorg/pomar` (id 1382567082). README: "Run isolated Linux jobs and development seats on an Apple silicon Mac. Pomar uses one disposable micro-VM per job, a Go coordinator and a Swift host." "The first binary release has not yet been published." VERIFIED (CC; RD /Volumes/ZeoWork/pomar-guest/pomar).
- Seat `pomar`: registered with runtime `claude` (MI). PCC1 says "Codex keeps the POMAR stream: its checkout, the development data root and the daemon." VERIFIED (MI, PCC1). **These two records disagree about pomar's runtime.**
  - No tmux session on matormini. It polls from eng-uk-0006. VERIFIED (TM, INV).
  - Current SOW pomar-SOW-87 (runner design, main-green repair). SEAT-REPORTED (INV).
- Seat `pomar-cc`: runtime `claude` (MI). PCC1: "This session is POMAR-CC: Claude capacity to make Claude Code a supported Pomar actor alongside Codex, under Codex's ownership of the stream." "It never posts as the POMAR owner and runs no scheduled jobs." VERIFIED (PCC1).
  - No tmux session on matormini; doctor node eng-uk-0006. VERIFIED (TM, INV).
  - Current work: the profrod install-stall diagnosis, pomar #141. SEAT-REPORTED (INV, OV).
- Seat `pomar-guest`: runtime `codex` (MI). Session `pomar-guest` on matormini `-L zeo2`, cwd `/Volumes/ZeoWork/pomar-guest/pomar`. VERIFIED (TM, INV). Mission line: "Pinned Ubuntu ARM64 real-systemd CI guest", HELD. SEAT-REPORTED (INV).
- Merger branch prefixes `pomar/`, `pomar-cc/`, `pomar-guest/` exist; council lists `pomar-guest` only on the pomar repo. VERIFIED (MC, CC).

**Relationships.**
- `pomar` maintains pomar and operates the pomar daemon on ENG-UK (PCC1: "the daemon"). It supplies the signed feed that zeoconnect-ops consumes (BKL zeoconnect-ops NEXT-2). **One seat holds both maintenance and operations: YES** (SEAT-REPORTED).
- `pomar-cc` maintains a component (the Claude Code adapter). Operations: none, by its own SOW. VERIFIED (PCC1).
- `pomar-guest` maintains a component (the CI guest). Operations: none evidenced. SEAT-REPORTED.
- Consumers: zeo-rt and zeo-rt-sched (gate and CI placement), zeoapp (UID504 caller contract), zeoconnect-ops (signed feed), profrod (install), every seat meant to move "inside pomar" (CR C3). SEAT-REPORTED (BKL zeo-rt, zeoapp, zeoconnect-ops; CR C3).

**Instances.** `pomar@eng-uk-0006`: the daemon and CI runner on ENG-UK. Host node VERIFIED (INV); daemon and its state SEAT-REPORTED (PCC1, memory "the CI machine is ENG-UK running pomar"). Instance id UNKNOWN. An "interim builder" expires 2026-10-26 (BKL zeoconnect-ops). SEAT-REPORTED.

**Proposed canonical names.** Software `pomar`. Seat `pomar` holds `pomar-maintainer` (lead) and `pomar-operator`. Seat `pomar-cc` holds `pomar-maintainer` for the Claude Code adapter (proposed alias `pomar-claude-adapter-maintainer`). Seat `pomar-guest` holds `pomar-maintainer` for the CI guest (proposed alias `pomar-ci-guest-maintainer`). Instance `pomar@eng-uk` (host eng-uk-0006). A job environment is "a pomar environment <id>", never "a pomar".

**Name collisions.** "pomar" names the software, the seat, the ENG-UK installation and each job environment ("inside pomar", "summons an ephemeral pomar"). `-cc` encodes the agent runtime in a seat name.

**Unowned.** Deployment owner of `pomar@eng-uk` (no record names who installs and updates it). A reachable admin route to ENG-UK (zeo-rt reports the name fails DNS; BKL zeo-rt). The pomar runtime contradiction (MI says claude, PCC1 says Codex) has no owner.

## 1.5 Runtime: zeoruntime, zeo-rt, the zeo-rt-* seats, the zeo CLI, the running pieces

**What exists.**
- Software: one repo with two names, `rodriveracom/zeoruntime` and `rodriveracom/zero-employee`, repo id 1328057021. VERIFIED (CC). The local checkouts are directories named `zero-employee` with origin `matorclawson/zeoruntime`. VERIFIED (RD /Volumes/ZeoWork/zeo-rt-seats/zero-employee).
- The `zeo` CLI: `/Users/rodbot/.local/bin/zeo`, "zeo 0.13.0 (Go; 3c94130e…)". VERIFIED (BIN).
- Seats, all codex, all on `-L zeo2` with exact-name sessions. VERIFIED (ZS, MI, TM):
  - `zeo-rt`: principal of stream C, the SOW issuer for the whole org (OV), coordinator and release owner for the Runtime VPS deployment (RH B2, SOW708). Mission: "Make authorised work executable and reviewable through Runtime". SEAT-REPORTED (BKL).
  - `zeo-rt-seats`: session registry and the Runtime API/SDK (RH B2). Named by DECISION-naming-identity as the owner of the typed registry. VERIFIED (DECISION, RH).
  - `zeo-rt-ledger`: the SOW mint allocator and the authoritative store (RH B2; INV). VERIFIED (RH) / SEAT-REPORTED (INV).
  - `zeo-rt-pr`: `zeo pr` lint and open. SEAT-REPORTED (INV, OV).
  - `zeo-rt-review`: merge-only delta and routing tooling. SEAT-REPORTED (INV, OV).
  - `zeo-rt-sched`: scheduler and pomar CI placement; durable report trigger owner (CR C12). VERIFIED (CR) for the assignment.
- Running pieces on matormini today. Plist names only; loaded state not probed:
  - LaunchAgents `org.zeroemployee.zeo.plist`, `org.zeroemployee.zeo.operating.plist` (plus a `.pre-12d48b31-backup` copy), `org.zeroemployee.zeo.canary.plist`, `org.zeroemployee.zeo.canary2.plist`, `org.zeroemployee.zeo.principal.succession.20260915.plist`. VERIFIED (LA).
  - LaunchAgents `org.zeroemployee.zeo.ci.controller.org.20260920`, `ci.deploy.watch.20260923`, `ci.server.ducktyper.20260919`, `ci.server.orgrepo.20260923`, `ci.supervise.20260923`, `ci.worker.ducktyper.20260919`, `ci.worker.org.20260920.v3`. VERIFIED (LA).
  - LaunchDaemon `org.zeroemployee.zeo.operator.plist`. VERIFIED (LD). Purpose UNKNOWN.
  - The runtime store is matormini's UID 501 `survey.db`. VERIFIED (RH B5, citing RTS-V5:64).
- Planned: `runtime.zeo.ac` on zeo-internal-production-01. Not deployed; API source UNSHIPPED. VERIFIED (RH B5, B6).
- "Runtime's writer" in BUILD0 is the `zeo` relay that writes the **messenger** store. It is a zeoruntime component consumed by zeomessenger, not the runtime service. VERIFIED (RH A6).

**Relationships.**
- All six seats maintain zeoruntime components. SEAT-REPORTED.
- `zeo-rt` also operates: it mints and amends SOWs for every seat, admits resources and holds the release role. **One seat holds both maintenance and operations: YES (zeo-rt).** The five sub-seats: maintenance only, as far as evidenced.
- Deployment owner of `zeoruntime@production` (runtime.zeo.ac): zeo-rt as release owner, zeo-rt-seats and zeo-rt-ledger as builders. VERIFIED (RH B2).
- Consumers: every seat (SOW mint, `zeo pr`, `zeo session`), zeocouncil serve (signed SOW projection, RH B4), zeomessenger (the `zeo` relay), zeoarchitect (ledger read contract, BKL zeoarchitect). SEAT-REPORTED.

**Proposed canonical names.** Software `zeoruntime` (aliases `zero-employee`, "Runtime"). CLI `zeo` is a component of zeoruntime. Roles: `zeoruntime-maintainer` on all six seats (component noted per seat); `zeoruntime-operator` (SOW issuing, admission) on `zeo-rt`; `principal` (stream C) on `zeo-rt`. Instances `zeoruntime@matormini-local` today and `zeoruntime@production` (runtime.zeo.ac) planned. The CI LaunchAgents are a separate instance, `zeo-ci@matormini` (legacy; see gaps).

**Name collisions.** "Runtime" names the software, the zeo-rt seat ("Runtime must qualify", "Runtime mint"), the planned service and the messenger store writer. "zero-employee" names this repo, the org records project dir, and resembles the seat `zeroemployee` and the org `zeroemployeeorg`. ZEO-RT SOW ids are issued to other seats' work (ducktyper-ops-SOW-1 is zeo-rt-SOW-716; zeo-rt-seats works under zeo-rt-SOW-715).

**Unowned.** Operator of the matormini local install and its LaunchAgents (none named). Deployment owner of that local install (none named). Operator of `zeoruntime@production` once deployed (SOW708 names builders and a release owner, no operator). Owner and purpose of `zeo.operator` (LaunchDaemon), `zeo.operating`, `zeo.canary`, `zeo.canary2`, `zeo.principal.succession` and the seven dated `zeo.ci.*` jobs: UNKNOWN.

## 1.6 zeomessenger: zmsg, the store, the waker, the server, the planned zmsgd@hetzner

**What exists.**
- Software: repo `rodriveracom/zeomessenger` (id 1411750493). VERIFIED (CC). Product name "Zeo Messenger"; CLI `zmsg`; "zmail is kept as an alias". VERIFIED (BIN `zmsg --version`).
- CLI: `/Users/rodbot/.local/bin/zmsg`. VERIFIED (BIN).
- Store: `/Volumes/ZeoWork/zeo-mailbox/org` on the ZeoWork USB drive on matormini: 38,912 message files, 35,731 posts, 38 instance files at 20:57Z. VERIFIED (RH A4). The instance records name each seat an "instance" (`instance_id`). VERIFIED (MI).
- Server today: LaunchAgent `ac.zeo.messenger.zmsgd.plist` on matormini. VERIFIED (LA, name only). DNS `messenger.zeo.ac` → 100.123.206.49 (matormini tailnet), HTTP 7743, owner "zeomessenger". VERIFIED (ZAN). zeomessenger: "Mail runs from the file store on the Mac mini plus REST polling." SEAT-REPORTED (RH A4).
- Waker: LaunchAgent `ac.zeo.messenger.codex-wake.plist`. VERIFIED (LA). Claude seats are woken by a Stop hook. SEAT-REPORTED (CR C11).
- Backup job: LaunchAgent `ac.zeo.messenger.backup.plist`. VERIFIED (LA).
- Zeo.app hard-codes `100.123.206.49:7743`. VERIFIED (RH A2, SOW26:291).
- Planned: `zmsgd` on zeo-internal-production-01 (2.31.38.53), user `zmsg`, `/srv/zmsg`, tcp 7743 tailnet only; `messenger.zeo.ac` moves there. "Nothing of Messenger is installed or running on Hetzner." VERIFIED (RH A3) / SEAT-REPORTED (RH A4).
- Seat `zeomessenger`: claude, session `zeomessenger` on `-L zeo2`. VERIFIED (ZS, MI, TM). Mission: "Zeo Messenger is the org's reliable mail between seats, released only through the signed attended path and hosted on its own server." SEAT-REPORTED (BKL).

**Relationships.**
- `zeomessenger` maintains the software. SEAT-REPORTED.
- `zeomessenger` is the accountable owner of the Hetzner deployment (CR C1; RH A2, DEC-V2:22). VERIFIED (CR, RH). So it holds maintenance and deployment.
- Operator of the running mail service today: not named in any record read. The wake outcome is assigned to "zeomessenger, with zeo-rt-seats" (CR C11), while OV section 1 says "The runtime owns the fix". **Two records name different owners for wake.**
- **One seat holds both maintenance and operations: PARTLY.** zeomessenger maintains and will deploy; no seat is named as operator of the live instance.
- Consumers: every seat, the operator's Zeo.app, zeo-ledger (messenger.zeo.ac was "created for ZEO-LEDGER", ZAN). zeomessenger consumes the zeoruntime `zeo` relay as its store writer (RH A6).

**Proposed canonical names.** Software `zeomessenger` (product "Zeo Messenger"; CLI `zmsg`, alias `zmail`; server component `zmsgd`). Role `zeomessenger-maintainer` on seat `zeomessenger`; deployment owner of `zeomessenger@production` = `zeomessenger` (VERIFIED, CR C1). Instance `zeomessenger@production`: host matormini today; host zeo-internal-production-01 after cutover (the registry keeps the host history). The BUILD0 run is an attested build run, not an instance. The mail "instance" field should be read as "seat id" in new reports.

**Unowned.** `zeomessenger-operator` for the live service (health, store disk, waker, backup job). Owner of the ZeoWork drive that holds the store. Single owner for wake delivery (C11 vs OV).

## 1.7 architect versus zeoarchitect

**What exists.**
- Seat `architect`: seat_type `architect`, runtime `claude`. VERIFIED (ZS, MI). Session `architect` on the **default** socket (attached). VERIFIED (TM). Worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect`, branch `architect/operator-setup-guide-20261010`. VERIFIED (this session's git status). Merger interim `architect_prefix: "architect/"`. VERIFIED (MC). No repo in council `.seats`. VERIFIED (CC). No structured status and no Current SOW. VERIFIED (INV).
- Role: coordinator, rulings, signatures, the operator's single interface. VERIFIED (OV section 3).
- Software `zeoarchitect`: repo `rodriveracom/zeoarchitect` (id 1412554656). README: "The Architect's own tooling. It coordinates and verifies." VERIFIED (CC; RD). Local dirs `zeoarchitect`, `zeoarchitect-board`, `zeoarchitect-store` exist. VERIFIED (ls).
- Running pieces: LaunchAgents `ac.zeo.zeoarchitect.observer.plist` and `ac.zeo.zeoarchitect.survey.plist` on matormini. VERIFIED (LA, names only). What they run and whether `survey` is the runtime's `survey.db`: UNKNOWN.
- Seat `zeoarchitect`: seat_type `stream`, runtime `claude`, session `zeoarchitect` on `-L zeo2`. VERIFIED (ZS, MI, TM). Mission: "Keep the runtime Architect's own tool (zeoarchitect) correct … journal, merge monitor, board, recall and self-install". SEAT-REPORTED (BKL).
- The decision assigns the dashboard views to "zeoarchitect". VERIFIED (DECISION, Owners).

**Relationships.**
- `zeoarchitect` (seat) maintains `zeoarchitect` (software). SEAT-REPORTED.
- `architect` (seat) consumes zeoarchitect (journal, board, recall). SEAT-REPORTED (BKL zeoarchitect).
- Operator of `zeoarchitect@matormini` (observer, survey): not named. UNKNOWN.
- **One seat holds both maintenance and operations: NO for the architect/zeoarchitect pair.** The roles are split across two seats; the running jobs have no named operator.

**Proposed canonical names.** Role `architect` (keeps its name; seat id `architect`). Software `zeoarchitect`. Role `zeoarchitect-maintainer` on seat `zeoarchitect` (the dev seat). Instance `zeoarchitect@matormini` for the observer and survey jobs. The decision's "dashboard: zeoarchitect" should read "zeoarchitect-maintainer builds it; it runs as zeoarchitect@<env>".

**Name collisions.** "zeoarchitect" names the software and the dev seat. The memory index calls the pair "two instances", which clashes with the decision's meaning of instance.

**Unowned.** Operator and deployment owner of `zeoarchitect@matormini`.

---

# 2. Every other seat, repo and service

## 2.1 Specialised roles

- **operator** (human, Operator Rod). Mail id `operator`, seat_type `operator`, but the instance record says runtime `claude`. VERIFIED (MI). That record does not mark him as human. No session on matormini; doctor node rodimac. VERIFIED (INV). 37 unread, oldest urgent 215h; by design he does not read it. VERIFIED (INV).
- **zeocouncil** (council reviewer role). Seat `zeocouncil`, claude, `-L zeo2`. VERIFIED (ZS, MI, TM). Mission: second voice for C1 to C6 and exact-head verdicts. SEAT-REPORTED (BKL). It also maintains the `zeocouncil` software (repo `rodriveracom/zeocouncil`, id 1414798797; own PRs #34, #38, #40). VERIFIED (CC) / SEAT-REPORTED (OV). The running service: LaunchDaemons `ac.zeo.zeocouncil.plist` and `ac.zeo.zeocouncil.keycheck.plist`; listen 127.0.0.1:7745; register `/private/var/db/zeo-council/register.jsonl`; key under `/private/var/db/zeo-service-users/_zs-zeocouncil/`; GitHub App 5289508. VERIFIED (LD, CC). One seat holds reviewing (operations) and software maintenance: YES.
- **zeoreviewer** (independent reviewer of ordinary PRs). Seat `zeoreviewer`, codex, `-L zeo2`, cwd under `/Volumes/ZeoWork/zeoreviewer/`. VERIFIED (ZS, MI, TM, INV). No repo in council `.seats`; no `zeoreviewer/` merger prefix. VERIFIED (CC, MC). No software of its own found.
- **zeo-ledger** (records carrier). Seat `zeo-ledger`, claude, `-L zeo2`, stalled on a permission prompt at 19:22Z. VERIFIED (INV). Council lists it alone on `zeomerger` and `zeorecorder`. VERIFIED (CC). "zeo-ledger (merger owner)". VERIFIED (CR C10). It carries every seat's records into org main (D2). SEAT-REPORTED (INV). One seat holds maintenance (zeomerger, zeorecorder) and operations (records carry, merger ownership): YES.
- **principals** (role). zeonewsroom (A), profrod-ops (B), zeo-rt (C). VERIFIED (OV section 2).
- **sparring** (role). Sessions spar-A1, spar-A2, spar-B, spar-C are cited in mail. VERIFIED (OV, mention counts). They are not zmsg seats and have no tmux session on matormini. VERIFIED (ZS, TM). Where they run: UNKNOWN.

## 2.2 ZEOconnect family

- Software `zeoconnect`: repo `rodriveracom/zeoconnect` (id 1358284135); README "ZEOconnect: Private hosted connection profile". Two runtime profiles, WEB and BROKER. VERIFIED (CC, RD) / SEAT-REPORTED (SOW-02 design).
- Seat `zeoconnect` (claude): maintainer. Mission: "the one place where the organisation's credentials, devices and approvals live". SEAT-REPORTED (BKL). It also keeps the zeo.ac DNS registry with the Cloudflare profile `zeoconnect-operator`, "signed in with the operator's account". VERIFIED (ZAN). That is operations on shared infrastructure by a maintainer seat.
- Seat `zeoconnect-ops` (claude): "Keep ZEOconnect deployed from main to production and healthy by itself". SEAT-REPORTED (BKL). It is the deployment owner and the incident owner. VERIFIED (OV section 1). Accountable for the production database recovery point (CR C9). VERIFIED (CR).
- Seats `zeoconnect-ui`, `zeoconnect-tools`, `zeoconnect-integrations` (codex): maintainers of the UI, the tools/VeyraX front door, and typed provider failures. SEAT-REPORTED (INV, BKL zeoconnect-tools).
- Running services:
  - `connect.zeo.ac` (WEB) → 167.233.92.24, Cloudflare proxied. VERIFIED (ZAN). Host zeoconnect-production-01. VERIFIED (ZP1). Version 0.1.7 (5038c8a9) deployed 17:49:54Z by the CD consumer. SEAT-REPORTED here (OV section 1 marks it VERIFIED from receipt 0.1.7-7.json).
  - `broker.connect.zeo.ac` (BROKER) → 100.108.42.74 (tailnet), DNS only. VERIFIED (ZAN). Which host owns that tailnet address: UNKNOWN. The design places WEB and BROKER on separate runtime users of one Hetzner host. SEAT-REPORTED (SOW-02:153-160).
  - CD consumer and release builder on matormini: LaunchAgents `ac.zeo.zeoconnect.web-consumer.plist` and `ac.zeo.zeoconnect.web-release-build.plist`. VERIFIED (LA, names only).
- Google Cloud project `zeoconnect-production` (the OAuth client). SEAT-REPORTED (BRIEF-google-oauth, DECISION-gmail-connect).
- Split: maintenance (zeoconnect + three component seats) and operations/deploy (zeoconnect-ops) are on different seats. This family already follows the convention, except the DNS registry.

## 2.3 Shared libraries and tools

- `zeocore`: repo `zeroemployeeorg/zeocore` (id 1337139177); seat `zeocore`, claude, **default** socket. VERIFIED (CC, MI, TM). Mission: "the keyless shared library, CLI and zeo-cli/v1 kit plus the contract owner". SEAT-REPORTED (BKL). Releases include a post-upload PyPI check. SEAT-REPORTED (BKL). Release tags are operator-only (RULING-471, memory). Maintainer only; the release is a deployment act whose owner is the operator by ruling.
- `zeocreator`: one repo with two names, `zeroemployeeorg/zeocreator` and `zeroemployeeorg/dt-creator`, id 1357757063. VERIFIED (CC). `gh search` returned open PRs under `zeocreator`, so GitHub currently resolves that name. VERIFIED (INV). Seat `zeocreator`, claude. Maintainer only. SEAT-REPORTED (BKL).
- `zeointegrations`: repo `zeroemployeeorg/zeointegrations` (id 1423297660); seat `zeointegrations`, codex. VERIFIED (CC, MI). Integration packages (VeyraX programme). SEAT-REPORTED (OV). Maintainer only.
- `zeoapp`: repo `rodriveracom/zeoapp` (id 1376428358); seat `zeoapp`, codex. VERIFIED (CC, MI). Mission: "the native desktop workspace where the operator can understand the organisation". SEAT-REPORTED (BKL). Installed as Zeo.app on the iMac. SEAT-REPORTED (RH A2). Deployment owner of the iMac install: UNKNOWN.
- `zeomerger`: repo `rodriveracom/zeomerger` (id 1414997236). Running service: LaunchDaemons `org.zeroemployee.zeo.merger.plist` and `.keycheck.plist`; journal `/private/var/db/zeo-service-users/_zs-zeomerger/journal.jsonl`; GitHub App 5279341, merger user 341177313. VERIFIED (LD, MC). Owner zeo-ledger (CR C10). Its launchd label sits in the `org.zeroemployee.zeo.*` namespace used by the runtime.
- `zeorecorder`: repo `rodriveracom/zeorecorder` (id 1412382174); council seat zeo-ledger. VERIFIED (CC). Purpose: UNKNOWN in what I read.
- `rodriveracom/zeo-operator`: the merger's veto repo (`veto-list.md`). VERIFIED (MC). Maintainer: UNKNOWN.

## 2.4 DuckTyper layer and studio

- `ducktyper` engine: one repo with two names, `rodriveracom/ducktyper` and `rodriveracom/dt-animationstudio` (id 1159694060); visuals `ducktyper-visuals` = `dt-animationstudio-visuals` (id 1386413285). VERIFIED (CC). Seat `ducktyper`, claude (MI) but its pane shows a GPT model footer (INV). Mission: "Own DuckTyper's reusable engine". SEAT-REPORTED (BKL). Also maintains `dt-ffmpeg`, `dt-video`, `dt-animationstudio-assets` (its open PRs). SEAT-REPORTED (BKL). Those three have no council `.seats` entry. VERIFIED (CC).
- `ducktyper-ops`: claude. "the consumer seat that briefs, checks and never hand-writes or renders". SEAT-REPORTED (BKL). This is already the operator role in the new convention.
- `dt-proofreader`: repo `rodriveracom/dt-proofreader` (id 1421258565); seat codex. VERIFIED (CC, MI). Independent read-aloud gate for zbs and profrod-ops. SEAT-REPORTED (OV). Maintains its software and operates the gate: YES (SEAT-REPORTED).
- `zbs`: seat, claude. VERIFIED (MI). Engine repo is one repo with two names, `rodriveracom/dt-broadcastingstudio` and `rodriveracom/zeobroadcastingstudio` (id 1375044344); assets likewise (id 1402186799). VERIFIED (CC). `gh search` found the open PR under `dt-broadcastingstudio-assets`. VERIFIED (INV). The memory index says "use rodriveracom/zeobroadcastingstudio". **These disagree on the current name.** Mission: ships every ITAM class as an airable package. SEAT-REPORTED (BKL). zbs maintains the engine, produces the classes, runs the studio and deploys it (the 19:00Z studio swap). SEAT-REPORTED (BKL). Maintenance and operations on one seat: YES.
  - Studio instance: tmux session `zbs-studio` on `-L zeo2`, a running process. VERIFIED (TM, INV). Port 4397 (from the swap script name `swap-4397-v3.sh`) and a side port 4398. SEAT-REPORTED (BKL zbs; memory). Name `broadcastingstudio.zeo.ac` → matormini tailnet, HTTPS proxy pending. VERIFIED (ZAN).
  - `zbs-recwatch`: an idle shell session. VERIFIED (TM, INV). Purpose: UNKNOWN.
- `dt-publication-platform` (id 1422473698), `zeo-site` = `zeroemployee-site` (id 1312759138): seat `zeroemployee`. VERIFIED (CC). `rodriveracom/zeroemployee-brand` and `rodriveracom/profrod-brand` are in the merger packet only. VERIFIED (MC). The zeroemployee seat cites a canonical `zeroemployeeorg/brand` (id 1167540504). SEAT-REPORTED (INV). Two brand repo names; which is canonical is UNKNOWN.

## 2.5 Media properties

- `profrod`: seat, claude; tmux session `profrod-site` on the default socket (alias inferred from the pane). VERIFIED (MI, TM, INV). Repos `rodriveracom/profrod-site`, `profrodai/sovereign-agent`, `profrodai/profrodai-resources`, `rodriveracom/org-profrodai`. VERIFIED (CC). Product owner of profrod.ai. SEAT-REPORTED (BKL). Production deployment of profrod.ai: owner UNKNOWN; its NEXT-1 needs an artifact "independently accepted by Ops", who is not named. SEAT-REPORTED (BKL).
- `profrod-ops`: claude, `-L zeo2`. "the consumer seat, the independent writing gate, and the owner of the labs directory data." Principal of stream B. SEAT-REPORTED (BKL), VERIFIED (OV).
- Council keys `profrod-book` and `profrod-profiles` on profrod-site are not registered seats. VERIFIED (CC, ZS).
- LaunchAgent `ai.profrod.discovery-v1.plist` on matormini. VERIFIED (LA). Owner and purpose: UNKNOWN.
- `rasa`: codex; tmux `rasa-community` (alias inferred). VERIFIED (MI, TM, INV). rasa.community content. SEAT-REPORTED (BKL).
- `rasa-ops`: claude, `-L zeo2`. The masterclass pack and neutral course. SEAT-REPORTED (BKL). Accountable for C8. VERIFIED (CR).
- `rasa-bench`: codex; tmux `rasa-community-benchmarks` (alias inferred; its pane title read "Process zeo-ledger messages"). VERIFIED (INV). The AX benchmark. SEAT-REPORTED (BKL).
- `zeroemployee`: codex; tmux `zeo-site` (alias inferred). VERIFIED (MI, INV). zeroemployee.org and the Astro foundation. SEAT-REPORTED (BKL).
- Records repos: `rodriveracom/org-zeroemployeeorg` (this org's records; 17 seats listed), `org-ducktyper-ai`, `org-profrodai`, `org-rasahq`. VERIFIED (CC). Carried by zeo-ledger. SEAT-REPORTED.
- RasaHQ repos (`RasaHQ/rasa-community-resources`) and `rasa-community-benchmarks` are not in council or merger config. VERIFIED (CC, MC). Memory: RasaHQ PRs are merged by the operator by hand with a council comment.

## 2.6 Repos with no seat, and identities

- Council `.seats` key `codex` on ducktyper and dt-animationstudio: not a registered seat. VERIFIED (CC, ZS).
- Archived repos with stale PRs: `zeroemployeeorg/heist`, `homework-pub-booking`, `zeotool`, `matorclawson/zeo-ruleset-scratch`. VERIFIED (OV, INV). Also `ducktyper-ai/tldw` (ducktyper's PR, 558h). VERIFIED (INV).
- GitHub: every seat's PR is authored by `matorclawson` (fork owner `matorclawson`). VERIFIED (INV, MC `fork_owner`). There is no per-seat GitHub identity.
- Mac service users `_zs-zeocouncil`, `_zs-zeomerger` hold the App keys. VERIFIED (CC, MC key_path). Every seat on matormini runs as rodbot (UID 501). VERIFIED (whoami; RH B4 V6).
- Non-org agents on matormini: `homebrew.mxcl.ollama`, `dev.orbstack.OrbStack.privhelper`. VERIFIED (LA, LD). Not mapped.

---

# 3. The identity table

Key: **M+O** = does one seat hold both maintenance and operations. Label applies to the "what it is" cell; relationship cells are SEAT-REPORTED unless marked.

| Existing name | Entity type | What it actually is (evidence) | Maintains / operates / consumes / deploys | Proposed canonical name(s) | M+O on one seat? | Unowned responsibilities | Label |
|---|---|---|---|---|---|---|---|
| zeofetch (repo) | software | Gmail Newsletters RAW collection (RD; CC id 1423654259) | maintained by seat zeofetch; consumed by dt-library | `zeofetch` | n/a | deployment owner; RAW store custody | VERIFIED (RD, CC) |
| zeofetch (seat) | seat | codex stream, `-L zeo2` session zeofetch (ZS, MI, TM) | maintains + operates zeofetch; consumes zeoconnect | roles `zeofetch-maintainer`, `zeofetch-operator` | YES | none beyond the software's | VERIFIED (ZS, MI, TM) |
| zeofetch run | job | first real download, not started (CR C6) | run by zeofetch-operator | `zeofetch@production` (host UNKNOWN) | n/a | run host and storage path | SEAT-REPORTED (CR) |
| dt-library (repo) | software | curated publishing knowledge base; intake ledger SQLite (RD; CC 1423665608) | maintained by dt-library; consumed by zeonewsroom, rasa, rasa-ops | `dt-library` | n/a | storage/backup owner | VERIFIED (RD, CC) |
| dt-library (seat) | seat | codex stream, session dt-library (ZS, MI, TM) | maintains + operates the collection | `dt-library-maintainer`, `dt-library-operator` | YES | none named for split | VERIFIED (ZS, MI, TM) |
| dt-library store | instance | `~/.local/share/dt-library/intake.sqlite3` default (RD) | operated by dt-library | `dt-library@production` | n/a | host, backup, deploy owner | VERIFIED (RD) path; UNKNOWN host |
| dt-newsroom / zeonewsroom (repo) | software | one repo, id 1358566111, two names (CC); README "ZEO Newsroom" (RD) | maintained by seat zeonewsroom | `dt-newsroom` (alias `zeonewsroom`) | n/a | deployment owner of any service | VERIFIED (CC, RD) |
| zeonewsroom (seat) | seat | claude stream, session zeonewsroom; principal A (ZS, MI, TM, OV) | maintains dt-newsroom; operates the Rasa newsletter; consumes dt-library, zeocore, zeocreator, zeoconnect | `dt-newsroom-maintainer`, `zeonewsroom-operator` (or `rasa-newsletter-operator`: ruling needed), `principal` | YES | none | VERIFIED (ZS, MI, TM) |
| ZEONEWSROOM (SOW stream) | SOW id | ZEONEWSROOM-SOW-56 (BKL) | n/a | keep | n/a | n/a | SEAT-REPORTED |
| pomar (repo) | software | micro-VM job runner, Go coordinator + Swift host (RD; CC 1382567082) | maintained by pomar, pomar-cc, pomar-guest; consumed by zeo-rt, zeo-rt-sched, zeoapp, zeoconnect-ops, profrod | `pomar` | n/a | deployment owner of pomar@eng-uk | VERIFIED (RD, CC) |
| pomar (seat) | seat | MI: claude; PCC1: Codex owns the stream and the daemon; no session on matormini; node eng-uk-0006 | maintains pomar; operates the daemon and signed feed | `pomar-maintainer`, `pomar-operator` | YES | runtime record contradiction | VERIFIED (MI, PCC1, INV) |
| pomar-cc (seat) | seat | claude; Claude Code adapter contributor; "runs no scheduled jobs" (PCC1); node eng-uk-0006 | maintains a pomar component | `pomar-maintainer` (alias `pomar-claude-adapter-maintainer`) | NO | none | VERIFIED (MI, PCC1, INV) |
| pomar-guest (seat) | seat | codex; session on matormini `-L zeo2`; Ubuntu ARM64 CI guest, HELD (MI, TM, INV) | maintains a pomar component | `pomar-maintainer` (alias `pomar-ci-guest-maintainer`) | NO | none | VERIFIED (MI, TM); mission SEAT-REPORTED |
| pomar on ENG-UK | instance | daemon and CI on ENG-UK (PCC1; memory) | operated by pomar | `pomar@eng-uk` (host eng-uk-0006) | n/a | deployment owner; admin route (DNS fails, BKL zeo-rt) | SEAT-REPORTED |
| zeoruntime / zero-employee (repo) | software | one repo, id 1328057021, two names (CC); fork matorclawson/zeoruntime; dirs named zero-employee (RD) | maintained by zeo-rt and five zeo-rt-* seats | `zeoruntime` (aliases `zero-employee`, "Runtime") | n/a | see instances | VERIFIED (CC, RD) |
| zeo (CLI) | software component | zeo 0.13.0 Go at ~/.local/bin/zeo (BIN) | part of zeoruntime; consumed by every seat | `zeoruntime` component `zeo` | n/a | installer/deploy owner on each host | VERIFIED (BIN) |
| zeo-rt (seat) | seat | codex, session zeo-rt; principal C; SOW issuer; release owner for runtime VPS (ZS, MI, TM, OV, RH B2) | maintains zeoruntime; operates SOW issuing and admission; deploys zeoruntime@production (planned) | `zeoruntime-maintainer`, `zeoruntime-operator`, `principal` | YES | none | VERIFIED (ZS, MI, TM, RH) |
| zeo-rt-seats (seat) | seat | codex; session registry, API, SDK; typed registry owner (DECISION; RH B2) | maintains zeoruntime component | `zeoruntime-maintainer` (session registry) | NO | none | VERIFIED (DECISION, RH) |
| zeo-rt-ledger (seat) | seat | codex; SOW mint allocator and the store (RH B2; INV) | maintains zeoruntime component | `zeoruntime-maintainer` (SOW ledger) | NO | none | VERIFIED (RH) |
| zeo-rt-pr (seat) | seat | codex; `zeo pr` lint/open (INV, OV) | maintains zeoruntime component | `zeoruntime-maintainer` (pr) | NO | none | SEAT-REPORTED |
| zeo-rt-review (seat) | seat | codex; delta facts and routing check (INV, OV) | maintains zeoruntime component | `zeoruntime-maintainer` (review tooling) | NO | none | SEAT-REPORTED |
| zeo-rt-sched (seat) | seat | codex; scheduler, pomar CI placement, report trigger (CR C12) | maintains zeoruntime component | `zeoruntime-maintainer` (scheduler) | NO | the scheduler is not built (CR C12) | VERIFIED (CR) |
| org.zeroemployee.zeo, .operating, .canary, .canary2, .principal.succession.20260915 | instance (launchd jobs) | LaunchAgents on matormini (LA, names only) | UNKNOWN | `zeoruntime@matormini-local` (pending purpose) | n/a | operator, deploy owner, purpose | VERIFIED (LA) name; UNKNOWN rest |
| org.zeroemployee.zeo.operator | instance (launchd daemon) | LaunchDaemon on matormini (LD) | UNKNOWN | UNKNOWN until purpose read | n/a | owner, purpose | VERIFIED (LD) name |
| org.zeroemployee.zeo.ci.* (7 dated jobs) | instance (launchd jobs) | LaunchAgents dated 2026-09-19 to 09-23 (LA) | UNKNOWN; CI is now meant to run on ENG-UK in pomar (memory) | `zeo-ci@matormini` (legacy) | n/a | owner; whether they still run | VERIFIED (LA) name |
| survey.db | instance (store) | runtime store, matormini UID 501 (RH B5) | migration source for the VPS store | part of `zeoruntime@matormini-local` | n/a | operator | VERIFIED (RH) |
| runtime.zeo.ac | planned instance | Runtime API + store on zeo-internal-production-01; not deployed (RH B5) | deploy: zeo-rt (release), zeo-rt-seats, zeo-rt-ledger (build) | `zeoruntime@production` | n/a | operator after deploy; act-back decision (operator) | VERIFIED (RH) |
| "Runtime's writer" | software component | the `zeo` relay that writes the messenger store (RH A6) | maintained in zeoruntime; consumed by zeomessenger | `zeoruntime` component `zeo relay` | n/a | none | VERIFIED (RH) |
| zeomessenger (repo) | software | "Zeo Messenger" (BIN; CC 1411750493) | maintained by seat zeomessenger | `zeomessenger` | n/a | see instances | VERIFIED (BIN, CC) |
| zmsg / zmail | software component | CLI at ~/.local/bin/zmsg; zmail alias (BIN) | consumed by every seat | `zeomessenger` component `zmsg` | n/a | none | VERIFIED (BIN) |
| zeomessenger (seat) | seat | claude, session zeomessenger (ZS, MI, TM) | maintains zeomessenger; deploys zeomessenger@production to Hetzner (CR C1) | `zeomessenger-maintainer`; deployment owner | PARTLY (maintains, deploys; no operator role named) | `zeomessenger-operator` | VERIFIED (ZS, MI, TM, CR) |
| ac.zeo.messenger.zmsgd + messenger.zeo.ac | instance | server LaunchAgent on matormini (LA); DNS to matormini :7743 (ZAN) | consumed by every seat and Zeo.app | `zeomessenger@production` (host matormini today) | n/a | operator of the live service | VERIFIED (LA, ZAN) |
| /Volumes/ZeoWork/zeo-mailbox/org | instance (store) | the mail store, 38,912 messages (RH A4) | written by the zeo relay and zmsg | store of `zeomessenger@production` | n/a | store disk owner (USB drive) | VERIFIED (RH) |
| ac.zeo.messenger.codex-wake | instance (job) | Codex waker LaunchAgent (LA) | zeomessenger, with zeo-rt-seats (CR C11) | `zeomessenger-waker@matormini` | n/a | single wake owner (CR C11 vs OV) | VERIFIED (LA, CR) |
| ac.zeo.messenger.backup | instance (job) | backup LaunchAgent (LA) | UNKNOWN | `zeomessenger-backup@matormini` | n/a | operator; restore proof | VERIFIED (LA) name |
| zmsgd@hetzner | planned instance | zmsgd on zeo-internal-production-01; nothing installed (RH A3, A4) | deploy: zeomessenger | `zeomessenger@production` after cutover (host change) | n/a | operator after cutover | VERIFIED (RH) |
| architect (seat) | role + seat | seat_type architect, claude, default socket, branch prefix architect/ (MI, TM, MC) | coordinates; consumes zeoarchitect | role `architect` | n/a (role) | none | VERIFIED (MI, TM, MC) |
| zeoarchitect (repo) | software | the Architect's own tooling (RD; CC 1412554656) | maintained by seat zeoarchitect; consumed by architect | `zeoarchitect` | n/a | operator of its jobs | VERIFIED (RD, CC) |
| zeoarchitect (seat) | seat | seat_type stream, claude, `-L zeo2` (MI, TM) | maintains zeoarchitect; builds dashboard views (DECISION) | `zeoarchitect-maintainer` | NO | none | VERIFIED (MI, TM, DECISION) |
| ac.zeo.zeoarchitect.observer, .survey | instance (jobs) | LaunchAgents on matormini (LA) | UNKNOWN | `zeoarchitect@matormini` | n/a | operator, deploy owner | VERIFIED (LA) name |
| operator | human | Operator Rod; mail id operator; MI runtime "claude" | decides; runs owner-only acts | `Operator Rod` (human); keep id `operator` | n/a | MI record does not mark human | VERIFIED (MI, INV) |
| zeocouncil (seat) | role + seat | council reviewer, claude, `-L zeo2` (MI, TM, BKL) | reviews C1 to C6; maintains zeocouncil software | role `council reviewer`; `zeocouncil-maintainer` | YES | none | VERIFIED (MI, TM) |
| zeocouncil (repo) | software | rodriveracom/zeocouncil, id 1414798797 (CC) | maintained by seat zeocouncil | `zeocouncil` | n/a | deploy owner of the daemon | VERIFIED (CC) |
| ac.zeo.zeocouncil (+keycheck) | instance | LaunchDaemon, 127.0.0.1:7745, register path, App 5289508 (LD, CC) | operated by the council role | `zeocouncil@matormini` | n/a | deploy owner (installed via operator pastes) | VERIFIED (LD, CC) |
| zeoreviewer (seat) | role + seat | codex, `-L zeo2`; no repo, no merger prefix (MI, TM, CC, MC) | reviews ordinary PRs | role `reviewer`; keep id | n/a (role) | none | VERIFIED (MI, CC, MC) |
| zeo-ledger (seat) | role + seat | claude, `-L zeo2`; merger owner (CR C10); council seat on zeomerger, zeorecorder (CC) | carries records; owns zeomerger; maintains zeomerger, zeorecorder | role `records carrier`; `zeomerger-maintainer`, `zeomerger-operator`, `zeorecorder-maintainer` | YES | none | VERIFIED (CC, CR) |
| zeomerger (repo + daemon) | software + instance | repo id 1414997236; LaunchDaemon org.zeroemployee.zeo.merger (+keycheck); App 5279341 (CC, LD, MC) | owner zeo-ledger | `zeomerger`; `zeomerger@matormini` | n/a | deploy owner of the daemon | VERIFIED (CC, LD, MC) |
| zeorecorder (repo) | software | id 1412382174 (CC) | council seat zeo-ledger | `zeorecorder` | n/a | purpose UNKNOWN | VERIFIED (CC) |
| zeo-operator (repo) | software (data) | merger veto repo, veto-list.md (MC) | UNKNOWN | `zeo-operator` (keep) | n/a | maintainer | VERIFIED (MC) |
| zeoconnect (repo) | software | WEB + BROKER profiles (RD; CC 1358284135) | maintained by zeoconnect, -ui, -tools, -integrations; deployed by zeoconnect-ops | `zeoconnect` | n/a | none | VERIFIED (RD, CC) |
| zeoconnect (seat) | seat | claude, `-L zeo2` (MI, TM) | maintains zeoconnect; keeps zeo.ac DNS registry (ZAN) | `zeoconnect-maintainer`; DNS registry keeper | PARTLY (DNS operations on shared infra) | a named `zeo-dns` operator | VERIFIED (MI, ZAN) |
| zeoconnect-ops (seat) | seat | claude; deploy and incident owner (OV) | operates and deploys zeoconnect@production | `zeoconnect-operator`; deployment owner | NO (operations only) | none | VERIFIED (OV, CR C9) |
| zeoconnect-ui / -tools / -integrations | seats | codex; UI, tools front door, typed failures (INV, BKL) | maintain zeoconnect components | `zeoconnect-maintainer` (component each) | NO | none | SEAT-REPORTED |
| connect.zeo.ac | instance | WEB on zeoconnect-production-01, 167.233.92.24 (ZAN, ZP1); 0.1.7 | operated by zeoconnect-ops | `zeoconnect-web@production` | n/a | none | VERIFIED (ZAN, ZP1) |
| broker.connect.zeo.ac | instance | BROKER at tailnet 100.108.42.74 (ZAN) | operated by zeoconnect-ops | `zeoconnect-broker@production` | n/a | host binding UNKNOWN | VERIFIED (ZAN) address |
| ac.zeo.zeoconnect.web-consumer, web-release-build | instance (CD jobs) | LaunchAgents on matormini (LA) | operated by zeoconnect-ops | `zeoconnect-cd@matormini` | n/a | none | VERIFIED (LA) name |
| zeoconnect-production | external (Google Cloud project) | OAuth client project | owned by the operator's account | keep | n/a | n/a | SEAT-REPORTED |
| zeointegrations | software + seat | repo id 1423297660; codex seat (CC, MI) | seat maintains it | `zeointegrations`; `zeointegrations-maintainer` | NO | none | VERIFIED (CC, MI) |
| zeocore | software + seat | repo id 1337139177; claude seat, default socket (CC, MI, TM) | maintains; releases to PyPI; tag by operator | `zeocore`; `zeocore-maintainer`; `zeocore@pypi` | NO | none (release tag is operator-only) | VERIFIED (CC, MI, TM) |
| zeocreator / dt-creator | software + seat | one repo id 1357757063, two names (CC) | seat zeocreator maintains | `zeocreator` (alias `dt-creator`); `zeocreator-maintainer` | NO | none | VERIFIED (CC, INV) |
| zeoapp | software + seat | repo id 1376428358; codex seat (CC, MI) | maintains; installed as Zeo.app on rodimac | `zeoapp`; `zeoapp-maintainer`; `zeoapp@rodimac` | NO | deploy owner of the iMac install | VERIFIED (CC, MI); install SEAT-REPORTED |
| ducktyper / dt-animationstudio | software | one repo id 1159694060, two names; visuals id 1386413285 (CC) | seat ducktyper maintains | `ducktyper` engine (alias `dt-animationstudio`; current name UNKNOWN) | n/a | none | VERIFIED (CC) |
| ducktyper (seat) | seat | MI claude; pane shows a GPT footer (INV) | maintains the engine, dt-ffmpeg, dt-video, dt-animationstudio-assets | `ducktyper-maintainer` | NO | council `.seats` missing for three repos | VERIFIED (MI, INV) |
| ducktyper-ops | seat | claude; story consumer (BKL) | operates DuckTyper stories | `ducktyper-operator` | NO | none | SEAT-REPORTED |
| dt-proofreader | software + seat | repo id 1421258565; codex seat (CC, MI) | maintains; operates the read-aloud gate | `dt-proofreader`; `dt-proofreader-maintainer`, `dt-proofreader-operator` | YES | none | VERIFIED (CC, MI) |
| zbs | seat | claude, `-L zeo2` (MI, TM) | maintains dt-broadcastingstudio; operates classes and studio; deploys studio | `dt-broadcastingstudio-maintainer`, `dt-broadcastingstudio-operator` (classes), studio deployment owner | YES | none | VERIFIED (MI, TM) |
| dt-broadcastingstudio / zeobroadcastingstudio (+ -assets) | software | ids 1375044344, 1402186799, two names each (CC) | seat zbs | `dt-broadcastingstudio` (alias `zeobroadcastingstudio`) | n/a | current name conflict | VERIFIED (CC, INV) |
| zbs-studio (session) + broadcastingstudio.zeo.ac | instance | studio process, `-L zeo2`; DNS to matormini (TM, ZAN) | operated and deployed by zbs | `dt-broadcastingstudio@production` (host matormini) | n/a | none | VERIFIED (TM, ZAN) |
| zbs-recwatch | session | idle shell (TM, INV) | UNKNOWN | auxiliary session of zbs | n/a | purpose | VERIFIED (TM) |
| profrod | seat | claude; session profrod-site on default socket (MI, TM, INV) | maintains profrod-site, sovereign-agent | `profrod-site-maintainer` (product owner) | NO | profrod.ai deploy owner | VERIFIED (MI, TM) |
| profrod-ops | seat | claude; principal B; writing gate; labs data (BKL, OV) | operates profrod.ai content and gates | `profrod-operator`, `principal` | NO (but owns labs data) | none | SEAT-REPORTED |
| profrod-book, profrod-profiles | config keys | council `.seats` keys, no seat (CC, ZS) | none | retire or map by ruling | n/a | n/a | VERIFIED (CC, ZS) |
| ai.profrod.discovery-v1 | instance (job) | LaunchAgent on matormini (LA) | UNKNOWN | `profrod-discovery@matormini` | n/a | owner, purpose | VERIFIED (LA) name |
| rasa | seat | codex; session rasa-community (MI, TM, INV) | rasa.community content | `rasa-community-maintainer` (content) | UNKNOWN | rasa.community deploy owner | VERIFIED (MI, TM) |
| rasa-ops | seat | claude (MI); masterclass (BKL) | operates the masterclass pack | `rasa-masterclass-operator` (by mission) | NO | none | VERIFIED (MI); SEAT-REPORTED |
| rasa-bench | seat | codex; session rasa-community-benchmarks (MI, INV) | maintains the AX benchmark | `rasa-community-benchmarks-maintainer` | NO | repo not in council config | VERIFIED (MI, INV) |
| zeroemployee | seat | codex; session zeo-site (MI, INV) | maintains zeo-site, dt-publication-platform; brand docs | `zeo-site-maintainer`, `dt-publication-platform-maintainer` | NO | zeroemployee.org deploy owner | VERIFIED (MI, INV) |
| zeo-site / zeroemployee-site | software | one repo id 1312759138 (CC) | seat zeroemployee | `zeo-site` (alias `zeroemployee-site`) | n/a | none | VERIFIED (CC) |
| zeroemployee-brand, profrod-brand, zeroemployeeorg/brand | software (docs) | merger packet only (MC); brand id 1167540504 (INV) | zeroemployee, profrod | UNKNOWN which is canonical | n/a | council `.seats` entry | VERIFIED (MC) / SEAT-REPORTED |
| org-zeroemployeeorg, org-ducktyper-ai, org-profrodai, org-rasahq | software (records) | records repos (CC) | carried by zeo-ledger | keep | n/a | none | VERIFIED (CC) |
| codex | config key | council `.seats` key on ducktyper repos, not a seat (CC, ZS) | none | retire by ruling | n/a | n/a | VERIFIED (CC, ZS) |
| records/, principal/ | branch prefixes | PR heads that are not seats (INV) | records carry; historical principal | keep as non-seat prefixes | n/a | stale archived PRs | VERIFIED (INV) |
| spar-A1, spar-A2, spar-B, spar-C | sessions (role sparring) | cited in mail; not zmsg seats; no tmux here (OV, ZS, TM) | review for principals | role `sparring`; sessions keep ids | n/a | host and session records | VERIFIED (OV, ZS, TM) |
| matorclawson | identity (GitHub user) | author of all seat PRs; fork owner (INV, MC) | used by every seat | keep; per-seat identity pending | n/a | no per-seat GitHub identity | VERIFIED (INV, MC) |
| rodbot | identity (Mac user) | UID 501 on matormini; runs all local seats (whoami; RH) | n/a | keep | n/a | seat isolation | VERIFIED |

---

# 4. Instances: `<product>@<environment>`

Host and instance id are recorded separately, as the decision requires. "Running" means a running process or service was evidenced; plist presence alone is not proof that a job is loaded.

| Proposed instance | Host | Instance id evidence | Running? | Operator | Deployment owner | Label |
|---|---|---|---|---|---|---|
| `zeoconnect-web@production` | zeoconnect-production-01 (Hetzner CAX11, 167.233.92.24) | DNS record 26382611… (ZAN); Hetzner server id UNKNOWN | yes, 0.1.7 at 17:49:54Z (OV); healthz checked by the Architect ~19:40Z | zeoconnect-ops | zeoconnect-ops (via the CD consumer) | VERIFIED (ZAN, ZP1); version SEAT-REPORTED here |
| `zeoconnect-broker@production` | UNKNOWN (tailnet 100.108.42.74; design: same Hetzner host) | DNS record bdd82a4b… (ZAN) | UNKNOWN | zeoconnect-ops | zeoconnect-ops | VERIFIED (ZAN) address; UNKNOWN host |
| `zeoconnect-cd@matormini` | matormini | `ac.zeo.zeoconnect.web-consumer`, `ac.zeo.zeoconnect.web-release-build` (LA) | it deployed 0.1.7 (OV); loaded state not probed | zeoconnect-ops | UNKNOWN (installed by an operator page line) | VERIFIED (LA) name |
| `zeomessenger@production` (today) | matormini | `ac.zeo.messenger.zmsgd` (LA); messenger.zeo.ac record cf59fd6f… (ZAN) | mail flows today (RH A4, SEAT-REPORTED) | **none named** | UNKNOWN | VERIFIED (LA, ZAN) |
| `zeomessenger@production` (after cutover) | zeo-internal-production-01 (2.31.38.53) | none yet | no: nothing installed (RH A4) | **none named** | zeomessenger (CR C1) | VERIFIED (RH, CR) |
| `zeomessenger-waker@matormini` | matormini | `ac.zeo.messenger.codex-wake` (LA) | UNKNOWN | zeomessenger with zeo-rt-seats (CR C11) | UNKNOWN | VERIFIED (LA) name |
| `zeomessenger-backup@matormini` | matormini | `ac.zeo.messenger.backup` (LA) | UNKNOWN | UNKNOWN | UNKNOWN | VERIFIED (LA) name |
| `zeoruntime@matormini-local` | matormini | `org.zeroemployee.zeo`, `.operating`, `.canary`, `.canary2`, `.principal.succession.20260915` (LA); survey.db (RH) | UNKNOWN per job | UNKNOWN | UNKNOWN | VERIFIED (LA, RH) names |
| `zeoruntime@production` (runtime.zeo.ac) | zeo-internal-production-01 | none yet | no (RH B5) | **none named** | zeo-rt (release); zeo-rt-seats, zeo-rt-ledger (build) | VERIFIED (RH) |
| `zeo-ci@matormini` (legacy) | matormini | seven `org.zeroemployee.zeo.ci.*` jobs dated 2026-09-19 to 09-23 (LA) | UNKNOWN | UNKNOWN | UNKNOWN | VERIFIED (LA) names |
| UNKNOWN (`org.zeroemployee.zeo.operator`) | matormini | LaunchDaemon (LD) | UNKNOWN | UNKNOWN | UNKNOWN | VERIFIED (LD) name |
| `zeocouncil@matormini` | matormini | `ac.zeo.zeocouncil` + `.keycheck` (LD); 127.0.0.1:7745; App 5289508 (CC) | UNKNOWN (not probed) | council reviewer role (zeocouncil) | UNKNOWN | VERIFIED (LD, CC) |
| `zeomerger@matormini` | matormini | `org.zeroemployee.zeo.merger` + `.keycheck` (LD); App 5279341 (MC) | UNKNOWN (not probed) | zeo-ledger (CR C10) | UNKNOWN | VERIFIED (LD, MC, CR) |
| `zeoarchitect@matormini` | matormini | `ac.zeo.zeoarchitect.observer`, `.survey` (LA) | UNKNOWN | UNKNOWN | UNKNOWN | VERIFIED (LA) names |
| `dt-broadcastingstudio@production` | matormini, tmux `-L zeo2` session `zbs-studio` | port 4397 (swap script name); broadcastingstudio.zeo.ac record 06442515… (ZAN) | yes, running process at 19:22Z (INV) | zbs | zbs | VERIFIED (TM, INV, ZAN); port SEAT-REPORTED |
| `pomar@eng-uk` | eng-uk-0006 | none recorded | UNKNOWN | pomar | UNKNOWN | SEAT-REPORTED |
| `profrod-discovery@matormini` | matormini | `ai.profrod.discovery-v1` (LA) | UNKNOWN | UNKNOWN | UNKNOWN | VERIFIED (LA) name |
| `zeoapp@rodimac` (Zeo.app) | rodimac | none recorded | UNKNOWN | the operator uses it | UNKNOWN | SEAT-REPORTED (RH A2) |
| `zeofetch@production` | UNKNOWN (session on matormini) | none | no: first run not started (CR C6) | zeofetch | UNKNOWN | SEAT-REPORTED |
| `dt-library@production` | UNKNOWN | intake.sqlite3 default path (RD) | UNKNOWN | dt-library | UNKNOWN | VERIFIED (RD) path |
| `dt-newsroom@production` | UNKNOWN | none | UNKNOWN (README says continuously deployed; no evidence) | zeonewsroom | UNKNOWN | UNKNOWN |
| `profrod-site@production` (profrod.ai) | UNKNOWN | none read | UNKNOWN | profrod-ops (content) | UNKNOWN | UNKNOWN |
| `zeo-site@production` (zeroemployee.org) | UNKNOWN | none read | UNKNOWN | zeroemployee | UNKNOWN | UNKNOWN |
| rasa.community site | UNKNOWN | none read | UNKNOWN | rasa | UNKNOWN | UNKNOWN |
| `zeocore@pypi` | PyPI | none read | releases exist per the seat | zeocore | operator tags (RULING-471) | SEAT-REPORTED |
| External: HubSpot portal 6711345 (rasahq), list 7378 | HubSpot | connection con_d4f97822 (OV) | live connection | zeoconnect (connection), zeonewsroom (use) | n/a | SEAT-REPORTED here |

---

# 5. Gaps

## 5.1 Responsibilities with no owner

1. **No operator for the live mail service** `zeomessenger@production` on matormini: zmsgd, the store disk, the waker and the backup job. zeomessenger maintains and will deploy; nobody is named to run it.
2. **Two owners named for wake delivery.** CR C11: zeomessenger with zeo-rt-seats. OV section 1: "The runtime owns the fix."
3. **No operator for `zeoruntime@production`** after deploy. SOW708 names builders and a release owner only (RH B2).
4. **No operator or deploy owner for the matormini runtime install** (`org.zeroemployee.zeo.*` LaunchAgents, `survey.db`).
5. **Seven legacy CI jobs** (`org.zeroemployee.zeo.ci.*`, dated 2026-09-19 to 09-23) have no owner. CI is meant to run on ENG-UK in pomar now. Whether they still run is UNKNOWN.
6. **Unexplained launchd jobs with no owner:** `org.zeroemployee.zeo.operator` (daemon), `zeo.operating`, `zeo.canary`, `zeo.canary2`, `zeo.principal.succession.20260915`, `ac.zeo.zeoarchitect.observer`, `ac.zeo.zeoarchitect.survey`, `ai.profrod.discovery-v1`.
7. **No deployment owner for the two review daemons** (`zeocouncil@matormini`, `zeomerger@matormini`). They were installed through operator pastes. zeo-ledger owns the merger's operation (CR C10), not its installation.
8. **No custody owner for consented data stores:** the zeofetch RAW root and the dt-library store (path, host, backup).
9. **zeofetch and dt-library run from development checkouts.** No release or deployment owner.
10. **No deploy owner for `pomar@eng-uk`**, and no working admin route (zeo-rt: ENG-UK name fails DNS).
11. **No named deploy owner for the public sites:** profrod.ai, zeroemployee.org, rasa.community. profrod's "independently accepted by Ops" names no seat.
12. **The zeo.ac DNS zone** is administered by the zeoconnect maintainer seat with a Cloudflare profile signed in with the operator's account. No DNS operator role is named.
13. **No deployment owner for Zeo.app on the iMac.** Its hard-coded messenger address must change before cutover (RH A2).
14. **Repos without a council seat:** dt-ffmpeg, dt-video, dt-animationstudio-assets, sovereign-agent-resources, zeroemployee-brand, profrod-brand; RasaHQ repos and rasa-community-benchmarks are outside council and merger config.
15. **Sparring sessions** have no registered host, session or seat record.
16. **The pomar runtime contradiction** (MI: claude; PCC1: Codex owns the stream) has no owner to resolve it.

## 5.2 Names used for two or more different things

| Name | Meanings found |
|---|---|
| Runtime | zeoruntime software; the zeo-rt seat ("Runtime must qualify", "Runtime mint"); the planned runtime.zeo.ac service; the messenger store's `zeo` relay ("Runtime's writer") |
| zeonewsroom | the seat; the former name of the dt-newsroom repo; the SOW stream ZEONEWSROOM; the README product "ZEO Newsroom"; the newsletter pipeline |
| pomar | the software; the seat; the ENG-UK installation; each job environment |
| architect / zeoarchitect | role seat; software; dev seat. The memory index calls them "two instances" |
| instance | zmsg `instance_id` (a seat) versus the decision's running deployment |
| operator | Operator Rod; the mail seat `operator` (recorded as runtime claude); LaunchDaemon `org.zeroemployee.zeo.operator`; repo `zeo-operator`; Cloudflare profile `zeoconnect-operator`; the new `<product>-operator` role suffix; "Ops" |
| ledger | zeo-ledger (records seat); zeo-rt-ledger (SOW mint ledger); "one SQLite ledger" (memory); dt-library IntakeLedger; zeonewsroom's issue ledger; the ZEO-LEDGER channel |
| integrations | zeointegrations (repo and seat) versus zeoconnect-integrations (seat) |
| council | zeocouncil seat and role; zeocouncil software; the serve daemon; "elders" in zmsg help; `zeo-council` in paths |
| principal | stream principals (zeonewsroom, profrod-ops, zeo-rt); the historical `principal/` PR prefix; mailbox `principal.lock`; `zeo.principal.succession` job |
| zero-employee / zeroemployee | zeoruntime's former repo name; the org records project dir; the zeroemployee seat; the zeroemployeeorg GitHub org; the organisation |
| ducktyper | the engine repo (also dt-animationstudio); the seat; the DuckTyper brand layer; the ducktyper-ai GitHub org |
| zbs repo | memory says `zeobroadcastingstudio`; GitHub search returns `dt-broadcastingstudio` |
| zeocreator / dt-creator | one repo, two names |
| profrod | the seat; the `profrod-site` session and repo; the `profrodai` GitHub org; profrod.ai |
| zeoconnect | the maintainer seat; the product; the Google Cloud project `zeoconnect-production`; the host `zeoconnect-production-01` |
| matormini | Mac-mini.local; mac-mini.tail29b7b0.ts.net; "the operations host"; and it resembles the GitHub user `matorclawson` |
| brand repo | `rodriveracom/zeroemployee-brand` versus `zeroemployeeorg/brand` |
| zeoconnect SOW stream | seat `zeoconnect` files `zeoconnect-seat-SOW-17` |
| SOW stream ids differing from seats | rasa → `daily-content`; rasa-ops → `software-factories-masterclass`; rasa-bench → `voice-agent-ax`; ducktyper → `cast-lateral-motion`; ducktyper-ops → `ducktyper-ops-SOW-1` issued as `zeo-rt-SOW-716` |

## 5.3 Seats whose tmux session name differs from the seat name

| Seat | Session | Socket | Evidence |
|---|---|---|---|
| rasa | rasa-community | `-L zeo2` | VERIFIED (TM); match INFERRED from pane cwd (INV) |
| rasa-bench | rasa-community-benchmarks | `-L zeo2` | VERIFIED (TM); match INFERRED (INV) |
| profrod | profrod-site | default | VERIFIED (TM); match INFERRED from pane title (INV) |
| zeroemployee | zeo-site | `-L zeo2` | VERIFIED (TM); match INFERRED from pane cwd (INV) |
| operator, pomar, pomar-cc | none on matormini | n/a | VERIFIED (TM); doctor nodes rodimac, eng-uk-0006 (INV) |
| (zbs) | zbs-studio (an instance), zbs-recwatch (a shell) | `-L zeo2` | VERIFIED (TM) |

Also: architect, zeocore and profrod-site run on the default socket; all other seat sessions run on `-L zeo2`. VERIFIED (TM).

---

# 6. Alias plan

**Principle.** No id that routes anything changes. New canonical names are added as alias records in the typed registry (owner zeo-rt-seats, per the decision). Mail routing gains aliases only through zeomessenger, deliberately and reviewed. Nothing below removes or renames a mail address, branch prefix, SOW id, config key, session, DNS name or launchd label.

## 6.1 Ids that must stay stable

| Kind | Ids | Source |
|---|---|---|
| Mail addresses (seat ids) | all 38 from `zmsg seats`: architect, dt-library, dt-proofreader, ducktyper-ops, ducktyper, operator, pomar-cc, pomar-guest, pomar, profrod-ops, profrod, rasa-bench, rasa-ops, rasa, zbs, zeo-ledger, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeo-rt-seats, zeo-rt, zeoapp, zeoarchitect, zeoconnect-integrations, zeoconnect-ops, zeoconnect-tools, zeoconnect-ui, zeoconnect, zeocore, zeocouncil, zeocreator, zeofetch, zeointegrations, zeomessenger, zeonewsroom, zeoreviewer, zeroemployee | VERIFIED (ZS) |
| Branch prefixes | the 35 seat prefixes in the merger packet plus `architect/`; the non-seat prefixes `records/` and `principal/` | VERIFIED (MC, INV) |
| Council seat keys | every key in `.seats`, including the non-seat keys `codex`, `profrod-book`, `profrod-profiles` (changing them is a reviewed config change, not an alias) | VERIFIED (CC) |
| Repo names and ids | both names of each renamed repo, keyed on the repo id (ducktyper/dt-animationstudio, ducktyper-visuals/dt-animationstudio-visuals, dt-broadcastingstudio/zeobroadcastingstudio and -assets, dt-newsroom/zeonewsroom, zeo-site/zeroemployee-site, zeoruntime/zero-employee, zeocreator/dt-creator) | VERIFIED (CC) |
| SOW ids | every issued id as written, including stream ids that differ from the seat (ZEONEWSROOM-SOW-56, ZEO-RT-SOW-7xx, POMAR-CC-SOW-37, zeoconnect-seat-SOW-17, daily-content-SOW-01, software-factories-masterclass-SOW-01, voice-agent-ax-SOW-02, cast-lateral-motion-SOW-85, ZEOCOUNCIL-SOW-001, ZEO-LEDGER-SOW-2) | SEAT-REPORTED (BKL, INV) |
| Sessions | tmux names as they are (rasa-community, rasa-community-benchmarks, profrod-site, zeo-site, zbs-studio, zbs-recwatch) | VERIFIED (TM) |
| Instances | launchd labels; DNS names connect.zeo.ac, broker.connect.zeo.ac, messenger.zeo.ac, broadcastingstudio.zeo.ac, runtime.zeo.ac (planned); paths such as `/Volumes/ZeoWork/zeo-mailbox/org` and `/private/var/db/zeo-council/` | VERIFIED (LA, LD, ZAN, RH) |
| Identities | GitHub user matorclawson; App ids 5289508 (council) and 5279341 (merger); approver user 341600801; merger user 341177313; Mac users rodbot, _zs-zeocouncil, _zs-zeomerger | VERIFIED (CC, MC) |
| Verdict ids | `zc-…` council verdict ids | SEAT-REPORTED |

## 6.2 Proposed alias records (registry only; routing unchanged)

| Stable id | Entity | Proposed role or canonical aliases |
|---|---|---|
| operator | human | `Operator Rod` (human=true) |
| architect | seat | role `architect` |
| zeocouncil | seat | role `council reviewer`; `zeocouncil-maintainer` |
| zeoreviewer | seat | role `reviewer` (ordinary PRs) |
| zeo-ledger | seat | role `records carrier`; `zeomerger-maintainer`; `zeomerger-operator`; `zeorecorder-maintainer` |
| zeofetch | seat | `zeofetch-maintainer`; `zeofetch-operator` |
| dt-library | seat | `dt-library-maintainer`; `dt-library-operator` |
| zeonewsroom | seat | `dt-newsroom-maintainer`; `zeonewsroom-operator` (or `rasa-newsletter-operator`, by ruling); `principal` (A) |
| pomar | seat | `pomar-maintainer` (lead); `pomar-operator` |
| pomar-cc | seat | `pomar-maintainer` (alias `pomar-claude-adapter-maintainer`) |
| pomar-guest | seat | `pomar-maintainer` (alias `pomar-ci-guest-maintainer`) |
| zeo-rt | seat | `zeoruntime-maintainer`; `zeoruntime-operator` (SOW issuing, admission); deployment owner `zeoruntime@production`; `principal` (C) |
| zeo-rt-seats | seat | `zeoruntime-maintainer` (session registry, API, SDK); registry owner |
| zeo-rt-ledger | seat | `zeoruntime-maintainer` (SOW ledger, store) |
| zeo-rt-pr | seat | `zeoruntime-maintainer` (pr lint/open) |
| zeo-rt-review | seat | `zeoruntime-maintainer` (review tooling) |
| zeo-rt-sched | seat | `zeoruntime-maintainer` (scheduler) |
| zeomessenger | seat | `zeomessenger-maintainer`; deployment owner `zeomessenger@production` |
| zeoarchitect | seat | `zeoarchitect-maintainer` |
| zeoconnect | seat | `zeoconnect-maintainer` (lead); zeo.ac DNS registry keeper (until a DNS role is assigned) |
| zeoconnect-ops | seat | `zeoconnect-operator`; deployment owner `zeoconnect-web@production`, `zeoconnect-broker@production` |
| zeoconnect-ui, zeoconnect-tools, zeoconnect-integrations | seats | `zeoconnect-maintainer` (UI, tools, integrations components) |
| zeointegrations | seat | `zeointegrations-maintainer` |
| zeocore | seat | `zeocore-maintainer` |
| zeocreator | seat | `zeocreator-maintainer` |
| zeoapp | seat | `zeoapp-maintainer` |
| ducktyper | seat | `ducktyper-maintainer` |
| ducktyper-ops | seat | `ducktyper-operator` |
| dt-proofreader | seat | `dt-proofreader-maintainer`; `dt-proofreader-operator` |
| zbs | seat | `dt-broadcastingstudio-maintainer`; `dt-broadcastingstudio-operator`; deployment owner `dt-broadcastingstudio@production` |
| profrod | seat | `profrod-site-maintainer` |
| profrod-ops | seat | `profrod-operator`; `principal` (B) |
| rasa | seat | `rasa-community-maintainer` (content) |
| rasa-ops | seat | `rasa-masterclass-operator` (by mission) |
| rasa-bench | seat | `rasa-community-benchmarks-maintainer` |
| zeroemployee | seat | `zeo-site-maintainer`; `dt-publication-platform-maintainer` |
| rasa-community, rasa-community-benchmarks, profrod-site, zeo-site | sessions | session bindings of seats rasa, rasa-bench, profrod, zeroemployee |
| zbs-studio | session | execution binding of instance `dt-broadcastingstudio@production` |

**Rulings this plan needs (none breaks routing):**
1. The product prefix for the newsletter operator role (`zeonewsroom-operator` or a mission name).
2. Who holds `zeomessenger-operator` and `zeoruntime-operator` for the live instances.
3. Which name is current for each renamed repo (both stay as aliases either way).
4. Whether to retire the council keys `codex`, `profrod-book`, `profrod-profiles`, through a reviewed config change.
5. Whether mail gains role aliases such as `zeofetch-operator` routing to seat `zeofetch` (zeomessenger, reviewed).
