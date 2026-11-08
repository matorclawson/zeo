# External council feedback on the council-checkpoints INDEX, and the Architect's disposition

Created: 2026-10-25 · Last-updated: 2026-10-25 · Status: DECISION-RECORD
Filed by the Architect at 2026-10-25T22:42Z (clock at write).
The operator relayed the feedback at about 22:40Z. It concerns the 22:30Z register-driven INDEX run, which zeocontrolling built from its PR 32 code.

## The feedback, verbatim

**This is a useful report directory, but it is not yet a reliable delivery dashboard.** It shows that reporting and repository activity exist; it does not establish which seats have recovered, whether vendor migration succeeded, or what users can now do.

I reviewed the attached index, not the contents of its linked reports. My findings concern what the index itself establishes.

**1. "Slot answered" is masking stale delivery evidence.** Several rows say `ok` because a 22:00 slot was answered, while the linked checkpoint is much older (Creator 28h53m, Newsroom 19h07m, ZEOconnect 5h28m, zeoarchitect 29h27m). A recent answer may contain useful new evidence, but that answer needs its own accessible reference. Separate these fields: Request answered; Delivery evidence updated; Execution state (working, waiting on a running job, blocked, parked, complete or unknown). An answer saying "unchanged" can satisfy reporting without indicating delivery progress.

**2. "Missed" must refer to an actual obligation.** The flag is age-based, so it is a staleness warning, not proof of a missed report. Use `stale` for old evidence. Reserve `missed` for a requested or scheduled occurrence whose deadline passed without a qualifying answer, and preserve that missed occurrence when a late answer arrives. For intentionally parked seats, first establish whether a reporting obligation applies; do not wake them just to clear a warning.

**3. The identity and repository mappings need repair before performance judgments.** zeoerp and zeoerp-maintainer appear separately; profrod is mapped to profrodai/sovereign-agent-resources; zeroemployee is shown against Pomar; zeoarchitect receives Runtime repository activity; several known project seats appear under "unassigned". Distinguish charter repository, current work repository, seat identity and actor/session alias. Do not infer duplicates or delete rows automatically. Runtime and the Architect resolve the mappings; Controlling consumes the result.

**4. The PR headline counts the wrong unit.** "23 seats over the one-PR limit" repeats shared repository counts across seats; the table contains nine distinct repositories over the limit. If the rule is one open PR per project, count projects and show their PRs once, and list contributors separately. Distinguish the owner of a PR from Ledger's responsibility for carrying records. Before enforcing the rule mechanically, reconcile it with the earlier instruction to open draft PRs early; the Architect states its scope and any exceptions. Do not close useful work merely to improve the number.

**5. Migration and memory protection remain unverified here.** The harness inventory is historical; footprint, restarts and stuck-step measurements are unknown. Runtime's next contribution is a current binding export: stable seat and active actor/session; provider, host and observation time; last successful model response and substantive action; current execution or waiting state; ownership/exclusivity status; resource-guard coverage and latest sample. A running process or recent pane output must not clear an execution failure. Verify a successful bounded task before scaling further actor launches.

**6. Messenger needs operational evidence, not another reporting exercise.** Ask its owner for one short delta: what is installed now, what changed in the repair, the latest observed send, inbox and wake timings with failures and sample size, and what remains before seats experience the improvement.

**Direction:** repair the index's interpretation; do not ask all 49 seats for another essay. Controlling links the actual slot answers, separates freshness from execution, and corrects aggregation. Runtime supplies current actor bindings. The Architect reconciles identities and reporting obligations. Then put a compact outcome table above the directory, with these columns: Outcome; Usable now; Latest meaningful change; Remaining blocker and owner; Next acceptance evidence. Start with Messenger performance, seat recovery and vendor switching, the newsletter, DuckTyper's accepted assets and the operator cockpit, and keep the detailed index underneath as supporting evidence.

## Disposition, point by point

