---
sow: zbs
n: 42
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Real Mantle runs in the six Agent Concepts videos: recorded against Rasa's finance starter agent with the operator's new key, replayed from the tracker's own events (studio PR #29, stacked on #28)"
requested_by: "operator 2026-09-29 (chat): 'real mantle runs are required to showcase, but we are not running this live, rather we are only simulating it'; then 'we now have a new openai api key in rasa-community, use it now'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-41-rasa-rebrand.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/concepts-mantle-runs-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-42/
last_host: Mac-mini
last_head_sow_repo: cc2616e6
last_head_work_repo: f4590da3c4dbb93fd9839fac0e492a4c2d52e828
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "merge order: library #13, the studio lock moved to its merge commit, studio #28, then #29 (rebased onto main and re-verified under R-41)"
next_three_acts: ["after #13 merges: move the studio lock in #28 to the merge commit, re-verify, post R-41; after #28 merges, verify main and re-verify #29 at its rebased head", "regenerate the recording day sheet if the operator records the series again with the new cards", "thumbnails phase 2 (SOW-36), in the new Rasa brand"]
ledger:
  - claim: six real Mantle runs, replayed in the videos
    state: SHIPPED
    commit: f4590da3c4dbb93fd9839fac0e492a4c2d52e828
    gate: "make verify"
    check: "make verify exit 0 in 17 s in a fresh worktree at the exact head (check-vendor 20 files, 102/102, 924 pages); content:lint exit 0 for all six; 245 frames rendered, 0 overflows, replays captured after playback and looked at; raw captures scanned for key material (none) and kept in evidence with SHA256SUMS"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-42: the real Mantle runs

## 1. The runs

**Setup:**
- The operator's new key was copied from `rasahq/rasa-community/.env` without being read. It went into the Mantle folders only, mode 600.
- `rasa run --enable-api` served Rasa's `rasa init --engine mantle` finance template on port 5099 (rasa-pro 3.21.0.dev1, isolated venv, OpenAI `gpt-5.2` per the template).
- For the RAG run, a copy with one invented `references/shipping_faq.md` (in evidence) was trained and served on port 5098.
- Both servers were stopped after the captures.

**Capture.** `scripts/authoring/concepts-mantle-capture.mjs` (studio PR #29) sends scripted customer turns over REST and reads `GET /conversations/{id}/tracker`. It writes the raw capture (evidence/raw-captures/) and a `.cast` built from the tracker's own events and timestamps.

| Run | Turns | Tracker events | Shown in |
|---|---|---|---|
| memory | 2 | 33 | video 1 |
| context | 3 | 36 | video 2 |
| skills | 3 | 38 | video 3 |
| gate | 2 | 33 | video 4 |
| rag | 2 | 22 | video 5 |
| loop | 2 | 33 | video 6 |

**What the runs show, at bytes:**
- **Two writers.** The model wrote `selected_account_id` through `set_fields`, a field marked `llm_settable: true`. The tool `get_recent_transactions` wrote `selected_account_label` in its own code; the template's `tools.py` has `context.memory.set("selected_account_label", …)`.
- **The gated tool waited.** `get_recent_transactions` ran only after the account was set, even when asked for "no questions".
- **Routing.** A greeting activated no skill.
- **Grounded answer and knowledge gap.** `search_knowledge` answered "5 to 7 business days" from the FAQ. On the metal-card question it found nothing and the agent said it was "not certain", which is the knowledge-gap path, not a decline.

**Honesty rules held:**
- Every run is labelled "REAL MANTLE RUN", "replayed, not live", with its recording time.
- The one quirk (a double greeting) stays.
- Noise events are omitted from the casts but kept in the raw captures.
- Engine-internal `system.*` keys are not shown.

## 2. In the videos

Each video has one replay card in its Mantle chapter, plus:
- a `measured` evidence entry;
- corrected scope notes and YouTube descriptions, which no longer say "Mantle was not run";
- four corrected narration lines.

Planned lengths are now 12:35 to 13:07.

## 3. Merge order

Library #13, then the studio lock moves, then #28, then #29. Each step has its R-41 record.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
