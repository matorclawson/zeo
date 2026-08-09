---
sow: quackverse-track-B
n: 11
predecessor: quackverse-track-B-SOW-10-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev10.md
project: quackverse
corpus: org
rev: 10
created: 2026-07-09
updated: 2026-07-11
supersedes: 9
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: c9417e0      # Rev-9 durable on origin/main
last_head_work_repo: b1d9680d    # MERGED into feat/7 (Master, B-REBASE-CERT); B's own tip was 81527226
ledger:
  - claim: gmail-import-forward
    state: SHIPPED
    commit: 4253ec39
    check: "MERGED into feat/7 at b1d9680d, certified on A-landed base (B-REBASE-CERT, four hinges). Ratified B-RATIFY: base a0797158 config.py ruff 2 errors predate change, line :23 neither; regression test passing."
  - claim: quack-runner-packaged
    state: SHIPPED
    commit: 8ace0138
    check: "MERGED into feat/7 at b1d9680d, certified. Option B path-pin + D1 deps; hack-free ToolRunner import proven under env -u PYTHONPATH."
  - claim: track-b-tests-added
    state: SHIPPED
    commit: 81527226
    check: "MERGED into feat/7 at b1d9680d, certified. 4 regression tests pass hack-free; file ruff+format clean."
  - claim: track-b-merged-certified
    state: FINDING
    commit: quackverse@b1d9680d
    check: "Master B-REBASE-CERT: B rebased onto A-greened feat/7, --no-ff, four hinges certified. Master's landing + mark, recorded here as the observation that closes the stream."
---
# SOW — Track B: Forward-Fixes (Rev 10 — POSTMORTEM / merged closeout)

