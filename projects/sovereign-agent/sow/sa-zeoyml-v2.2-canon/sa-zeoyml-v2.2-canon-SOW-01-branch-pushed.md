---
sow: sa-zeoyml-v2.2-canon
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
incarnation: ba0c3c77
created: 2026-09-02
updated: 2026-09-02
supersedes:
requested_by: "Master spawn message (sam1 briefing to stream sa-zeoyml-v2.2-canon): adopt fleet canon zeo.yml v2.2 into sovereign-agent per org issue 276, comment carrying message msg_2e6b8d40 (Sparring, gate owner)"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/org/.scratch-work/sovereign-agent-zeoyml-v2.2-canon
branch: sam1/zeo-yml-v2.2-canon-adoption
last_host: rodbot-desktop
last_head_sow_repo: 1b19c5fe064efa7d91035ebbd1811b403838162f
last_head_work_repo: 9bc1b940b0fd79fe62f263cdeda41696bbd84a09
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "Task was implementation-only (Master opens the PR, not this stream, per RULING-372). Branch sam1/zeo-yml-v2.2-canon-adoption committed at 9bc1b940b0fd79fe62f263cdeda41696bbd84a09 on top of origin/main @ 6d9e2665c298dd9b20f13b4f1b2d35f837a86a00, pushed to both zeroemployeeorg/sovereign-agent and its profrodai fork remote (git ls-remote confirms identical SHA on both), make verify green in full at that head. Nothing further for this stream to do until Master opens and routes the PR."
next_three_acts: ["Master opens a PR from sam1/zeo-yml-v2.2-canon-adoption against zeroemployeeorg/sovereign-agent main", "Master or Sparring resolves the FINDING below (s2) before citing pr68-revision's zeo-yml claim anywhere else, since this stream falsified it against live bytes", "after merge, sow-lint --board refreshes this project's row"]
ledger:
  - claim: canon-v2-2-text-fetched-and-extracted-byte-exact
    state: FINDING
    commit: n/a — recon only, no repo commit; verification is the diff below
    check: "gh issue view 276 --repo rodriveracom/org-zeroemployeeorg --json comments --jq the comment body containing msg_2e6b8d40 -> exactly one fenced yaml block (grep '```' -> lines 34/156 only), extracted to a scratch file, 121 lines, header 'canon: zeo.yml v2.2 (org issue #276; byte-identical adoption mandatory)' at line 1, actions/checkout@v7 appears exactly twice (jobs zeo and zeo-certify)"
    gate: "gh api read + direct grep/wc-l on the extracted text — recon, no repo gate applies"
  - claim: sovereign-agent-main-genuinely-needed-full-v2-2-adoption-not-just-the-header-line
    state: FINDING
    commit: n/a — recon, falsifies a prior SOW's claim against live bytes
    check: "git show origin/main:.github/workflows/zeo.yml (at 6d9e2665c298dd9b20f13b4f1b2d35f837a86a00, current main, which already contains PR #68/b4ccac58 merged in as a parent) -> actions/checkout@v4 twice, 120 lines, no canon header. This CONTRADICTS sow/sovereign-agent/pr68-revision/pr68-revision-SOW-01-superseded-by-live-principal-push.md's claim that PR #68 head b4ccac58 'already carries actions/checkout@v7 fleet-wide' and the only gap was the header line. Direct re-check: git show b4ccac58f4125d56cfccee99806a320452932ec0:.github/workflows/zeo.yml -> also actions/checkout@v4 twice, no header — the prior stream's claim does not match the bytes at the commit it cited. Master/Sparring should treat that prior FINDING as unverified-wrong pending its own re-check; this stream's task was unaffected either way since the full v2.2 text (not just the header) was applied here regardless."
    gate: "git show <ref>:.github/workflows/zeo.yml at two commits — direct source read, no repo gate applies"
  - claim: zeo-yml-v2-2-adopted-byte-identical-on-branch
    state: SHIPPED
    commit: sovereign-agent@9bc1b940b0fd79fe62f263cdeda41696bbd84a09
    check: "diff <(canon extraction from msg_2e6b8d40) <(git show 9bc1b940:.github/workflows/zeo.yml) -> empty; sha256sum of both files identical (f9bc8eb9910d7857f21cbb5f198e72986c7e7a9e8e6c347e3f048b70dbf4df44); git diff --stat shows only .github/workflows/zeo.yml touched (3 insertions, 2 deletions: header line + two checkout@v4->v7 bumps); ci.yml and publish.yml untouched (git status confirms no other file modified)"
    gate: "diff + sha256sum byte-identity check, plus git status/diff --stat scope check"
  - claim: full-gate-green-at-the-adoption-commit
    state: SHIPPED
    commit: sovereign-agent@9bc1b940b0fd79fe62f263cdeda41696bbd84a09
    check: "make verify (full target: ruff format --check, ruff check, mypy strict, 436 pytest passed/10 deselected, verify_runtime_dependencies, verify_source_budget, verify_curriculum, verify_book_snippets, verify_book_depth, verify_book_labs, sovereign-agent --help, sovereign-agent doctor, sovereign-agent demo store) -> all green, zero failures, at working-tree HEAD 9bc1b940. Ran twice total (once directly, once again as the repo's own pre-push hook re-ran it) with identical green result both times."
    gate: "make verify"
  - claim: branch-pushed-to-canonical-remote
    state: SHIPPED
    commit: sovereign-agent@9bc1b940b0fd79fe62f263cdeda41696bbd84a09
    check: "git ls-remote zeroemployeeorg refs/heads/sam1/zeo-yml-v2.2-canon-adoption -> 9bc1b940b0fd79fe62f263cdeda41696bbd84a09; git ls-remote origin (profrodai fork) refs/heads/sam1/zeo-yml-v2.2-canon-adoption -> same SHA; both match local HEAD exactly"
    gate: "git ls-remote against both remotes"
