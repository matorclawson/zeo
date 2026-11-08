**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE (plan; nothing below has been executed unless marked DONE) · **Owner:** the Architect · **Answers:** the operator's directive of 2026-10-23 about 12:15Z (threads/DECISION-operator-2026-10-23-org-consolidation-directive-v1.md)

# Organization consolidation: one workspace, one vocabulary, workflows in the software

## Summary

- **The workspace today:** 49 tmux sessions on two hosts and four sockets. Two processes are writing the same `zbs` conversation, one session is an accident (`93`), and 15 seats take their mail identity from their tmux name. That last fact is why renaming is not safe yet.
- **The fix order:**
  1. identity comes from a registry, not from tmux names;
  2. then rename;
  3. then move the default-socket seats into `zeo2`;
  4. then add ENG-UK "portal" sessions;
  5. then generate the operator view from the registry.
- **The bigger win is in the software.** Seven of the eight seats asked spend most of their manual time on the same few things:
  - relaying approvals and decisions by mail;
  - replaying approved actions by hand;
  - applying database migrations by hand;
  - carrying records to the org repo;
  - watching for deploys.
- Each of these gets an owning product, a trigger, an authority rule and a durable status below.

Sources:
- the read-only inventory, run 12:19 to 12:25Z (`zeo-evidence/architect/inventory/session-inventory-2026-10-23.md`);
- the intervention census, with replies from zeoconnect-ops, zeoconnect, zeonewsroom, zeo-ledger, zeocore, zeo-rt-sched and zeomessenger (`zeo-evidence/architect/inventory/intervention-census-replies-2026-10-23.txt`). zeo-rt has not answered yet.

## 1. Verified inventory and old-to-new mapping

Kinds: 17 Claude sessions, 27 Codex sessions, 2 utilities and 3 bare shells. ENG-UK has 2 sessions; the `attach` and `zmsgprobe` sockets on matormini are dead socket files with no server.

| Host / socket | Session now | What it is (verified) | Proposed seat name | Disposition |
|---|---|---|---|---|
| matormini / default | architect | Runtime Architect (Claude 32a006b9, org-architect) | architect | Move to zeo2 **last**, by handover |
| matormini / default | profrod | profrod-site maintainer (Codex 01a101cd) | profrod-site-maintainer | Resume in zeo2 at a pause |
| matormini / default | zbs | broadcasting studio (Claude d7fc6540), **duplicate** of zeo2/zbs, idle | (same seat) | **Stop this copy** (D3) |
| matormini / default | zeocore | ZeoCore maintainer (Claude 970b383e) | zeocore-maintainer | Resume in zeo2 at a pause |
| zeo2 | 93 | an empty shell from a bare `tmux -L zeo2` at 12:06Z | none | Close |
| zeo2 | keychain-unlock, keychain-unlock2 | idle shells, last used to unlock the keychain | util-keychain (one) | Keep one, rename it `util-…` |
| zeo2 | zbs-recwatch, zbs-studio | studio watcher and studio server; ZeoWork logs give I/O errors | util-zbs-recwatch, util-zbs-studio | Rename; zbs is PARKED |
| zeo2 | zbs | broadcasting studio, active copy | dt-broadcastingstudio-maintainer | Keep (parked work) |
| zeo2 | ducktyper | Codex 01a101c7 in a multi-clone workspace; its pointer file names ENG-UK and PR 299 | dt-animationstudio-maintainer | Audit the mandate first |
| zeo2 | ducktyper-ops | Claude; its folder is empty and not a repo | ? | **Audit: retire or justify** |
| zeo2 | dt-animated-comics-, dt-comic-slides-, dt-hud-maintainer | Codex, dt-animationstudio areas | keep (already `<product>-<area>-maintainer`) | Keep |
| zeo2 | dt-library, dt-proofreader, zeofetch, zeoapp, zeomessenger, zeoconnect, zeocreator, zeointegrations, zeoarchitect | product maintainers | `<name>-maintainer` | Rename after phase 1 |
| zeo2 | zeoconnect-ui, -tools, -integrations | Codex, zeoconnect areas | zeoconnect-`<area>`-maintainer | Audit activity, then rename |
| zeo2 | zeoconnect-ops | runs ZEOconnect production (migrations, deploy readback) | zeoconnect-ops | Keep the name (role `ops`) |
| zeo2 | zeonewsroom | the newsletter, in the dt-newsroom repo | dt-newsroom-maintainer | Rename after phase 1 |
| zeo2 | profrod-ops | writes Prof Rod content | profrod-site-editor | Rename (D1) |
| zeo2 | rasa-ops | writes Rasa content | rasa-community-editor | Rename (D1) |
| zeo2 | profrod-site-designer | mailbox `profrod-site-design` (a mismatch) | profrod-site-designer | Align the mailbox alias |
| zeo2 | rasa, rasa-bench, zeroemployee | product maintainers | rasa-community-maintainer, rasa-community-benchmarks-maintainer, zeo-site-maintainer | Rename after phase 1 |
| zeo2 | zeo-rt, zeo-rt-ledger, zeo-rt-seats, zeo-rt-sched | Runtime maintainers | zeoruntime-maintainer, -ledger-, -seats-, -scheduler-maintainer | Rename after phase 1 |
| zeo2 | zeo-rt-review, zeo-rt-pr | Runtime reviewer; PR lint and open | zeoruntime-reviewer; **candidate to become a command** | Audit |
| zeo2 | pomar-guest | Codex, the Ubuntu guest environment | pomar-guest-maintainer | Audit activity |
| zeo2 | zeo-ledger | carries org records and maintains zeomerger | org-ledger (D2) | Rename after phase 1 |
| zeo2 | zeocouncil | the council review lane, and maintains zeocouncil | council (D4) | Rename after phase 1 |
| zeo2 | zeoreviewer | the org-wide records reviewer | org-reviewer | Rename after phase 1 |
| zeo2 | zeocontrolling | resource accounting and reports | zeocontrolling-maintainer | Rename after phase 1 |
| zeo2 | zeoagenda-maintainer | Codex; **missing from the waker map** | keep | Add it to the waker map |
| ENG-UK / zeo2 | pomar | Pomar maintainer (Codex 01a101bc); **no waker on ENG-UK** | pomar-maintainer | Keep on ENG-UK; portal from matormini |
| ENG-UK / zeo2 | pomar-cc | Pomar contributor (Claude 2185ac6b, oldest client 2.1.280) | pomar-contributor | Keep on ENG-UK; portal |