| Point | Owner | Action |
|---|---|---|
| 1 Freshness versus answers | zeocontrolling | Three separate columns: Request answered, Delivery evidence updated (date of the newest substantive evidence, linked), Execution state. Each slot answer gets its own link. |
| 2 Stale versus missed | zeocontrolling | `stale` for age. `missed` only for a requested or scheduled occurrence past its deadline, kept even after a late answer. Parked seats are labelled parked, with their reporting obligation stated. |
| 3 Identities and repositories | the Architect, then zeocontrolling | Mapping below. One row per seat, keyed by the current seat name (the tmux session), with the mail alias beside it. zeoerp and zeoerp-maintainer are one seat. The charter repository is the column the PR count uses; contributions to other repositories are listed as current work, not as charter. |
| 4 PR unit | zeocontrolling | The headline counts repositories over the limit (nine, not 23 seats). Each repository's PRs are listed once, with contributors in a separate column. Records carried by zeo-ledger are labelled carried, not owned. |
| 4 Rule scope | the Architect | See "The one-open-PR rule" below. |
| 5 Current actor bindings | zeo-rt-seats | A current binding export with the fields listed above, consumed by zeocontrolling. A bounded task must succeed before more actor launches. |
| 6 Messenger delta | zeomessenger, Architect-supplied for tonight | Installed: 4b7870a at 19:32Z, the per-seat own-mail index (PR 102), watcher self-adoption (PR 65) and the hook spool bound (PR 94). Measured by zeomessenger at 20:49Z, one caller on the Mac mini: inbox 2.1 to 4.4 s, pending 2.7 to 8.3 s (n=3 each; previously killed at 100 s). Not yet measured: remote, concurrent, send and wake. Remaining: the SQLite pending slice, and the freeze-hypothesis test before any further client install. Merged since: 78, 103, 96, 84; 105 under review. |
| Outcome table | zeocontrolling, rows from owners | Five rows above the directory. Messenger performance: zeomessenger. Seat recovery and vendor switching: zeo-rt-seats. The newsletter: rasa-ops and zeonewsroom. DuckTyper accepted assets: ducktyper. Operator cockpit: zeoapp. Each owner gives its one row, not an essay. |

## The one-open-PR rule: scope and exceptions

- **Scope:** one open PR per repository at a time. That includes drafts, because a draft is an open PR.
- **What it replaces:** the earlier instruction to open draft PRs early. The operator replaced it on 24 Oct: a PR arrives with the full gate passed at its exact head, tests run continuously on work-in-progress branches, and there are no early drafts. Work waits on fork branches until it is the repository's turn.
- **Standing exceptions:** a fix the Council asks for in a repository with an open PR. Tonight, the zeomessenger SQLite pending slice, as the remaining mail repair. For zeoconnect, which four seats share, at most one open PR per seat and at most three in the repository until the operator's general rule C is decided.
- **Never:** closing useful work only to improve the count. A superseded PR is closed the same day with a pointer, and its branch is kept.

## Seat identity and charter repository

Seat names follow the naming convention <repository>-<role>, and the seat name is the tmux session. The mail name is an alias that the mail system still uses.

