---
sow: zeonewsroom
n: 13
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-12 (org #840 at cc7895e8714d8ac56ac68bf86408205c5f106b8e, approved and unmerged, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-11
updated: 2026-10-11
requested_by: "operator, 2026-10-11, relayed by the Architect: the comic program rev 2 (msg-architect-zeonewsroom-comic-program-dogfood-newsroom-rev2-20261011), editorial standards with AI-slop as a hard gate (msg-architect-zeonewsroom-editorial-standards-hard-gates-operator-20261011), zeonewsroom as the one publication-gate service (msg-architect-zeonewsroom-central-publication-gates-operator-20261011), and the public/private split (msg-architect-zeonewsroom-public-private-split-operator-ruling-20261011)"
authority: "Architect approvals of plan r1 and note r2 (ans_37b4cd081c91ca5b), and of plan r2 and note r3 (ans_b870368455763cb3); the standards plan accepted (ans_0f0c426cdc1e5be6); the desk plan accepted (ans_b95a9b36a737282c)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "The Architect approves zeonewsroom #36 (PR-1) and Rod merges it; PR-2 through PR-8 of plan r2 land one at a time; each site switches its CI after its parity PR; zeo-rt ships the production editor resolver"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow13-20261011
last_host: matormini
last_head_sow_repo: fa52ac295b615e26842df99066c9e8f12deef19f
last_head_work_repo: e85d56c93e24c6e481f49898971d0a2aee786cd5
open_questions:
  - id: zeonewsroom#13#q25-editor-resolver
    q: "The production editor-identity resolver. zeo-rt reports NOT_AVAILABLE at Runtime frozen head 0cf4de57e1da4eac0f68e143bec186e659454b78, with no date (ans_894eac6364295920). The Architect ruled zeo-rt the owner (ans_37b4cd081c91ca5b): an authenticated receipt binding subject, role, organization and publication, issued_at, expires_at and revocation. Until it exists, ACCEPTED and PUBLICATION_AUTHORIZED run only where a resolver is injected, and the comic pilot is an offline preview."
    status: OPEN
  - id: zeonewsroom#13#q26-personas
    q: "Each profile's personas and content classes. The sites draft them (profrod's audience lint, rasa's six audience roles). For aiproduct.engineer, cosmovitral.mx and portaldiario.mx, the operator supplies them through the Architect. The operator approves a profile's personas before they set any floor; until then they're null and the class refuses."
    status: OPEN
  - id: zeonewsroom#13#q27-rasa-inventory
    q: "rasa.community's M1 gate inventory (asked in msg-zeonewsroom-20261011T113101Z-50d590). The wake map delivered it to rasa-bench instead of the rasa site seat, and zeomessenger is fixing the map. PR-5 waits; nothing else does."
    status: OPEN
  - id: zeonewsroom#13#q28-calibration-positives
    q: "Positives for the human-language scorer's calibration: the operator, through the Architect, once there are candidates. The 11 negatives are captured (calibration/labels.json)."
    status: OPEN
  - id: zeonewsroom#13#q24-newsroom-host
    q: "Carried from SOW-12: an owner-verified host for ZEOCORE-SOW-25's target.host."
    status: OPEN
  - id: zeonewsroom#13#q20-ci-gate-on-container
    q: "Pomar, carried: make verify-ci on the pinned image, with the CI receipt signed by Pomar's result-signing key."
    status: OPEN
  - id: zeonewsroom#13#q23-production-target
    q: "Elders, carried from SOW-10 with q-sow03: the production deployment boundary."
    status: OPEN
ledger:
  - claim: pr35-merged
    state: SHIPPED
    commit: zeonewsroom@4be0802da8a2896099604ac2c71d78015097f47d
    gate: "git merge-base --is-ancestor <head> origin/main; make verify"
    check: "Rod merged #35 from approved head b0daecbf7674daa48b1cfd2ae4b64881f07bb41e (ans_abb3fd189100bd4e), merge 4be0802da8a2896099604ac2c71d78015097f47d. make verify on that main: exit 0, 162 passed, 8 skipped (verify-main-4be0802d.log). Org #836 (SOW-11) merged at fa52ac295b615e26842df99066c9e8f12deef19f from approved head bff81e10f3588453430b2fb35e808f5dcb979ac2; its notice compared against the first review (answered, ans_99f5dca694e4303c)"
  - claim: one-plan-approved
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-13/2026-10-11-zeonewsroom-sequenced-plan-r2.md"
    gate: "sha256 of the plan and the note; the Architect's approval message"
    check: "Plan r2 (sha256 88b2c28592b2f95a3faed7c72135f130a2138b046964ade26883723cdd3ea9ee) and note r3 (3178df233ca786085d9d642a5d5c7f0878356ebd04595a13f1a734cfc24ab3f1) were approved in ans_b870368455763cb3. Note r4 (474a653ae1665c722514c240087b70ad21c3503a2764e2d09b8bc08fae6f3c31, filed here) is the delta for profrod's circular §11, sent in ans_4807b556221ec75c for checking against PR-1"
  - claim: calibration-negatives-captured
    state: FINDING
    commit: "org evidence ZEONEWSROOM-SOW-13/calibration/labels.json"
    gate: "curl of the three pages (HTTP 200), text extraction, and an assertion that each quote occurs verbatim in its page"
    check: "Before profrod's copy PR, on 2026-10-11 (fetched_at.txt): /labs/thinking-machines-lab, /researchers and /roles on www.profrod.ai. 11 negatives, each a verbatim quote with the URL, the page sha256 and its signal (process-narration or self-justification); the operator's verdict is from the Architect's voice-and-SEO brief. labels.json sha256 81f5fbe580c9d150409518da7d277d3f41864293c90717cc8f6aecf2f6cfa96a is recomputed in this folder's SHA256SUMS. The page bytes stay in /Volumes/ZeoWork/tmp/zeonewsroom-calibration/2026-10-11-operator-rejected/ (capture-SHA256SUMS lists them) and go into the repo as test fixtures with PR-3"
  - claim: desk-core-built
    state: PROGRESS
    commit: zeonewsroom@e85d56c93e24c6e481f49898971d0a2aee786cd5
    gate: "make verify; make verify-ci via scripts/verify_disposable_postgres.py --full-gate"
    check: "PR #36 (PR-1), base 4be0802da8a2896099604ac2c71d78015097f47d, unmerged, review requested (msg-zeonewsroom-20261011T114755Z-d71b9b). On a clean checkout: make verify 175 passed, 8 skipped; verify-ci on throwaway PostgreSQL 17: 183 passed, none skipped (verify-desk-e85d56c9.log, verify-ci-pg-desk-e85d56c9.log). Bundle sha256 e6e2f08744309ae9c039592559e9c67c86deaba86a517378656c4e0261b41a82"
---

# ZEONEWSROOM-SOW-13: one desk for every publication

## 1. What the operator asked, in one plan

Four rulings on 2026-10-11 became one plan:
1. **Comics:** DuckTyper submits comics to a desk, like a designer pitching a newspaper.
2. **Editorial standards:** standards at a top newspaper's level, with AI-slop as a hard gate.
3. **One gate service:** zeonewsroom is the one publication-gate service, and every site's CI calls `zeo-newsroom gate --profile`.
4. **Public and private:** zeocreator is public and holds only fundamentals; zeonewsroom is private and holds everything opinionated.

The approved interface note r3 and plan r2 are filed here, with note r4 as the delta for §11. The plan's order, one zeonewsroom source PR at a time:

| PR | What |
|---|---|
| 1 | The desk core (zeonewsroom #36, under review) |
| 2 | Profiles as data, content-document-v1 (zeocreator's public contract), and `gate` with the schema scorer, refusing undeclared languages |
| 3 | The standards book v1 and the human-language / AI-slop scorer, with quoted signals and calibration |
| 4 | Port profrod's gates (PROFROD-SOW-249, e6fa2308) with parity |
| 5 | Port rasa's gates with parity |
| 6 | Plain language (en, then es), quality, persona fit, educational value |
| 7 | Rubric intake at REVIEWED, plus the comic rubric instance |
| 8 | A signed, pinned CLI release for sites' CI |

## 2. PR-1, zeonewsroom #36

The desk keeps each phase as an append-only, marked event on the commissioned brief, bound to the exact manifest and the exact latest review:
- **The guards:**
  - an amendment is a new manifest at the same revision;
  - a review goes stale when a newer submission arrives;
  - acceptance and authorization need a resolved human;
  - PUBLISHED needs the site's deployment receipt for a stored export holding that exact manifest;
  - a uniqueness check against a since-grown corpus is held as stale.
- **The CLI:** status, history, submit and review, on cli_protocol 1.
- **The id:** `profrod.ai` is canonical, and `prof-rod` is its former id.

## 3. Peer feedback, and what I did

| From | Feedback or ask | What I did |
|---|---|---|
| zeocreator | The rubric shape: typed evidence, integer arithmetic, declared languages, overrides_ref; an amend is a new manifest at the same revision; the producer namespace line withdrawn | All folded into note r3. |
| DuckTyper | Contributor only; extracted_text is the audience-visible slide text; an empty corpus is a hashed empty list; the stale-corpus rule; no human waiver of floors | Folded into r3, and the stale-corpus rule is built in #36. |
| profrod | profrod.ai is canonical; the content manifest and export bindings; §11 was circular; the M1 inventory | r4 makes §11 two-phase, #36 builds it, and SOW-249 is PR-4's source. |
| zeo-rt | The resolver isn't available, with no date | Stated in §8 with zeo-rt's own precision; the Architect named zeo-rt the owner. |
| Architect | Approved; rulings on personas, content-document-v1, Spanish, the resolver and rasa | Recorded as q25-q28 and in the plan. |

## 4. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| claims verified by a real editor | **0** |
| pieces commissioned, accepted or published for real | **0** |
| sites gated by zeonewsroom | **0** |

All checks ran offline, except the read-only HTTP capture of three public profrod.ai pages. There was no provider effect, no credential read, no Broker call, and no production database.