**Other health findings:**
- 16 Codex seats and one utility started in ZeoWork folders that they can no longer see, after the drive remounted today.
- Most Claude seats show "Restart to update".
- The ENG-UK Codex waker is being installed by pomar-cc now; it isn't called installed until a test wake is shown.

## 2. Vocabulary and naming rules

| Term | Meaning | Named as |
|---|---|---|
| **Product** (or service) | Software we build and run: a repo, package, CLI or service | its repo name: `zeoconnect`, `dt-newsroom` |
| **Instance** | A running deployment of a product | `<product>@<environment>`: `zeomessenger@hetzner-02` |
| **Seat** | A standing responsibility with a written mandate | `<product>-<role>` or an org role (below) |
| **Agent session** | One execution of an agent bound to a seat (a Claude or Codex session id) | its session id; never the authority |
| **Execution environment** | Where work runs: a host or an isolated environment | `matormini`, `eng-uk-0006`, `hetzner-02`, a Pomar environment id |
| **Operator interface** | Where the operator observes and directs: `tmux -L zeo2` on matormini today, zeoapp later | not a seat |
| **Utility** | A helper process with no mandate | `util-<purpose>` |

**Roles** (the suffix says what the seat is accountable for):
- `-maintainer` builds and maintains the product's code, owns its PRs and releases. An area seat is `<product>-<area>-maintainer`.
- `-ops` runs the product's production instances (deploy readback, migrations execution, incident response). It exists only where that needs sustained judgment apart from the maintainer.
- `-editor` produces content published through a product (Prof Rod articles, Rasa content).
- `-designer` owns visual consistency for a product.
- `-reviewer` reviews only and never authors.
- `-contributor` works on a product under its maintainer's ownership.
- **Org roles** have no product prefix: `architect` (coordination), `council` (independent PR review), `org-ledger` (records filing), `org-reviewer` (records review).

**"Operator"** means only Rod, the human decision authority. It is never a seat suffix again: the v1 suffix `<product>-operator` is retired, and those seats become `-ops` or `-editor`.

**Identity rule:** a seat's id lives in the registry. A tmux session name, a mailbox id and a session id are pointers to it, never the authority. Old ids stay as aliases.

## 3. Ownership of lifecycle transitions (one owner each)

