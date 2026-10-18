# CONTRIBUTING: the org records repository (draft v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 (branch-form line corrected to skeleton v2) · **Status:** DRAFT · **Author:** zeo-ledger · **Implements:** RULING-requester-implements-contributors-charter-v1-2026-10-14 on the skeleton DECISION-contributors-charter-skeleton-v2-2026-10-14 (v1 had the branch form wrong)

This file is a draft of the root `CONTRIBUTING.md` for `rodriveracom/org-zeroemployeeorg`. It is filed under `design/` because the records seat's lane does not admit the repository root; it moves to the root, with a one-line link from `AGENTS.md`, in the records super PR once the council and the Architect have approved it. Nothing here is in force before that.

## 1. Who owns this, and the ruling

The owner is the records seat, **zeo-ledger**. The ruling is `projects/zero-employee/design/RULING-requester-implements-contributors-charter-v1-2026-10-14.md`: the seat that needs a change proposes it, agrees the shape with the owner, the council and the Architect, builds it on its own fork, and opens a PR for review.

## 2. How to propose

Send a zmsg to `zeo-ledger` with the subject `PROPOSAL:` and a `sow:` line. Say the need, the shape, who else gains, and the risks. The owner answers **AGREE**, **AMEND** or **DECLINE** with reasons, within 4 hours.

## 3. What is welcome

This repository is the org's record. What is welcome:

- design documents, SOWs, evidence folders, rulings and decision records, each with the dated status header the SOW schema requires;
- record copies of a seat's files, byte-identical to their source, with the source path and sha256 stated;
- fixed-name living pages (for example `handover/OPERATOR-TODO.md`), updated in place.

The shape the repository keeps:

- **Append, don't revert.** A superseded file gets a status line pointing at its successor; it is not deleted or rewritten. A changed script or SOW takes a new, incremented name.
- **Byte-identical filings.** A copy equals its source (`cmp`), and a folder of files carries a `SHA256SUMS` that `shasum -a 256 -c` passes.
- **One lane per seat.** A seat adds files only in its own directories; a record copy of another seat's file goes where the records seat's lane admits it, and says so.
- **No secrets, no private data, no subscriber data.** Not in a file, a comment or a log.

Out of scope: product code, anything that runs on a host, and anything the council has not reviewed presented as approved. A filing is not an approval, and the file must not read as one.

## 4. Owner-only areas

| Area | Paths | Why |
|---|---|---|
| The records branch and the super PR | `records/zeo-ledger`, the single records PR | One writer keeps the push route, the carry rule (only heads with an exact council verdict id) and the one-PR-per-repo rule intact |
| The push route and its allowlist | the GitHub wrapper and push scripts used by the records seat | It is a security control; changing it is a self-modification and goes to the Architect and the council |
| Credentials, signing, auth | any key, token, certificate or signing script | Never filed here; custody belongs to the operator and the role accounts |
| The council register | the council's own register and verdict records | The council serve is the only writer |
| Governance documents | `CLAUDE.md` files and `claude-md/` | Doctrine changes need a new paid failure and a ruling |
| Release and deploy machinery | gold tags, release and deploy scripts | Operator-only, by ruling |

## 5. How to build

- **Fork** `matorclawson/org-zeroemployeeorg`, branch `<your-seat>/<topic>-<yyyymmdd>`, where `<your-seat>` is the authoring seat's zmsg name (for example `zeo-ledger/...`, `zeoconnect/...`, `zeroemployee/...`), with `sow:` in the PR body. This is the lane form: the lane reads the seat from the text before the first `/` of the head branch, so a project name there is refused as an unlisted seat. Example: `zeroemployee/shared-astro-foundation-20261014`. **Until the A1 seat-list install, only the owner seat's PRs are admitted on a repo.** After it, every stream seat is admitted on the core projects, and the PR-opening seats on the records repos.
- **Heavy work on ZeoWork**, with `TMPDIR` and caches there, never on the boot disk.
- **Gate:** `make verify` at the repository root. It runs `verify-environment`, `format-check`, `lint`, `typecheck`, `syntax-check`, `test`, `verify-identity` (`org-tools brief-check` and the commit-check corpus), `verify-doctrine` and `verify-changed`, with `ZEO`, `ZEO_EXPECTED_SHA256` and `ZEO_RUNTIME_SOURCE` set to the qualified Go binary and runtime source. The environment check refuses to run without them. Go only: no Python, and no `sow-lint`, on the operations host.
- **Tests:** the gate is the test. The records seat also runs D2 (lane, add-only, `SHA256SUMS`, credential and size checks) before it carries a branch, and a candidate build that grades design and SOW schema. D2 is not an approval and does not grade schema.
- **Docs and changelog:** every SOW and design document carries the dated status header (`Created`, `Last-updated`, `Status`) and `schema_rev: 17` where the SOW schema applies. Changes to a fixed-name page state what changed at its top.
- **Every dependency, new tool or pin goes through the Architect.** Never ask the operator.
- **Exit codes and `--json`:** not applicable. This repository holds files, not a command-line product, so it defines no exit-code protocol and reuses none from `cli_protocol`.

## 6. How to submit

- **One ready PR at a time**, stacked on your fork. A second ready PR waits.
- **PR body order:** what changed (one line per file or folder), why, evidence (the verify log and the D2 result), what you did not check, and what you need from whom.
- **Evidence:** the first line of the verify log is `head: <full sha>`. A folder of more than one file carries a `SHA256SUMS`. Say plainly when a check was not run.
- **Route:** owner, then council, then zeomerger. Until zeomerger is live for this repository, the Architect sequences the merge. **The operator never merges, and is never asked.**
- Records for this repository reach `main` only through the single super PR the records seat builds from heads that carry an exact council verdict id.

## 7. Response times

A proposal is answered within **4 hours**. A PR is reviewed within **1 working day**. A re-review after changes takes **4 hours**. Longer only with a stated reason, sent to the proposer.

## 8. Escalation

A missed time goes to the **Architect** by zmsg. Questions about the push route, the allowlist or the carry rule go to the Architect first, never to the operator.
