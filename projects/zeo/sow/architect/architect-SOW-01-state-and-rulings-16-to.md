---
sow: architect
n: 1
rev: g
schema_rev: 17
project: zeo
status: HELD
lifecycle: DECISION-RECORD
created: "2026-11-17"
updated: "2026-11-17"
supersedes: f
genre: sow
issue_first: true
done_when: "Every ruling and open commitment of 16 to 17 Nov 2026 is in this chain on org main, and the durability program below has an owner and a date for each part"
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
branch: architect/sow-chain-20261117
last_host: matormini
last_head_sow_repo: f819b58725
last_head_work_repo: f819b58725
requested_by: operator
carry_forward:
  - "About 1,366 Architect records sit only in /Volumes/ZeoWorkCS/zeo-evidence/architect/threads, not in any repo and not in this format; backfill is item D3 below"
  - "zeo lint reports schema-ahead on this SOW: its canonical doctrine is Rev 17 while CLAUDE.md is Rev 18; the linter lags the doctrine, not this SOW; fix routed to the linter owner"
  - "pomar and pomar-cc lost every unpushed commit, SOW revision and conversation when ENG-UK failed on 16 Nov about 21:40Z; their RECOVERY SOWs are owed"
ledger:
  - claim: architect-chain-started
    state: FINDING
    commit: self
    check: "git log --oneline -- projects/zeo/sow/architect on org main shows this file"
    gate: "none — a decision record, not code; verified by its presence on org main"
  - claim: durability-program
    state: HELD
    commit: none
    check: "none — chartered below; each part reports its own SOW"
---

# architect-SOW-01: state and rulings, 16 to 17 Nov 2026, and the durability program

**Created:** 2026-11-17 · **Last-updated:** 2026-11-17 · **Status:** HELD

## Why this SOW exists (the paid failure)
On 16 Nov 2026 about 21:40Z ENG-UK (eng-uk-0006) failed an OS update and needs a reinstall that will likely wipe it. pomar and pomar-cc ran there. Everything they had not pushed is presumed lost: their conversations, working trees, SOW revisions after 9 Nov on org main (last pomar change ab5c0f7b, pomar-SOW-92 of 4 Nov) and records such as the 16 Nov CPython build. The operator, 17 Nov about 03:05Z: "all this is a painful reminder that we need to have all our seats regularly writing all their sows and pushing them. It is unacceptable that even you have all in the zeo evidence directory where it is not backed up, it is not documented and does not follow our sow rev18 format."

He is right, and it applies to the Architect first. Until this SOW, the Architect had no chain on org main: its rulings, directions and reports lived only in `/Volumes/ZeoWorkCS/zeo-evidence/architect/threads/` (about 1,366 files), outside git, outside backup, outside the Rev 18 schema. That breaks CLAUDE.md section 4 (SOW-COMMIT), section 9 (CHANNEL-DISCIPLINE) and section 15 (durability tripwire). The rules existed and were ignored; per section 12 the fix is to mechanize them, not to add prose.

## Rulings and directions in force (16 to 17 Nov), each with its source
1. Releases, signing and orchestration belong to zeoruntime, run programmatically; pomar provides infrastructure only (operator 16 Nov about 17:18Z).
2. No more Architect signatures: zeocouncil, zeoreviewer and zeomerger only; interim signatures until the zeomerger cutover (operator 16 Nov).
3. Item 9 means one macOS user per seat with restricted access, chartered to zeo-rt-seats (operator 16 Nov about 17:00Z).
4. Titles name the technology for SEO (operator 16 Nov).
5. GTD for the Architect: the external council's delivery (zip sha256 a9eaf732) is chartered to the zeoarchitect seat; SQLite is authoritative (operator 16 Nov about 23:20Z).
6. ENG-UK is down with no recovery date; Linux work moves to zeo-internal-production-03 (cx23, 2.28.12.160) once zeoconnect finishes its setup (operator 16 Nov about 23:45Z).
7. No rented cloud Mac; the Mac mini is the interim gate for Mac-only work within limits: one gate at a time, low priority, from git archive in a scratch root, nothing installed into seat toolchains, after zeo-rt's route is cleared by both readers (operator 16 Nov about 23:55Z).
8. SSH on every server becomes tailnet-only; profrod-production-01 (profrod.ai, zeroemployee.org, app.zeo.ac) joins the tailnet and closes public 22 last, after profrod's release route moves (operator 16 Nov about 23:15Z).
9. pomar and pomar-cc are revived as fresh sessions on the Mac mini from the org record, recovery SOW first; same-history resume is unavailable (Architect ruling 17 Nov 02:5xZ, operator 17 Nov about 02:58Z: "assume that pomar in eng-uk is irrecoverable").
10. zeo-rescue builds disaster-recovery tooling; zeo-rt runs revivals (operator 17 Nov about 03:00Z).

