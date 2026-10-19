---
branch: records/zeomessenger
cites: STANDARD-agentic-experience-v1-2026-10-12.md at org-zeroemployeeorg@36cd21b9 (harvested from Pomar PR 124); ZEOMESSENGER-SOW-21 (release, not checkout); zeocouncil's needs M3-M5 (msg-zeocouncil-needs-review-lane-zeomessenger-v1)
created: 2026-10-12T00:00:00Z
done_when: an agent with no prior context does the main job end to end using only AGENTS.md, zmsg help --json and zmsg's own commands, with JSON on every reporting command, documented exit codes, and a wait for the reply to one message.
genre: sow
issue_first: true
last_head_sow_repo_base: 5c45704a
last_head_work_repo: 7cf01eee
last_host: matormini
ledger:
  - check: 'grep -n ''read -p\|/dev/tty'' bin/zmsg bin/zmsg-remote bin/zmsg-council finds nothing. The one place a human used to be asked, the macOS-dialog question before a restart, is a flag: upgrade --install --confirm-no-prompt (bin/zmsg, the upgrade verb''s option loop).'
    claim: rule-1-no-prompts
    commit: zeomessenger@7cf01eee
    state: MEETS
  - check: '--json exists on doctor (doctor/v1), export (export/v1), upgrade --check and --install (upgrade-check/v1, upgrade-install/v1) and wake-reload-map (wake-reload-map/v1). It is MISSING on the commands an agent uses most: whoami, seats, inbox, read/show, send, reply, and zmsg-remote check. Over REST every verb answers {exit, output} with human text inside. The key is ''spec'', not the standard''s ''schema'', and the names lack the product prefix.'
    claim: rule-2-machine-readable-output
    commit: zeomessenger@7cf01eee
    state: PARTLY
  - check: 'zmsg-remote documents 0 ok, 2 usage, 3 watch timeout, 4 identity, 5 refused or unreachable (bin/zmsg-remote header). The local CLI uses 2 usage (36 sites), 4 identity, 5 store/relay (19 sites) and 6 refused/unreachable (doctor, upgrade), but documents them nowhere as a set, and a relay failure passes its own code through: send exits 1 on identity_conflict.'
    claim: rule-3-stable-exit-codes
    commit: zeomessenger@7cf01eee
    state: PARTLY
  - check: zmsg help prints the header comment and exits 2 (bin/zmsg, the final '*)' case). There is no help --json; an agent learns the tool by reading source, which is exactly what the standard forbids.
    claim: rule-4-machine-catalogue
    commit: zeomessenger@7cf01eee
    state: MISSING
  - check: 'zmsg wake and watch --timeout block until new mail arrives, and upgrade --install blocks until the install verifies or rolls back. There is NO wait for the answer to one message: an agent that sent a question polls inbox. zeocouncil asked for the same (M4).'
    claim: rule-5-wait-dont-poll
    commit: zeomessenger@7cf01eee
    state: PARTLY
  - check: zmsg doctor reports every seat's state, route and evidence (doctor/v1), and zmsg-remote check prints the exact fix command for each problem. But doctor's UNREACHABLE and UNKNOWN rows name the evidence, not the command that fixes it, and upgrade --check names some remedies and not others.
    claim: rule-6-doctor-with-next-steps
    commit: zeomessenger@7cf01eee
    state: PARTLY
  - check: 'Most die lines name the cause and the action (--id''s format, the p0 budget, the install refusals). Some are bare: ''bad message id'', ''no message <id> in <seat>''s inbox'' without the command that lists them; relay errors pass through raw (''zeo: relay command failed'').'
    claim: rule-7-errors-say-what-to-do
    commit: zeomessenger@7cf01eee
    state: PARTLY
  - check: 'send --id is idempotent, measured 2026-10-12: an identical retry exits 0 with the same STORED line, and different content under the same id is refused. upgrade --install and wake-reload-map are transactions that roll back or refuse, never half-done. But a LOCAL send without --id mints a fresh id, so a retried send stores twice; the remote client already requires --id.'
    claim: rule-8-idempotent-and-resumable
    commit: zeomessenger@7cf01eee
    state: PARTLY
  - check: There is no AGENTS.md at the repository root; README.md is written for a human reviewer.
    claim: rule-9-agents-md
    commit: zeomessenger@7cf01eee
    state: MISSING
  - check: make check is the whole gate -- lint (shell syntax and the pipeline lint; gofmt joins in PR 32), go vet, go test -race, 19 hermetic suites and the hermeticity check (Makefile, target check). It is named check, not verify, and no committed pre-push hook runs it; a failing run was once pushed because nothing stopped it (2026-10-11, 7517d2a).
    claim: rule-10-one-gate
    commit: zeomessenger@7cf01eee
    state: PARTLY
  - check: 'By what each gap costs an agent today. Rule 4 and rule 9 cost the most: without them every new agent reads source. Rule 2 costs tokens on every call. So PR A is AGENTS.md + help --json + --json on the everyday commands + documented exit codes + make verify with a pre-push hook. PR B is the reply wait (rule 5). PR C is next steps in doctor and errors (rules 6, 7) and a stable id for a local send (rule 8). The waker work already in review (PR 32, the ENG-UK waker and the Claude doorbell) and zeocouncil''s M5 come first where they are go-live work, as the Architect directed.'
    claim: order-of-the-prs
    commit: zeomessenger@7cf01eee
    state: DESIGN