| Transition | Owner | Authoritative state |
|---|---|---|
| Start, stop or resume an agent session; reseat to another host | Runtime (zeoruntime-seats) | the seat registry plus the session record |
| Provision an execution environment; admit a job by capacity | Pomar (environments), Runtime scheduler (admission and placement) | Pomar environment records; the scheduler journal |
| Deliver and wake on mail | Messenger | the mail store; the waker map, generated from the registry |
| Run scheduled jobs | Runtime scheduler | the scheduler journal |
| Remind about obligations and escalate overdue items | Agenda (reminders only; it never executes jobs) | Agenda occurrences |
| Record an independent review verdict | council | verdict/v1 files plus the council register |
| File records to the org repo | org-ledger, through a command | the org records repo |
| Record an Architect or operator decision | Architect (writes); org-ledger (files) | decision records in the org repo |
| Account for resources | zeocontrolling | the controlling snapshots |

**Distinct states, never merged:**
1. process running (tmux and process alive);
2. agent available (answers `zmsg whoami` and a ping);
3. assignment acknowledged (the SOW is acked);
4. work completed (a ledger record with its check).

**The registry** is owned by Runtime (zeoruntime-seats): one machine-readable file. For each seat it holds the stable id, aliases, mandate, product, role, mailbox, execution host, environment, current session id, tmux socket and session, and launch command. The waker map, the tmux names, the status lines and a `zeo seats` table are all generated from it.

**Permanent-seat test:** a seat needs sustained judgment that is not in a command, a service, a scheduled job or a temporary assignment. These candidates must justify themselves or become something smaller:
- ducktyper-ops (empty folder);
- zeo-rt-pr (PR lint and open, which could be a command);
- pomar-guest;
- zeoconnect-tools and zeoconnect-integrations (activity to be checked).

## 4. Migration sequence

Every step has a continuity check and a rollback. A session is closed only after its replacement is verified.

| # | Step | Method | Continuity check | Rollback | Owner |
|---|---|---|---|---|---|
| 0 | Close `93`; merge the two keychain shells into one `util-keychain` | close the empty shells | none needed (no process) | recreate | Architect (reversible) |
| 0b | Stop the duplicate `zbs` (default socket, idle) | end that one process at a pause; the zeo2 copy keeps the same conversation | zeo2/zbs still answers `zmsg whoami` | `claude --resume d7fc6540` | operator decision D3 |
| 1 | Identity from the registry, not the tmux name | Messenger reads `ZMAIL_INSTANCE` or the registry and adds aliases (old id to new name); Runtime writes the registry and every launch exports `ZMAIL_INSTANCE` | for each seat, `zmsg whoami` returns the same id before and after; the waker map test wake passes | the aliases stay, so the old ids keep working | zeomessenger-maintainer, zeoruntime-seats-maintainer |
| 2 | Rename the tmux sessions to seat names | `tmux rename-session` is live, with no process restart | whoami, a wake test and the inbox, per seat | rename back | Architect with zeomessenger |
| 3 | Move the default-socket seats into `zeo2` (profrod, zeocore, then architect) | a live process cannot change tmux servers. At a committed pause: end the session, then start the same agent session id (`claude --resume <id>` or `codex resume <id>`) in a new zeo2 session with the same working folder. Uncommitted changes stay in the folder | the conversation shows its last turn; `git status` is unchanged; whoami; a wake test | the old session id still resumes anywhere | each seat at its pause; Runtime reseat; the Architect last |
| 4 | ENG-UK access from matormini | a "portal" session per remote seat on matormini zeo2 (for example `pomar-maintainer@eng-uk`) running `ssh -t rodbot@100.125.183.112 tmux -L zeo2 attach -t <seat>`; the work keeps running on ENG-UK | attach through the portal; the remote session is unchanged | close the portal; nothing on ENG-UK changes | Runtime |
| 5 | Rename the utilities to `util-…`; remove the dead `attach` and `zmsgprobe` socket files | rename, and rm the stale socket files | none | recreate | Architect |
| 6 | An operator view generated from the registry: a tmux status line per session (seat, role, host, state) plus `zeo seats` | generated | it matches the registry | none | zeoruntime-seats-maintainer |

## 5. Manual interventions to turn into software (highest value first)

For each: the owner, the trigger, the authority (kept separate: request, decision, execution), the record, and how status is inspected.

