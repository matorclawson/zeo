---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 21
n: 33
predecessor: quackverse-repo-hygiene-SOW-32-repohygiene-baseline.md
legacy_name: quackverse-repo-hygiene-SOW-01-baseline.md
schema_rev: 14
created: 2026-07-19
updated: 2026-07-19
supersedes: 20
status: RULING-REQUESTED
resolved_by: "ruling: RULING-034"
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: ceaab1a4
ledger:
  - claim: rev20-work-branch-durability-push-completed
    state: SHIPPED
    commit: ceaab1a4
    check: "RULING-007 standing durability duty discharged. Push-guard `git log @{u}..HEAD` at moment of push showed ONLY ceaab1a4 (nothing foreign — the ddb9cc9 breach class absent); upstream still fa818ed5 (no surprise move); push range line read fa818ed5..ceaab1a4 (8 objects, sane for a 4-row single commit — Rev20 §D object-count instrument, acquitting direction). BEHAVIORAL PROOF: `git rev-parse origin/chore/repo-hygiene` -> ceaab1a48af310d984dfde7bad9d90a36fd403c5 AFTER push = origin now contains ceaab1a4. Rev20 held this citing 'clearance for a SHA'; RULING-007 (read to EOF this session) splits durability-push (standing, a DUTY) from merge-push (Master-gated) — the hold was an over-cautious misread of my own boot doc §4."
  - claim: fa-banner-class-is-77-rows-repo-wide-not-10-integrations
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: ".venv/bin/python over /tmp/rh-ruff-rh5-live.json (fresh gate-shaped ruff run, RH5-BASELINE-09; zero drift vs stale baseline: 562 E501 == 562, 2623 rows == 2623): src/quack_core `# exports:` generated-banner E501 rows at row<=6, excluding tests = 77 total (core 45, integrations 16, adapters 6, modules 3, prompt 3, config 2, root __init__ 1, tools 1). Rev20 §B said '10 F-a banner rows'; live integrations slice alone is 16, whole class is 77. The 4 contracts/ files already in per-file-ignores fire 0 rows (ignore verified working). Rev20's '10' was its rh-subarea instrument scoped under integrations/ AND an undercount of that slice — an instrument reading reported as ground, corrected here against bytes."
  - claim: fa-config-lives-in-root-pyproject-not-quack-core
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "grep for per-file-ignores/[tool.ruff] across all *.toml (RH5-FA-08): the ruff config with per-file-ignores lives in REPO-ROOT ./pyproject.toml (line 93), NOT quack-core/pyproject.toml. Rev20 §B said 'read pyproject.toml' unqualified; a grep against quack-core/pyproject.toml returns rc=1 and short-circuits. The F-a inside-vs-additive question is answerable ONLY against root pyproject.toml, where the answer is ADDITIVE: none of the banner files appear in the 5-entry ignore map (only the 4 contracts files + a tests S101 rule)."
---
# SOW — Repo Hygiene Baseline (Rev 21 — ESCALATION: the banner-class E501 fork, + durability push discharged)
**Created:** 2026-07-19 · **Last-updated:** 2026-07-19 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 20

> A fresh Claude (repo-hygiene5) booted on Rev 20's handover, cleared every inherited durability + read-first flag, then re-grounded queue item 1's F-a slice against live bytes and found the handover's framing materially off. This rev files the corrected scope as a ruling-request to Master and hands the genuinely-unblocked docstring batch forward. The open request fences ONE direction (the banner rows); it does not halt the stream (§7 / boot §5).

## A. What this session did before touching a single row (the inherited flags, all cleared)
1. **Durability push (RULING-007 duty).** Rev 20 left `ceaab1a4` committed but unpushed (⇡1) and — reading its own §H — proposed to "request clearance for ceaab1a4." I read `ruling/RULING-007-durability-push.md` to EOF: a stream's OWN feature branch is standing-cleared to push at every committed pause, and a committed pause that ends without a push is a **filing violation**. Merge/trunk pushes remain Master's. So the correct act was not to ask — it was to push, as a duty. Done, guarded, verified (ledger row 1). `[BYTES-READ: RULING-007 this session]`.
2. **RULING-014 read (Rev 20 §F required-read).** Read `ruling/RULING-014-annotation-without-mutation.md` to EOF including both appended amendments (its `status: ACTIVE-AMENDED-SEE-EOF` is the top-of-file flag it defines). It does NOT govern SOW ledger mechanics; it DOES bind my citations — §4 extends RULING-013's evidence-class discipline to any claim that characterizes a ruling: `[BYTES-READ]` or it does not file. Honored throughout this SOW. Rev 20's guess ("most likely does not bind SOW work") is replaced by the read.
3. **Handover durability confirmed.** Rev 20's own §G left its SOW commit as "(this)" with no SHA. Verified: `dd74a1d` (Rev 20's `last_head_sow_repo`) is contained in `origin/main`; the landing commit is `f75e7e5`. The handover itself is durable. Note `869c729 restructuring repo` sits above it on the sows trunk — inspected, it is pure `=> _legacy/` file moves (mode 0, zero content change), sows-only, harmless to this stream.

