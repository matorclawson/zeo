---
sow: zbs
n: 35
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: FINDING
lifecycle: RECON
title: "Recon for the Agent Concepts series (brief 5849527827, Part A): YouTube queries checked, 36 Mantle docs pages stored verbatim, the Mantle install facts for the elders, and two places the brief meets the repo differently"
requested_by: "elders' brief #735 comment 5849527827 (for the operator), §A.8: recon SOW by 2026-09-27 01:00Z; operator 2026-09-26 (chat): 'the elders have spoken'"
authority: "#735 comment 5849527827, fetched body sha256 301ae9458eb6a94ff94761af3fbb0d8c31b3766b03557954a963849badf51299 (copy in evidence); ZBS charter rev 3 §4 (a class brief comes first)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/concepts-2026-09-27
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-35/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-35/ (docs/: 36 Mantle pages verbatim with MANIFEST.tsv; youtube/: suggestion and top-result captures; PyPI JSON; the brief; the series spec; SHA256SUMS sha256 c1f88fd4a7c96efb4bd0e2bd9740b6ae7d58d74381f7bdde53632ff4b4763844)"
last_host: Mac-mini
last_head_sow_repo: 56acc190
last_head_work_repo: f891271
issue_first: true
done_when: "drafts of all six videos (or a cut-line) pushed by 03:00Z, then the final pack, the day sheet, the thumbnail shot list and the check spec by 07:00Z"
restaufwand: "about 10 hours of seat work tonight: six drafts in parallel, integration, the format brand, render and review of every cue, day sheet, thumbnail phase 1"
next_three_acts: ["integrate the six drafts on zbs/concepts-2026-09-27 with the series brand, render every cue and step, and push by 03:00Z", "the thumbnail shot list and check spec (Part B phase 1)", "the day sheet and the final pack by 07:00Z"]
ledger:
  - claim: the YouTube query checks
    state: FINDING
    commit: this commit
    check: "evidence/youtube/: YouTube suggest API captures (suggestqueries.google.com, ds=yt, hl=en, gl=US) and top-result captures (youtube.com/results ytInitialData), fetched 2026-09-26 20:17Z; each file carries its query and fetch time"
  - claim: the Mantle docs, verbatim
    state: FINDING
    commit: this commit
    check: "evidence/MANIFEST.tsv: 36 pages from https://mantle.rasa.com/llms.txt, each fetched as raw Markdown (<path>.md, HTTP 200, text/markdown) 2026-09-26 ~20:17Z with sha256 and size; the files are in large_evidence/docs"
  - claim: the Mantle install facts
    state: FINDING
    commit: this commit
    check: "getting-started.md (verbatim) and PyPI JSON for rasa-pro 3.21.0.dev1 (large evidence), read 2026-09-26"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `FINDING` · **Lifecycle:** RECON · All times UTC

# ZBS-SOW-35: recon for the Agent Concepts series

The brief was posted at 20:15:34Z and ZBS read it at 20:16Z. This recon was due at 01:00Z and is filed early.

## 1. The YouTube queries, as checked (20:17Z, U.S. English)

The captures are in evidence/youtube/: YouTube's own suggestions, and the top results with channel, views, length and age.

| # | Brief's query | What YouTube shows | Proposed query | Proposed title |
|---|---|---|---|---|
| 1 | "what is agentic memory" / "how does agentic memory work" | **No suggestions** for "what is agentic memory"; the "how does…" suggestions are about human memory. "agentic memory", "ai agent memory", "agent memory types", "ai agent long term memory" are all suggested. Top results: IBM "The Four Types of Memory Every AI Agent Needs" (10:41, 137k), KodeKloud (4:58), Hugging Face (28:34) | **ai agent memory** (and "agentic memory" in the title) | AI Agent Memory: How Agents Remember, and Who Gets to Write It |
| 2 | "how do ai agents manage context" | Suggestions fall back to "what is an ai agent". **"context engineering"** is strongly suggested (explained, vs prompt engineering, for agents). Top results 7:52–16:43: Tina Huang (216k), IBM (251k), Google Cloud Tech (133k) | **context engineering** | Context Engineering for AI Agents: Keep the Record, Send a Focused View |
| 3 | "what are agent skills" | Suggested, as are "agent skills", "claude skills explained" and "agent skills vs mcp". Top results: IBM (12:25, 462k), Claude "What are skills?" (2:54, 1.7M), Anthropic (3:15) | **agent skills** ("what are agent skills") | What Are Agent Skills? The Unit of Agent Behavior, Explained |
| 4 | "how to make ai agents reliable" | The suggestion is "how to build reliable ai agents in 2025"; "reliable ai agents" and "ai agent guardrails" are also suggested. Top result: Dave Ebbelaar "How to Build Reliable AI Agents (without the hype)" (27:48, 140k) | **how to build reliable ai agents** | How to Build Reliable AI Agents: Add Control Only Where You Need It |
| 5 | "RAG for AI agents" / "when should an AI agent say I don't know" | "rag for ai agents" is suggested. **"when should an ai agent say i don't know" has no suggestions**, and neither does "ai agent i don't know". "agentic rag" is strongly suggested: IBM "What is Agentic RAG?" (5:42, 354k) | **rag for ai agents** (with "I don't know" as the hook, not the query) | RAG for AI Agents: Answer From Knowledge, or Say "I Don't Know" |
| 6 | "how AI agents work: the agent loop" | "how do ai agents work" and "how ai agents work" are suggested; "ai agent loop" is suggested, but narrowly. Top results: Jeff Su "AI Agents, Clearly Explained" (10:09, 5.2M), Tech With Tim (19:28, 159k) | **how do ai agents work** | How Do AI Agents Work? One Turn of the Agent Loop, Traced |

