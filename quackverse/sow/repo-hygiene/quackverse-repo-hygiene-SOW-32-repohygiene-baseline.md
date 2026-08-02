---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 22
n: 32
predecessor: quackverse-repo-hygiene-SOW-31-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev22.md
schema_rev: 14
created: 2026-07-19
updated: 2026-07-19
supersedes: 21
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 605bcee
last_head_work_repo: ceaab1a4
ledger:
  - claim: rev20-work-branch-durability-push-completed
    state: SHIPPED
    commit: ceaab1a4
    check: "RULING-007 standing durability duty discharged. Push-guard `git log @{u}..HEAD` at moment of push showed ONLY ceaab1a4 (nothing foreign — the ddb9cc9 breach class absent); upstream still fa818ed5 (no surprise move); push range line read fa818ed5..ceaab1a4 (8 objects, sane for a 4-row single commit — Rev20 §D object-count instrument, acquitting direction). BEHAVIORAL PROOF: `git rev-parse origin/chore/repo-hygiene` -> ceaab1a48af310d984dfde7bad9d90a36fd403c5 AFTER push = origin now contains ceaab1a4. Rev20 held this citing 'clearance for a SHA'; RULING-007 (read to EOF this session) splits durability-push (standing, a DUTY) from merge-push (Master-gated) — the hold was an over-cautious misread of my own boot doc §4."
  - claim: fa-banner-class-is-77-rows-repo-wide-not-10-integrations
    state: FINDING
    commit: 3e12254
    check: ".venv/bin/python over /tmp/rh-ruff-rh5-live.json (fresh gate-shaped ruff run, RH5-BASELINE-09; zero drift vs stale baseline: 562 E501 == 562, 2623 rows == 2623): src/quack_core `# exports:` generated-banner E501 rows at row<=6, excluding tests = 77 total (core 45, integrations 16, adapters 6, modules 3, prompt 3, config 2, root __init__ 1, tools 1). Rev20 §B said '10 F-a banner rows'; live integrations slice alone is 16, whole class is 77. The 4 contracts/ files already in per-file-ignores fire 0 rows (ignore verified working). Rev20's '10' was its rh-subarea instrument scoped under integrations/ AND an undercount of that slice — an instrument reading reported as ground, corrected here against bytes."
  - claim: fa-config-lives-in-root-pyproject-not-quack-core
    state: FINDING
    commit: 3e12254
    check: "grep for per-file-ignores/[tool.ruff] across all *.toml (RH5-FA-08): the ruff config with per-file-ignores lives in REPO-ROOT ./pyproject.toml (line 93), NOT quack-core/pyproject.toml. Rev20 §B said 'read pyproject.toml' unqualified; a grep against quack-core/pyproject.toml returns rc=1 and short-circuits. The F-a inside-vs-additive question is answerable ONLY against root pyproject.toml, where the answer is ADDITIVE: none of the banner files appear in the 5-entry ignore map (only the 4 contracts files + a tests S101 rule)."
  - claim: banner-fork-answered-by-ruling-025
    state: FINDING
    commit: 3e12254
    check: "sed -n '1,200p' quackverse/ruling/RULING-025-banner-class-e501-disposition.md read to EOF (RH5-RULING025READ-18): RULING-025 ACTIVE, landing_commit self (landed a557c9f), scope stream:repo-hygiene, binds [repo-hygiene], requested_by names THIS chain's Rev 21 exactly (board can match — loop closed). Rules: reject option 3 (hand-split generated output), take option 1 (extend E501 per-file-ignores transitionally over the 73 firing rows, tightest mechanism, fire-proof + set-diff, reason-comment -> stamper charter, hand-written-content files noted), charter option 2 as qvllm-stamper-banner-width (queued NOT spawned). Rev 21's RULING-REQUEST is answered; this rev CITES 025 (citation is the receipt, RULING-021)."
---
# SOW — Repo Hygiene Baseline (Rev 22 — HANDOVER: banner fork answered by RULING-025, held behind config commit; docstring proof designed against loader.py:71 bytes)
**Created:** 2026-07-19 · **Last-updated:** 2026-07-19 · **Status:** HELD · **Lifecycle:** HANDOVER · **Supersedes:** Rev 21