## B. THE FORK (ruling-requested) — the QV-LLM generated-banner E501 class
**The bytes.** `src/quack_core` carries **77** `# exports:` generated-banner E501 rows (the `QV-LLM:BEGIN/END` export banner, near the top of each module). Four `contracts/` files are ALREADY suppressed via `per-file-ignores` in root `pyproject.toml`, on a stated policy (verbatim from the config comment): *"line length is tooling-owned, not hygiene. Real fix is at the stamper (F-c finding)."* Those 4 fire 0 rows — the ignore works. The other 73 fire.

**The fork.** Rev 20 framed queue item 1's F-a tail as "add ~10 files to ignores, or hand-split ~10 lines." The bytes reframe it: this is a **repo-wide generated-output class of 77**, four already disposed by an explicit deferral-to-stamper policy. The real question Master must rule:

- **(1) Extend the precedent** — add the remaining banner files to `per-file-ignores` E501, matching the 4-file contracts policy, deferring the true fix to the F-c stamper. Consistent, cheap, honest that line-length of generated output is tooling-owned.
- **(2) Fix at the stamper (F-c)** — the banner is machine-generated; the durable fix is making the stamper emit within 88 cols. Removes the class at its source; larger, not this stream's scope as chartered.
- **(3) Hand-split row-by-row** — what Rev 20 imagined. **My lean: reject.** Splitting generated output that the stamper will regenerate and re-lengthen is a fix that does not hold; the precedent's own comment argues against it. It also spends 77 edit-with-proof loops on cosmetics.

**My lean (stated, not acted):** (1) as the immediate disposition — extend the ignore policy to the whole banner class pending F-c — because it makes the gate honest *today* (73 cosmetic rows stop masking the real count) and defers the true fix to the layer that owns it. BUT with one **must-NOT flag** (§3 probe): the config comment already warns `contracts/__init__.py` has hand-written content, so a blanket per-file E501 ignore there could mask a genuine future over-long line. Extending that blanket to 77 files widens that blind spot. If (1) is ruled, it should pair with the F-c stamper charter having a real due-date, not an open-ended defer — otherwise the ignores become permanent suppression of a class nobody fixes.

**This fences ONLY the banner direction.** I am not touching any of the 77 rows until ruled.

## C. UNBLOCKED PARALLEL WORK — the 4 docstring rows (proceeding this session)
Independent of the fork: 4 docstring E501 rows, all confirmed live in the fresh baseline — `drive/operations/upload.py:72`, `mail/operations/email.py:157`, `mail/operations/email.py:318`, `loader.py:71`. These are hand-written docstrings, NOT generated banners, so they are in-scope hand-work with the §C-designed proof Rev 20 left me. Building next, in this session, while the fork is open (§7: go work something else). The design (carried intact from Rev 20 §C):
- AST-divergence is EXPECTED on a docstring reflow (editing a `Constant`, not a layout) — do NOT force the github/AST-unparse-equality proof; it will (correctly) refuse.
- Real gate: normalized-prose equality (whitespace-collapsed words byte-identical) on the target `Expr(Constant(str))` node only; walk both trees and assert every OTHER node identical.
- Preserve Google-style section structure. **Test against the `loader.py:71` specimen FIRST** (an `Args:` entry at indent 8 — a reflow MUST continue at indent 12 or a Google parser reads the continuation as a new parameter). All five readers (doctest / directive / render / CLI-help / linter) probed CLEAN in Rev 20; render probe was non-vacuous (`docs/` exists, hand-written markdown, not a generated API build), so the reflow is prose-only.