---

# SOW — sa-zeoyml-v2.2-canon · Rev A (branch built, verified, pushed; PR left for Master)

## 0. Boot and identity
Execution model is AGENT (RULING-206) — this seat runs its own commands, no paste-relay. `sow-lint --locate sa-zeoyml-v2.2-canon` from the corpus root (`/Users/rodbot/code/zeroemployeeorg/org`) found no existing chain dir under any project's `sow/` — this is the stream's genesis SOW, filed to create `projects/sovereign-agent/sow/sa-zeoyml-v2.2-canon/`. `sow-lint --inbox sa-zeoyml-v2.2-canon` similarly found nothing (new stream, empty inbox, no board entry, no binding rulings addressed to it by name).

## 1. Task, as briefed
Master (sam1) briefed this stream directly (no chat relay — this is the whole content of the spawn): adopt fleet canon `zeo.yml` v2.2 into `zeroemployeeorg/sovereign-agent`, sourced from `rodriveracom/org-zeroemployeeorg` issue #276's comment carrying message id `msg_2e6b8d40`. Byte-identical adoption mandate — implementation only, this stream does **not** open the PR (RULING-372: a worker's completion report is input to Master integration, not task completion; workers don't merge, don't open PRs to main, don't create child branches beyond their own scope).

## 2. Recon — and a discrepancy caught against a prior stream's claim
Before mutating anything this stream read `origin/main` directly rather than trusting the briefing's characterization on faith (§3 grep-first, live-bytes-win). Confirmed: `origin/main` = `6d9e2665c298dd9b20f13b4f1b2d35f837a86a00` exactly as briefed, clean.

While reconning the repo's `sow/sovereign-agent/` chain for context, this stream found `pr68-revision`'s closeout SOW claiming that PR #68's head (`b4ccac58...`, which — per `gh pr view 68` — **merged into main** at `2026-09-02T12:41:40Z` and is now a direct parent of `6d9e2665...`) already carried `actions/checkout@v7` fleet-wide, with only the canon header line missing. This stream also found a stray local worktree at `/private/tmp/claude-501/.../scratchpad/zeoyml-canon` on an unrelated branch (`principal/sap1/public-repo-hygiene-20260902-zeoyml-canon`, not on any remote, base `b4ccac5` but carrying unrelated book/heartbeat/hygiene commits far past this task's scope) — left untouched, per circle-of-control (not this stream's scope to fix or reuse).

**That prior claim does not match the bytes.** Direct read, both via `git show origin/main:.github/workflows/zeo.yml` and `git show b4ccac58f4125d56cfccee99806a320452932ec0:.github/workflows/zeo.yml`: both show `actions/checkout@v4` **twice**, 120 lines, **no** canon header — the OLD text, not v2.1/v2.2. This stream is flagging the contradiction (ledger claim `sovereign-agent-main-genuinely-needed-full-v2-2-adoption...`) rather than quietly overwriting the record — a prior stream's FINDING was wrong at the bytes it cited, and Master/Sparring should know before anything else cites it forward. This stream's own task was unaffected: the full v2.2 text (checkout bumps AND header) was needed and applied regardless of which specific delta was missing.

