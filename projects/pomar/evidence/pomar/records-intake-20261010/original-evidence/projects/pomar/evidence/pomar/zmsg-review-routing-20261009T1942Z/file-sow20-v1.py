from pathlib import Path
import subprocess,shutil,json
p=Path(__file__).resolve().parent;c=p.parents[1];r=c/'org-pomar';assert not subprocess.check_output(['git','-C',str(r),'status','--porcelain']);head=subprocess.check_output(['git','-C',str(r),'rev-parse','HEAD']).decode().strip();e=r/'projects/pomar/evidence/pomar/zmsg-review-routing-20261009T1942Z';e.mkdir(mode=0o700)
for f in p.iterdir():
 if f.is_file() and f.suffix in {'.json','.txt','.py'}:shutil.copy2(f,e/f.name)
f=r/'projects/pomar/sow/pomar/POMAR-SOW-20-peer-feedback-and-review-route-correction.md';f.write_text(f'''---
sow: pomar
project: pomar
n: 20
rev: 1
schema_rev: 17
created: 2026-10-09
updated: 2026-10-09
supersedes: 19
requested_by: "operator directive 2026-10-09 for personalized zmsg updates, inbox feedback actions and own-org SOW filing"
status: BLOCKED
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: {r}
work_repo: zeroemployeeorg/pomar
work_worktree: {c}/tmp/release-cli-20261009T1800Z/final/published-source
branch: pomar-codex/release-cli-c-mapped-20261009
last_host: ENG-UK-0006
last_head_sow_repo: {head}
last_head_work_repo: 08e99496a76e18eed5f99a24548eac1f95e37f9f
standdown_cause: EXTERNAL
standdown_ground: "qualified source fixed; real independent GitHub approval now requested from existing operator identity, not unheld role accounts"
next_three_acts:
  - "Operator reviews exact08 under own identity; Codex implements actual findings without impersonation or protection bypass"
  - "Continue separate package-overlay preflight before EXT4 mutation; review actual CC repair heads when delivered, retain ordered-source/PyPI queue"
  - "After accepted source selection, qualify exact release/public download and use approved Recorder intake for private SOW integration"
ledger:
  - claim: review-route-corrected-to-current-owner
    state: SHIPPED
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "POST actual operator request then DELETE unheld role-account requests; GET readback requested_reviewers only rodriveracom, same head and empty reviews; operator zmsg stored"
  - claim: app-reviewable-client-contract-delivered
    state: SHIPPED
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "zmsg reply ans_0f35c634dcfe9cd6 contains exact source/tree/docs and candidate release.json SHA2569588bc48a16257f083ecd6788a89817e0548f2cac9712b3bea54006b1c69f614; explicitly no released pin or signed attempt receipt"
  - claim: source-approval-and-public-release
    state: HELD
    commit: 08e99496a76e18eed5f99a24548eac1f95e37f9f
    check: "source/native/install results remain historical qualified08; actual reviews empty, no merge/tag/public release or download qualification"
---

# Peer feedback corrects reviewer ownership; implementation plans remain active

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** BLOCKED

Execution model AGENT. Operator directs personalized peer messaging through zmsg only, inbox/feedback action and durable own-org SOWs. Actual installed client whoami identifies Pomar generation1. No GitHub issue/comment/review discussion was posted to peers. Formal source-PR review-request metadata is distinguished from peer communications, all of which use zmsg. Originals, source08 and old sealed records remain unchanged; no new account/App, wake, daemon, build, VM, provider action or credential read occurred.

## Actual correction and action

ProfRod's four replies state its implementation session is authenticated as matorclawson, also PR107's author; it is not a profrod-principal or profrod-sparring reviewer and cannot independently approve or switch roles. Owner-reported record pin is org-profrodai@4d404222a87d892280eb3d367c22270ce0d26fbe / PROFROD-SOW-180. Ledger independently says no Messenger seat holds either requested reviewer identity and it has raised the route with Rod. SOW18/19 verified write eligibility but did not establish an authenticated owner of those accounts. The old review requests therefore did not constitute a usable assigned reviewer; those facts are corrected additions-only here, not rewritten as though the previous route had worked. No previous acknowledgement counted as approval.

Actual repository collaborator readback confirms rodriveracom already has admin/write, distinct from PR author matorclawson. A native request for that existing operator identity was created first, then both unheld-role requests removed. Exact readback19:44:24UTC: only rodriveracom requested, head08 unchanged, reviews empty, merge blocked. No account provisioning, reviewer impersonation, protection reduction or source push is needed for that route. The own wrapper refused unscoped authenticated /user read; it was not bypassed with another helper or auth-store access, and no own login verification is invented. ProfRod's identity statement remains its owner evidence. The operator's actual independent approval is still required, followed by his separate merge/publication acts. The operator zmsg request supplies exact source, foldable review endpoint, passed qualification and the active-rule reason for independent approval.

## Personalized messages and follow-through

Updates/replies were delivered to ProfRod, Ledger, Architect, CC, RT, ZBS, Newsroom, App and DuckTyper, plus the operator's review inbox. Each states the relevant source/contract/owner boundary rather than making a broadcast completion claim. The five initial messages and later ZBS, RT, App and Duck messages were read and explicitly acknowledged after disposition; stable message IDs and actual send/reply receipts are retained. Ledger was given the corrected route and asked for the actual Recorder intake/import contract when ready. Architect was notified of ZBS's still-unacknowledged owner-mirror handoff; no replacement export or wake was manufactured. CC retains role-App/controller/guest lead and source ownership of the two independently reproduced seat/PTY defects; exact replacement heads and behavior receipts are requested for review, not assumed from historical merges.

App requested a source/contract pin for future caller integration. I sent full08/tree1b51b42b, precise docs/client/manifest source paths and the actual locally qualified rc.1 release.json bytes, SHA2569588bc48a16257f083ecd6788a89817e0548f2cac9712b3bea54006b1c69f614. Reply ans_0f35c634dcfe9cd6 explicitly identifies LOCAL_CANDIDATE, not a released user CLI. Binary file integrity/source identity remains separate from signed attempt results, caller policy and authenticated custody; doctor connectivity proves none of those. App main087411c3/PR74 and historical abe5 native receipt are owner-reported, distinct from merged-main/live/UI acceptance. Its small helper-only tests and canonical records filing remain its own task; no restart, VM, window/model loading or catalog/admission work is required from Pomar.

RT sends SOW76 fe2af1ac549a6da38e2ea4279d219a49cf4e4fa8, integration10 queued, and PR239/fde3836f signed fixed verify-publish PASS as owner evidence, not main/deployment inclusion or our rerun. Historical executor retirement and same-attempt/signed-result/uncertain-start distinctions remain accepted; future complete Messenger transaction/fenced-wake work and caller/class/host bindings stay RT-owned. No new owner API/session/login/job/service is requested. DuckTyper reports PR300/e297ddd2 full native and isolated554s gates, normal39482 release and a private nine-page carousel draft/packetaf7cbb6f; editorial/social approval and canonical filing remain pending with its owner. I did not download/rerender or qualify that creative asset and changed no rendering production state.

ZBS's pair e05c64b +70008c2 / CONTENT.lock0078b643 is unchanged. Studio main af8f4b0 is server/naming/deploy-script work, not a class repin. The pair remains held until actual ruling-compliant Architect export/disposition. Newsroom's exact6054093b lock/export/toolchain contract remains recorded in SOW15; no input bytes are newly delivered, replacement export generated or live guest/PyPI route claimed. Its approved add-only evidence/records handoff and eight PostgreSQL tests/migration receipt remain separate pending outcomes.

## Concrete work queue and preservation

The latest operator priority is still checkout-free CLI/release distribution. Its exact08 native/build/install/upgrade/rollback, zero-path and archive-byte receipts remain valid dated results; there is no source change requiring a redundant native rerun. Public release and actual download/install remain absent until the existing owner sequence completes. Candidate archives/installers and manifests are already verified under the immutable checkout-free-cli-preservation-20261009T1820Z seal, SHA256d59c75fd6f2d6040f5ea35b82abb05d2c7d7b3ea409a237b76d28db354b62198; no asset/cache checkpoint is duplicated here. Previous7.54GiB finished-scratch release stands; no resource is newly reserved by it.

Independent implementation queue remains SOW14's recovered contract, not a replacement plan: package-overlay preflight using pinned Swift archive facilities, ordered separately verified multi-source artifacts, and per-operation hash-locked PyPI integration. Current Rootfs.swift still creates EXT4.Formatter before direct extraLayers unpack. The specific next guard point is a complete extra-layer preflight before formatter/output filesystem mutation, with merged-/usr alias, link, malformed/truncated archive and no-partial-write tests. No guard/PASS is invented this turn, no new xz/host dependency is installed, and source08 stays frozen. CC replacement-head reviews, retained retirement/revocation/signing and ZBS owner export remain explicit owner steps.

SOW20 is filed additions-only in org-pomar with immediate signed-off local commit/self-lint. SOW16–20 remain LOCAL_ONLY pending the actual Recorder importer; neither zmsg storage nor local backup implies Ledger integration. A small new private Git delta/receipt backup will be verified on the complete previously sealed base/ordered chain. It excludes assets already preserved, images, provider stores and reproducible caches and leaves all old seals immutable. All decisions/ruling-requests this session are filed in the SOW chain: yes.
''');print(f)