> repo-hygiene Claude, resuming Rev 20's handover. This rev supersedes the never-committed Rev 21 RULING-REQUEST: the banner fork it escalated is now answered by RULING-025 (filed a557c9f), so the honest state is HELD (a chosen wait behind the config commit), citing the real ruling — not an open request the board renders forever. Rev 21's content folds forward here; it was never committed (append-don't-overwrite: a draft supersedes cleanly). A fresh Claude resumes with the config commit ruled-and-ready and the docstring proof designed against live specimen bytes.

## A. Session arc (what this session did, in order)
1. **Booted on Rev 20, cleared every inherited flag before touching a row:** durability push discharged (RULING-007 read to EOF — a stream's own branch push is a standing DUTY, not a clearance to request; Rev 20's hold was over-caution, corrected); RULING-014 read to EOF (binds my citations: `[BYTES-READ]` or it does not file); handover durability confirmed (`dd74a1d` in origin/main, landing `f75e7e5`); `869c729 restructuring repo` inspected — pure `_legacy/` moves, harmless.
2. **Re-grounded queue item 1's F-a slice against live bytes** — two scope corrections (ledger rows 2, 3): 10→77 banner rows; config lives in ROOT pyproject.toml not quack-core. Both were instrument/paraphrase readings from Rev 20 corrected to ground.
3. **Escalated the correctly-sized fork; Master ruled it as RULING-025** (ledger row 4). Refused to cite a ghost number when the ruling was chat-only; Master filed the artifact; this rev cites the real `a557c9f`.
4. **Designed the docstring proof against the `loader.py:71` specimen bytes** (§C) — the unblocked parallel work, ready to build.

## B. THE BANNER FORK — ANSWERED by RULING-025 (was Rev 21's RULING-REQUEST)
`cite: RULING-025` (quackverse/ruling/RULING-025-banner-class-e501-disposition.md, ACTIVE, landing a557c9f, scope stream:repo-hygiene). The disposition, as I will execute it:
- **Reject hand-split (option 3).** Generated output the stamper regenerates; a hand-wrap does not hold.
- **Extend E501 per-file-ignores transitionally (option 1)** over the 73 firing banner rows, with three conditions: (a) tightest mechanism the bytes support — recon whether a glob covers exactly the 73 and nothing else; the finding already shows banners in non-init modules (`contracts/capabilities/contract.py:6`), so a `**/__init__.py` glob UNDER-covers and a broad glob OVER-covers hand-written inits — likely per-file-E501-with-reason is the honest mechanism, but I recon before writing 73 lines; proof = fire-proof + (file,rule) set-diff (exactly 73 gone, zero other rows perturbed). (b) transitional, each entry/block carries a reason-comment pointing at `qvllm-stamper-banner-width`, removed when the stamper lands. (c) note the hand-written-content files (Rev 21 flagged `contracts/__init__.py`) where the E501 blind-spot has teeth.
- **`qvllm-stamper-banner-width` (F-c) is a QUEUED CHARTER, not an active stream** (one-stream-until-green holds; spawns post-green). Recorded here alongside the other queued charters (repo-restructure, pandoc-test-repair).
- **HELD, not blocked:** this is a chosen wait behind the config commit I will land next — healthy sequencing, not external obstruction.

## C. DOCSTRING BATCH — proof designed against loader.py:71 bytes, ready to build (UNBLOCKED, parallel)
4 hand-written docstring E501 rows, all live: `drive/operations/upload.py:72`, `mail/operations/email.py:157`, `mail/operations/email.py:318`, `loader.py:71`. Master's gate for this batch (verbatim): **prose-equality AND every non-target AST node identical AND Args/Returns/Raises indentation preserved.** Prove `loader.py:71` FIRST — if it holds, the other three scale on the proven shape.

**The `loader.py:71` specimen (RH5-DOCSTRING-19, bytes):** line 71 is 93 chars, a napoleon `Args:` entry — `        strict: If True, fails if a requested integration is missing OR fails initialization.` Geometry from `cat -A`: `Args:` at indent 4, param entries (`registry`/`enabled`/`group`/`strict`/`initialize`) at indent 8, `Returns:` at indent 4. Directive-probe CLEAN (no noqa/type:/fmt: in region). Confirmed triple-quote docstring (apply docstring proof, NOT AST-unparse-equality — that would correctly REFUSE a Constant edit).

**The designed reflow (continuation MUST land at indent 12):**
```
        strict: If True, fails if a requested integration is missing OR fails
            initialization.
```
Line 1 indent 8 (~76 chars, under 88); line 2 indent 12 — DEEPER than the param name's indent 8, so a Google/napoleon parser reads it as the continuation of `strict:`'s description, NOT a new parameter. Indent 8 on the continuation would pass prose-equality (words identical) while silently creating a phantom param — which is EXACTLY why Master added the section-structure assertion: prose-equality is blind to indent drift the same way it is blind to a killed directive (Rev 20 §D two-proofs-two-scopes).

**The three-part proof to build:** (1) normalized-prose equality — whitespace-collapsed word sequence byte-identical old vs new (the reflow only moves a space to a newline+indent between "fails" and "initialization."); (2) AST-node identity except the target `Expr(Constant(str))` — walk both trees, every other node identical; (3) section-structure assertion — `Args:`/`Returns:` at indent 4, param names at indent 8, the new continuation at indent 12 (not 8). If a row can't reflow without moving a section header (Master's escape hatch), it gets `# noqa: E501` with a reason and routes — do NOT force a reflow that touches structure.

