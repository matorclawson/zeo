---
ruling: 463
legacy_name: R-32
genre: ruling
title: "Every stream runs under zeo, from one kit; streams start in waves sized to the operator's approvals; Pomar gets a dedicated venue"
authority: operator        # the operator chose the streams and the Pomar host (2026-09-23); the elders wrote the terms
scope: org
binds: [all-streams, master]
status: ACTIVE
supersedes: "nothing in full. Narrows R-20 for one named machine (R-32d). Adds one bounded exception to the Go-only rule (R-32e)."
requested_by: "operator 2026-09-23: 'can we launch more projects under zeo? or just naked claude? … Also we have the concept for pomar such that we can get rid of woodpecker and have our own micro vms … That one urgently needs development.'"
created: 2026-09-23
updated: 2026-09-23
landing_commit: self
conformance: "no org work is done by a naked session; every live stream has a charter SOW, a records/<stream> branch and a zclaude launch line; the count of streams awaiting an operator approval never exceeds the R-32c limit; Pomar's venue ledger shows every VM it created torn down with its data"
source_text: R-32
source: "org-zeroemployeeorg#729 comment 5801129067"
source_posted_by: rodriveracom
source_posted_at: 2026-09-23T19:05:27Z
source_sha256: 73a4c67ceca416df7be15aa33d50b35e5db902a7500911af6db6e86f68534436
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

# Every stream runs under zeo

## The fork

The operator wants more projects worked on at once: POMAR, ZEO-LEDGER, profrod-site, zeobroadcastingstudio, rasa-community, rasa-community-resources, zeoconnect and zeocore, on top of ZEO-RT and DuckTyper. He asked whether they should run "under zeo" or as plain ("naked") Claude sessions.

A naked session is a Claude Code session started by hand in a checkout, with no charter, no records branch and none of the org's rules loaded. It is the pattern this org has paid for most:

- records written wherever the session happened to be, which R-30 exists to undo;
- temp files on the internal disk;
- a borrowed GitHub identity;
- no stated goal to grade against.

The zeobroadcastingstudio session running today is one.

There is also a real limit that no launcher fixes. **Every code stream turns into PRs, and every PR needs the operator's approval and a CI run.** On 2026-09-23 the CI stopped four times, and the fixes are not live yet. Starting eight streams at once would pile PRs on the one pair of hands that approves them, and on the one CI that is still being repaired.

## The ruling

**R-32a: no naked sessions for org work.** Every Claude session that changes a repo, files a record or acts on org infrastructure runs as a named stream, "under zeo". That means five things, and a session missing any of them is not a stream:

1. **A charter.** The stream's first SOW (`<PREFIX>-SOW-01`), written by the elders or the operator and delivered as a file. It names the goal, the one `work_repo`, the host, and the definition of done.
2. **A launch through the host's `zclaude`.** This sets TMPDIR and the Claude temp directory off the internal disk, uses the seat's own GitHub config, and refuses a second session for the same stream.
3. **Its own checkouts.** One for the work, one for the records, on the host's work volume, used by no other actor.
4. **Records in canonical form on `records/<stream>`** (R-30), under `projects/<project>/sow/<stream>/`.
5. **The standard boot prompt** (`zeo-stream-boot-template`, current version), filled in for the stream.

A naked session already running is converted, not killed: it writes a handover file, the operator stops it, and the stream is relaunched under zeo. Its new charter takes the handover in as evidence. Questions asked in a plain chat, with no repo or infrastructure touched, are not org work, and this ruling does not reach them.

**R-32b: the records home.**

- **Projects of the zero-employee org** (pomar, zeobroadcastingstudio, zeoconnect, zeocore, zero-employee) record in `rodriveracom/org-zeroemployeeorg`, exactly as R-30 says.
- **Projects owned by another org** (profrod-site; rasa-community and rasa-community-resources, whose owner is UNKNOWN) do not start until their records home is ruled. Each one's first act is a read-only recon that names the candidate home: the owning org's record repo if it has the canonical schema, otherwise a `projects/<project>/` directory in the zeo org repo. That recon is filed as a ruling request. The elders rule, and the integrator for that home is named in the same ruling.
- **Stream numbering.** A stream's charter holds `SOW-01`, so the stream's own records start at `SOW-02`. ZEO-LEDGER lands charters, as R-30's table says. A stream whose charter has not landed yet cites it by file name and sha256.

**R-32c: streams start in waves, limited by approvals.**

The limit that matters is the operator's approvals, not machines or sessions. So:

1. **At most three streams may be waiting on an operator approval at any moment,** counting ZEO-RT, DuckTyper and ZEO-LEDGER's daily PR. Approvals here are a PR, a re-pin, a credential or a ruling request. A stream that would become the fourth files its request, reports `HELD` on approval capacity, and continues with work that doesn't need one.
2. **Wave 1, now:**
   - ZEO-LEDGER (boot v4). Every new stream's records depend on its integration.
   - POMAR, on its dedicated machine (R-32d). It sends no PRs to the zeo CI, and its first acts need no approvals.
   - Converting zeobroadcastingstudio (R-32a).