Track B is **merged and certified** into `feat/7` at `b1d9680d` (Master, B-REBASE-CERT, four hinges, on A's landed base). Work complete, durable on the trunk. This rev is the postmortem — learnings banked for the next little Claude, then this stream goes offline. Nothing remains to build; the `quack-runner-hardening` charter B routed is a separate future stream, not a resumption of this one.

## What Track B was
Two forward-fixes with nothing else touched: (1) `config.py:23` stale import `config.models → config.loader`; (2) `quack-runner` packaged as a real dist (pyproject.toml, no PYTHONPATH hack). Plus regression tests locking both. Three commits on base a0797158 (`4253ec39`, `8ace0138`, `81527226`), now merged.

## LEARNINGS FOR THE NEXT LITTLE CLAUDE (the reason this postmortem exists)

### 1. The SEAM lie wears "it imports" as a costume — and the fix is to run the REAL gate, not defend the old check
Rev-5 filed a CLOSEOUT claiming both items SHIPPED, checked by "installs + imports." Master AND the operator rejected it: install+import is **presence**; the repo's definition of done is **the gate passes** (`make verify`: format → ruff → mypy-strict → hygiene → tests). "It imports" proves nothing about ruff/mypy/tests. When your check proves a narrower thing than your claim asserts, that is the §14 keystone failure even when the check is green and runnable. **The recovery that worked:** do NOT argue the old check was fine. Run the gate the repo actually demands, and take the reject without a wasted cycle. Arguing would have burned trust; re-running rebuilt it.

### 2. Attribute EVERY red — mine / pre-existing / foreign — before you fix or route anything
Running the real gate surfaced ~90 reds (70 ruff, 22 mypy, 7 broken-collection tests) plus a format-check death. The instinct to either (a) fix them all or (b) claim they're all foreign are BOTH wrong. The discipline: for each red, prove its origin on bytes.
- **Mine** (introduced by my change) → I fix it. (My test file failed `ruff format --check` — that was mine; I fixed it before committing.)
- **Pre-existing** (present at base `a0797158`, my change didn't cause it) → recorded, not fixed, even when it lives in a file I touched. Proof: `git show a0797158:<file> | ruff check` — if the same errors exist on the untouched base, they predate you. (config.py's E501+C901 were pre-existing; my `:23` edit was implicated in neither.)
- **Foreign** (another stream's domain) → routed to Master, never fixed. (`examples/` parse error → Stream A; `quack-core` no py.typed → packaging owner.)
The scope tool Master gave: `git diff --name-only <base>..HEAD` names YOUR files. Anything red outside that set is not yours to fix. **Both directions matter:** don't absorb foreign debt into a small stream (scope explosion into a minefield), and don't under-scope to dodge the real deliverable (the tests were mine, non-negotiable).

### 3. A durability check tests the SPECIFIC record's SHA, not bare HEAD
A `git branch -r --contains HEAD` durability check fired a false "NOT DURABLE" because HEAD had advanced to a FOREIGN commit (another stream's `69ad592`) — my record was durable one commit back. On a shared trunk the branch tip is often not your commit. **Always check `--contains <your-specific-sha>`, never bare HEAD.** (This is the §SHARED-MAIN / find-by-content lesson at the durability layer — Master banked it as F9.)

### 4. The uv-venv-has-no-dev-tooling trap (the instrument-absence false-red)
`make env` + `install-quackcore` install RUNTIME deps only. The first gate run reported "gate dies at format-check" — but the real cause was `No module named ruff`: the dev toolchain (ruff, mypy, pytest) was not installed. **A missing instrument reads as neither pass nor fail — it reads as a false red.** Fix: run the sanctioned `make install-dev` (installs the `[dev]` extra) BEFORE trusting any gate result. Do not `pip install ruff` freehand — use the repo's declared dev extra so versions match. Corollary (§6): when an instrument says something failed, suspect the instrument first; ask why it lied before believing the verdict.

### 5. Don't self-certify — file the closeout, leave the MARK to Master
A stream files a CLOSEOUT; it does NOT declare itself done. Status stayed `RULING-REQUESTED` through the ratification turn until Master marked it complete on the bytes (B-RATIFY). Filing a record that says "done" is not the same as being ratified done — the mark is Master's, always. Writing `status: SHIPPED` before that mark is the self-grading failure.

### 6. Mint decisions and dependency declarations ESCALATE — even when the answer is obvious
Item 2 needed a pyproject with a first-party dep, but recon proved NO sanctioned local-dep convention existed to copy. That converted "don't guess" into "escalate the mint" (Master ruled Option B, package-local path-pin). Separately, the runner imported pydantic/yaml in live code — declaring them was a §8 checkpoint even though they were already in-env and zero-risk. **A manifest-contract or precedent decision is Master's, not a stream's unilateral act — escalate with a clean fork + a defensible lean, don't guess a precedent into existence.**

### 7. Every ask is a FILED SOW, never chat prose (the "you never stop" correction)
Mid-stream I stated a checkpoint in chat and paused. The operator corrected it: the relay has no dark channel — a decision, ruling-request, or finding that isn't a filed, pushed SOW does not exist for Master to pull. Either gather, build, or file an escalation as a SOW. Never idle-wait in prose.

## Merge state (Master's, complete)
Merged into `feat/7` at `b1d9680d`, --no-ff, certified twice on A's landed base (four hinges). B was disjoint from A's domain (touched only config.py's import + quack-runner packaging), introduced zero new red, and integrated cleanly once A greened feat/7. A→B→C order held.

## Routings (all accepted, none this stream's — for the record)
`quack-runner-hardening` (70 ruff + 22 mypy + 7 dead-`quack_core.workflow`-import tests) → separate future stream. `examples/http_adapter_usage.py` parse error → micro-stream/Stream A. `quack-core` no py.typed → packaging owner. Root pyproject warts (`quackster/` wheel + testpath, dual pytest config) → root-packaging.

## Final
Stream B: two forward-fixes + tests, ratified on bytes, merged + certified at `b1d9680d`, durable at both layers (work branch + SOW chain Rev-1..Rev-10 on origin). **COMPLETE. Going offline.** No resumption without a fresh charter and a clean boot.
