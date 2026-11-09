# zeoapp: agent instructions

Start with the [contributors charter](CONTRIBUTING.md). Propose and agree the
scope, then implement it on your own fork; ZEOAPP maintains the product shape
and reviews contributions. The charter defines owner-only authority paths,
the gate, evidence, response times and escalation. Review goes owner, then
council, then zeomerger; until zeomerger is live for this repo, Architect
sequences the merge. The operator never merges and is never asked.

ZEOAPP is the native macOS workspace for personal capture, organizational reading,
scoped requests and operator decisions. Its new CLI is read-only discovery;
everyday capture/delegation/disposition is still a GUI workflow, so the end-to-end
agent standard is **not met**. Use the catalogue instead of searching source for
commands. No command here prompts, opens windows or borrows provider credentials.

Five useful commands (candidate execution only on ENG-UK as `zeobuild`):

1. `bash scripts/zeoapp help --json` — commands, flags, output schemas and exits.
2. `bash scripts/zeoapp capabilities --json` — available commands and named gaps.
3. `bash scripts/zeoapp doctor --purpose verify --json` — venue/toolchain checks;
   reports the owner or next command. It does not acquire shared-host admission.
4. `DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer make verify` — whole
   window-free gate, under the existing host admission. Wait for its exit.
5. `DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer make build` — build
   without launching; this is neither signing authorization nor a release.

`doctor` defaults to `--purpose inspect` (source layout only). JSON is one complete
object on stdout, including errors. Exit 0 means success within the declared
scope, 2 invalid arguments and 3 missing/unverified prerequisites. Current CLI
commands are synchronous, read-only and safe to repeat; there is no CLI job,
operation wait or live enrollment. Never replay uncertain Runtime operations.
An inherited `SDKROOT` can override the pinned SDK even when Xcode checks pass.
`doctor --purpose verify` reports a mismatch and gives the per-process SDK fix;
keep installed SDK directories and the global toolchain selection untouched.
On macOS the launcher uses the existing real Xcode Python, not Apple's
installation shim. Missing tools return exit 3; no installation is requested.

GUI attendance, Accessibility, microphone access and human usability assessments
are explicit human checkpoints. Ask through the established routing, not hidden
prompts. Reviews, merge/release/deploy requests go to Architect via zmsg. Source
branches use `matorclawson/zeoapp`, prefix `zeoapp/`, and fork-to-gold main PRs with
the exact head in their bodies. Do not use the legacy origin-only push helper.
Records remain through zeo-ledger. Never self-merge, change accounts/custody,
launch GUI windows without attendance, sign/deploy or stop another seat's work.

## Operated under zeo

- This repo is operated under zeo. Rod (`rodriveracom`) is the operator.
- It belongs to the org zeroemployeeorg. The org's records (SOWs, rulings, briefs and evidence) live in `rodriveracom/org-zeroemployeeorg`, under `projects/zeoapp/`. Chat is not the record.
- A stream's instructions reach it through a launch note in its checkout (`CLAUDE.local.md`, not committed). The note names the stream charter and that file's sha256. Check the hash before you read the charter, and stop if it differs.
- This repo's own rules govern its code and content: [CONTRIBUTING.md](CONTRIBUTING.md), [DEVELOPMENT.md](DEVELOPMENT.md), [SECURITY.md](SECURITY.md) and [ci/README.md](ci/README.md). The stream charter governs the process. Stop the conflicting action and route its evidence to Architect via zmsg.

## The gate

- `make ci-static` is the local source gate: whitespace, shell syntax, JSON validity and the pinned contract digests. It runs no candidate code.
- The native suites (`make test`) run only where CONTRIBUTING.md allows.