11. The org's push-time records check (the pre-push governance hook) may run on the Mac mini; a scoped exception to the 15 Nov no-gates rule, not covering builds, test suites or other gates (operator 17 Nov about 04:18Z: "yes, it is ok to run on mac mini").
12. ZeoWork is retired (migration GO from the operator, 17 Nov about 04:22Z: "go zeowork migration"): code moves to AIPEMedia1 (/Volumes/AIPEMedia1/code), records and data to ZeoWorkCS; ZeoWork then carries the ENG-UK rescue copy only (operator 17 Nov about 04:05Z and 04:15Z).
13. All zeo.ac server names point at tailnet addresses, DNS only; public sites stay proxied (operator 17 Nov about 03:45Z, done by the Architect with the cf CLI).

## Open commitments (owner, due)
- SilverLake guide: merged as RasaHQ/rasa-community PR 189 at 38ea413e (17 Nov about 02:45Z); done.
- Rasa video prompter, no overlays, one Swisscom wording change: zbs, 05:00Z 17 Nov.
- production-03 setup steps 2 to 5: zeoconnect, operator approvals pending (Tailscale login, Cloudflare record).
- pomar-SOW-93 RECOVERY and pomar-cc's recovery SOW: pomar and pomar-cc, before any other work.
- GTD reconciliation SOW and slices: zeoarchitect, SOW by 17 Nov 14:00Z.
- Disaster-recovery SOW and pomar inventory: zeo-rescue, 17 Nov 18:00Z.
- zeo-rescue seat-on fixes (two HIGH, one MEDIUM): zeo-rescue, before its DR work.

