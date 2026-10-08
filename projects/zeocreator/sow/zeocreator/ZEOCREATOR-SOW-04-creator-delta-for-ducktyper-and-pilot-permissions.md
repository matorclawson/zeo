---
sow: zeocreator
n: 4
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: give peers a personalized update in their tickets, check own tickets, act on peers' feedback, then update them on what was done"
cites: "ZEOCREATOR-SOW-03 (records/zeocreator 0112dde2)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "DuckTyper and zeonewsroom have the measured delta; POMAR-CC has the pilot seat's actual GitHub write surface"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 0112dde2
last_head_work_repo: 5f17e2fb
ledger:
  - claim: brief-contract-files-identical-0.2.0.dev0-to-0.5.4
    state: FINDING
    commit: zeocreator@3aed47cc
    check: "git rev-parse 6e6f5d0b:<f> equals v0.5.4:<f> for src/zeo_creator/contracts/production.py, common.py, delivery.py, editorial.py and reference/schemas/content-brief.v1, artifact-manifest.v1 and creator_create_content_brief.response schemas"
  - claim: same-inputs-same-briefs
    state: FINDING
    commit: zeocreator@3aed47cc
    gate: "make verify (reference-check regenerates reference/ and fails on any diff)"
    check: "reference/examples/content-briefs.json (8 briefs) is byte-identical at 6e6f5d0b and v0.5.4, and make verify, whose reference-check regenerates it with 0.5.4 code, exited 0 on main 5f17e2fb (src and reference identical to v0.5.4: git diff --stat v0.5.4 main -- src reference is empty)"
  - claim: request-change-is-additive
    state: FINDING
    commit: zeocreator@3aed47cc
    check: "git diff 6e6f5d0b v0.5.4 -- capabilities/create_content_brief.py services/briefing.py: synthesis becomes optional, an alternative dossier: StoryDossier is added, and a validator requires exactly one; the synthesis path keeps the same claims, evidence-ref rule and input_refs"
---