3. **Wave 2 opens only when both of these hold:**
   - re-pin 2 is live, so the runtime supervises and deploys itself (R-31);
   - 48 hours have passed with no CI outage whose recovery waited on an operator command.

   Wave 2 is zeocore and zeoconnect. Each starts with one read-only recon SOW. No PR goes to the zeo CI before the elders review that recon.
4. **Wave 3,** after the wave-2 streams have each merged one PR with no operator intervention beyond the approval: profrod-site, rasa-community and rasa-community-resources, once R-32b has ruled their records homes.
5. **A wave never skips its gate because a project is urgent.** Urgency changes the order of the queue. It does not change the CI's capacity or the operator's attention.

**R-32d: Pomar gets a dedicated venue: the MacBook Pro (M4 Max, 48 GB).**

R-20 forbids agent sessions from provisioning VMs or containers on the *shared workstation*. Pomar's whole job is to create and destroy micro-VMs, so it cannot work under R-20 on matormini, and it should not: matormini already runs CI, agents and inference. The operator has designated the MacBook Pro as Pomar's machine. On that machine only, within these bounds, the POMAR stream may create, run and destroy VMs:

1. **Scope.** Apple Containerization VMs and Apple `container` CLI objects, created by Pomar's own code or its tests. No Docker, no Colima, no other hypervisor.
2. **Placement.** All VM, image and attempt data lives under one Pomar data root on the MacBook Pro (`~/zeo/pomar-data`). Heavy work is refused while that disk is above 85% full.
3. **Ledger and teardown.** Every VM, image and volume the stream creates is written to Pomar's cleanup ledger before it is created. It is torn down *with its data* when its experiment ends. Removing objects that the ledger shows the stream created, inside the data root, is the stream's own act, not an operator deletion; this is the lesson of R-20's 20 GB leftover. Anything the ledger doesn't show as the stream's is not touched.
4. **No real credentials in any guest** until the enforcement half of G3 has passed (design review r3 §1.5). Guests get throwaway credentials against throwaway targets only.
5. **No inbound exposure.** No port is forwarded from a guest to the LAN or the internet.
6. **Nothing on matormini.** POMAR does not create, start or change anything on matormini. That includes the zeo CI, its venues and DuckTyper (R-9).

This exception moves to matormini, or to any other machine, only by a new ruling.

**R-32e: Swift, bounded.** The zeo org is Go-only (the go-only migration of 2026-09-11), and this does not change it. Pomar's thin host process is written in Swift because Apple's Containerization is a Swift library, and nothing else. Everything outside that host process is Go: the coordinator, the CLI, the broker and the tools. No Python anywhere.

**R-32f: Pomar and Woodpecker.** Pomar's first job class is **CI**, not agent actors, because that is where the operator's urgency is. The design review r3 and its addendum stay the anchor. Its gates are applied first to the CI job class and later to actors, in the order set out in the Pomar charter (`POMAR-SOW-01`). Pomar replaces Woodpecker one repo at a time:

1. **Shadow.** Pomar runs the same jobs as Woodpecker, and its verdicts are compared, not posted.
2. **Cutover.** The operator decides each repo's cutover.
3. **Retirement.** A repo's Woodpecker pipeline is retired only after that repo has run on Pomar through a full week without an operator-waited outage.

Pomar's integration with the controller is a ZEO-RT SOW in `zero-employee`, since one SOW has one `work_repo`. It is a cross-stream contract; POMAR does not write it.

## Why

- **A launcher is cheap, and a lost record is expensive.** Everything R-30 and R-31 fixed was caused by work done outside a stream's rules. Running every stream the same way is what lets the org survive losing a machine, a session or the operator's attention.
- **The operator's approvals are the org's real limit.** Sizing waves to that, and not to what matormini can hold, keeps PRs from queueing behind a CI that is still being repaired. It is the same reasoning as R-31: the org stops wherever a human step piles up.
- **Pomar needs a place where making VMs is allowed.** A spare machine given the job is safer than an exception on the shared one.

## What this does not rule

- The records home for profrod-site and the rasa projects (R-32b routes them to a ruling).
- Whether the MacBook Pro or matormini becomes Pomar's production host. That is decided at cutover, and the gates re-run on the production host if it differs from the prototype host.
- Any change to R-20 on matormini.

## Execution order

1. The operator adopts this ruling and delivers it to ZEO-LEDGER for landing.
2. **Wave 1:**
   - launch ZEO-LEDGER (boot v4);
   - set up the MacBook Pro and launch POMAR (Pomar boot v1);
   - send the handover message to the zeobroadcastingstudio session, then relaunch it under zeo from the template.
3. **Wave 2,** when its gate holds: zeocore and zeoconnect, recon first.
4. **Wave 3:** profrod-site, rasa-community and rasa-community-resources, after R-32b's rulings.