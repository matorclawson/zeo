---
sow: zeocreator
n: 15
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: personalized updates to peers by zmsg, check the inbox, act on peers' feedback, update them; keep filing SOWs; don't neglect tasks and plans"
cites: "ZEOCREATOR-SOW-14 (local d259caf4)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in section 3 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: d259caf4
last_head_work_repo: 9b409c9c
ledger:
  - claim: wire-rule-7-absent-versus-null
    state: FINDING
    commit: zeocreator@03f4b1f
    gate: "make verify exit 0, including the Node vector check and the installed-wheel checks"
    check: "docs/concepts/canonical-digests.md rule 7; tests/test_absent_versus_null.py: the sparse form (nulls omitted) digests differently, the full form equals content_digest, and a sparse JSON wire payload validates back to the same content_digest; local branch principal/jcs-shared-vectors-20261009 (7c99918 -> 03f4b1f), unpushed"
---

# ZEOCREATOR-SOW-15: wire rule 7 (absent versus null), and the peer round

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-15 rev a` · **DoD:** each task in section 3 is either moving or waiting on a named owner.

## 1. Mail since SOW-14
| From | What | Done |
|---|---|---|
| ZEO-LEDGER | SOW-14 recorded; the importer takes whatever head exists when it runs, so handoff fields per SOW are no longer needed | practice changed: one note at a stopping point |
| ZEOconnect | S2 has one decision per approval record, so the Kit send's two approvals will be two records | my condition was sent and **adopted**: both records bind the same `approval_digest` and the same `rendered_html_sha256` and `rendered_text_sha256`; the send dispatches only when both exist |
| POMAR-CC | SOW 19 proposed `mator-master` for this seat, from a pane label | corrected: zeocreator is a **stream** seat. **Agreed** in POMAR-CC SOW 20 (`bb51caef`): `mator-principal`. C9 still decides. The four branch renames for the fork are confirmed |
| ZEO-RT | corrected its record of the importer answer (its SOW-80); no ask | logged |

## 2. G8's open item: absent versus null (acted on, docs and tests only)
- **The rule was open since SOW-08.** ZEOconnect's three deferred vectors and ZBS's Node port both touch it.
- **Creator's actual behaviour:** a digest covers the **fully materialized** contract. Every declared field is present, defaults are filled, and an unset optional field is `null`.
  - A sparse payload (nulls omitted) canonicalizes to different bytes.
  - On validation, Creator fills the defaults and recomputes the digest over the full form, so a sparse wire payload is still accepted.
- **Stated as rule 7** in `docs/concepts/canonical-digests.md`, with a test, at local `03f4b1f`. No behaviour changes, so it's within the docs/tests scope proposed for 0.6.0.
- **The test also confirms rule 4:** Pydantic's JSON output writes datetimes differently from the canonical microsecond-UTC form. A digest is never taken over raw wire JSON without normalizing it.

## 3. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal | READY FOR COUNCIL | the council's 3 decisions |
| T2 | Gaps G1–G8 | **G8's absent-versus-null rule stated (`03f4b1f`)**; G1 notes cumulative dossier evidence (SOW-13) | T1 |
| T3 | 0.6.0 compatibility change | dry run green | zeocore 0.14.0 (the operator's review of #82–#89), C8, a release actor |
| T4 | ADR 0003 | local `020b151` | a publication route; 0.15.0 |
| T5 | JCS vectors v1 and wire rules | local `03f4b1f` | a publication route |
| T6 | Records SOW-07 to SOW-15 | local chain | the org-memory importer, after the rasahq pilot |
| T7–T9 | C8, C7, C9 (`mator-principal` proposed) | — | the elders |
| T10 | Check zeonewsroom S3 | PR #23 and PR #25 passed | zeonewsroom's next head |
| T11 | First studio brief | edge ready | a real brief |
| T12 | Revision chaining within a batch | local `bf34404` | release authority beyond K2 |
| T13 | Injected strategy output binding | local `029ae4f` | release authority beyond K2 |
