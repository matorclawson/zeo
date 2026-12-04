---
sow: "zeoapp"
n: 162
rev: "eb"
supersedes: "ea"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-10"
updated: "2026-10-10"
requested_by: "Architect follow-up msg-architect-makefile-cli-principle-zeoapp, folded into one consolidated App release plan"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-messenger-v2-20261010"
branch: "zeoapp/messenger-v2-decoder-2026-10-10"
last_host: "matormini"
last_head_sow_repo: "3885f1d4979f47442395aa1d6641989ee86bf5f6"
last_head_work_repo: "f9fb489e4d5f5a8c887c48f5face6a11b8485d76"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Send this one release-plan record ref to Architect and request the shared typed App install/rollback CLI pin from zeocore.", "Implement isolated atomic SQLite metadata rows plus returned cursor with rollback/reopen/private-work tests; Messenger merged golden bytes independently unchanged.", "Integrate reviewed shared release adapters and qualify installer refusal/recovery in the approved build venue after their actual interface exists; preserve current release/signing/GUI/principal restrictions."]
ledger: [{"claim": "App release plan reuses the unified component", "state": "DESIGN", "check": "Inspected committed ZEOCORE-SOW14 revf b9b45392, sha60b1b576; proposed commands use shared release apply, no independent installer or shipping CLI claim."}, {"claim": "Qualified decoder pin survives Messenger merge", "state": "PASS", "check": "All43 pinned fixture/manifest/checker/suite blobs independently match merged tree e58ecf826ea85996173b6ed5079ab00359e430d7; no producer execution or repeated native gate."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Messenger PR22 exactbc34 merged e6bc5dff17:36:38UTC; current service stillab915551/CLI61cf7a86. Qualified serving/principal pending; source/native qualification independent."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
---
**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** eb

# ZEOAPP release, Makefile and installed CLI plan

**Shared component.** Use ZEOCORE-SOW-14 rev f, inspected committed blob at b9b45392857adab4a3fe699ce3f561ac8a207b65 (SHA256 60b1b576814b1f561c19bfc62940cee9bf57f8d0ae36e992173aa7e08b0634ec), its TargetAdapter interface and Runtime-owned execution/host actuator. It remains a design; this plan claims no installed release command. No separate App release controller.

**Artifact.** A versioned Developer-ID-signed/notarized Zeo.app in a DMG, published through the unified GitHub-release adapter to rodriveracom/zeoapp, with PROVENANCE.json, PROVENANCE.md, SHA256SUMS.txt and RELEASE-SHA256SUMS.txt. A reviewed release.yaml binds exact source, architecture/OS, unsigned and signed digests, authenticated native/GUI qualification and signing receipts. Build, signing custody and promotion stay separate. Current signing/notary custody is unverified; matorclawson remains development authentication only.

**One-command install/upgrade.** Proposed shared entry: `zeocore release apply <admitted-zeoapp-install-request>`, the same operation for a new install or upgrade. Positional spelling and typed request pin require zeocore review; this is not a runnable command today. The shared component validates standing target authority, version/compatibility, fingerprints before and after, Developer ID/Gatekeeper and expected installed predecessor. Its App adapter stages a complete version under the admitted installation root, rejects symlink/dev-tree targets and retains the previous release. Installation and activation retain separate durable intents/receipts even inside one invocation; ambiguous effects reconcile their original intent, without automatic replay.

**Makefile and CLI.** Keep the existing `make verify` gate and add `make install` and `make release` targets over an installed, versioned `zeoapp` CLI. Source shell helpers are named transitions, not the final operator interface. The CLI is a thin client of the shared release component, not another controller: documented `status`, `install`, `upgrade`, `rollback` and `release plan|admit|apply|reconcile|status` verbs, `--help`, and a versioned `--json` result. Proposed fixed exits: 0 completed success, 1 refused/failed check, 2 invalid invocation, 3 unavailable prerequisite, 4 unresolved effect. Unknown intent never reports success or triggers a fresh attempt. These proposed verbs/exits require review against zeocore's actual CLI pin; they are not present shipping commands. Install/upgrade/rollback each remain one front-door invocation; the shared component owns the separate durable stages and actual effect-boundary authority checks. Distribute the CLI in the release, install it outside development trees, and document receiving-host commands without hand-written shell heredocs.

**Rollback.** `zeocore release apply <admitted-zeoapp-rollback-request>` selects the retained exact version/digest under its own bounded target rule, checks predecessor and data compatibility, and records activation and health independently. Private notes, queued work and local SQLite stay outside the release tree; binary rollback never restores or deletes user data blindly.

**Stop checkout-run.** The operator-facing application launches only an installed version. Development and candidate qualification stay isolated on ENG-UK/zeobuild; a checkout app is not an installed user release. Inventory any current assessment executable and preserve its notes/session before an admitted drain and switch; do not close it opportunistically. Existing signing scripts are transition prior art for shared adapters, not a new installer. Their proposed 2026-10-24 end is not adopted. Receiving-machine, attended GUI and target promotion gates remain required before activation.

**Carry on.** App main is still2b8fe95b and already an ancestor of both open drafts79/80; no rebase or rewrite is needed. Messenger merged treee58ecf82 independently matches all43 pinned fixture/checker/suite blobs, so exactf9fb489e native PASS and draft source approval remain unchanged. Next development is atomic row/cursor SQLite persistence. This one add-only plan is locally recoverable; canonical records governance/publication remains NOT_RUN. No signing, release, installation or service change occurred.

This is the consolidated replacement of SOW161 after msg-architect-makefile-cli-principle-zeoapp arrived. SOW161 bytes remain retained; there is one current release plan, with the same shared-component request outstanding. No separate acknowledgment of the follow-up is needed. Canonical publication remains NOT_RUN.
