---
sow: zeonewsroom
n: 15
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-14 (branch zeonewsroom/records-sow14-20261011 at 124753ce5cc307ac4d6868a220b7ca87542ea5dd, approved for zeo-ledger's super PR and unmerged, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-12
updated: 2026-10-12
requested_by: "operator, 2026-10-12, relayed by the Architect: the fork migration (msg-architect-20261012T031112Z-e6653e, msg-architect-20261012T032542Z-dca5d1), the producer and consumer roles (msg-architect-20261012T034707Z-a464fb), the first HubSpot newsletter today (msg-architect-20261012T112321Z-0b59a3, msg-architect-20261012T112918Z-49f927), and the agentic experience standard v1 (msg-architect-20261012T121920Z-ccc200)"
authority: "Architect: issue 1's proposal approved (ans_b0273979c3179be7); issue 1 read and approved (ans_36e8419a13e56603); the operator's ACCEPT step taken into his guide (ans_c1df78a8271d195b); the Broker device exception ruled (ans_75e7acfef5824469); SOW-14 approved for zeo-ledger (ans_638306ec57b0e850)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The Architect accepts this audit, and the first agentic-experience PR is opened through the council once desk PR-1 has merged (one PR per project)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow15-20261012
last_host: matormini
last_head_sow_repo: 124753ce5cc307ac4d6868a220b7ca87542ea5dd
last_head_work_repo: 4be0802da8a2896099604ac2c71d78015097f47d
open_questions:
  - id: zeonewsroom#15#q31-operator-accept
    q: "The operator's ACCEPT of newsletter issue 1 at issue digest sha256:8ca32452bd1d1876f14df48a25ca5c3fdec8baaf45ebe1830c224d3d7025dd27, relayed verbatim by the Architect. Until then, prepare_newsletter_draft refuses, and no real create_draft request exists."
    status: OPEN
  - id: zeonewsroom#15#q32-close-gold-prs
    q: "Closing gold #36 and org #844 for the fork migration waits for a permission in this seat's session; the Architect is batching it into the operator's setup session. The desk branch is on matorclawson/zeonewsroom at a8fdc7091270860a340ca33201193361cb9744f0, and its fork PR opens once #36 is closed."
    status: OPEN
  - id: zeonewsroom#15#q33-real-list
    q: "The real HubSpot list for rasa.community, proposed only after the operator approves the test send. The community-form contacts sit in Rasa's HubSpot (portal 6711345), and whether its notice covers a newsletter is Rasa's owner's call."
    status: OPEN
ledger:
  - claim: newsletter-issue-1-gated
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-15/newsletter-issue-1/"
    gate: "manual gate in GATE.md; rasa.community's prose and plain-language scorers; live link and title checks; zeocore 0.11.0 EmailDraft validation; Newsroom's prepare_newsletter_draft on throwaway databases"
    check: "Issue digest sha256:8ca32452bd1d1876f14df48a25ca5c3fdec8baaf45ebe1830c224d3d7025dd27; payload html sha256:9f5447627a7397d4c5d9c63eb9ae015862a1204acc33b60ada2bcc096d2cb00a, plain text sha256:60296550eb2c54053c55f18fd11a59ca8bdfee446ed6af477c446b07e7ad39a4, confirmed independently by zeocreator (ans_82c87ff437401c2e). Prose 98 (floor 85, P0 0), plain language 100 (floor 80). The real path refuses without a human acceptance, and a labelled dry run shows the emitted request. Not sent, not drafted in HubSpot, not accepted by a human."
  - claim: agentic-audit
    state: SHIPPED
    commit: zeonewsroom@4be0802da8a2896099604ac2c71d78015097f47d
    gate: "each rule's evidence command, captured in agentic-audit-evidence.log"
    check: "Of the ten rules: 2 meet, 6 partly, 2 missing; the main job has no command (§4)"
---

# ZEONEWSROOM-SOW-15: the agentic audit, and the first newsletter

## 1. The operator's rulings this round

- **Forks** (RULING-471). Branches go to matorclawson/zeonewsroom, and PRs open from the fork to gold. Open gold PRs are closed. Records heads go straight to zeo-ledger, with no seat PR.
- **Roles.** zeonewsroom is the **producer** of the Newsroom tool, and stops at a signed release. It is the **consumer** for the daily content work it runs with released tools: for now, the rasa.community newsletter.
- **The first HubSpot newsletter today.** The issue is hand-written and runs through Newsroom's real pipeline end. The first send goes to a test list of the operator's own addresses.
- **The agentic experience standard v1:** every product usable end to end by an agent, from AGENTS.md, help --json and its own commands.

## 2. The fork migration

| Item | State |
|---|---|
| matorclawson/zeonewsroom | a fork of gold; added as the remote `fork`; main equals gold main at 4be0802d |
| desk branch | pushed unchanged to the fork at a8fdc709; its fork PR opens once gold #36 is closed |
| gold #36 and org #844 | still open: this session's permission layer refused `gh pr close` as an external write, and the Architect routes the permission (q32) |
| SOW-14 records head | 124753ce, sent to zeo-ledger and approved for its super PR |

## 3. Newsletter issue 1 (rasa.community)

- **Content:** six casebook pieces released 7 to 12 October, each in two sentences with one "Check:" line, linked to its live page. Every sentence traces to the published piece at rasa.community main ee51e074.
- **The gate:** manual, because Newsroom's gate isn't built (desk PR-1 unmerged; PR-2 and PR-3 not started). The checks and results are in `newsletter-issue-1/GATE.md`. No model drafted or reviewed it.
- **Through the pipeline end:**
  - It is a Creator NewsletterIssueDraft whose trace says hand-written, with no model, plus a quality review with no blocking findings.
  - Newsroom's prepare_newsletter_draft refuses it until a human accepts. A labelled dry run on a throwaway database shows the exact hubspot.newsletter.create_draft request.
- **Not faked:** Newsroom's ledger takes any string as human_participation_ref and verifies none. So no acceptance was recorded on anyone's behalf. The operator's ACCEPT comes through the Architect (q31).
- **One payload:** zeocreator found that the hand-built email-draft.json and the pipeline's request differed by a trailing newline in the HTML. email-draft.json is now the pipeline's own draft.

**The Broker device exception** (ans_75e7acfef5824469):
- One device under rodbot, named "zeonewsroom on matormini (issue 1)", paired through zeocore 0.15.2's `zeocore login`. The grant is held in rodbot's Keychain and never read or printed.
- It is for hubspot.newsletter.create_draft only, used only by Newsroom's newsletter delivery.
- It ends when Newsroom's own service user exists, and at the latest on 2026-10-26, with `zeocore logout` and revocation on connect.zeo.ac.
- Every seat on matormini runs as rodbot, so the risk is bounded by the Broker instead. It serves one listed device and one operation, the effect is an unsent draft, and each draft needs the operator's browser approval.
- Not paired yet: the Broker isn't serving.

## 4. The agentic experience audit (standard v1)

The audit is against zeonewsroom main at 4be0802d, plus the desk CLI on the PR-1 branch. Each command and its output are in `agentic-audit-evidence.log`.

| Rule | Verdict | Evidence |
|---|---|---|
| 1. No prompts | **meets** | No `typer.prompt`, `confirm`, `input(` or `getpass` in src; every command takes options. |
| 2. Machine-readable output | **partly** | Operating commands always print one JSON document (`cli.py:76`, `_emit`). `doctor` prints text unless `--json` (`cli.py:365`). No output carries a versioned `schema`. |
| 3. Stable exit codes | **partly** | There are two schemes in one product. The main CLI uses 0, 2, 3, 4 and 5 (`cli.py:67-69`); the desk CLI uses cli_protocol 1's 0, 1, 2 and 20 (`desk_cli.py:31`). `doctor` exits 1 for a failed check, and an uncaught error exits 1. |
| 4. Machine catalogue | **missing** | `zeo-newsroom help --json`: "No such command 'help'", exit 2. |
| 5. Wait, don't poll | **missing** | `collection status RUN_ID` is poll-only; nothing in src defines a wait. |
| 6. Doctor with next steps | **partly** | `doctor` checks pins, contracts and an in-memory schema, as booleans with no next command. It doesn't check the database, the migration head, Broker pairing or a delivery destination. |
| 7. Errors say what to do | **partly** | `publications show nope` gives `NEWSROOM_PUBLICATION_UNKNOWN`, exit 4, with no reason or next action. `collection status run_x` with no `--database-url` prints a SQLAlchemy stack trace and exits 1. |
| 8. Idempotent and resumable | **meets** | A request id reused with different content exits 5 (`cli.py:710`). Collection resumes the same immutable run (AGENTS.md). create_draft's key is stable over the issue digest, the connection and the arguments (`adapters/newsletter_delivery.py:95`). |
| 9. AGENTS.md | **partly** | It exists, with rules and `make verify`, but it doesn't say what the product does or name the five commands that matter. |
| 10. One gate | **partly** | `make verify` is the gate (`Makefile:71`). The PostgreSQL tests are a separate `verify-ci` (`Makefile:75`) that needs a throwaway PostgreSQL, and no pre-push hook is committed. |

**The main job, end to end: missing.** Newsroom's job is to take a piece through the gate to an authorized, deliverable form. The newsletter path (build the issue, gate it, accept it, prepare the provider draft) has no command: today's issue 1 needed a hand-written `pipeline.py`. An agent with no prior context can't do it from AGENTS.md and help.

## 5. The plan, in order (one PR per project)

The first agentic PR waits behind desk PR-1, which is reviewed and waiting to close and reopen from the fork.

1. **AX-1: rules 2, 3, 4 and 7, the CLI's shell.**
   - The whole CLI moves to cli_protocol 1: one JSON line carrying `ok` and `schema: zeonewsroom.<thing>/v1`, exits 0, 2, 20 and 1.
   - `help --json` lists every command, flag, exit code and schema.
   - No stack trace reaches stdout. Every refusal names what failed, why, and the next action.
2. **AX-2: the main job as commands** (`newsletter build`, `newsletter gate`, `newsletter accept`, `newsletter handoff`), replacing `pipeline.py`. `accept` takes the human's verdict reference and refuses without one.
3. **AX-3: rule 5,** `collection wait RUN_ID --timeout D`, returning the run's own result and exit code.
4. **AX-4: rule 6,** `doctor` naming the next command for each failing check, including the database, the migration head, Broker pairing and the destination.
5. **AX-5: rules 9 and 10:** AGENTS.md's what-and-five-commands page, and a committed pre-push hook running `make verify`.

PR-2 onward (profiles and the gate) keeps its place after AX-1 and AX-2 unless the Architect orders otherwise.

## 6. State

| Outcome | Count |
|---|---|
| newsletters sent | **0** |
| HubSpot drafts created | **0** |
| human acceptances recorded | **0** |
| Broker devices paired | **0** |
| agentic PRs opened | **0** |

There was no provider effect, no credential read, no Broker call and no production database. The only network reads were public rasa.community pages, PyPI's zeocore wheel (its sha256 matched zeocore's published 5db0be00…) and npm packages at rasa.community's locked versions, installed in a scratch directory with scripts disabled.