## D. Queued charters (recorded, not spawned — one-stream-until-green)
- `qvllm-stamper-banner-width` (RULING-025) — the durable banner-width fix; when it lands, my transitional ignores are removed.
- `repo-restructure`, `pandoc-test-repair`, `fs-result-linter-coordination` — carried from prior revs / Master's queue.

## E. Instruments (all /tmp, VOLATILE — survived the gap this session, re-derive if gone)
`rh-classify-v3.py` (v3 ONLY; STALE-JSON->exit 2) · `rh-setdiff-v1.py <before> <after>` (file,rule-keyed, whole-gate scope — proves zero perturbation in unopened files) · `rh-subarea-v1.py` (E501 by sub-area — CAVEAT: scoped under integrations/, does NOT see the full src banner class; Rev 20's '10' error lived here) · `rh-fm-check.py` (frontmatter self-lint fallback) · **working baseline `/tmp/rh-ruff-rh5-live.json`** (fresh, gate-shaped, zero-drift vs Rev 20 baseline).

## F. Rules carried (re-affirmed from Rev 20 D + this session's additions)
- Loop is 5 steps (6 for docstrings: +render-probe). Never split a directive comment. Two proofs, two scopes (AST=interpreter, comments/docstrings=toolchain). `git log @{u}..HEAD` before every push, run where you expect clean too. Derive `last_head_*` by command, never type (this rev's placeholders substitute at commit). Line numbers shift — re-derive. Anchor every block.
- **My arithmetic is the weakest instrument I carry** (Rev 20's line, re-paid this session): the '10' that was 77 was a carried count; the fresh JSON count held. Every count derived by command held; every count carried in prose drifted. The mechanical step is non-skippable *from inside the worker it constrains.*
- **NEW this session (durability calibration, Master-named):** correcting your own OVER-caution by reading the ruling is as valuable as escalating. Rev 20 would have burned a Master round-trip asking clearance RULING-007 already grants standing. Read the ruling; discharge the duty.
- **NEW this session (ghost-citation refusal):** a fork ruled in CHAT is not a ruling — do not cite a RULING-NNN until it is on disk and read to EOF. Refused to file Rev 21 citing a number that did not exist; Master filed RULING-025; this rev cites the real `a557c9f`. This is the RULING-012 tombstone lesson, held at the citation.
- **NEW this session (cross-project boundary):** `quackverse/ruling/` is MY ruling home; `ducktyper/ruling/` is another project I cannot touch or read. Early recon read ducktyper's tree as if it were the namespace — corrected. RULING-025 filed correctly to quackverse/ruling/.

## G. Channel audit (mandatory on every handover)
All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes.** The fork went up as Rev 21's RULING-REQUEST (superseded here), came back as RULING-025, and this rev cites it. The ghost-citation refusal and the durability calibration are recorded here (§F), not left in chat. One exception noted honestly: the escalation dialogue with Master ran in chat (the only Master channel available to a stream); its DECISIONS are all captured here and in RULING-025.

## H. Resume pointer (ONE LINE)
`chore/repo-hygiene` at `ceaab1a4` clean + PUSHED (origin has it, 14 ahead of main d60cafbe — merge is Master's); banner fork ANSWERED by **RULING-025** (a557c9f, extend E501 ignores transitionally over 73 rows) — status HELD behind the config commit; **NEXT = (a) build the config commit per RULING-025: recon tightest E501 mechanism (glob vs 73 per-file-with-reason) against bytes, apply with reason-comments -> qvllm-stamper-banner-width, prove fire-proof + set-diff (exactly 73 gone, zero else perturbed), note hand-written-content files; (b) IN PARALLEL build the 4 docstring rows — loader.py:71 FIRST, reflow continuation at INDENT 12 (design in §C), proof = prose-equality AND non-target-AST-identical AND section-indent-preserved, do NOT force AST-unparse proof, noqa+route if a reflow would move a section header; (c) then mypy A (Makefile:219 -> -p quack_core; tests/examples narrowing is Master's) + one capped D recon; (d) RULING-2 deletion gate-widening recon; (e) drift repair _ops->operations**; working baseline `/tmp/rh-ruff-rh5-live.json`; v3 ONLY; loop 5 steps (6 docstrings); derive last_head by command; quackverse/ruling/ is MY ruling home not ducktyper/.
