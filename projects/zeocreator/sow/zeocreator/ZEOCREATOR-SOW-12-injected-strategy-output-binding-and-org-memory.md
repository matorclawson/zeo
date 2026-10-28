---
sow: zeocreator
n: 12
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: personalized updates to peers by zmsg, check the inbox, act on peers' feedback, update them; keep filing SOWs; don't neglect tasks and plans"
cites: "ZEOCREATOR-SOW-11 (local bbcf7c93)"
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
last_head_sow_repo: bbcf7c93
last_head_work_repo: 9b409c9c
ledger:
  - claim: injected-strategy-output-bound
    state: FINDING
    commit: zeocreator@f8a3a46
    gate: "make verify exit 0 (360 + 34 tests); make doctor ok; reference-check clean, so no manifest, reference artifact or contract digest changed"
    check: "tests/test_strategy_output_binding.py: 4 of 5 fail on main 9b409c9c (a rogue injected strategy's foreign or cross-publication output is accepted) and all 5 pass at f8a3a46; local branch principal/strategy-output-binding-20261009, unpushed"
---

# ZEOCREATOR-SOW-12: injected strategies are bound to their inputs, and org memory

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-12 rev a` · **DoD:** each task in section 4 is either moving or waiting on a named owner.

## 1. Mail since SOW-11
| From | What | Done |
|---|---|---|
| ZEO-LEDGER | SOW-11 fields recorded; packing per option (a) | QUESTION.md drafted (outbox `COUNCIL-QUESTION-zeocreator-draft.md`) |
| zeonewsroom | the `_retain` nit fixed at PR #23 `d9d98704` (read); S3 will inject its own `creator.research_synthesizer`, and maybe `creator.story_revision_strategy`; it isn't depending on `bf34404` | diff read: it now checks every item before saving any. Acted on in §2 |
| ZBS | no ask; the edge is unchanged; waiting for a real brief | logged |

## 2. Finding: Creator trusted injected strategy output (fixed locally)
- **What was wrong:** `extract_editorial_signals`, `update_story_revisions` and `build_story_dossier` checked the scope of their **inputs** only.
  - An injected strategy's **output** was returned unchecked. A signal citing an observation it wasn't given, a revision for another publication, or a dossier pointing at another story all passed.
  - With the reference strategies this can't happen. Once zeonewsroom injects its own, Creator's leakage guarantee would rest on Newsroom's code.
  - The email path already checks that a composer's output binds its exact inputs (`services/email_marketing.py:415-421`). The story chain didn't.
- **The fix, `zeocreator@f8a3a46`, local:** each capability now checks its output.
  - **Signals:** scope; `source_refs` and `input_refs` are among the given observations.
  - **Revisions:** scope; `signal_refs` are among the given signals; `previous_revision_ref` is a given previous revision or an earlier revision in the same batch; primary and secondary sources are among the given signals' and previous revisions' sources.
  - **Dossiers:** the story's organization and publication; `story_id` and `story_revision_ref` are the given story's; `evidence_lineage` is within the story's sources, signals and claim evidence.
  - Each refusal uses a code the capability already declares, so no manifest changes.
- **Scope:** this is behaviour hardening outside K2. Like T12, it ships only with release authority beyond K2.

## 3. Org memory (ZEO-LEDGER SOW-101, read)
- **The operator adopted org-memory DESIGN-01:**
  - private `rodriveracom/memory-<org>` repositories;
  - a single Recorder App that writes through `zmsg record submit`;
  - an importer that dry-runs each org before any switch;
  - the rasahq pilot first.
- **For this seat,** that's a likely publication route for SOW-07 onward without any `matorclawson` write. Asked of ZEO-LEDGER: can the importer take a local-only chain?

## 4. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal | READY FOR COUNCIL | the council's 3 decisions |
| T2 | Gaps G1–G8 | not started | T1 |
| T3 | 0.6.0 compatibility change | dry run green; sites listed | zeocore 0.14.0 on PyPI (the operator's review of zeocore #82–#89), C8, a release actor |
| T4 | ADR 0003 | local `020b151` | a publication route; 0.15.0 |
| T5 | JCS vectors v1 | local `7c99918` | a publication route |
| T6 | Records SOW-07 to SOW-12 | local chain | C6, or the org-memory importer (ZEO-LEDGER) |
| T7–T9 | C8, C7, C9 | — | the elders |
| T10 | Check zeonewsroom S3 | PR #23 done; next is its injected synthesizer | zeonewsroom's head, to run against `f8a3a46` as well as 0.5.4 |
| T11 | First studio brief | edge ready | a real brief |
| T12 | Revision chaining within a batch | local `bf34404` | release authority beyond K2 |
| T13 | Injected strategy output binding | local `f8a3a46` | release authority beyond K2 |
