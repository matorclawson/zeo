# zeocore: council checkpoint, 2026-10-26 14:30Z

**Goal:** make verify passes with coverage >= 90% on fix/config-secrets-hardening -- MET (this rev) *(from the seat's SOW of 2026-08-21 (done_when), not a declared goal)*

**Verdict: ON TRACK.** activity within 24 h, no missed slot, no stale PR, and a PR merged within 48 h.

**Times (kept apart):**
- Source observation: the newest evidence read is dated 2026-10-26T05:33:52Z.
- Seat answer: written for the slot 2026-10-26T14:00:00Z, received 2026-10-26T14:03:56Z, file `answer-20261026T1400Z.json` revision `3ee76a52`; its linked checkpoint has the cutoff 2026-10-26T04:16:00Z (10h14m0s old at collection).
- Collection: the GitHub and file reads began 2026-10-26T14:30:04Z.
- Report generation: 2026-10-26T14:30:14Z.

## What to steer by

| Question | Answer |
|---|---|
| What usable outcome changed? | Nothing new from zeocore; latest release is still 0.43.1. *(seat declaration for the slot 2026-10-26T14:00:00Z)* |
| What is executing now? | My text is about ten hours newer than the checkpoint (cutoff 04:16Z). The google move is composed and pushed as a normal branch (head 514339b1) on zeo-integrations main 445fc94 (foundation merged) with the root owner's final shared controls applied unchanged; its exact-head full gate has not run. Pandoc plus llms is built on the old foundation head and will be rebased the same way. *(seat declaration for the slot 2026-10-26T14:00:00Z)* |
| Which commitment is due or missed? | Architect's 12:00Z target for the zeocore share of the moves: missed, for the gate-capacity reason above *(seat declaration for the slot 2026-10-26T14:00:00Z)*; observed: missed checkpoint slots: 0 of 19 requested (streak 0). No authoritative commitment source is integrated. |
| What blocks the next outcome? | I hold no ENG-UK GO yet: I asked zeo-rt-sched at 13:56Z for one gate slot for the Google head, and the scheduler also has zeointegrations' next provider batch queued, so my gate start is unknown. *(seat declaration for the slot 2026-10-26T14:00:00Z)* |
| Who owns resolving it, and the next checkpoint? | owner: zeo-rt-sched for the GO *(seat declaration for the slot 2026-10-26T14:00:00Z)*; next checkpoint: the next slot, or when the first move PR opens *(seat declaration for the slot 2026-10-26T14:00:00Z)* |
| What decision is needed? | none *(seat declaration for the slot 2026-10-26T14:00:00Z)* |

> **Provenance note:** this answer reuses the checkpoint reference of the answer for slot 2026-10-26T11:30:00Z (revision 40142b9d) while its text differs: the text is newer than the checkpoint it links.

What the operator or an agent can do today, as the seat declared it for that slot: Install zeocore 0.43.1 from PyPI; 'zeocore release verify-event' with mechanism pinned_key and check-approval work as in the addendum. The moved integrations are not usable yet: no move PR is open and zeo-integrations is not on PyPI.

The seat's linked checkpoint: [ZEOcore: operational addendum, 26 October 2026 (refresh)](https://github.com/rodriveracom/org-zeroemployeeorg/blob/f9c1f09a25a7c031e3adb90e823e29c49a05d168/projects/zeocore/briefs/ZEOCORE-OPERATIONAL-ADDENDUM-2026-10-26.md). The link is checked for form only, never fetched.

## Alarms

- Missed slots: **0** of 19 requested (current streak 0); last slot answered: 2026-10-26T14:00:00Z.
- Open PRs with no activity over 48 h: none.
- Since the last merge: 10 h. Since the last commit on a branch the seat owns (default branch or a seat/project-prefixed branch): 10 h.
- Commitments past due: not collectable: the commitments register is declared non-authoritative and Runtime `zeo commitment` is not installed; counted as a gap.
- Unpushed local work / publication blocker: **unpushed local work declared**: none; the google branch zeocore/move-google-composed-20261026 and the pandoc plus llms and HubSpot shim candidates are on my forks (age unknown (no date stated)); this report reads GitHub, org-records and an evidence folder: it cannot see local unpushed work.
- Seat footprint: unknown (no physical-footprint source is integrated); RSS 0.7 GB is a diagnostic only and sets no state.

## Dependencies (seat declarations; no authoritative dependency source is integrated)

- Blocked on: I hold no ENG-UK GO yet: I asked zeo-rt-sched at 13:56Z for one gate slot for the Google head, and the scheduler also has zeointegrations' next provider batch queued, so my gate start is unknown. *(seat declaration for the slot 2026-10-26T14:00:00Z)*
  - owner: zeo-rt-sched for the GO; next checkpoint: the next slot, or when the first move PR opens

## Coverage

- Sources read successfully (6): GitHub pull requests, last merge and branch tips of zeroemployeeorg/zeocore; org-records commits under projects/zeocore; the seat's newest SOW (projects/zeocore/sow/config-secrets-split/config-secrets-hardening-SOW-04-docs-gitignore-0600-shipped.md); the evidence folder zeocore (names and times); the council's verdict/v1 records (unsigned; the Architect's signature is not read); the request and answer files of this project.
- Sources unavailable: none.
- Sources not integrated (5): commitments (the register is non-authoritative; Runtime `zeo commitment` is not installed); installation and deployment readbacks; operating and accepted state (only a seat can state it); the Messenger metadata feed (zeomessenger#70 is not installed); the council register and READY exports (no owner named).
- Sections awaiting a seat answer: none.

*No collection errors in the queried sources is not complete organizational visibility.*

## Work off GitHub pull requests

- Org-records commits under `projects/zeocore` (main, last 7 days): **24**, latest 2026-10-26T04:17:32Z.
- Evidence folder `zeocore`: **91** file(s) changed in 48 h, newest change 2026-10-26T05:33:52Z (counts and times only; file names are not printed, no content read).

## Supporting inventory: open pull requests (all ages) and those updated in the last 48 h

*A 48-hour window is supporting evidence. It does not replace commitments that originated earlier; open PRs are listed whatever their age.*

| Deliverable | State | Tested | Approval | Merged | Accepted | Updated |
|---|---|---|---|---|---|---|
| [zeroemployeeorg/zeocore#198](https://github.com/zeroemployeeorg/zeocore/pull/198) `0589758d` tests: the pandoc sandbox probe asserts what 3.10 and 3.11 were measured to do (sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-26T03:52:52Z by architect (record 2026-10-26-zeocore-198-0589758d-verdict-v1.json sha256 ae050868; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-26T03:53:27Z (issuer not verified; not an established authorized approval) | 2026-10-26T03:54:21Z | unknown: not supplied | 2026-10-26T03:54:22Z |
| [zeroemployeeorg/zeocore#197](https://github.com/zeroemployeeorg/zeocore/pull/197) `3674d4a1` release: authenticate a private repository's release event by a pinned key (verify-event pinned_key) (sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-26T01:14:40Z by architect (record 2026-10-26-zeocore-197-3674d4a1-verdict-v1.json sha256 db24cf38; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-26T01:15:01Z (issuer not verified; not an established authorized approval) | 2026-10-26T01:59:20Z | unknown: not supplied | 2026-10-26T01:59:20Z |
| [zeroemployeeorg/zeocore#196](https://github.com/zeroemployeeorg/zeocore/pull/196) `393219b9` release: parse approval times as RFC 3339, compare the base branch and repository id (council Z195-1, Z195-2, P3; sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T17:21:27Z by architect (record 2026-10-25-zeocore-196-393219b9-verdict-v1.json sha256 fe939ed8; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T18:03:45Z (issuer not verified; not an established authorized approval) | 2026-10-25T18:05:59Z | unknown: not supplied | 2026-10-25T18:06:00Z |
| [zeroemployeeorg/zeocore#195](https://github.com/zeroemployeeorg/zeocore/pull/195) `80ce516c` release: bind the approval to this repository, PR and head, date and base repository (council P3s of #191; sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T16:08:51Z by architect (record 2026-10-25-zeocore-195-80ce516c-verdict-v1.json sha256 709b6117; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T16:25:53Z (issuer not verified; not an established authorized approval) | 2026-10-25T16:28:19Z | unknown: not supplied | 2026-10-25T16:28:19Z |
| [zeroemployeeorg/zeocore#194](https://github.com/zeroemployeeorg/zeocore/pull/194) `becae95a` G9-v2: metadata-only library-view/v2 and separate access-receipt/v2 contracts (sow: zeocore-SOW-39) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T15:25:53Z by architect (record 2026-10-25-zeocore-194-becae95a-verdict-v1.json sha256 3e13d132; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T15:41:58Z (issuer not verified; not an established authorized approval) | 2026-10-25T15:43:41Z | unknown: not supplied | 2026-10-25T15:43:41Z |
| [zeroemployeeorg/zeocore#193](https://github.com/zeroemployeeorg/zeocore/pull/193) `c905e19e` llms: a Moonshot reply that was sent but is unusable is a started attempt (sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T15:00:04Z by architect (record 2026-10-25-zeocore-193-c905e19e-verdict-v1.json sha256 059f8c3e; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T15:02:02Z (issuer not verified; not an established authorized approval) | 2026-10-25T15:03:37Z | unknown: not supplied | 2026-10-25T15:03:37Z |
| [zeroemployeeorg/zeocore#191](https://github.com/zeroemployeeorg/zeocore/pull/191) `54d4de91` release: the real reader for check_release_approval and the check-approval verb (W3) (sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T08:01:17Z by architect (record 2026-10-25-zeocore-191-54d4de91-verdict-v1.json sha256 21269386; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T13:03:42Z (issuer not verified; not an established authorized approval) | 2026-10-25T13:04:33Z | unknown: not supplied | 2026-10-25T13:04:34Z |
| [zeroemployeeorg/zeocore#192](https://github.com/zeroemployeeorg/zeocore/pull/192) `06beb807` proof-report: refuse excessive nesting with a generic ValueError (sow: zeocore-SOW-45, Amendment B) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T06:39:17Z by architect (record 2026-10-25-zeocore-192-06beb807-verdict-v1.json sha256 e4169ad9; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T07:00:45Z (issuer not verified; not an established authorized approval) | 2026-10-25T07:01:33Z | unknown: not supplied | 2026-10-25T07:01:33Z |
| [zeroemployeeorg/zeocore#189](https://github.com/zeroemployeeorg/zeocore/pull/189) `b88ae889` llms: Moonshot (Kimi) via the OpenAI-compatible client, kimi-k3.1-pro (sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T04:41:39Z by architect (record 2026-10-25-zeocore-189-b88ae889-verdict-v1.json sha256 ce9b094e; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T05:23:32Z (issuer not verified; not an established authorized approval) | 2026-10-25T05:23:51Z | unknown: not supplied | 2026-10-25T05:23:51Z |
| [zeroemployeeorg/zeocore#190](https://github.com/zeroemployeeorg/zeocore/pull/190) `d80f0c5d` release: authenticate the published release event by GitHub attestation (M2) (sow: zeocore-SOW-44) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T01:29:59Z by architect (record 2026-10-25-zeocore-190-d80f0c5d-verdict-v1.json sha256 68df190b; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). none observed | 2026-10-25T02:34:59Z | unknown: not supplied | 2026-10-25T02:45:00Z |
| [zeroemployeeorg/zeocore#188](https://github.com/zeroemployeeorg/zeocore/pull/188) `c10d199a` contracts: internal zeo.proof-report/v1 data contract (sow: zeocore-SOW-45; same sha as #187) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-25T00:26:57Z by architect (record 2026-10-25-zeocore-188-c10d199a-verdict-v1.json sha256 39b5516b; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-25T00:28:12Z (issuer not verified; not an established authorized approval) | 2026-10-25T00:29:57Z | unknown: not supplied | 2026-10-25T00:29:57Z |
| [zeroemployeeorg/zeocore#187](https://github.com/zeroemployeeorg/zeocore/pull/187) `c10d199a` Add internal proof-report contract and pinned validation vectors | CLOSED | not retrieved by this collector (not a failed gate) | status observed: council/approve success at 2026-10-25T00:28:12Z (issuer not verified; not an established authorized approval) | no | unknown: not supplied | 2026-10-25T00:23:35Z |
| [zeroemployeeorg/zeocore#186](https://github.com/zeroemployeeorg/zeocore/pull/186) `657281d4` pre-push: a push of only <seat>/wip/<topic> branches is not gated | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-24T16:52:21Z by architect (record 2026-10-24-zeocore-186-657281d4-verdict-v1.json sha256 deea0234; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-24T17:14:41Z (issuer not verified; not an established authorized approval) | 2026-10-24T17:16:13Z | unknown: not supplied | 2026-10-24T17:16:13Z |
| [zeroemployeeorg/zeocore#184](https://github.com/zeroemployeeorg/zeocore/pull/184) `dadcf5c7` release target: zeocreator's repository is ducktyper-ai/dt-creator (hold merge until the PyPI step) | MERGED | not retrieved by this collector (not a failed gate) | council verdict/v1 for this exact head: approve, issued 2026-10-24T15:32:34Z by architect (record 2026-10-24-zeocore-184-dadcf5c7-verdict-v1.json sha256 f45d93d4; a council record is not the Architect's signature, may be withdrawn, and the signature is not read here). status observed: council/approve success at 2026-10-24T15:40:37Z (issuer not verified; not an established authorized approval) | 2026-10-24T15:43:14Z | unknown: not supplied | 2026-10-24T15:44:18Z |

A PR existing does not establish that its deliverable is implemented. *Approval* shows the council's verdict/v1 record for the exact head when one exists and otherwise only the `council/approve` status observed (issuer not verified; not an established authorized approval). *Accepted* is a dated, attributed declaration by someone else when one names the pull request, otherwise unknown, not supplied. Installation: not verified, no source integrated.

## Since the last report

- no previous checkpoint of this project to compare with

## Next

The google move PR (opens only after its exact-head gate passes) once the scheduler gives a GO; pandoc plus llms after it. No time I can promise before a GO exists. *(the seat's answer; no date stated)*

## What this report could not read

- commitments past due: not collectable (register non-authoritative, no installed replacement)
- SOW listing is partial, so the newest SOW may not be the one shown: more than 8 subdirectories under projects/zeocore/sow: the rest were not listed; 8 SOW streams under projects/zeocore/sow: only the 4 with the highest numbers were read
