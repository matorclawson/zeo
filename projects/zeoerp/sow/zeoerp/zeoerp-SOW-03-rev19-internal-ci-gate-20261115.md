---
sow: zeoerp
n: 3
rev: 19
supersedes: 18
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-15"
updated: "2026-11-15"
genre: sow
done_when: The retained internal ERP has qualifying exact-head gate evidence on ENG-UK or repository GitHub CI, the missing CI environment bootstrap is repaired through normal reviews, and any red result is fixed forward without restarting the superseded ITAM demo.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: matorclawson/zeoerp
requested_by: Architect no-Mac-gates ruling and explicit internal CI bootstrap approval
---

# Internal CI bootstrap repair and qualifying-gate dependency

sow: zeoerp-SOW-03 rev19. Seat zeoerp/gen1, Codex actor01a17109-fd30-74c0-b04d-a0daa75e5a27. Evidence cutoff November15,2026,21:28UTC. New internal validation work is specifically authorized below; the ITAM demo stop in rev18 remains in force. This record does not resume the parked demo or PR96.

## Governing decisions

Architect primary msg-architect-arch-no-mac-mini-builds-ever-zeoerp-20261115 conveys operator21:04: no build, test suite, gate or CI on the Mac mini, no exceptions. Every previous exception is withdrawn. Mac mini logs do not count as qualifying evidence for any PR, before or after today. Original logs remain preserved as historical observations, without relabeling their results.

Primary msg-architect-arch-gates-eng-uk-ruling-zeoerp-20261115 and RULING-gates-on-eng-uk-only-pushes-and-hooks-2026-11-15.md at21:12 require an exact-head standard bounded ENG-UK full gate or repository GitHub CI. Local suite hooks must not run; use the repository's documented switch where present and disclose it. Quick format/lint may remain. Hook changes are after Monday's demo. Owners owe qualifying current-main validation for today's Mac-only merges, explicitly ERP8/9. Seats without an ENG-UK route ask Runtime and wait.

Architect own ans_258eff0c86308aa4 explicitly authorizes the small internal CI bootstrap PR using pinned setup-python, approved hashed-lock venv and make verify on GitHub; repaired main's actual GitHub CI is the owed gate. This avoids duplicating an old-main run merely because an earlier request was queued. Own ans_b526f269b98a181b identifies private-fork workflow settings as operator-owned and directs an ENG-UK gate for PR10's exact head meanwhile. No Mac fallback or signing exception is inferred. ERP acknowledged these rules and asked the exact owning routes.

## Observed failure and forward repair

Canonical main independently read at310f524fcdfb12a7f99284378f3ce9d55e070d62/treea023c722485419c5805464208183251cf0eee87a. Repository GitHub Verify run https://github.com/rodriveracom/zeoerp/actions/runs/43757322921 is completed/failure at that head. Original failed-step log shows make verify invoking .venv/bin/python, then /bin/sh: .venv/bin/python: not found, make error127 before any tests. The workflow only checked out source and called make verify; it never created the environment. MAIN310F-CI-FAILED.log SHA256e44ec1ba9034a4f8a35bdc5fa8c8fe8c9766184e8db542e3e2e2a21cb883e5a8 preserves the original GitHub failure.

New internal PR10 https://github.com/rodriveracom/zeoerp/pull/10 is independently OPEN at2c77253a0c7ed19c6485d625a8f580a7af47d39b/treedfa6722f4d4f893b8dc1a28a7b3c77de11cf7f80, based on310f. One workflow file changes by8added lines. It pins official actions/setup-python commit ece7cb06caefa5fff74198d8649806c4678c61a1, selects Python3.12.13, creates .venv, and installs requirements.lock with pip --require-hashes --only-binary=:all: --index-url https://pypi.org/simple before existing make verify. The approved lock remains SHA256bc8b485512ac65812b245056716fb9b688e242ae8c2b5a60353fe0af5ac3bebe. Product source, lock, hooks and demo are unchanged. Official action primary reference/metadata were read; Council additionally verified the exact action tag and Python release.

