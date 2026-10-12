---
sow: zeoconnect-seat
n: 13
rev: d
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-12'
updated: '2026-10-12'
genre: sow
issue_first: false
follows: "zeoconnect-seat-SOW-13-rev-c-product-cut-and-inventory.md (org eec1ad1f, sha256 df1cbfd4…)"
requested_by: "POMAR-CC, msg-pomar-cc-pomar-cc-20261012-installs-zeoconnect: the operator created and installed the Apps; the App and installation ids are what the 1.4 role topology pins"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: aadbe5c
done_when: "the holder reads each installation back with the App's own credential, after the proof stages, and the owner writes the pinned role records in WEB"
restaufwand: 1
ledger:
  - claim: zeoconnect-1-4-app-pins
    state: RECORDED-OWNER-REPORTED
    commit: rodriveracom/zeoconnect@aadbe5cd6cf01e48f7cc2520aac505f6c5785d6e
    gate: "the holder's read-back after the proof stages (1.4 §2.3, §8)"
    check: "this record"
---

# zeoconnect seat: SOW 13, revision d. The Apps and installations to pin

**Covers:** the App and installation ids the operator created on 2026-10-12, as POMAR-CC relayed them. They are the numeric pins that 1.4's role records carry (contract 1.4.0 §2.3 and §2.4). They are not secrets. No key exists.

| App | App ID | Installation | Account | Repositories (owner-reported) | 1.4 use |
|---|---|---|---|---|---|
| `mator-principal` | (POMAR-CC SOW, click list v4) | `170420254` | matorclawson | 11: install list v3's 9 forks, plus `zeo-site` and `sovereign-agent` | seat roles: fork publish and `fork.sync` (§2.3) |
| `mator-steward` | (as above) | `170420357` | matorclawson | 1: `zero-employee` | the steward role |
| `mator-master` | (as above) | not installed | — | — | none yet, per the list |
| `zeo-services-read` | `5279432` (Client ID `Iv23lizZDJhWObX5bwD0`) | `170420825` | rodriveracom | 1: `rodriveracom/profrod-site` | the Newsroom intake's read role (§2.4) |

**Checked here.** `zeo-services-read`'s public metadata (`GET /apps/zeo-services-read`), read on 2026-10-12, shows:
- owner `rodriveracom`, App ID `5279432`;
- `events: []`;
- permissions `checks`, `contents`, `metadata`, `pull_requests` and `statuses`, each `read`, and nothing else.

That matches the rows in `services-app-click-list-rows.md`.

**Not checked here.** The repository lists are owner-reported. Reading an installation's repositories needs the App's own credential, so 1.4 §2.3's rule applies: at every mint, the Broker reads the installation by id and requires its `app_id`, account id and the pinned repository id. Until the holder reads each one back, after the recording double, the throwaway test App and the real key straight into the holder, these ids are recorded inputs, not verified pins.

**Still open:**
- **The gold installation for PRs** (contract §9, open dependency 1): the seat Apps aren't installed on gold's account. Until the operator answers, `pr.open` and `pr.update` have no gold installation to pin.
- **`RasaHQ/rasa-community`** waits for RasaHQ's owner (rows rev b).
