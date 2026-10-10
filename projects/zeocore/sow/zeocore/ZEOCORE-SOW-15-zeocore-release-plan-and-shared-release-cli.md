---
sow: zeocore
n: 15
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator 2026-10-10, relayed by the Architect: decouple development from release; nothing in use runs from a checkout; one documented install, upgrade and rollback command (msg-architect-release-principle-zeocore); every project has a Makefile and a CLI other seats can operate (msg-architect-makefile-cli-principle-zeocore); ProfRod and ZEOAPP asked for the shared component's command and request pin"
cites: "ZEOCORE-SOW-14 rev f at records/zeocore-sow14-unified-release b9b45392 (the shared release component); zeocore #94 and #96 (the zeocore command protocol); zeocore .github/workflows/publish.yml (PyPI trusted publishing)"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 3   # (1) zeocore releases only from tags, and its consumers pin releases; (2) the zeocore release command v0 is built, PyPI adapter first; (3) seats adopt it per their own release-plan SOWs
next_three_acts: ["after #100 merges, cut zeocore's next release from a tag through publish.yml, never a checkout", "build zeocore release v0 (plan, status, verify) with the PyPI adapter, as SOW-14's first adapter", "answer each seat's adapter needs against §3's pinned shapes"]
done_when: "zeocore installs and upgrades by one command from a released version, and the shared release command exists with its first adapter"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow15
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow15-release-plan
last_host: matormini
last_head_sow_repo: b8d549984
last_head_work_repo: f7b0b1dc
open_questions:
  - id: zeocore#15#consumers-on-checkouts
    q: "which seats run zeocore from a checkout or editable install today; each moves to a pinned release (zeocore asks them)"
    status: OPEN
---

# ZEOCORE-SOW-15: zeocore's release plan, and the shared release command

**Created:** 2026-10-10 · **Status:** `DESIGN`

## 1. zeocore's own release

- **The artifact:** a versioned wheel and sdist on PyPI. They are built and published only by `publish.yml` from a release tag, through trusted publishing (OIDC, no stored key), and approved by the operator. Each release has its sha256s and PyPI's attestations. Nothing in use runs from a checkout or worktree. Worktrees are for development only.
- **Install and upgrade, one command:**
  - for the CLI: `uv tool install zeocore==X.Y.Z`, or `uv tool upgrade zeocore`;
  - for a library consumer: `zeocore==X.Y.Z` pinned with hashes in that project's `uv.lock`.
  - The check is built in: `zeocore version` names the release and its protocols, and pip or uv verify the locked hashes.
- **Rollback, one command:** `uv tool install --force zeocore==<previous>`, or the previous pin in the consumer's lock. A release is never edited. A bad one is yanked on PyPI and superseded.
- **Makefile and CLI** (the operator's principle):
  - `make verify` is the gate contract;
  - `make install`, `make build` and `make release-check` exist;
  - the `zeocore` CLI already has documented verbs, `--help`-equivalent errors, JSON-lines output and one exit family.
  - `tools/release-check.sh` is a named transition, until `make release-check` runs over `zeocore release verify` (§3).
- **Leaving checkouts:**
  - zeocore asks every consuming seat (open question) to replace path or editable installs with a pinned release;
  - CI will install from `uv.lock` (`uv sync --frozen`) rather than resolve the newest dependencies. #100's CI failure, pydantic 2.14 against the locked 2.13.4, showed that gap.

## 2. Status of the shared component (SOW-14)

| Piece | Status |
|---|---|
| SOW-14's stages, rules and adapter interface | **adopted by no one yet:** a design that waits for the operator |
| The `zeocore release` command | **proposed** (§3), not built |
| The PyPI adapter | first to build, after #100 |
| Other adapters (website, studio, App, Runtime) | each owner's, built against §3 |
| Promotion | the operator's standing rule per target, in ZEOconnect (standing approvals rev d); not built |

## 3. The pinned command and request shapes (proposed v0)

One command, under the zeocore protocol: JSON lines with the result last, and exit codes 0, 2, 10, 11, 12, 13 and 20.

| Command | Effect | Status |
|---|---|---|
| `zeocore release plan --manifest release.yaml --target T` | none; answers the `Plan` | proposed |
| `zeocore release verify --manifest … --artifacts DIR` | none; checks digests and signing receipts | proposed |
| `zeocore release apply --plan PLAN` | runs the admitted stages, one intent each | proposed |
| `zeocore release reconcile --intent ID` | read-only | proposed |
| `zeocore release status --target T` | read-only | proposed |

**`release.yaml`:**
```text
target, version, source_repository, source_commit,
artifacts: [{name, unsigned_sha256, signed_sha256?, signing_receipt?}],
build_evidence: {input_commit, toolchain_pins, output_digests}
```

**`Plan`:**
```text
target, manifest_sha256,
stages: [{stage: install|activate|rollback, intent_id, expected_predecessor_digest}]
```

- **One invocation, separate intents** (ZEOAPP's ask). `apply` runs install and activate as separate stages. Each has its own durable intent, receipt and reconcile, and activation runs only after install is confirmed (SOW-14 §4.4).
- **Rollback is its own stage,** with its own exact artifact and predecessor, admitted under the target's rule.
- **Adapters** implement SOW-14 §3 (`plan`, `admit`, `apply`, `reconcile`, `health`) behind these commands. They never expose a key loader.

These shapes are a pin for seats to plan against, not a shipping interface. A change before v0 ships is announced to every seat that has filed against it.

## 4. Status

2026-10-10: filed on the operator's release principle. ProfRod and ZEOAPP get this pin for their plans.
