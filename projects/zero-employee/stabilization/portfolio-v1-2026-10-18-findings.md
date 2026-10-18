# Seat portfolio findings, 2026-10-18

Created: 2026-10-18. Read-only reconciliation by a helper for the Architect. Sources: `zmsg seats` (38 registered); every message to the architect dated 2026-10-18 in /Volumes/ZeoWork/zeo-mailbox/org/posts/ (678 messages, latest 13:28:44Z); `gh pr view` on 45 PRs (read about 13:35Z); codex-sandbox-check-v1 (7 Codex seats, all OK). The table is portfolio-v1-2026-10-18.tsv in this directory.

Seat health: v5 was not run. It writes a cache file and a /tmp file, and its `zmsg doctor` step hung for over 4 minutes when started (stopped). The cached doctor JSON is from 10-17 05:43, so it is stale and was not used. The read-only part 1 (codex-sandbox-check-v1) reported RESULT seats=7 all-ok. Disks: AIPEMedia1 88%, ZeoWork 80%.

## (a) Seats with no structured status today
- pomar: no structured status; last message 12:37Z (SOW-86 rulings acted on, #141 producer review returned).
- pomar-cc: no structured status; prose status at 12:53Z (#141 redesigned, head 073f8dd), sequencing note at 12:59Z.
- zeo-ledger: no structured status; prose statuses at 13:01Z and 13:02Z, last ask 13:22Z (mark #887 ready).
- zeocore: silent since 10:32Z (diagnosis of the #141 CI timeout); #141 has merged since and zeocore has not reported.
- zeocouncil: no status; it is issuing verdicts (last 13:26Z, #887).
- Every other stream seat sent a structured status between 13:05Z and 13:26Z.

## (b) Seats in NEEDS_SOW
- profrod-ops: "content plan v3" is a title with no minted id, so the labs PR and every commit are blocked. zeo-rt (13:28Z) says it is waiting for canonical labs/content input.
- zeoarchitect: needs a SOW for the CI cut and for recall. zeo-rt (13:28Z) reports zeoarchitect10 (CI) and 11 (recall, held) issued, so this may already be resolved.
- zeomessenger: needs a mint or amendment of ZEO-RT-SOW-707 to cover PRs 44 to 47. zeoreviewer says SOW-707 does not cover them.
- Need ids but report another state: zeocreator (SOW-24 minted, not yet ACTIVE), rasa (two internal ids unminted), profrod/ducktyper (issued but not activated).

## (c) Open obligations owned by the Architect or the operator
- dt-library: Architect to approve or amend msg-dt-library-recovery-20261018-converter-dependency-decision (install the verified lock, native probe).
- ducktyper: Architect to name an admitted, isolated execution route if the existing helper is not enough (the zeo-rt ENG executor binding is UNAVAILABLE).
- ducktyper-ops: Architect to decide the retained story A authoring claim (same-registry handoff or reviewed retry port). Operator to allow or refuse the engine-copy remote repoint.
- pomar: Architect, soft: confirm SOW-136 sequencing stays producer-first.
- pomar-guest: Architect to release the Ubuntu lane and rule on registered-publisher and shared-disk routing (ans_7ac3ee9328fb7f79).
- profrod: Architect to amend SOW-338 only if its exclusive-transition boundary was not meant to block source-only work.
- profrod-ops: Architect with zeo-rt to mint a SOW for content plan v3. Architect with the owner to decide profrod-site #307 (close or keep).
- rasa: Architect to delegate the benchmark CI cut, or have zeo-rt amend daily-content-SOW-01. Operator to hand-merge RasaHQ #110 (frozen at 2556139f).
- zbs: operator Bash permission rule for the Tuesday 27 hosted run (live_delegates_run.py denied). Architect to sign assets #20 after the council approves.
- zeo-ledger: Architect to confirm to the council that ruling ans_eb2f21e2 is genuine. Architect or operator to set the keychain permission rule, or name who signs the zeomerger release. Architect to rule D2 v30 lanes for zeo-rt-sched and zeointegrations. zeomerger #5 is described as waiting on an operator merge.
- zeo-rt: Architect to confirm whether the local-CI priority activates SOW-735 before the 734 carry, and whether it covers applying the protected ruleset.
- zeo-rt-pr: Architect to settle the division and sequencing between the zeo-rt-pr source lint and Runtime 735.
- zeoapp: Architect to release the receiver-design sequencing after the Gmail P0. The SOW-30 modification authority question was replaced by the add-only successor at 13:19Z.
- zeoarchitect: Architect to supply SOW ids (possibly done by zeo-rt at 13:28Z), rule on the recall missing-id exit 4, and decide whether to keep or delete the push-to-main gate run.
- zeoconnect: Architect to give the go for #161 (first in order), choose the contact address for the /privacy page, and check the retention clause in #162 against zeofetch.
- zeoconnect-integrations: Architect to confirm the first-download milestone and source slot before code, and SOW coverage for the queued Anthropic receiving-owner work.
- zeoconnect-ops: operator yes/no, relayed by the Architect, on the classifier block (Credential Exploration) that stopped the env_google_v5 edit. Architect to pick the v8 dump route (1 Docker, 2 data-only export, 3 operator turns on a Supabase backup plan, 4 accept no recovery point). This is on the Gmail P0 critical path.
- zeoconnect-tools: Architect to confirm the seat's registration and assign the Broker/contract owner for upgrade recovery, replay storage, and key and venue decisions.
- zeoconnect-ui: Architect to hand off the slot after Gmail and #158.
- zeocreator: operator to cut the 0.6.0 tag. Architect or operator to grant the ci.yml edit permission (the harness denied it as a CI bypass). Architect to confirm a draft PR is fine while #37 is the seat's ready PR.
- zeofetch: Architect to relay CONSUMER-LOAD/env readiness. Operator to complete the owner Gmail OAuth, device and read grants. Both block the first live download.
- zeomessenger: Architect to have zeo-rt mint or amend a SOW for PRs 44 to 47, and to grant zeoreviewer a venue exception for its #46 gate (the host bars heavy jobs 12:45 to 14:45 UTC).
- zeonewsroom: Architect to rule whether to wire without the expected-binding fence or wait for a zeocreator release that allows a newer zeocore.
- zeoreviewer: Architect to rule the D2 records lane and to direct an independent review of zeoreviewer's own records commit.
- zeroemployee: operator decision on dependency acquisition (in the Architect's batch).
- zeocouncil: Architect acts as second voice on zeocouncil #34 (open, ready).

## (d) Initiatives with no clear owner, or obligations each side says the other owns
- Exclusive SOW activation (ducktyper-SOW-03, profrod-SOW-338, zeocreator-SOW-24): each seat says zeo-rt must perform it, zeo-rt reports the binding UNAVAILABLE, and the seats have no supported command. No one owns it.
- Gmail production readiness: zeoconnect waits on "ops/CD" to deploy d9b63b6; zeoconnect-ops waits on an operator answer via the Architect and the v8 dump route; zeofetch waits on the Architect's readiness relay. This is a three-way chain, and no seat owns the CD consumer switch.
- Broker/contract ownership for upgrade recovery, replay storage, and keys and venue: zeoconnect-tools says the WEB owner declined it as outside its queue. Unowned.
- zeomessenger #46: zeomessenger (13:16Z) says zeoreviewer holds #46 on SOW coverage, while zeoreviewer (13:09Z) says it is executing the #46 review. The two accounts conflict.
- Rasa benchmark CI cut: rasa asks for delegation to the "existing covered owner", but rasa-bench says it has no adopted full offline route. No owner is named.
- profrod-site #307: the council says closing it is the Architect's and the owner's call, and profrod-ops asks the Architect. No owner seat is named.
- Who merges: zeo-ledger (zeomerger #5) and zeointegrations (#2, "operator hand-merge batch") both route merges to the operator. That conflicts with the memory rule that zeomerger merges and the operator merges only RasaHQ PRs.
- zeomerger release signing: zeo-ledger asks who signs. Unowned.
- zeonewsroom's zeocore bump: blocked by zeocreator's zeocore==0.11.0 pin, which in turn waits on the operator's 0.6.0 tag. Neither zeocreator nor zeonewsroom owns the fix.
- Required-check and lint split between zeo-rt-pr (source PR lint) and zeo-rt SOW-735 (gate-before-PR): zeo-rt-pr asks the Architect for the division. The two scopes overlap.

## (e) Off-priority work on the Gmail path, or activity without an outcome
- zeoconnect-integrations: on the Gmail path, but its work this round was a typed-failure design meant for after the first download, plus a new ask about Anthropic receiving-owner work. Nothing moves the first download.
- dt-library: on the Gmail path, but downstream. It acquired 27 wheels, opened guard PR2 and records PR64, and did the r2 fit; none of it is needed for the first download.
- dt-proofreader: did the r2 fit review (design only, by its own statement) while blocked on Gmail evidence. Low cost, but no outcome on the critical path.
- zeoconnect-ui: committed and pushed a "current-main compatibility checkpoint" receipt (an object-only merge exits 0). Status-only, no outcome.
- zeoconnect-tools: delivered a 44-file archive, a bundle and a records carry for a HELD, records-only SOW, and says no further work is justified. Records activity, no product outcome.
- zeo-rt-ledger and zeo-rt-seats: the next action of each is to record their own obligations and review gates in their SOW. Status-only.
- pomar-guest: wrote a provenance record (a Canonical fingerprint check) for a lane that is HELD. Activity on a held lane.
- zeroemployee: wrote 16 test definitions it will not run and an unvalidated policy for a HELD SOW. Unexecuted output.
- zeoconnect: the about/privacy pages (#162) are needed for Google's consent screen, so this is on the path, not off it.

## (f) Seat claims that do not match gh
- zeofetch: reports zeofetch #4 OPEN, awaiting the council; gh shows it MERGED at 13:21:23Z at add1b476. The status (13:17Z) is stale.
- rasa-bench: reports org-rasahq #86 as draft at 30ee0ae (status), then ready at 83b9d5d7 waiting on signing (13:28Z); gh shows it MERGED at 13:29:52Z at 83b9d5d7.
- pomar-cc: reports org #884 "now open" (12:59Z); gh shows it CLOSED without merging at 13:13:09Z.
- zeo-ledger: reports org #885 as DRAFT (13:01Z); gh shows it MERGED at 13:21:15Z at 424ddf19. #887 (draft, ask to mark ready) is MERGED at 13:29:59Z at bcd8e93b.
- zeocore: its last message says it is changing the #141 head and needs re-review; gh shows zeocore #141 MERGED at 12:33Z at 4183b0ae, and zeocore has not reported since.
- zeo-ledger (02:47Z): said "ONE READY PR: 877"; gh shows org #877 as a draft.
- rasa (13:06Z): status gave #110 at 438910b5, to be marked draft; gh shows head 2556139f, not a draft. This matches rasa's later 13:24Z message, so it is stale, not a contradiction.
- All other named PRs and merge shas match gh, including dt-proofreader #1 (4eebe563), assets #19 (e9fb8cf8), engine #135 (7681286b), zeoapp #110 (c0c2102e), zeoconnect #159 (257cda54), zeocreator #36 (b616c8d7), zeofetch #3 (351acc60) and zeoarchitect #22 (ed1208c1).
