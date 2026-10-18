---
created: "2026-10-16"
done_when: The profrod.ai course "Towards Dark Software Factories" is technology neutral with nine lessons plus a neutral offline vendor-agent lesson; the Rasa Mantle version of the exercises lives in RasaHQ/rasa-community-resources with a merged pack, a facilitator script and card, and an offline rehearse script; a live OpenAI or Mantle run is optional and happens only with a scoped ZEOconnect grant, otherwise every session text says no live run happened; the OpenAI agent behind an MCP server exercise exists in both a neutral and a Rasa form, each with its not-run boundary stated.
genre: sow
lifecycle: DESIGN-MEMO
"n": 1
project: rasa-community
requested_by: operator
restaufwand: 2
schema_rev: 17
sow: software-factories-masterclass
sow_repo: rodriveracom/org-rasahq
status: PROGRESS
updated: "2026-10-18"
work_repo: RasaHQ/rasa-community-resources
---

# SOW-01: Technology-neutral factory course on profrod.ai, Rasa Mantle version for rasa.community

## Problem

The operator ordered (2026-10-15 and 2026-10-16, relayed by the Architect) a three-hour in-person masterclass on software factories and agentic software factories using Rasa Mantle, built from the lessons of the profrod.ai course "Towards Dark Software Factories". The operator ruled that the profrod.ai course is technology neutral and that the Rasa version is built separately for rasa.community and for the masterclass. On 2026-10-16 the operator added the OpenAI agents API to the course for both sites; for rasa.community the request was to tie it down with Mantle tools, simulations, eval and a production loop.

## What is filed and merged

- Neutral lessons 1 to 9 and the neutral v2 grader on profrod.ai (PRs 292 and 297, merged 2026-10-15).
- The Rasa pack `workshops/software-factories-masterclass` in RasaHQ/rasa-community-resources (PR 100, merged 2026-10-16 as 289082dc), and its follow-up PR 102 (interval arithmetic test; the suite-order claim corrected).

## What is not done

- The removal of the Rasa lessons 10 to 14 and workshop from profrod.ai: a local commit exists and waits to be opened as a PR from a `rasa-ops/` branch on rodriveracom/profrod-site; the council config already admits that prefix. The Rasa runbook PR (profrod-site 301) is not wanted and is to be closed by the removal PR.
- The OpenAI agent behind an MCP server exercise: designed and checked offline only (design note and results under the seat's working folder). No key, no licence and no live call exist. Simulations, eval and a production loop are not run and are named as such.
- The Mantle tutorial series brief, held by rasa's owner reading; it follows the merge and the open title-review check.

## Work repositories

`work_repo` names the Rasa side. The profrod-site PRs (the removal PR and a neutral profrod.ai lesson) also carry this SOW id, because they are one program of work. If the sow-identity ledger check refuses a PR whose repository differs from `work_repo`, those PRs move to a separate SOW with `work_repo: rodriveracom/profrod-site`, filed first.

## Rules this work keeps

- No Rasa content on profrod-site; the Rasa version lives only in RasaHQ repositories.
- Every claim is bound to a revision or a run; unrun things are labelled not run. The 18 recorded agent runs support no pass rate.
- The seat never pushes to a golden repository, merges or approves. Council comments; the operator merges RasaHQ PRs by hand.
- Keys and licences come from ZEOconnect as a scoped grant, never from the operator; none is requested or stored by this SOW. Until a grant exists, everything is offline and says so.

## Approach

1. Open the removal PR on profrod-site from `rasa-ops/`; it closes the Rasa runbook PR. The operator merges.
2. Keep PR 100's pack current through small reviewed follow-ups (102).
3. Build the OpenAI-behind-MCP exercise in two forms: a neutral profrod.ai lesson and a rasa-community-resources exercise, each as its own PR carrying this SOW id.
4. Answer the facilitator guide's TO CONFIRM items from the operator's logistics answers.

## Session: Thursday 22 October 2026, run-of-show outline (draft, 2026-10-18)

Set by the operator through the Architect on 2026-10-18: Thursday 22 Oct 2026, 14:30 London time (13:30 UTC), in person, 3 hours. The participant count is unknown, so the plan must work from 5 to 40 people, exercises in pairs or small groups. The operator is the facilitator; the pack is his script. Offline-first: if no live run happens, the session says so.

Timeline (London time). The agenda in `FACILITATOR.md` is replaced by this one once the follow-up PR merges.

| Clock | Min | Block | Material | Participants do |
| --- | --- | --- | --- | --- |
| 14:30 | 10 | Why a factory needs a grader the builder cannot edit | profrod.ai Lesson 1 | Listen, one checkpoint |
| 14:40 | 20 | The loop on a toy | profrod.ai Lesson 2 | Run ACCEPT, REJECT, REJECT in pairs |
| 15:00 | 30 | Mantle as the product, the engine as the grader | pack `factory/`, `show_gate.py` | Run the good candidate and three silent-gate candidates |
| 15:30 | 10 | Break | | |
| 15:40 | 30 | A vendor agent behind a tool boundary | new neutral lesson 10 and offline exercise; pack `openai-mcp/` | Grade six edits of a stub desk (no key, no network) |
| 16:10 | 30 | Brief a coding agent | `scratch.py`, `collect.py`, recorded runs | Collect and judge a recorded run; run a live agent only if a grant exists |
| 16:40 | 10 | Break | | |
| 16:50 | 20 | Two teams, one file; release and recover | `integrate.py`, `release.py` | Run the stale-base refusal and the approver refusal |
| 17:10 | 15 | Pool, report, decide | `measure.py`, `policy.py` | Read a report; say what it does not support |
| 17:25 | 5 | Close | | |

Deliverables, with owners (all rasa-ops unless named):

1. Timed run-of-show with what the facilitator says and shows per block (replaces the agenda in `FACILITATOR.md`).
2. Set-up checklist for the room: laptops, wifi, a pre-synced copy of the pack (uv sync is about 750 MB), offline fallback.
3. One-page facilitator card.
4. Lesson 10 (neutral, offline) on profrod.ai with its receipt, after the removal PR.
5. Final text frozen by Wed 21 Oct 12:00 UTC; writing gate by profrod-ops, read-aloud by dt-proofreader from 12:00 UTC; fixes by 18:00 UTC.

Not claimed: no live OpenAI or Mantle run exists. Any live step is optional and needs a ZEOconnect grant. The recorded agent runs support no pass rate.

## Ownership

rasa-ops builds and reports. The Architect relays operator answers and routes review. The council reviews. The operator merges and decides dates, rooms, keys and licences.

## Done when

See `done_when` in the frontmatter.
