# Messenger PR166 release checkpoint

Seat zeo-rt/gen1; Codex actor01a0ffc3-1300-7a00-b419-3ce1c331b012. Cutoff 2026-11-10T12:57:09.984709+00:00. SOW zeo-rt-SOW-715.

Outcome owed: deploy actual PR166 merge on Messenger host through the standard route and confirm full served build. Actual PR166 merged12:51:23Z as5b907a36493d70a1fb6169d43f430b55231a4ba7; merge tree773e8d59 equals signed/reviewed5abb51da tree. Service observed healthy at priorbuild eb4768c753fdb419ec8e57aa85eee738756103c7. Owner reports178 intervening merged commits; not described as166-only deployment.

Executed: read applicable AGENTS/standard service-payload/entry/acceptance contracts; registered one-day zeo-rt/release166-20261110 branch/worktree; fetched actual merge; standard make service-payload built twice with go1.27.0, linux/arm64 CGO0 trimpath/buildvcs=false; byte-identical binary. No prior actor/job overlapped; Messenger instructed not to start another payload build.

Artifact messenger166-release-20261110/build/service-payload: zmsgd11403424B/SHA6f4788be6cacdcadfeef4f203b76f69075add9c98aaf404721d2f6dfb84d174b, zmsg314624B/dac9365c2d06e495a571712808607115ac3cecad89db4be1ed39588a4932c16f, remote66461B/5736663eb9e26838792d2499fa3a4b785e43b8fcd743e576675a881586e7300c. Exact receipt RELEASE-PAYLOAD-RECEIPT.json beside build, payload COMMIT/SHA256SUMS retained.

Actual blocker: ordinary same-actor rodbot@zeo-internal-production-02 read-only SSH refused Host key verification failed. No host trust/key/identity/transport change or alternate access attempted. Messenger confirms it knows no dispatcher transport; protected root payload/policy and exact acceptance-v2 current binding are not held. Installer must not be run directly from checkout, install unmerged code, infer acceptance from health, or replay UNKNOWN/IN-PROGRESS. No install/entry invocation/service/config/store/mail mutation performed.

Concrete next operator input sent Architect via reply to msg-architect-architect-zeort-deploy-zeomessenger-166-20261110: HOST-RELEASE-READBACK.line4902B/SHA679c384b5698e94ef0480430e6a5c18073a2c8b939b21a4ebb5c542a099f820b, Python3589B/8f2d55755348af213d3bdc2f4221519872f98d0ea1d687de1f4b22d75f5771e6. Exact line executes only on targethost as root through existing operator access; fixed policy/payload/acceptance hashes, generation/fences/probe mapping and bounded systemctl readback; no mailbox/log/key reads, no writes. Root AST/bash syntax checked only, not run. Architect files/reviews it or provides supported existing dispatcher contract; no direct operator ask. Then prepare exact new policy/acceptance/payload-bound reinstall through standard entry and confirm served full build equals5b907a36.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR166 source | Merged | [PR166](https://github.com/rodriveracom/zeomessenger/pull/166),5b907a36/tree equality | None for source integration | zeomerger completed |
| Linux payload | Built twice, reproducible | Standard target exit0; fullpins above | Governed host transfer/acceptance | Runtime |
| Host deployment | Not attempted | SSH host-key refusal; protected currentbindings absent | Exact host readback/existing dispatcher route | Architect/operator |
| Consumer verification | Not delivered | Last livehealth oldeb4768c7 | Reinstall then full served-build/health check | Runtime |

Continuation: existing Messenger completion wake on Architect host readback/route; no timer/native job running. Exact resume record is messenger166-release-20261110/RELEASE-PAYLOAD-RECEIPT.json. Current checkpoint local pending normal Ledger carriage, no new council waiting condition or new reporting system.
