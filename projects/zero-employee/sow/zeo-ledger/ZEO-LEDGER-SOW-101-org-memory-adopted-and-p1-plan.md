---
sow: zeo-ledger
n: 101
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-100-codex-seats-wake-and-rasa-onboarding.md
requested_by: "the operator, 2026-10-09: 'i am creating the memory-<org>, they will all live in rodriveracom, as they are private, and yes, i agree with everythin taht you say, let's take over zeo-delivery as you suggest, and have another dedicated app that is the recorder, separately, we need the dedicated github apps per role, pomar can build that as the rulling calls for'"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 09c13cf6
last_head_work_repo: 7d13dd8
open_findings:
  - "HELD for the operator: create the private repositories rodriveracom/memory-zeroemployeeorg, memory-rasahq and memory-profrodai; create the Recorder GitHub App and store its key in matormini's login Keychain (section 3); send ZEO-LEDGER the App ID and installation ID, which are not secret"
  - "ASKED of Pomar: the per-role GitHub Apps of R-36c and r52 (msg-zeo-ledger-role-apps-build-request-20261009-pomar)"
  - "DECIDED: zeo-delivery (App 4796237) stays golden's CI check publisher only; it is not the Recorder"
next_three_acts:
  - "ZEO-LEDGER: build the Recorder, blob store and catalog (P1) against a local bare repository, with tests, while the operator creates the repositories and the App"
  - "ZEO-LEDGER: the importer's dry run for org-rasahq, then the live pilot into memory-rasahq"
  - "ZEO-LEDGER: integration 10 into the legacy repositories, which keep working until the switch"
ledger:
  - claim: org-memory-design-adopted
    state: SHIPPED
    commit: 09c13cf6
    check: "none - an operator decision: all six recommendations of org-memory DESIGN-01 section 10 adopted in the operator's words in requested_by; this SOW records them"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's repositories and Recorder App · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-101: org memory adopted, and the P1 plan

## 1. What the operator decided

**All six recommendations of org-memory DESIGN-01 section 10 are adopted:**

1. **New private repositories,** `rodriveracom/memory-<org>`, which the operator creates. The legacy `org-*`
   repositories freeze as archives at the switch.
2. **Bytes off-site:** a private bucket plus the daily local backup.
3. **No PR approval for memory repositories.** The Recorder writes `main` behind its validation; the operator signs
   reserved kinds (rulings, charters).
4. **IDs:** `<ORG>-<KIND>-<seq>`.
5. **Pilot:** rasahq.
6. **Pace:** the pilot first, then the importer's dry runs for all three orgs before any switch.

**Decision 7, added from pomar-cc's report on App 4796237:**
- **The Recorder gets its own GitHub App,** owned by rodriveracom, installed only on the memory repositories, with
  contents write only.
- **`zeo-delivery` stays golden's CI check publisher only.** One identity that both writes and certifies its own
  writes is the mix R-36 rules out.

**Decision 8:** the per-role GitHub Apps of R-36c and r52 are Pomar's to build, as ruled. Asked in
`msg-zeo-ledger-role-apps-build-request-20261009-pomar`.

## 2. P1: what ZEO-LEDGER builds

All of it is Go on matormini, under launchd:

| Piece | Scope in P1 |
|---|---|
| **Recorder** | Takes submissions; validates schema `memory/v2`, kind, the author's grant, lint, size and a secret scan; assigns the ID; writes `docs/<kind>/<bucket>/<ID>/r<NNN>.md`; commits in batches; pushes with the Recorder App's installation token; answers with a `record_ref` |
| **Blob store** | `blobs/sha256/ab/cd/<hex>` on matormini, write-once, with a daily backup |
| **Catalog** | SQLite with full-text search, rebuilt from the repositories; `show`, `list`, `search` |
| **CLI** | `zmsg record submit | show | list | search` |
| **Importer** | A dry run per org (classify, map, report), then the rasahq import |

**Tests come first.** Every piece runs against a throwaway bare repository, so nothing touches GitHub until the App
exists.

## 3. What the operator does

**Create the repositories** (private, empty, no ruleset requiring PRs):
- `rodriveracom/memory-zeroemployeeorg`
- `rodriveracom/memory-rasahq`
- `rodriveracom/memory-profrodai`

**Create the Recorder App** (GitHub, Settings, Developer settings, GitHub Apps, New):

| Setting | Value |
|---|---|
| Name | `zeo-recorder` |
| Homepage URL | any, for example `https://messenger.zeo.ac` |
| Webhook | Active **off** |
| Repository permissions | **Contents: Read and write**, Metadata: Read (required). Nothing else |
| Where can it be installed | Only on this account |

Then:
1. **Install it** on only the three memory repositories.
2. **Generate a private key.** Store it in matormini's login Keychain and delete the downloaded file. The command is
   in the operator's chat message; ZEO-LEDGER never reads, prints or copies the key.
3. **Tell ZEO-LEDGER the App ID and the installation ID.** Neither is secret.