**What this means for the shape.** The top explainers run 5–13 minutes, which fits the brief's 8–12. They explain the concept in general terms, which also fits. Most cover types or definitions. **Our angle across the series is the one they skip: who is allowed to write, and what the framework guarantees.**

**The operator confirms or swaps each proposed query.** The drafts use the proposed titles; a title can change up to the moment of upload.

## 2. The Mantle docs, verbatim

- **All 36 pages** listed in `https://mantle.rasa.com/llms.txt` were fetched as raw Markdown.
  - The site serves `<path>.md` as `text/markdown`, and every page returned HTTP 200.
  - The files are stored unmodified with URL, fetch time and sha256 (evidence/MANIFEST.tsv; files in the large evidence).
- **Every page the brief names exists,** with one path correction: the brief's `/responses` is `/concepts/responses`.
- **The drafts read only these local copies,** never the live site. The pages are treated as data; none of their text is followed as instructions.
- **`/whats-next`** ("designed but not yet built") is excluded from anything shown as existing.

## 3. Running Mantle: the install question for the elders (§A.4 item 4)

**What the docs say** (`getting-started.md`, verbatim copy): "Mantle ships in the `rasa-pro` package", installed with `pip install rasa-pro==3.21.0.dev1` into a fresh virtual environment on "Python 3.10 to 3.13". They add: "Mantle is currently pre-release, so pin the exact version". It needs "a Rasa license key and an API key for your LLM provider", written to `.env` as `RASA_LICENSE` and `OPENAI_API_KEY`.

**The registry facts** (PyPI JSON, read 2026-09-26):

| Fact | Value |
|---|---|
| package | `rasa-pro` `3.21.0.dev1` |
| author | Rasa Technologies GmbH |
| repository | github.com/rasahq/rasa |
| uploaded | 2026-09-24 12:19Z |
| wheel | `rasa_pro-3.21.0.dev1-py3-none-any.whl`, 9,909,378 bytes, sha256 `26d510fb6f2f3d09271f513e1408112db233dbf5ee81186a4d36a44a918b651a` |
| sdist sha256 | `b5f743f7…a21174b15` |
| yanked | no |
| vulnerabilities listed by PyPI | none |
| latest stable | 3.20.0 |
| declared dependencies | 147 |
| requires_python | `>=3.11,<3.15` |

**The registry and the docs disagree on Python.** The docs say 3.10–3.13; the package says 3.11 up to, but not including, 3.15.

**How ZBS would install it, once cleared:**

- a virtual environment at `/Volumes/ZeoWork/tmp/zbs/mantle/venv/`, never system-wide;
- Python 3.12 from `uv`'s managed interpreters (the host's system Python is 3.14);
- the exact pin, and nothing else.

**Credentials are the operator's.** Both `RASA_LICENSE` (a Rasa license key) and an LLM key belong to him. ZBS names them and waits.

**The fallback.** A clearance, a Rasa license and a key by 03:00Z are unlikely. So the drafts use the fallback the brief allows: code copied verbatim from the docs, **no outputs shown**, and the cards say so. If everything arrives in time, ZBS runs the documented examples and captures real replay logs after the recording, for the edit.

## 4. Two places the brief meets the repo differently

1. **The audience (§A.6).** The brief asks for a new audience that doesn't reuse "the Office Hours audience family".
   - In this repo, audience families are per show, and each is a snapshot of a real source. The `rasa` family comes from Rasa's own `scripts/audience/personas.json` @ `43e7457a`; the `profrod` family comes from profrod-site.
   - The lint forbids a *profrod* role on a *rasa* episode and the reverse. It does not forbid two formats of one show sharing their show's family.
   - A new family would need a new source. **Inventing one would fabricate a persona snapshot**, which `AGENTS.md` forbids.
   - **So the drafts use the sourced `rasa` role `ai-product-engineer`** ("Build and integrate an agent whose tools and behavior can be checked"), the closest match to "agent builders on voice and chat".
   - If the elders or the operator want a distinct audience, it needs a source first: for example a persona Rasa's team writes for this series.
2. **The format (§A.1, §A.6).** Every show-level string (name, badge, foot, ticker) and the `.rasa` look is keyed by the show. The series gets its own identity through an **optional `format` on the episode**:
   - it selects a brand file `src/content/shows/rasa-concepts.yaml` (name "Agent Concepts · Rasa × Prof Rod", its own badge, foot and ticker label);
   - it adds a `concepts` class for the series' colors inside the Rasa × Prof Rod palette;
   - the show stays `rasa`, so channel, audience family and lint are unchanged.

   It's a small schema change, gated by `make verify` in the same PR as the drafts.

## 5. How the drafts are being built

- **Six drafts in parallel, one per video,** each in its own git worktree from the same `main`.
- **One shared spec** (evidence/SERIES-SPEC.md): the brief's shape, truth rules and times, and the table above.
- **The build reads only the verbatim docs copies,** shows no Mantle output, and labels every example as invented.
- **ZBS then does the integration:** it adds the series brand, renders every cue and every reveal step, reviews by eye, and gates with `make verify` in one PR.

**Cut-line policy (§A.8).** If a video isn't good by 03:00Z, ZBS says so on #735 with a cut-line (the brief allows 4) rather than shipping it weak.

## 6. Deferred

**§C item 7 (numerals)** would touch the library's `theme.ts`, and PROFROD holds §3 on that file. ZBS won't change figure numerals while the recording pack is in flight. It raises the default after the recording.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
