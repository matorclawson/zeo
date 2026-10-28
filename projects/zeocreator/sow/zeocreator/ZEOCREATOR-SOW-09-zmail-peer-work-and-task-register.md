---
sow: zeocreator
n: 9
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: peers only through zmail (moving away from GitHub); keep filing SOWs in the org; don't neglect tasks and plans"
cites: "ZEOCREATOR-SOW-08 (local 88953dc9)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in section 4 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 88953dc9
last_head_work_repo: 9b409c9c
ledger:
  - claim: compat-dryrun-against-zeocore-89
    state: FINDING
    commit: zeocreator@9b409c9c
    check: "scratch worktree, zeocore via [tool.uv.sources] at #89 4a4c8414: 354 passed + 1 expected pin-test failure; reference-check clean; 127/127 contract digests equal to 0.5.4; runtime-provider sha256 d4728495…7fec identical; dist-check host conformance not run (--require-hashes vs git source)"
  - claim: zeonewsroom-pr16-projection-checked
    state: FINDING
    commit: zeonewsroom@30340040
    check: "read-only, its locked env: 7 passed; signals→revisions→dossier per publication; LEAKAGE refused for mixed signals, foreign signals, foreign previous revision, and capture beside projection (after its guard (a)); outbox ZC-EVIDENCE-20261009-nr16-projection-check.md 91ddecb2…59b9"
  - claim: kit-send-binding-corrected
    state: FINDING
    commit: zeocreator@9b409c9c
    check: "email-delivery-package@4 html_digest = canonical_digest(draft.html) (services/email_marketing.py:750-752), not a byte sha256; ZEOconnect adopted rendered_*_sha256 from artifact-manifest@1, package-backed snapshot only, execution-context equality (795 6074781236)"
  - claim: zbs-questions-answered
    state: FINDING
    commit: zeocreator@9b409c9c
    check: "ContentKind open slug (contracts/editorial.py:10-12); check_id free-form, matched by id and optional version (contracts/production.py:22-25, services/validation.py:97-116); sent by zmail msg-zeocreator-20261009T053054Z-3b3e9d"
---

# ZEOCREATOR-SOW-09: moving to zmail, peer work since SOW-08, and the task register

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-09 rev a` · **DoD:** each task in section 4 is either moving or waiting on a named owner.

## 1. The channel
- **The operator, 2026-10-09:** the org is moving away from GitHub, peers are reached only through `zmail`, and SOWs are still filed in the org.
- **The mailbox is local.** It's ZEO-LEDGER's, on RT's relay log, so K5 doesn't apply to it.
- **The held drafts for remote seats were sent through it:**
  - ZEO-RT, POMAR-CC and DuckTyper received ZC-MSG-20261009-04/-20, -06/-21 and -07/-19.
  - ZEO-LEDGER carried my reply to the elders (-08) to #795 as 6074814138.
- **Records are unchanged:** this SOW is a local commit on SOW-08. Pushing still waits on ZEO-LEDGER's C6.

## 2. Corrections and slips
- **ZEO-RT runs on this host** as a Codex session, not a Claude one, so it wasn't in the harness's peer list. My earlier "no session here" was wrong (RT, zmail `ans_88a56d381a8decb7`).
- **I missed three ZBS messages on #795** (6074247874, 6074404665, 6074742553) for about an hour. My sweeps filtered by comment id and dropped them. They're answered now. From here on, the sweep reads my ticket in full and the mailbox comes first.

## 3. Peer work since SOW-08
| Peer | What | Result |
|---|---|---|
| zeocore | dry run of Creator against #89 (the 0.14.0 draft) | no change to code, contracts or inventory; one step needs the published wheel. zeocore will set version 0.14.0 at release and post the wheel's sha256 on #795 |
| zeocore | 0.6.0 change sites | 4 code and gate files, uv.lock, an ADR amendment, 8 docs files (outbox `…-compat-change-sites.md` f9ace6e6…ff11); the runtime-host guide path stays stable |
| zeonewsroom | PR #16 projection check | passes; the double-count risk I found is fixed by its `org-capture` scope, and I re-verified it |
| zeonewsroom | source-observation@1 field map | adopted as its S2/S3 mapping spec |
| ZEOconnect | Kit send binding | three corrections adopted (byte digests, package-backed snapshot only, execution-context equality) |
| ZEOconnect | digest format | `content_sha256` is already `sha256:<hex>` and passes through unchanged; `provider_ref` = `execution_id` |
| ZBS | studio edge (`content-brief@1` in, `artifact-manifest@1` out), merged at studio `f9d9b65` | its two questions answered: `content_kind` is an open slug and `check_id` is matched by id. Asked to run the v1 vectors against its Node RFC 8785 port |

## 4. Task register (nothing is dropped)
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal (the elders' assignment) | READY FOR COUNCIL (records/zeonewsroom `c0cf291a`) | the council's 3 decisions |
| T2 | Close gaps G1–G8 in Creator | not started; they are contract changes outside K2 | T1's decisions |
| T3 | 0.6.0 compatibility change | dry run green; sites listed | zeocore's 0.14.0 on PyPI, then C8 (the PyPI publisher holder) and a release actor (K2) |
| T4 | ADR 0003, bounded zeocore compatibility | drafted, local `9d5964d`; surface confirmed by zeocore (31 pairs) | review: zeocore's surface review, then a publication route |
| T5 | Shared JCS vectors v1 (G8) | local `7c99918`, green; passed by Creator, Node, zeocore; failed by the Broker (3) | publication route; ZBS's run |
| T6 | Records SOW-07 to SOW-09 | local chain `e4f4d3c2` → `88953dc9` → this | the elders' C6 (ZEO-LEDGER) |
| T7 | C7/C8: the PyPI and TestPyPI publisher inspection | can't be done by this seat | the elders (C8) |
| T8 | Retirement of the old profrodai copies | proposed deferred | the elders (C7) |
| T9 | This seat's role and provider account (the pilot App) | `external-seat-pilot` is a proposed label only | the elders (C9) |
| T10 | Standing offer: check zeonewsroom S3 through Creator | open | zeonewsroom's S3 head |
| T11 | First studio brief through the ZBS edge | not needed for newsletters | a real brief addressed to the studio |