## D. Divergences flagged to Master (not self-resolved)
1. **Context/canonical CLAUDE.md drift — RESOLVED against Rev 14 bytes this turn.** My session was prepended Rev 13 (DOC-DATE 2026-07-14); canonical `claude-md/CLAUDE.md` is Rev 14 (2026-07-18). Rather than trust the sow-authoring skill's paraphrase, I read Rev 14's bytes directly this session (operator-supplied): `[BYTES-READ]` its changelog + §1 + §5a. Confirmed Rev 14 added ONLY a §1 identity line and the §5a roles/authoring routing pointers, with "compressions ±0" and NO new or changed frontmatter fields — the §14 required-field set is identical to what `schema_rev: 14` authors against. So `schema_rev: 14` is correct against the live bytes, not merely the skill's claim. Two Rev-14 corrections I then applied: (a) my Message-1 identity should read "**repo-hygiene Claude**" (§1: named for the stream; "little Claude" is the TIER, not the name) — noted for successors; (b) §5a moved the authoring skills from the retired `docs/authoring/` to sows `authoring/` (RULING-016 §3) — I read them at the correct `authoring/` path in RH5-SKILLCHK-11, and this SOW cites no stale skill path.
2. **Filename convention divergence (§5 / RULING-016 §5).** This stream's 20 prior SOWs use the legacy `SOW-RepoHygiene-baseline-RevNN.md` (rev-in-name, pre-Rev-11 shape). Current schema says rev lives in `rev:`/`supersedes:` and the filename is `<stream>-SOW-<n>-<slug>.md` with no `-RevN`. I continued the legacy name for Rev 21 (chain-continuity; renaming 20 files breaks every citation — RULING-016 §5's exact lesson). The linter/`rh-fm-check` will likely WARN on the filename shape — that is the gate firing on a KNOWN, flagged divergence, not a defect I introduce. **Ruling-request (secondary):** should this stream migrate to the canonical `-SOW-1-` filename at some clean boundary, or continue the legacy chain to closeout? Not mine to decide (a rename is a cross-cutting act).

## E. Instruments (all /tmp, VOLATILE — survived the session gap this time, re-derive if gone)
- `rh-classify-v3.py <json> <area>` — v3 ONLY (v1/v2 defective: hardcoded json path). Gates STALE-JSON -> exit 2.
- `rh-setdiff-v1.py <before.json> <after.json>` — (file,rule)-keyed, WHOLE gate scope. Proves zero perturbation in unopened files.
- `rh-subarea-v1.py <json>` — E501 by sub-area under integrations/. **CAVEAT (this rev's finding): scoped under integrations/ — it does NOT see the full src banner class; do not read its integrations total as the whole picture (that was Rev 20's '10' error).**
- `rh-fm-check.py <sow.md>` — frontmatter keystone gate; the §5 mandated self-lint fallback.
- **Working baseline: `/tmp/rh-ruff-rh5-live.json`** (fresh this session, gate-shaped: `.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --output-format json`). Zero drift vs Rev 20's `/tmp/rh-ruff-after-top.json`.

## F. Rules carried (full set for a fresh Claude — unchanged from Rev 20 D, re-affirmed)
- The loop is FIVE steps (classify-v3 -> directive-probe -> region-read -> edit-with-proof -> set-diff+commit); SIX for docstrings (insert render-probe). Name the trigger — a probe run by habit is the ceremony people skip.
- Never split a directive comment (`# noqa`/`# type: ignore`/`# pragma`/`# fmt: off`). Prose-equality holds while the effect dies.
- Two proofs, two scopes: AST identity proves inertness to the INTERPRETER; comments/docstrings are read by the TOOLCHAIN. Don't answer a toolchain question with an interpreter proof.
- Before ANY push on a shared trunk: `git log --oneline @{u}..HEAD` — run it where you EXPECT it clean too (a rule applied only where you expect trouble is not a gate). Discharged this session.
- Derive `last_head_*` BY COMMAND at write time, never type it. This rev's frontmatter carries `DERIVE-AT-COMMIT` placeholders precisely so they are substituted from a live read at commit, not typed from memory.
- Line numbers shift — re-derive, never infer. Anchor every block (RH4-EDIT-22 nearly wrote into a foreign worktree; the cd anchor saved it).
- My arithmetic is the weakest instrument I carry. Rev 20 logged 3 wrong `wc -l` predictions, 0 wrong set-diffs. This rev adds one more: Rev 20's own "10 F-a rows" was mental-count/instrument-scope, and the mechanical count says 16 (integrations) / 77 (class). "Obviously" is where they all live — the set-diff and the JSON count held.

## G. Channel audit (mandatory on every escalation)
All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes.** No exceptions. The banner-class fork is HERE (§B), not in chat. The durability push, RULING reads, and scope correction are ledger rows + prose, not conversation.

## H. Resume pointer (ONE LINE)
`chore/repo-hygiene` at `ceaab1a4` clean and NOW PUSHED (origin contains it, 14 ahead of main d60cafbe — merge is Master's, untouched); Rev 21 files a RULING-REQUEST for the **77-row QV-LLM banner-class E501 fork** (lean: extend per-file-ignores to the class pending the F-c stamper, must-NOT: the contracts hand-written-content blind spot; do NOT hand-split generated output) — **fenced, not halting**; **NEXT = build the 4 docstring rows** (`upload.py:72`, `email.py:157`, `email.py:318`, `loader.py:71`) with the §C prose-equality proof, `loader.py:71` Args-specimen FIRST, do NOT force the AST proof; working baseline `/tmp/rh-ruff-rh5-live.json`; loop is 5 steps (6 for docstrings); v3 ONLY; `git log @{u}..HEAD` before every push; derive last_head by command; the F-a config answer is ADDITIVE and lives in ROOT `pyproject.toml` not quack-core.