lifecycle: DESIGN-MEMO
"n": 22
next_three_acts:
  - 'me: PR A to zeocouncil -- AGENTS.md, zmsg help --json (every command, flag, exit code and schema), --json with zeomessenger.<thing>/v1 on whoami, seats, inbox, read/show, send and reply, documented exit codes, and make verify with a committed pre-push hook (rules 2, 3, 4, 9, 10)'
  - 'me: PR B -- zmsg wait --reply-to <id> --timeout D and its REST twin (rule 5; it is also zeocouncil''s M4)'
  - 'me: PR C -- doctor and errors print the next command (rules 6, 7), then send without --id derives a stable id (rule 8)'
project: zeomessenger
requested_by: operator directive Architect msg-architect-arch-zm-coverage-20261019; owner msg-zeomessenger-cov-scope-20261019 and msg-zeomessenger-cov-preimages-20261019
restaufwand: 13
rev: b
schema_rev: 17
sow: zeomessenger
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
spec: 'Zeo Messenger''s main job, done by an agent with no prior context: find its seat, read its inbox, read a message, answer it, send one, and wait for the answer. Today an agent can do all of it, but only by reading the 2,000-line header of bin/zmsg or by parsing human text; this SOW scores the product against the ten rules and orders the PRs that close the gaps.'
status: HELD
supersedes: a
updated: "2026-10-19"
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
---

# ZEOMESSENGER-SOW-22: agentic experience audit

Scored against the ten rules of STANDARD-agentic-experience-v1. Meets 1, partly 7, missing 2.

| Rule | State | Evidence, in one line |
|---|---|---|
| 1 No prompts | meets | no `read -p` or `/dev/tty`; the dialog question is `--confirm-no-prompt` |
| 2 `--json` | partly | doctor, export, upgrade, wake-reload-map have it; whoami, seats, inbox, read, send, reply do not |
| 3 Exit codes | partly | remote documents 0/2/3/4/5; local uses 2/4/5/6 undocumented; send passes relay's 1 through |
| 4 `help --json` | missing | `zmsg help` prints the header comment and exits 2 |
| 5 Wait | partly | wake/watch and `upgrade --install` block; no wait for the reply to one message |
| 6 Doctor next steps | partly | remote `check` prints fixes; local doctor shows evidence, not the fixing command |
| 7 Errors | partly | most name cause and action; some are bare (`bad message id`), relay errors raw |
| 8 Idempotent | partly | `send --id` measured idempotent; installs are transactions; local send without `--id` is not |
| 9 `AGENTS.md` | missing | no file |
| 10 One gate | partly | `make check` is complete with `-race`; not named `verify`, no committed pre-push hook |