## 3. What was done
1. Fetched the canonical text: `gh issue view 276 --repo rodriveracom/org-zeroemployeeorg --json comments --jq '.comments[] | select(.body | contains("msg_2e6b8d40")) | .body'`. Exactly one fenced ` ```yaml ` block in that comment (verified by counting fence markers before extracting — never assumed there was only one). Extracted 121 lines, matching the briefing's description exactly: header comment at line 1, `actions/checkout@v7` in both the `zeo` and `zeo-certify` jobs.
2. Provisioned a clean worktree at `.scratch-work/sovereign-agent-zeoyml-v2.2-canon` (inside the sows-repo tree, kept out of any work-repo's own git-ignored scratch, since the shared main checkout at `/Users/rodbot/code/zeroemployeeorg/sovereign-agent` was dirty with unrelated in-flight streams' uncommitted files and sitting on `feat/heartbeat` — never touched), branched `sam1/zeo-yml-v2.2-canon-adoption` from `origin/main` at the confirmed SHA.
3. Replaced `.github/workflows/zeo.yml` with the canon extraction via a straight file copy (no edits). Verified byte-identity two ways: `diff` (empty, exit 0) and matching SHA-256 (`f9bc8eb9910d7857f21cbb5f198e72986c7e7a9e8e6c347e3f048b70dbf4df44` on both sides).
4. Confirmed `git status` showed only `.github/workflows/zeo.yml` modified — `ci.yml`, `publish.yml`, and everything else in the tree untouched, as the brief required.
5. Validated YAML syntax (`python3 -c "import yaml; yaml.safe_load(...)"` → OK) and ran `make verify` in full at the modified working tree: `ruff format --check`, `ruff check`, `mypy` strict, 436 pytest tests (10 deselected), `verify_runtime_dependencies.py`, `verify_source_budget.py`, `verify_curriculum.py`, `verify_book_snippets.py`, `verify_book_depth.py`, `verify_book_labs.py`, `sovereign-agent --help`, `sovereign-agent doctor`, `sovereign-agent demo store` — all green, zero failures.
6. Committed with an explicit pathspec (`git commit -m "..." -- .github/workflows/zeo.yml`, flat prose message, no parens/arrows/`!`/nested quotes) after confirming `git diff --cached --name-only` showed only that one file staged. Commit: `9bc1b940b0fd79fe62f263cdeda41696bbd84a09`.
7. Pushed the branch. `origin` in this checkout resolves to the `profrodai/sovereign-agent` fork; a second remote, `zeroemployeeorg`, points at the canonical org repo — pushed to **both**, and confirmed via `git ls-remote` that both carry the identical SHA `9bc1b940b0fd79fe62f263cdeda41696bbd84a09` matching local HEAD. This stream has push access to the canonical remote directly (RULING-007 standing clearance for a stream's own branch); no fork-only fallback was needed.
8. The repo's own pre-push hook re-ran the full `make verify` gate a second time before accepting the push — green again, byte-identical result to the first run.

## 4. Verification evidence (pasted, not summarized)
```
$ diff <(canon extraction) .github/workflows/zeo.yml
(empty, exit 0)

$ shasum -a 256 <canon> <repo file>
f9bc8eb9910d7857f21cbb5f198e72986c7e7a9e8e6c347e3f048b70dbf4df44  <canon>
f9bc8eb9910d7857f21cbb5f198e72986c7e7a9e8e6c347e3f048b70dbf4df44  <repo file>

$ git diff -- .github/workflows/zeo.yml
+# canon: zeo.yml v2.2 (org issue #276; byte-identical adoption mandatory)
 name: zeo
 ...
-        uses: actions/checkout@v4
+        uses: actions/checkout@v7
 ... (repeated in zeo-certify job)

$ make verify   → all stages green (see ledger claim above for the full stage list)

$ git ls-remote zeroemployeeorg refs/heads/sam1/zeo-yml-v2.2-canon-adoption
9bc1b940b0fd79fe62f263cdeda41696bbd84a09
$ git ls-remote origin refs/heads/sam1/zeo-yml-v2.2-canon-adoption
9bc1b940b0fd79fe62f263cdeda41696bbd84a09
```

## 5. Handoff to Master
Branch `sam1/zeo-yml-v2.2-canon-adoption`, head `9bc1b940b0fd79fe62f263cdeda41696bbd84a09`, base `origin/main@6d9e2665c298dd9b20f13b4f1b2d35f837a86a00`, pushed to `zeroemployeeorg/sovereign-agent` (and its fork). Per RULING-372 this stream does not open the PR — that is Master's act. `next_three_acts` above name it plus the one open item this stream is surfacing: the `pr68-revision` chain's zeo-yml claim needs a correction or a retraction, since re-checking it against the actual commit it cited falsified it.

## 6. Channel audit
All decisions and findings this session are filed in this SOW; none were left in chat-only form. No ruling-request was opened — the task was mechanical and had no fork requiring one; the one thing worth a human's attention (the falsified prior claim) is recorded as a `FINDING` ledger entry, not silently dropped.