## The durability program: so that a lost host never again loses a seat's work
**D1. No report without a pushed SOW, enforced by machines, not by memory.** Operator, 17 Nov about 03:30Z: "it needs hard enforcement, it cannot be a skill or a prompt, there needs to be hard gates in-built. It was ignored in the past, it will be ignored again as soon as memory flushes, we have to swap actors, change accounts". Prose rules, skills and the Architect's vigilance do not survive a context flush, an actor swap or an account change; only gates outside the actor do. Four gates, each owned and reviewed by both readers:
- **G1, Messenger refuses the report (owner zeomessenger).** A p0 or p1 message that reports a decision, finding, completion or ruling-request must carry a record_ref naming repository, commit and SOW path; the server checks, before storing, that the commit exists on that repository's remote and touches that path, and refuses the message otherwise with the reason. A seat cannot send an unrecorded report, whoever runs it.
- **G2, merges refuse an unrecorded PR (owner zeosigner, in zeomerger).** zeomerger merges only when the PR's SOW (or the seat's chain) on a remote has a ledger claim bound to that PR's head commit, and the reader verdicts cite it; no verdict and SOW binding, no merge.
- **G3, the seat lifecycle refuses to lose work (owner zeo-rt).** Moving, restarting, swapping the actor or changing the account of a seat first runs the durability check; unpushed commits or uncommitted SOW files stop the operation and name what is missing. Session-end hooks that run the same check are installed by the seat launcher from the repo, not by hand, so a new account or actor gets them automatically.
- **G4, the census reports drift daily (owner zeo-ledger, using zeo-rescue's tripwire).** Seats whose last SOW push is older than 24 hours are listed on the board and mailed to the operator; a seat that stays stale is paused by zeo-rt until it files.
The Architect stops relaying any report that fails G1 as soon as G1 ships; until then it applies the rule by hand and says so.

**D2. A durability tripwire on every host, mechanized.** For each seat: unpushed commits, uncommitted SOW or record files, and the age of the last push; over a threshold it mails the seat and the Architect, and a daily census goes to the operator. It reports and never pushes for a seat. Owner: zeo-rescue (tool), zeo-rt (installs and runs it), zeo-ledger (daily census on the board). Due: SOW 17 Nov 18:00Z.

**D3. The Architect's own record moves into git now.** This chain is the start. Every new ruling, direction and report from the Architect is a Rev 18 SOW revision here, committed by explicit path and pushed the same hour; ZeoWorkCS keeps only bulky evidence that a SOW cites. The roughly 1,366 existing files are backfilled in batches: secret-scanned first, then each live decision restated in this chain with its source, and the rest committed as cited evidence or marked STALE. Owner: the Architect. Due: live rulings by 17 Nov 18:00Z, backfill by 20 Nov.

**D4. ZeoWorkCS and every off-host copy go to our own Hetzner storage, not encrypted.** Operator, 17 Nov about 03:20Z: "not in the mac mini, we have our own hetzner storage! and not encrypted, never encrypted, last time we did that, we forgot the password and all was lost". So: a nightly copy of ZeoWorkCS to the org's Hetzner Storage Box (#676329, zeo-backup-fsn1-01, u694405.your-storagebox.de, FSN1-BX2349), which is where all zeo backups go, plain files, keeping generations, with a restore test; no encryption and no passphrase that can be lost. Because the copies are readable, the exclusion of secrets, credentials, tokens, .env files and raw private transcripts is mandatory and tested. Owner: pomar (infrastructure) once revived, with zeoconnect for access to the storage. Due: plan 18 Nov. (Supersedes rev a's "encrypted copy to a second machine".)

**D5. Code is never backed up, it is committed.** Operator, 17 Nov about 03:25Z: "that is where all the backups of the zeo should be going, but not code, code must always be committed to the repos". So no seat's work in progress lives only on one machine: unfinished work is committed and pushed to a work-in-progress branch on the seat's remote at every pause (never to main, never force-pushed), and the durability tripwire (D2) flags anything unpushed. The Storage Box holds data and evidence, never code bundles. Owner: every seat; zeo-rescue's tripwire checks it. (Supersedes rev b's off-host code bundles.)

**D6. A revival kit and a drill.** One reviewed command that rebuilds a seat on another host from its remotes, including work-in-progress branches, seeds its first instruction (read the chain, the mail history, the evidence) and opens a RECOVERY SOW template; a drill on a disposable seat with timings, then quarterly. Owner: zeo-rescue (kit), zeo-rt (runs and drills).

**D7. Any host can be rebuilt, instead of two of everything.** Operator, 17 Nov about 03:35Z: "number 6 is a fantasy, we won't have two of everything" (rev c's "two of everything" is withdrawn). Instead: every host's setup lives in a repo as reviewed steps (what zeoconnect did on production-03 tonight becomes the first such record), its data lives on the Hetzner Storage Box (D4), and its code lives in repos (D5); so losing a host costs the time to rebuild it, not the work. Each host gets a written rebuild time, proven once. Owner: pomar (host setup records), zeoconnect (access steps). Due: production-03's setup record by 18 Nov.

## Must-NOTs
- No secrets, tokens, credentials, .env files or raw private transcripts in any SOW, bundle or backup.
- No tool pushes, commits or deletes on a seat's behalf; tools report, seats act.
- A backup that has never been restored does not count.