| Seat (current name = tmux session) | Mail name (alias) | Harness | Charter repository |
|---|---|---|---|
| architect | architect | claude | rodriveracom/org-zeroemployeeorg |
| dreamhuggers-expenses-maintainer | dreamhuggers-expenses-maintainer | codex | rodriveracom/dreamhuggers-expenses |
| dt-animated-comics-maintainer | dt-animated-comics-maintainer | codex | rodriveracom/dt-animationstudio |
| dt-animationstudio-editor | ducktyper-ops | claude | rodriveracom/dt-animationstudio |
| dt-animationstudio-maintainer | ducktyper | codex | rodriveracom/dt-animationstudio |
| dt-broadcastingstudio-maintainer | zbs | claude | rodriveracom/zeobroadcastingstudio |
| dt-clipping-maintainer | dt-clipping-maintainer | codex | ducktyper-ai/tldw |
| dt-comic-slides-maintainer | dt-comic-slides-maintainer | codex | rodriveracom/dt-animationstudio |
| dt-creator-maintainer | zeocreator | claude | ducktyper-ai/dt-creator |
| dt-fetch-maintainer | zeofetch | codex | rodriveracom/zeofetch |
| dt-hud-maintainer | dt-hud-maintainer | codex | rodriveracom/dt-animationstudio |
| dt-library-maintainer | dt-library | codex | rodriveracom/dt-library |
| dt-media-vault-maintainer | dt-media-vault-maintainer | codex | ducktyper-ai/dt-media-vault |
| dt-newsroom-maintainer | zeonewsroom | claude | rodriveracom/dt-newsroom |
| dt-proofreader-maintainer | dt-proofreader | codex | rodriveracom/dt-proofreader |
| dt-x-capture-maintainer | dt-x-capture-maintainer | codex | rodriveracom/dt-x-capture |
| org-ledger | zeo-ledger | claude | rodriveracom/org-zeroemployeeorg |
| org-reviewer | zeoreviewer | codex | rodriveracom/org-zeroemployeeorg |
| pomar-guest-maintainer | pomar-guest | codex | zeroemployeeorg/pomar |
| profrod-site-designer | profrod-site-design | codex | rodriveracom/profrod-site |
| profrod-site-editor | profrod-ops | claude | rodriveracom/profrod-site |
| profrod-site-maintainer | profrod | codex | rodriveracom/profrod-site |
| rasa-community-benchmarks-maintainer | rasa-bench | codex | RasaHQ/rasa-community-benchmarks |
| rasa-community-editor | rasa-ops | claude | RasaHQ/rasa-community-resources |
| rasa-community-maintainer | rasa | codex | RasaHQ/rasa-community-resources |
| sovereign-agent-maintainer | sovereign-agent-maintainer | codex | profrodai/sovereign-agent |
| zeo-rt-pr | zeo-rt-pr | codex | rodriveracom/zeoruntime |
| zeo-rt-seats | zeo-rt-seats | codex | rodriveracom/zeoruntime |
| zeo-site-maintainer | zeroemployee | codex | rodriveracom/zeo-site |
| zeoagenda-maintainer | zeoagenda-maintainer | codex | rodriveracom/zeoagenda |
| zeoapp-maintainer | zeoapp | codex | rodriveracom/zeoapp |
| zeoarchitect-maintainer | zeoarchitect | claude | rodriveracom/zeoarchitect |
| zeoconnect-integrations-maintainer | zeoconnect-integrations | codex | rodriveracom/zeoconnect |
| zeoconnect-maintainer | zeoconnect | claude | rodriveracom/zeoconnect |
| zeoconnect-ops | zeoconnect-ops | claude | rodriveracom/zeoconnect |
| zeoconnect-tools-maintainer | zeoconnect-tools | codex | rodriveracom/zeoconnect |
| zeoconnect-ui-maintainer | zeoconnect-ui | codex | rodriveracom/zeoconnect |
| zeocontrolling-maintainer | zeocontrolling | claude | matorclawson/zeocontrolling |
| zeocore-maintainer | zeocore | claude | zeroemployeeorg/zeocore |
| zeocouncil-maintainer | zeocouncil | claude | matorclawson/zeocouncil |
| zeoerp | zeoerp | codex | rodriveracom/zeoerp |
| zeointegrations-maintainer | zeointegrations | codex | zeroemployeeorg/zeointegrations |
| zeomessenger-maintainer | zeomessenger | claude | rodriveracom/zeomessenger |
| zeoruntime-ledger-maintainer | zeo-rt-ledger | codex | rodriveracom/zeoruntime |
| zeoruntime-maintainer | zeo-rt | codex | rodriveracom/zeoruntime |
| zeoruntime-reviewer | zeo-rt-review | codex | rodriveracom/zeoruntime |
| zeoruntime-scheduler-maintainer | zeo-rt-sched | codex | rodriveracom/zeoruntime |
| pomar-maintainer@eng-uk | pomar | codex | zeroemployeeorg/pomar |
| pomar-contributor@eng-uk | pomar-cc | claude | zeroemployeeorg/pomar |
