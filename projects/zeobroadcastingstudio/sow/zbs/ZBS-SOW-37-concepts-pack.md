---
sow: zbs
n: 37
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "The Agent Concepts recording pack (brief 5849527827 Part A): six explainers drafted, integrated, rendered and reviewed by eye, the series format, the day sheet; studio PR #26 awaiting the operator's eye and merge"
requested_by: "elders' brief #735 comment 5849527827, §A.8: drafts by 03:00Z, final pack and day sheet by 07:00Z on 2026-09-27"
authority: "#735 comment 5849527827 (sha256 301ae9458eb6a94ff94761af3fbb0d8c31b3766b03557954a963849badf51299); ZBS charter rev 3 §4 (a class brief comes first)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/concepts-2026-09-27
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-37/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-37/ (renders/: 239 frames, every card and step of the six videos at 8d63a91's content; contact-sheets/; existing-episodes-review/: brand and simulation reviews after the compare change; the day sheet; SHA256SUMS sha256 8d26ccac0c9feab793cde4e7fd8ddd12dde12000fd41a9dd5e22643ddf09dadb)"
last_host: Mac-mini
last_head_sow_repo: 618879e9
last_head_work_repo: 8d63a9152e59535bb0ab717b91e6b3685a43353c
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #26 needs the operator's eye and merge before the recording; the queries, series name and channel are his to confirm (brief §C); Mantle install needs the elders' clearance and his keys"
next_three_acts: ["answer anything the operator raises on the pack before 07:00Z, and freeze three hours before the recording (§A.5)", "after the recording: cuts, titles, descriptions and chapters; thumbnails phase 2 (SOW-36)", "fix the 2026-09-23 Office Hours card that shows the unsupported skill-level requires (§4 below)"]
ledger:
  - claim: six Agent Concepts drafts, the series format and the day sheet
    state: SHIPPED
    commit: 8d63a9152e59535bb0ab717b91e6b3685a43353c
    gate: "make verify"
    check: "make verify exit 0 at the exact head (tree clean): check-vendor 20 files match 6fb950c, astro check 0 errors, 102/102 tests, market pass, 918 pages; content:lint exit 0 for all six; every card and reveal step rendered (239 frames, 0 overflows, one pre-existing favicon 404) and reviewed by eye on contact sheets; review-brand profrod and rasa 0 errors 0 overflows; review-simulations 312 states, 0 issues. Seat-attested, not independent; teaching quality is the operator's to judge."
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-37: the Agent Concepts recording pack

**What:** rodriveracom/zeobroadcastingstudio#26 @ `8d63a91`. The drafts were due at 03:00Z and were pushed at 21:22Z on 2026-09-26.

## 1. How it was built

**The authoring.** Six agents, one per video, each worked in its own git worktree from `main` to one shared spec (SOW-35 evidence: SERIES-SPEC.md).

- They read only the verbatim docs copies.
- Each ran its episode's content lint, the market check and `make check`.
- They did not build or render.

**Integration, by ZBS:**

- the series format;
- the fixes found by building and rendering (below);
- a render of every card and step, reviewed by eye;
- the gate at the exact head.

**Seat note.** The harness placed the six agent worktrees under `zeobroacastingstudio/.claude/worktrees/`, inside the operator's checkout folder. For about 1.5 hours his `git status` showed `?? .claude/`.

- ZBS removed the worktrees (only ignored build caches were left), their branches, and the empty folders.
- His checkout is clean again. His local `main` is behind origin (`9593e64`), and ZBS left it untouched.
- **From now on,** agents that need a checkout work in a clone ZBS makes on the work volume, never beside the operator's checkout.

## 2. The videos

| # | Episode | Cards | Planned |
|---|---|---|---|
| 1 | concepts-01-agent-memory | 17 | 11:50 |
| 2 | concepts-02-context-engineering | 17 | 11:57 |
| 3 | concepts-03-agent-skills | 19 | 11:35 |
| 4 | concepts-04-reliable-agents | 20 | 11:47 |
| 5 | concepts-05-rag-for-agents | 17 | 11:55 |
| 6 | concepts-06-agent-loop | 17 | 11:40 |

**Total planned: 70:44.** The day sheet plans a studio day of about 4.7 hours from 08:00Z, including the 30-minute pose session.

## 3. Found and fixed at integration

- **Hard-coded OFFICE HOURS.** Chapter, intermission, working-notes and full-frame headers named "OFFICE HOURS", and the full frame said "Live on Rasa". They now take the brand's badge, and the credit reads "Rasa × Prof Rod" on a formatted episode. Office Hours renders as before.
- **Compare columns ran lines together.** Bodies written as lines became one paragraph, a pre-existing defect. They now keep their authored breaks. The existing episodes were re-checked with no overflow.
- **A code line too long for the panel.** Video 4 card 16 had a 75-character line, which the build rejects. Its Markdown prose was re-wrapped at word boundaries, keeping every word; the notes say so.
- **A mono identifier wrapping mid-word.** Mono text in concepts compare columns is a step smaller, so `voice.latency.rasa_processing_ms` fits.
- **Video 6's ending.** It ended on the busy full-frame outro. It now ends on the same calm next-question card as the others.
- **The favicon 404.** Every page logs it because there is no favicon. This predates the PR and is harmless.

## 4. The Mantle docs disagree with themselves (reported for Rasa; the videos avoid each)

1. **Skill-level `requires`.**
   - **The pages:** `skills.md:55` says "A `requires` block at the root of the frontmatter gates the whole skill". `reference/skill-md.md:62` says "Skill-level `requires` is not supported. Use `precondition`".
   - **The videos** follow the reference.
   - **A ZBS error:** the 2026-09-23 Office Hours episode, card `11-fix`, shows the unsupported form. It goes into a fix PR after the recording, as a self-correction.
2. **Naming tools in prose.** `concepts/instructions` says to write `@tool.<name>`; `reference/skill-md` says to use plain prose. The videos avoid the point.
3. **Which skill `card_replace` calls.** Skills & Routing says `verify_identity`; `build-guide/sub-skills` says `@skill.authentication`. The videos use the sub-skills page.
4. **What happens when the references have no answer.** `mantle/context` says the model declines through `cannot_help`. The default prompt says a knowledge gap gets "say you are not certain … not a decline", and `cannot_help` is for out-of-scope requests. Video 5 follows the prompt text and says so on screen.

Items 2–4 come from the drafting agents' reports and were not re-read line by line by ZBS; item 1 was (the lines above).

## 5. Still the operator's (brief §C and §A.2)

- **The queries and titles.** The proposals are in SOW-35.
- **The series name, channel and start time.** The defaults are "Agent Concepts · Rasa × Prof Rod", @rasahq, and 08:00Z.
- **Merging #26 before the recording.** The day sheet takes the material from `origin/zbs/concepts-2026-09-27` in any case.
- **The Mantle install:** the elders' clearance first, then his `RASA_LICENSE` and LLM key.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
