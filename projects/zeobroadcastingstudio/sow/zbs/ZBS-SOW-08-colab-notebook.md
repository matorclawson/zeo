---
sow: zbs
n: 8
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ZBS Z-B round 5: PR #11 merged; the Colab class notebook with Chroma (PR #12) awaits the operator's approval, first live run and publishing choice"
requested_by: "operator directive 2026-09-24 ~12:15Z (chat): 'all labs must work on google colab, you need to prepare it as a google colab that we can live try, they have their own openai api key, and that's why we should use chroma such that it runs on colab. Make sure that all practical examples run on colab as guided walkthrough notebooks, just look how we do it in the book'"
authority: "ZBS-SOW-01 §5, §6 (a new dependency: the operator decides); elders' rulings r1 §3, on ZBS-SOW-06"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/class-colab-2026-09-24
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-08/
last_host: Mac-mini
last_head_sow_repo: a3029f024f3139e24434ec20015aaafed5c7a3f6
last_head_work_repo: d381ceb5a58bebad8d3927f406313b4abc25747b
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #12 needs the operator's approval; Part 4b's first run is his live try on Colab; the publishing place is his act (#735 comment 5814071153)"
next_three_acts: ["merge PR #12 once approved at its exact head", "apply fixes from the operator's Colab live try through vector-db-colab.mjs; gate; push; SOW", "publish or hand over the notebook the way the operator chooses"]
ledger:
  - claim: PR #11 (the class) merged; main rechecked
    state: SHIPPED
    commit: "zeobroadcastingstudio@e0c4d844326e9fdac144fd3bb353f4a34b9832c3"
    check: "operator approved head 99f770c; on main: make check exit 0 (78/78), build exit 0, controller serves the episode (readback-01; #735 comment 5813788116)"
  - claim: Colab class notebook and card updates (PR #12)
    state: SHIPPED
    commit: "zeobroadcastingstudio@d381ceb5a58bebad8d3927f406313b4abc25747b"
    check: "make check exit 0 (79/79), including a lesson test that runs every non-Colab cell top to bottom and checks stripped outputs, cell ids and that the key is never printed (readback-02). Part 4b (Chroma) NOT run anywhere yet: it needs Colab or a chromadb install this host does not have."
---

**Created:** 2026-09-24 · **Status:** `HELD`

# ZBS-SOW-08: the Colab class notebook

- **The operator's directive** (quoted in `requested_by`): every practical example runs on Google Colab as a guided walkthrough, in the style of the book's exercises. Students use their own OpenAI key, and Chroma runs on Colab. It reverses the earlier "we are not using chroma live" for the students' own runtimes.
- **The book's pattern** was read from `profrodai/sovereign-agent`, read-only:
  - a self-contained hidden setup cell holding an embedded, SHA-256-checked archive;
  - the Colab secret `OPENAI_API_KEY`, never printed;
  - a scripted or offline fallback when there is no key;
  - outputs stripped, and cell ids set.
- **The notebook** (`public/lessons/vector-databases-class.ipynb`, 48 cells; readback-03) follows that pattern.
  - Parts 1–4 need no key and no install.
  - Part 4b runs `%pip install -q chromadb` and uses `OpenAIEmbeddingFunction(model_name="text-embedding-3-small")` with a key, or `DefaultEmbeddingFunction()` without one. It creates the collection with `configuration={"hnsw": {"space": "cosine"}}` and uses `get(include=["embeddings"])`, `update`, a `where` filter and `delete`. The API forms are verbatim from the docs (readback-04).
- **New dependency:** `chromadb` from PyPI, installed only inside each student's Colab runtime. The operator decided it (charter §6). The facts are on #735 (comment 5813973119): latest 1.5.9, Python ≥ 3.9; download counts UNKNOWN; the upload date PyPI reported looked wrong and was not relied on. `openai` is preinstalled on Colab.
- **Not verified:** Part 4b has not run anywhere yet. Its first run is the operator's live try.
- **Asked on #735:**
  - approve PR #12;
  - where students open the notebook: (a) the book's public repo, outside `book/`, with the operator's OK; (b) a gist; or (c) the operator shares the file.

**Channel audit:** all decisions and requests are on #735: yes.
