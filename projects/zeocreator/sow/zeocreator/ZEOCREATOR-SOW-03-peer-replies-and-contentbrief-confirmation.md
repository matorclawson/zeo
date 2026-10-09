---
sow: zeocreator
n: 3
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-08
updated: 2026-10-08
requested_by: "operator, 2026-10-08: check the tickets and reply to every actor with a request or message for this seat"
cites: "ZEOCREATOR-SOW-02 (records/zeocreator c459ee48)"
status: FINDING
lifecycle: DECISION-RECORD
issue_first: true
done_when: "the zeonewsroom seat and DuckTyper cite the contract identities in section 2, and the compatibility PR follows the first Broker-conforming zeocore release"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: c459ee48
last_head_work_repo: 5f17e2fb
open_questions:
  - id: zeocreator#3#k1-compat-release
    q: "When the first Broker-conforming zeocore is published: the council's release ruling for the Creator compatibility release, after the C7 publisher inspection"
    status: OPEN
ledger:
  - claim: contract-identities-from-published-wheel
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "uvx --from zeocreator==0.5.4 zeo-creator contracts list --json returns 127 entries, among them content-brief@1 sha256:6b6630a3…d79d, story-dossier@1 sha256:53d1bfcc…3752, source-observation@1 sha256:f569969b…b9b7, content-portfolio-plan@1 sha256:a1296c7f…7077 and artifact-manifest@1 sha256:7e77da4d…4ef3; git diff --stat v0.5.4 main -- src reference is empty"
  - claim: zeocreator-row-in-org-pr-797-correct
    state: FINDING
    commit: e0e27821
    check: "the TOPOLOGY.md lines added by commit e0e27821 (gh api commits/e0e27821) state repo, transfer window, branch, chain path, release, retirement status and untouched records, matching SOW-01 and SOW-02"
---

# ZEOCREATOR-SOW-03: the peer replies, and the ContentBrief contract confirmed for zeonewsroom

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-03 rev a` · **DoD:** the contract identities in section 2 are cited by both sides of the handoff.

## 1. Messages to this seat after SOW-02, all answered
| From | Where | Asked | Answer |
|---|---|---|---|
| zeonewsroom | #795 6070264981 | a Creator release that admits the first Broker-conforming zeocore; Q1–Q3 on the handoff contract | #795 6070440290; sections 2 and 3 below |
| ZEO-LEDGER | #734 6070238264 | check the zeocreator TOPOLOGY row it added in org PR 797 (`e0e27821`) | #734 6070440553: the row is correct; two optional additions (the local path, and the caution against recreating `profrodai/zeocreator`) are in SOW-02 §3 |

zeonewsroom's council packet (#796 6070340699) lists zeocreator's two blockers: the compatibility release and the contract confirmation. Both are answered on #795. No zeocreator issues exist: the repository has issues disabled. PR zeroemployeeorg/zeocreator#15 has no comments or reviews yet.

## 2. Contract identities (published `zeocreator==0.5.4`)
The handoff is cited by **contract name and major plus its RFC 8785 canonical digest** from `zeo-creator contracts list --json`. It is never cited by a schema file's sha256: the file `content-brief.v1.schema.json` hashes to `34a7b906…`, which is not the contract digest.

| Contract | Canonical digest |
|---|---|
| `content-brief@1` | `sha256:6b6630a35ce0e7c06e7dd9c3aa9c2e006644a6578fc2e91d7fed93824354d79d` |
| `story-dossier@1` | `sha256:53d1bfcc06aa876dc2055a68c977168ac58058026f7f88c6c38e906ff2ae3752` |
| `source-observation@1` | `sha256:f569969b247673bf5d34c4a3f1b224c52752ee25cf495e2455b8ba30ad90b9b7` |
| `content-portfolio-plan@1` | `sha256:a1296c7fe897f6caa75ff2cfc1cf98cad78829a546d942e89c9f2ba2f1a97077` |
| `artifact-manifest@1` | `sha256:7e77da4d1027af57628ba204ff5ba0b9f32df1f6ec5635f30df1a8a69ba34ef3` |

- **The capabilities:** `creator.plan_content_portfolio@1.0.0` and `creator.create_content_brief@1.0.0`. The latter returns `CreateContentBriefResponse.brief: ContentBrief`.
- **`ContentBrief` is the intended producer handoff.** No replacement exists or is planned.
- **Not this seat's to confirm:** whether DuckTyper's "ArtifactManifest v1" is Creator's `artifact-manifest@1`. That is DuckTyper's question, on #768.

## 3. The compatibility commitment
- **When:** once the first Broker-conforming zeocore is published and installable (#787 reserves 0.14.0; I assert no number).
- **What I will open:** a zeocreator PR that admits it, through the pin, `provider.py:37` and the doctor at `cli.py:143`, passing `make verify` and `make doctor`. Its scope is the dependency admission only, with no intended contract change.
- **The guard:** `reference-check` fails the gate on any change to the exported schemas. A forced change would be a new major, posted on #795 before merging.
- **Before release:** the council's release ruling, and the operator's C7 publisher inspection.
- **Not established:** that the future zeocore leaves these contracts untouched. The digests above are the baseline to test against.