1. **Database migrations** (today: about 6 hand-applied batches, each with an operator line).
   - **Owner:** ZEOconnect (the Broker op `supabase.migrations.apply`); its consumer runs it.
   - **Trigger:** event (a release carrying migrations).
   - **Request:** the release is held by the gate (PR 223 and PR 225, both merged).
   - **Decision:** a council record per exact migration sha, in the root-owned reviewed file.
   - **Execution:** the Broker, with the custody token (option T).
   - **Record:** the apply receipt.
   - **Status:** `zeoconnect migrations status`.
   - **Remaining:** build the apply op; one operator step to place the token.
2. **Approval progression** (today: I relay "approved", and the seat replays every 2 minutes).
   - **Owner:** the ZEOconnect Broker.
   - **Trigger:** event (the owner approves).
   - **Execution:** the Broker runs the stored request at once, with the same idempotency key.
   - **Notification:** the requesting seat is told (PR 220 feed, PR 222 history, slice 4 push).
   - **Authority:** the operator's approval, recorded by the Broker.
   - **Status:** the approvals history page.
3. **Newsletter issue workflow** (today: hand-built upload, publish, draft and readback scripts).
   - **Owner of the policy:** dt-newsroom.
   - **Capability:** ZEOconnect provides the HubSpot ops, including a dry-run validate op and a draft read-back op.
   - **Command:** `newsroom issue <id>`, with durable states: rendered, reviewed, uploaded, published, draft created, readback verified, and approved to send. The gates run as checks inside it.
   - **Authority:** the council's verdict for review, and the operator for any write and for sending.
4. **Deploy notices** (today: seats poll healthz).
   - **Owner:** each product's CD.
   - **Trigger:** event: a deploy posts the release and commit to its subscribers.
5. **Record filing and carrier PRs** (today: zeo-ledger, several a day).
   - **Command:** `zeo record file <path> <sha256>`.
   - **Flow:** a reviewed and signed record opens its own carrier PR; zeoreviewer and the merger act as one flow.
6. **Merging stacked or workflow-file PRs** (today: hand merges and rebases).
   - **Fix:** a zeomerger upgrade with the workflows token, plus a rebase job triggered when main moves.
   - **Authority:** stays the council verdict plus the Architect's signature.
7. **Decision relay between seats** (today: my mail).
   - **Fix:** verdicts and decisions are events on a docket, and the named owners are notified once.
   - **Reminders:** Agenda reminds about overdue obligations.
8. **Seat liveness and waking** (today: frozen dialogs and silent seats, found by hand).
   - **Fix:** a waker on every host; a Messenger health event; the Runtime observer reports stuck sessions (it would have caught today's feedback dialogs and the idle Pomar).
9. **Release signing** (today: a keychain unlock by hand).
   - **Fix:** Runtime owns a signing release job behind a request file and the operator's standing rule per target (RULING-471).
10. **Push guard** (zeocore pushed to merged branches three times).
    - **Fix:** a shared zeocore pre-push hook that reads the PR state and refuses a push to a merged PR or an approved head.

**On ZeoCore's boundary:** the census shows migrations and newsletter progression are handled by zeoconnect, zeoconnect-ops and zeonewsroom, not by zeocore-maintainer. zeocore's own list is mostly its repo's hygiene, which is correct. The rule stays: ZeoCore provides reusable capabilities (an approval client, receipts, a PR guard); the product that owns a workflow owns its policy and its status.

## 6. Decisions I need from you

| # | Decision | My recommendation |
|---|---|---|
| D1 | "Operator" means only you; retire the `-operator` suffix and use `-ops` for production operations and `-editor` for content | Yes |
| D2 | zeo-ledger becomes `org-ledger` (records filing); maintaining zeomerger moves to a `zeomerger-maintainer` role on the same seat for now | Yes |
| D3 | Stop the duplicate idle `zbs` on the default socket now; two processes are writing one conversation | Yes, now |
| D4 | The review seat is named `council`, with "Role: also maintains zeocouncil" | Yes |
| D5 | ENG-UK seats are reached by portal sessions on matormini; the work stays on ENG-UK | Yes |
| D6 | Confirm the v3 product names: `dt-animationstudio-maintainer` for ducktyper and `dt-newsroom-maintainer` for zeonewsroom | Yes, after the ducktyper mandate audit |

Phase 0 (closing the empty shells) is reversible, and I'll do it now unless you object. Phases 1 to 6 start after the Messenger Hetzner shadow, since phase 1 needs zeomessenger.
