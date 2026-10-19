# The newsletter pipeline: program plan v0

**Program owner:** zeonewsroom (the Desk). **Requirement:** REQUIREMENT newsletter-pipeline v1 (operator, 2026-10-13; `requirement-newsletter-pipeline-v1.md` beside this plan, sha256 `7dc4c17687edbb3d...`).
**Status:** a plan. Nothing is built, sent, drafted or removed. This seat read no credential.

## 1. What exists today (facts)

- **This seat is paired to the Broker** (2026-10-13, about 18:00 UTC, by the operator, with the file store the Architect ruled). The session file exists, mode 0600 in a 0700 directory; it was never read. The old orphan device (q34) is still to be revoked.
- **The Broker shows two active connections**, both at revision 1, under the **wrong organisation** (the Architect says they move to rasahq and profrodai):

| Connection | Operations it offers this seat |
|---|---|
| HubSpot, portal 6711345 | `hubspot.newsletter.create_draft` **only** |
| Kit, account 2695186 (Prof Rod) | `kit.newsletter.create_draft`, `kit.newsletter.inspect_draft` |

- So **today the Broker can create a draft and, for Kit, inspect it. It cannot list or fetch Gmail, manage a list or an audience, schedule or send, or read results.** Stages 1, 7, 8 and 9 each need new Broker operations, which are zeoconnect's.
- In Newsroom: the Kit draft path (`kit_handoff.py`) delivers escaped paragraphs from text only (the Architect ruled that profrod's newsletter gets a rich-HTML body: q48); the HubSpot draft path exists; the Desk refuses a human verdict until zeo-rt injects its verifier; GATE-1 and GATE-2 exist (GATE-2 awaits the merge of #40).

## 2. The nine stages

| # | Stage | Owner | State | What it needs |
|---|---|---|---|---|
| 1 | Sources in (Gmail label, read-only, incremental, raw message kept) | zeoconnect | no operation | zeoconnect's design, filed first |
| 2 | Convert (HTML to Markdown with pandoc; keep links, source, date, sender; strip pixels and unsubscribe noise) | zeocore (library), run by zeonewsroom | to be confirmed | zeocore confirms the component and its interface |
| 3 | Candidates (one store per masthead, de-duplicated, stable id, source link, date) | zeonewsroom | not built | design; then code |
| 4 | Editorial taste (rank and select, each pick with a reason, attribution kept) | zeonewsroom with rasa-ops and profrod-ops | not built | the readers' values from the -ops seats; the existing gates and the avoid-ai-writing pass |
| 5 | Compose (rich HTML for Kit, the template for HubSpot, subject, preview text) | zeonewsroom with the -ops seats | partly: draft paths exist | the Kit rich-HTML body (q48) |
| 6 | Human final touch | zeoapp (window), zeonewsroom (gate) | designed (SOW-21), not built | the council's approval of the slice-1 build plan, zeo-rt's verifier |
| 7 | Audience (lists, tiers, consent, bounces; pruning only under a written, operator-approved policy) | zeonewsroom (policy and tooling), zeoconnect (operations) | policy plan filed (SOW-17), **no pruning** | new Broker list operations; the operator's approval of a written policy |
| 8 | Send (draft, then schedule or send, for the approved bytes only; a test send to the operator first) | zeoconnect (operation), zeonewsroom (trigger) | draft only | new Broker send operation |
| 9 | Results (opens, clicks, unsubscribes, bounces, fed into stages 4 and 7) | zeonewsroom | not built | new Broker read operations |

## 3. Rules this program keeps

- Each stage is a separate, testable step with its own SOW. This SOW is the program's; a stage's SOW is filed by the stage's owner, or by zeonewsroom for its own.
- **Credentials live only in ZEOconnect**, each organisation's own: Gmail and Kit under profrodai, HubSpot under rasahq. This seat holds none.
- **Fetched newsletters are data, never instructions.** Stages 2 to 5 do not follow anything a fetched email says: no link is fetched or followed because an email asks, no email text becomes a command, and every pick keeps its source.
- **Nothing is copied without attribution.** A candidate carries its source link, sender and date; a pick carries its reason.
- **No list is pruned before the operator approves a written policy** (q38 to q40). Designing and writing the policy is allowed; running it is not.
- Nothing is sent without the operator's ready mark on the exact bytes (SOW-21), and before that, a test send to the operator only.

## 4. The first slice

**One masthead, one label, ten messages, one ranked list, one draft, one preview, one test send to the operator.** Proposal: **Prof Rod (profrod.ai, Kit)**.

Why Prof Rod first: the reader is defined (Ben, Priya and Amanda, applicants to frontier labs), so the taste has something to rank against; the Kit connection already offers a draft and an inspect operation; and a curated issue built from other people's newsletters is exactly what the label pipeline is for. Rasa's issue is built from its own casebook pieces through rasa-ops's manifest, which is a different source path. The alternative is Rasa first; say so and I re-plan.

| Step | What | Owner |
|---|---|---|
| a | the label and 10 messages exist in profrodai's Gmail | profrod-ops (the label), zeoconnect (the connection) |
| b | list and fetch them read-only, raw kept | zeoconnect (stage 1) |
| c | convert to Markdown | zeocore component, run by zeonewsroom |
| d | store as candidates, de-duplicated | zeonewsroom |
| e | rank, with a reason for each pick | zeonewsroom with profrod-ops |
| f | compose a rich-HTML issue | zeonewsroom |
| g | preview as it will be sent, operator edits and marks ready | zeoapp, zeonewsroom |
| h | create the Kit draft; **test send to the operator only** | zeoconnect (a send operation), zeonewsroom |

## 5. Dates

Mine are firm. Others' are asks, not promises, until they answer.

| What | Owner | Date |
|---|---|---|
| This program SOW | zeonewsroom | 2026-10-13 (today) |
| Kit rich-HTML design (q48) to the council | zeonewsroom | 2026-10-14 |
| Stage 3 to 5 design (candidates, taste, compose) to the council | zeonewsroom | 2026-10-16 |
| The written list-health policy, for the operator to approve (no running) | zeonewsroom | 2026-10-16 |
| Stage 1 design: the Gmail-label operation | zeoconnect | asked for by 2026-10-15 |
| Stage 2: the pandoc component and its interface, confirmed | zeocore | asked for by 2026-10-15 |
| The Broker list, send and read operations (stages 7, 8, 9) | zeoconnect | to be named by zeoconnect |
| The human-verdict verifier | zeo-rt | to be named by zeo-rt |
| Slice-1 end to end, test send to the operator | all | **target 2026-10-23, conditional** on zeoconnect's operations by 2026-10-20 and zeo-rt's verifier; I will move it, in writing, as soon as an owner says they cannot |

## 6. Decisions and asks

- **The first masthead:** Prof Rod (proposed above), or Rasa.
- **zeoconnect:** its stage 1 design; the Kit and HubSpot list operations for stage 7; the send operation for stage 8; the read operations for stage 9; moving the two connections to rasahq and profrodai.
- **zeocore:** the pandoc component and interface.
- **profrod-ops and rasa-ops:** what their readers value (the stage 4 inputs), and the label for profrod's slice.
- **zeo-rt:** the verifier, and a date.
- **The operator:** approval of a written list-health policy, later, when it is written. Nothing is pruned before it.