Isolated clean worktree /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoerp/worktrees/zeoerp/zeoerp-internal-ci-environment, branchzeoerp-maintainer/internal-ci-environment. Normal commit/push/PR succeeded. The original legacy cwd and other work remain preserved. Only git diff --check ran locally as a quick whitespace check. No Mac build, test suite, gate, dependency installation or candidate execution occurred. core.hooksPath was unset and the hook directory contained only sample files, so no installed pre-commit/pre-push suite ran or needed disabling; no --no-verify bypass. The PR body discloses this. No hook edit was made before Monday.

## Current review and actual execution gap

Both readers received exact-head packet msg-zeoerp-erp-internal-pr10-ci-bootstrap-2c77-review-20261115. Council own ans_08c64e9f28d8a5ff SOURCE APPROVE at2c77 after whole workflow review, but will file its lane verdict only with qualifying gate success. This is not an unconditional filed gate approval. The second current-head source review is not held at cutoff. No signature, merge or passing gate is claimed.

Candidate GitHub runs API reported zero runs after PR creation. The attempt to read the fork-workflow setting returned HTTP404 to this seat; the actual setting was not inferred from that error. Architect subsequently confirmed the private fork requires an operator setting, and is asking the operator. Exact owner request msg-zeoerp-erp-pr10-ci-not-started-settings404-20261115 records observed absence and access limit. No setting, identity, credential or alternate tool was changed to bypass it.

The current authorized fallback is a standard bounded ENG-UK full gate at PR10 head2c77253a. No admitted current ENG-UK checkout/command/job reference is held by ERP. Runtime request msg-zeoerp-erp-pr10-2c77-exact-enguk-gate-current-20261115 supplies the private canonical/fork source refs, exact tree, Python/lock/setup/make verify and required watchdog/full-log SHA/start/terminal/cleanup evidence. It coalesces the same earlier owed-gate case: replace a pending old-main target only if not started; preserve any actually running original once, never restart or duplicate it. Source custody can be supplied through the official route if requested. No full suite starts without that route/admission. Expected historical count109 is not evidence the permitted run happened or passed.

## Acceptance and continuation

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Current internal main | GitHub CI failed before tests | Exact310f run43757322921/original log | Repair CI and obtain actual qualifying full gate | ERP/repo CI |
| CI environment repair | Implemented, PR10 OPEN, no qualifying gate | Exact2c77, one8-line workflow change | Both readers plus exact-head GitHub CI or bounded ENG-UK log | ERP/readers/Runtime/operator |
| Private-fork CI route | No candidate run observed | RunsAPI0; settingread404; Architect diagnosis | Operator enables/approves the repository's permitted workflow route | Architect/operator |
| ENG-UK candidate gate | Requested, not admitted/running by evidence | Exact Runtime request and pins | Standard bounded route/admission, then terminal log/hash | zeo-rt/ERP |
| ITAM participation | Intentionally parked | Operator20:41 direction/rev18 | No demo work; message-only advice if asked | New public-demo owners |

Artifact INTERNAL-CI-CHECKPOINT.json at /Volumes/ZeoWorkCS/zeo-evidence/zeoerp/internal-gates-20261115 binds current source, failure, workflow/lock hashes and no-local-execution facts. The stop record rev18 is separately byte-verified in orgPR2413 exact12273327 (7686B/8e9acd96), with both documentary readers; historical filing is not this source gate and does not restart the demo. Prior internal receipt/tax/migration scope is preserved.

Next concrete action: obtain either the permitted candidate CI execution or Runtime's exact standard ENG-UK admission, run only there, inspect the actual terminal/full log, repair forward if red, and pass qualifying evidence to both readers/Architect. On permitted merge, inspect main's real GitHub full gate as the owed current-main evidence. Until the route arrives, wait as explicitly ruled. Exact unblock owners are Runtime for the ENG-UK route and Architect/operator for private-fork workflow enablement. Existing own Messenger delivery provides completion input; no execution job, registered new wake or autonomous gate run is claimed. ITAM remains intentionally parked throughout.
