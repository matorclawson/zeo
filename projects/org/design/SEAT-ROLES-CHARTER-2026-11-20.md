> **Created:** 2026-11-20 · **Last-updated:** 2026-11-20 · **Status:** `ACTIVE`
> Builds on the naming-identity decisions v3 (19 Oct) and v4 (29 Oct). It does not replace them.

# Seat roles: who does what

## The operator's words (20 Nov 2026)
> "each repo must always have at least a maintainer, we need to have a very consistent hierarchy and taxonomy, we've established that we have maintainers, contributors, editors, operators (ops), reviewers, important that we establish a charter of responsibilities for each role ... each seat here in tmux is clearly labeled and also in their inboxes ... Very often, we assign tasks to the wrong seat just because we see it sitting there idle. We need to have them specialized in their scope and activities such that the memory, sows, designs, etc that they accumulate is relevant and is not polluted by chaos and mess, and also for us to quickly assign tasks and navigate"

## The rules
1. **Each seat has one repository scope and one role.** Its name says both: `<repository>-<role>`. Examples: `dt-fetch-maintainer`, `rasa-community-ops`.
2. **Each repository has exactly one maintainer.** That seat is accountable for the repository, and the other roles work through it.
3. **Work goes to the seat whose scope and role fit it, never to whoever is idle.** If no seat fits, the Architect proposes a new seat. It never borrows an idle one.
4. **A seat keeps its records in its own scope.** Its SOWs, memory and designs are about its repository and role only. Work from another scope is refused and handed back to the Architect with the correct owner named.
5. **When the same role needs a second vendor,** the name gets a vendor suffix: `-cc` for Claude, `-cx` for Codex. Two readers from two vendors is the review rule.
6. **The name is the same everywhere:** the tmux session, the window name, the inbox, the `Seat:` line and the chart. Branches are not renamed (v4).

## The five roles

| Role | Does | Never does |
|---|---|---|
| **maintainer** | Owns the repository: its code, Makefile (`make help`, `make doctor`, `make verify`), README, roadmap and SOW chain. Writes or accepts every change, keeps main green and pushed, answers for its quality. Has one per repository, always. | Push to main (only the merger does), deploy to production without the operator, take another repository's work. |
| **contributor** | Builds a bounded piece of a repository it does not own: a feature, a migration, a design. Works on its own branch, and the maintainer accepts the work by PR. | Set the repository's direction, merge, or work without the maintainer knowing. |
| **editor** | Owns the *content* a product produces: scripts, copy, comics, flashcards, newsletters. Holds it to the teaching and brand rules. Brings it to the operator's approval and binds the approval to the exact version. | Change the engine's code (it asks the maintainer), or publish without the operator's approval. |
| **ops** | Uses a product to deliver a recurring outcome: runs the pipeline, schedules, publishes on approval, watches results. Reports defects to the maintainer. | Change the product's code, or hold credentials outside connect.zeo.ac. |
| **reviewer** | Reads a PR or record on its exact head and returns a verdict with findings. Every change needs two reviewers from two vendors. | Write the change it reviews, or sign its own work. |

## Org seats (one each, not per repository)
- **architect:** routes work, rules on scope, keeps this charter and the chart, and reports to the operator. It never does a seat's work.
- **org-ledger:** keeps the org's records.
- **signer** (zeosigner): signs verdicts after both reviewers pass.
- **merger:** the only identity that pushes to main.
- **council:** the outside elders the Architect consults.

## Labels, so the operator can navigate
- **tmux:** the session name is the canonical seat name. The window name is the role, not the agent version ("codex", "2.1.329"). The pane title is the current task.
- **Inbox:** the mailbox answers to the canonical name. Old mailbox ids stay as aliases and are never reused (v4).
- **Chart:** `ORG-CHART.json` `.seats` lists every seat with its repository, role, vendor and mailbox.

## Gaps found on 20 Nov 2026 (to fix)

**Seats without a role in their name** (rename to the name shown):

| Current session | Becomes |
|---|---|
| dt-contentengine | dt-contentengine-maintainer |
| dt-members | dt-members-maintainer |
| dt-opportunities | dt-opportunities-maintainer |
| dt-researchers | dt-researchers-maintainer |
| dt-site-kit | dt-site-kit-maintainer |
| zeoerp | zeoerp-maintainer. The inbox has both zeoerp and zeoerp-maintainer; merge them into one. |
| zeosigner | org-signer |
| org-reviewer (inbox zeoreviewer) | org-reviewer-cx |
| zeoreviewer-cc | org-reviewer-cc |
| zeo-ops-reviewer | org-ops-reviewer-cx |
| zeo-ops-reviewer-cc | org-ops-reviewer-cc |
| zeocouncil-cx | zeocouncil-reviewer-cx |
| profrod-site-designer | profrod-site-contributor (design work on the site) |
| pomar-guest-maintainer | to rule: a second maintainer of pomar breaks rule 2 |

**Inboxes that don't match their session:** most do not, for example zeofetch vs. dt-fetch-maintainer, rasa vs. rasa-community-maintainer, zbs vs. dt-broadcastingstudio-maintainer. The fix is the alias work decided on 29 Oct and never shipped.

**Repositories without a maintainer seat:** zeomerger, zeodesktop, zeocontracts, zeorecorder, dt-publication-platform, profrod-brand, dt-ffmpeg, dt-video, zeocore-examples, and the records repositories org-zeroemployeeorg, org-ducktyper-ai, org-rasahq, org-profrodai, org-aipengineer. The asset repositories (dt-animationstudio-assets, dt-animationstudio-visuals, dt-broadcastingstudio-assets) are assumed to belong to their product's maintainer; they must say so in the chart. dt-newsletter has an inbox but no running session; dt-newsroom-maintainer is carrying it.

## Owners
- **zeo-rt-seats** (registry): the chart rows, the renames as a dry run first, then applied without breaking wake routing, and window names set to the role.
- **zeomessenger-maintainer:** inbox aliases, so mail to the canonical name reaches the seat.
- **architect:** this charter, the decisions on the unowned repositories, and routing by this charter from now on.
