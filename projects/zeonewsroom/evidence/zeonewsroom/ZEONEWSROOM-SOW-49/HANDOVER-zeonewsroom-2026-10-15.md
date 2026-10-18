# ZEONEWSROOM handover, 2026-10-15 (a fresh session can resume from this alone)

**Seat:** zeonewsroom (instance name `zeonewsroom`; `ZMAIL_INSTANCE=zeonewsroom`; messages with `zmsg`). **Code repo** `rodriveracom/zeonewsroom`, worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom`, fork remote `fork` = `matorclawson/zeonewsroom`. **Records repo** `rodriveracom/org-zeroemployeeorg`, worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom`, fork remote `fork`. Source `/Users/rodbot/.local/state/zeonewsroom/zeowork.env` before `make`/`uv` (heavy work on `/Volumes/ZeoWork/zeonewsroom/`).

## ACTIVE SOW

**ZEONEWSROOM-SOW-48** (the Friday test send and the yes gate for the Rasa Community newsletter), with SOW-49 (the operator's decisions of 2026-10-14 21:20 UTC) beside it. Records branch `zeonewsroom/records-sow49-20261014`, head `9a47669e8d1e16ae2b9a0d944e70ca7d4527d99b` plus this handover commit. Designs filed: v0 `352236fa`, v1 `6d9c2eac`, v2 `4ad17239` (all in `ZEONEWSROOM-SOW-48/`, immutable). v2 is the issue-2 interim: edits only through the Architect to a NEW `create_draft` per version, one test per version, the operator tests and sends from HubSpot, and the yes is NOT digest-bound end to end (it binds the test email viewed at a time plus the create-time `provider_content_digest`). Never describe it as digest-bound.

## The exact next step

1. **Fri 2026-10-16 after 09:00 UTC (hard deadline 16:00):** rasa-ops hands the final issue-2 files and `SHA256SUMS` in `/Volumes/ZeoWork/rasa-ops/newsletter/2026-10-19-rasa-community-issue-2/` (draft pool seen: `candidates.json` a26fdb7e…, `issue-manuscript.json` 4081e4b7…; both recomputed OK). Then: recompute the digests, compose, run `gate check`, `gate rendered` where a site page exists, `gate email`, name the draft "Issue 2 — v1" (version in the name, council INFO), hand it to `hubspot.newsletter.create_draft` under the Architect's recorded go naming the issue_digest (q84 yes), record the draft id, creation ids, `provider_version`, `provider_content_digest`. The Architect passes it to the operator, who tests from HubSpot; each edit comes back through the Architect and makes a new draft.
2. Monday 2026-10-19: the operator sends from HubSpot to **tier A only** (`rasa.community newsletter · A · active`, built by Rasa's HubSpot admin or the operator; its id and size are owed to the Architect by Friday). **No list, no send. List 1450 is never a send target.**
3. When the Architect or the council answers, fold in: design v3 (steady state) after zeoconnect's send design is settled (DESIGN-v0, v1-delta, v2-delta under `/Volumes/ZeoWork/zeoconnect/design/hubspot-send-20261014/`).

## Open PRs (gold `rodriveracom/zeonewsroom`), all from `matorclawson/zeonewsroom`

| PR | Branch @ head | State |
|---|---|---|
| #41 | `zeonewsroom/gate-2e-20261013` @ `be3cc846b80b4ff35103b45ee985ab389b01dd61` | open; waits on the merger. After it: gate-email, rendered r3, candidates, one PR at a time |
| #42 | `zeonewsroom/contributing-20261014` @ `274b838ab68eff89787f7a95943c56260f2f1a44` | CONTRIBUTING.md v2 (branch form `<seat>/<topic>-<yyyymmdd>`); the council re-voices and the Architect re-signs the exact head |
| #43 | `zeonewsroom/render-identity-20261014` @ `022d31f77c9a716d69bed76c0131892f8df7f91a` | council APPROVE (code), Architect signed and registered; waits on the merger. Carries the contract slice (`10e6a20c`) |

## Approved heads waiting to be PR'd, in order (never push onto an approved head; stack new branches)

- `zeonewsroom/gate-email-3-20261014` @ `07cf12fbfa6b83c4cc2a7b1bd7ada4642b06457e` (approved), then `zeonewsroom/gate-rendered-4-20261014` @ `96aeb9f75d075e1d11e879327f74ccd2e2f85c37` (approved), then `zeonewsroom/candidates-20261014` @ `6b57524d4143b22c1ad69dedf148c0bc326a2690` (approved; rebase onto rendered r3 first). One ready PR at a time, after #41.
- `zeonewsroom/render-identity-followup-20261014` @ `55569a1b2a1c2fed1251fd677222b01e7b24c183` (council APPROVE; stacked on #43; PR after #43 merges) and `zeonewsroom/render-identity-residuals-20261014` @ `6c7637842307172d755dd69296eb6e8c6e6f0c0e` (council APPROVE; stacked on the follow-up).
- Not built: the mark implementation (needs a release producer and an adapter registration service); the 0.1.0 release-prep PR (after #41 merges); the zeocore re-pin from 0.11.0 for `reply_to` (after the open PRs).

## Waiting on, and by whom

- **The merger** (not the operator-asked, not me): #41, #42, #43. I never merge.
- **Council:** re-voice #42; review zeoconnect's send design (v2-delta); review `read_draft` code when it lands.
- **Architect:** q87 (does the operator's "cap 200" mean 200 per run, stricter than v4.3's 200/slice, 2,000/run, 2,000/day? it would go in the grant, not a new hash); the operator's choice for q88 (Prof Rod send day: my recommendation is Tuesday morning, judged by clicks, evidence cited in my 2026-10-14 message `ans_54958eb010caf84a`); the tier A list id and size.
- **zeoconnect:** `hubspot.newsletter.read_draft` code, `send_test` and `send` (designs); the standing grant and the removal operations (list-health design set approved by the council); `crm.lists.write/read` question for the real send (the issue-2 no-`crm.lists.write` ruling holds for issue 2 only).
- **zeoapp:** the editorial CMS for newsletter issues (joint note v12 is the decision of record, `8aec863b`).
- **zeo-rt:** the identity verifier (the Desk refuses a human verdict in production until it exists); seat provisioning.
- **rasa-ops:** the final issue-2 files Friday. **Rasa:** tier A list; current design source for the template.
- **The operator** (only through the Architect): HubSpot scopes `content` and `crm.objects.contacts.read` (he grants them himself), the Prof Rod send day.

## Decisions already made (do not reopen)

- Policy **v4.3 APPROVED** (sha256 `3ccb818b7ed79d6d64a88330eae3ad58c5ae9694996befa1fb253c8286d94024`, file `ZEONEWSROOM-SOW-42/list-health-policy-v4.3-consolidated.md`); HubSpot pruning is send lists only, nothing deleted; Rasa's sending-domain check (q61) dropped; HubSpot tier Enterprise.
- Joint CMS note **v12** (`8aec863ba56465a3d53d743c3ca3da2be2efbaf8faa577e402aa1c4abf5f55dc`) is the decision of record; zeoapp acknowledged 5.1 (zeoapp#265); filing by zeo-ledger asked.
- q80 interim yes ruled (`4202b8d0`), q81 yes (every new digest is tested), q84 yes, q86 yes.

## Rules that bind this seat (also in the repo's AGENTS.md and my memory notes in `/Users/rodbot/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeonewsroom/memory/`)

Fork-to-gold PRs only; never push to gold; never self-merge; the operator takes no asks (route through the Architect and the council); run `make verify` to exit 0 before every commit, with a log whose first line is `head: <full sha>` and a SHA256SUMS beside it; mutation scripts gate (`scripts/editorial_mutations.py`; one mutation process at a time; do not edit src or tests while it runs); format only your own files (a whole-tree `ruff format` reformats unrelated files); never type a hash from memory; no credentials read or printed; a 401 means stop. Records pushes need `zeo --commit-check <sow file>` (1 passed · 0 failed); each round is a new SOW (merged or queued SOWs are frozen); p1 mail gets an answer, p2 does not; one answer per message.

## Evidence on disk

`/Volumes/ZeoWork/zeo-evidence/zeonewsroom/` : `editorial-collections/` (logs for 432d3d05, 10e6a20c), `render-identity/` (logs for 0c2048ff, 022d31f7, 55569a1b, 6c763784), `contributing/` (274b838a), `gate-receipts/` (Rasa #136). Staged copies of policy files: `/Volumes/ZeoWork/zeonewsroom/policy/`.

## Nothing left only on disk or in context

Both worktrees were clean at 2026-10-15 checkpoint (code on `zeonewsroom/render-identity-residuals-20261014`, records on `zeonewsroom/records-sow49-20261014`); every branch above is pushed to the fork.