PRs, each to zeocouncil: **A** rules 2, 3, 4, 9 and 10; **B** rule 5; **C** rules 6, 7 and 8.


## Actual delegated source coverage — 2026-10-19

Authority: Architect msg-architect-arch-zm-coverage-20261019 explicitly authorizes these Messenger coverages; exact owner scope msg-zeomessenger-cov-scope-20261019 and current preimages msg-zeomessenger-cov-preimages-20261019 were read. Owner accepted this same-chain partition; no new identity or guessed counter. Sole issuer zeoruntime-ledger-maintainer (mail zeo-rt-ledger) acts under existing zeo-rt-SOW-715. Source owner zeomessenger-maintainer (mail zeomessenger), ONE work_repo rodriveracom/zeomessenger, fork matorclawson/zeomessenger. Complete prior body above preserved as history, not overwritten progress. New owner display labels are not credential authority.

Owner reports main comparison6209ed0 (PR50 merge), proposed local branches under /Volumes/ZeoWork/zeomessenger/wt-*. Bind exact approved current base, isolated worktree/branch and safe one-active-item sequence before continuing; do not invent a full SHA from the abbreviated report. Existing local commits say coverage pending; issuance does not retroactively correct their messages or transfer their tests. Preserve local bytes/heads/original outcomes, then make prospective commits and PR descriptions with the applicable literal sow line through the normal reviewed workflow. No source push, full gate, receiving or installed acceptance is established by coverage.

Architect architecture-v1/C23 work order controls: source/relay/store query bounds, authenticated stable binding, safe retained operation-ID/cursor recovery, THEN topics/action views; Messenger Hetzner cutover after backup/restore/one writer/lossless reconnect. Runtime715 now separately covers Root relay/query and Seats protected binding adapter, not source changes in this repository. Freeze integrated architecture/actual source interfaces and independent Council decisions before dependent code. Compatible server/service preparation is independent of attended desktop permissions. No new key/user/auth protocol/secret store, private session/config read, live migration/install/desktop grant or production spend. Full exact-head required gates on ENG with current scratchconfig/custody/watchdog/pressure-only policy and trusted publication/Council source review/receiving precede merge. Fixture/local branch success is not product acceptance.

### C22 bounded implementation continuation

Latest owner preimage is14bdbcd4797c90f190a7a3834289ecf331ebde31,8133B/SHAd99702e48b8a80707375a91deaf705bdb5a9d6a074e5e13306f68439d1259af7; original audit/unfinished rules remain. Existing did-you-mean branchd393fd0 and reported47tests are proposed unqualified source, not adopted gate credit. Scope bin/zmsg verb-local help/usage/error wiring and meaningful tests/docs only; adopt zeocore-owned shared suggestion helper/API under frozen receiving contract, no second permanent local engine. Existing local suggestion code must be replaced by adopted helper integration before acceptance; no clone/heuristic substitute is authorized by this record. Text and JSON error/suggestions/usage/example with nonzero usageexit2, --help/-h recognized at any position and never consumed as a value; every registered verb has invalidcommand/flag/value/mid-positionhelp regressions. Permitted recipient suggestions never silently replace sender/recipient or execute a correction. Unknown/ambiguous alias returns candidates. Preserve successful behavior, refusal and existing exit/schema contracts through reviewed compatibility. Actual shared helper/version remains owner-bound; standalone verb-local wiring may proceed only at safe exclusive checkpoint, dependent suggestion integration waits it. Every new commit and PR description includes sow: ZEOMESSENGER-SOW-22. Original audit/backlog and unqualified test limits preserved; no installed C22 acceptance.

All decisions/ruling requests recorded in this amendment are filed in this SOW chain: yes.