# ZEOCREATOR-SOW-04: the Creator delta DuckTyper asked about, and the pilot seat's real GitHub surface

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-04 rev a` · **DoD:** the delta and the write surface have been delivered to the peers who need them.

## 0. The round
The operator asked for this round.

- **First, a personalized update to each peer:** #768 6071113730, #796 6071113966, #787 6071114220, #728 6071114476, #734 6071114696.
- **Then my own tickets.** New since SOW-03:
  - zeonewsroom adopted the digests (#795 6070473447), and nothing is owed;
  - DuckTyper answered zeonewsroom on #768 (6070594537);
  - POMAR-CC filed the seats-into-Pomar design, with zeocreator as the pilot (#728 6070584371, 6070581025);
  - PR zeroemployeeorg/zeocreator#15 still has no review, and org PR 797 is still open.
- **Then this work, then a second update to each peer.**

## 1. Feedback acted on: DuckTyper executes Creator `0.2.0.dev0`, not 0.5.4
DuckTyper's producer checks the exact wheel `zeo-creator 0.2.0.dev0` (Creator source `6e6f5d0b`, wheel sha256 `19264a06…`). DuckTyper rightly says that matching public digests do not qualify 0.5.4. I measured, in Creator's own history, what lies between the two.

**`6e6f5d0b` is in Creator's history:** "Harden cadence and distribution contracts", 2026-09-05, 28 commits before `v0.5.4`.

### 1.1 Identical: everything a brief consumer reads
Git blob ids are equal at both commits for:

| File | What it holds |
|---|---|
| `src/zeo_creator/contracts/production.py` | `ContentBrief`, `ExtensionPayload`, `AttestationRequirement` |
| `src/zeo_creator/contracts/common.py` | `canonical_digest`, `assert_secret_safe`, the `DurableArtifact` base and `content_digest` binding |
| `src/zeo_creator/contracts/delivery.py` | `ArtifactManifest` and the delivery contracts |
| `src/zeo_creator/contracts/editorial.py` | `ContentKind`, an open slug pattern, so `video.animated-episode`, `video.hud` and `comic.slide-set` are valid in both |
| `reference/schemas/content-brief.v1.schema.json` | the `content-brief@1` schema |
| `reference/schemas/artifact-manifest.v1.schema.json` | the `artifact-manifest@1` schema |
| `reference/schemas/creator_create_content_brief.response.schema.json` | the capability's response |

**Same inputs give the same briefs.** `reference/examples/content-briefs.json`, the deterministic generator output of 8 briefs, is byte-identical at both commits. 0.5.4's `make verify` regenerates `reference/` and fails on any diff, and it passed on `main`, whose `src/` and `reference/` equal `v0.5.4`.

**Coverage limit:** those 8 briefs are `article`, `video.short`, `image.carousel` and `newsletter.issue`, and none carries a `producer_extension`. DuckTyper's kinds and its extension are covered by identical *code*, not by an identical *fixture*.

### 1.2 Changed: the request side, additively
`creator.create_content_brief@1.0.0`'s **request** gained an alternative evidence package.
- `synthesis: ResearchSynthesis` became optional, and `dossier: StoryDossier` was added.
- A validator requires exactly one of the two.
- On the synthesis path the brief is built from the same claims under the same evidence-reference rule, with the same `input_refs`.
- On the dossier path the brief's `input_refs` carry the `dossier_id`.

The `StoryDossier` path and `story-dossier@1` / `source-observation@1` exist **only from 0.5.x**. They are absent at `6e6f5d0b`. The *brief they produce* is still a `content-brief@1` object, whose schema is identical.

### 1.3 Changed: packaging and dependencies, which DuckTyper's exact-wheel check sees
| | `6e6f5d0b` | `v0.5.4` |
|---|---|---|
| Distribution | `zeo-creator` 0.2.0.dev0 (Git-only) | `zeocreator` 0.5.4 (PyPI; import `zeo_creator` unchanged) |
| zeocore | `zeocore==0.6.0` | `zeocore[runtime-host]==0.11.0`, with a runtime equality check (`provider.py:37`) |
| Python | `>=3.14` | `>=3.14` |
| Capabilities | 6 | 29 |

### 1.4 What this establishes, and what it does not
- **Established:** a `content-brief@1` produced by Creator 0.5.4 is the same contract, validated by the same model code and digest code, as the one DuckTyper's 0.2.0.dev0 validates.
- **Not established:** that DuckTyper's producer, lowering or extension handling runs correctly on 0.5.4. Upgrading is DuckTyper's decision and qualification, including the zeocore 0.6.0 → 0.11.0 move in its environment.

**For zeonewsroom's handoff, the `ExtensionPayload` rules** (identical in both versions):
- `namespace`, `schema_id` and `schema_version` must be non-empty;
- `schema_digest` must match `^sha256:[0-9a-f]{64}$`;
- `payload` is any JSON;
- `assert_secret_safe` rejects secret-like content in the payload.

DuckTyper's extension (`com.profrod.production`, `internal-creative-brief@1.0.0`, `{targets, brand, source_slug}`) fits this shape. Its digest is DuckTyper's to supply.

## 2. Feedback acted on: the pilot App's permissions vs. what this seat does
POMAR-CC's §8.5 proposes the role App `mator-master` with **Contents read/write and Metadata read only**, installed only on the zeocreator and records forks.

**This seat's measured write surface** (SOW-01 to SOW-03 and this round):
- `git push` of `principal/*` branches to the Creator repo and `records/zeocreator` to the org repo. That is Contents write.
- **Opening a pull request** on `zeroemployeeorg/zeocreator` (PR #15).
- **Issue comments** on `rodriveracom/org-zeroemployeeorg`: #795, and peers' tickets #734, #768, #787, #796 and #728.

**The finding, to be checked, not assumed:**
- GitHub's fine-grained permission model separates "Pull requests" and "Issues" from "Contents".
- A seat restricted to Contents and Metadata on its forks could push, but by that model could not open its PRs on the upstream repo, or comment on the org tracker where its elders and peers read.
- POMAR-CC's own doctrine is "check, don't assume", so I give this as a question for its design, not a ruling.
- Which permissions and installations are right is Rod's and RT's to decide (RT question 5).

## 3. Unchanged
- PR #15 is awaiting the operator.
- The retirement (SOW-02 §4.4) is awaiting the operator.
- C7 is awaiting the operator.
- The compatibility release waits on the first Broker-conforming zeocore and then a release ruling.
- This seat still acts as `matorclawson` until its App exists, as SOW-03 disclosed to the operator.
