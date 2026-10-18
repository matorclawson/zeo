from pathlib import Path
import shutil,hashlib,json,subprocess
c=Path(__file__).resolve().parents[2];w=c/'tmp/continuation-20261013';o=c/'org-pomar'
assert subprocess.check_output(['git','-C',str(o),'rev-parse','--show-toplevel'],text=True).strip()==str(o)
assert not subprocess.check_output(['git','-C',str(o),'status','--porcelain'])
previous=subprocess.check_output(['git','-C',str(o),'rev-parse','HEAD'],text=True).strip()
source=subprocess.check_output(['git','-C',str(w/'catalogue-source'),'rev-parse','HEAD'],text=True).strip()
assert source=='ad6e613b215ae84c459115ca29c9e87ba6d82ccb'
e=o/'projects/pomar/evidence/pomar/continuation-20261013';e.mkdir(parents=True,exist_ok=False)
for p in w.iterdir():
 if p.is_file() and p.suffix in {'.txt','.md','.json','.py','.sh','.log','.exit','.stdout','.sha256'}:shutil.copy2(p,e/p.name)
fd=e/'fd3';fd.mkdir()
for name in ['source-manifest.json','tooling-manifest.json','tooling-receipt.json','actual-fd3-qualification.json','actual-fd3-test.log','actual-fd3-test.log.payload-not-executable','actual-fd3-qualification.json.payload-not-executable']:
 shutil.copy2(w/'fd3-qualification'/name,fd/name)
external=[]
for path in [*sorted((w/'eng-uk-6e13-controlled-payload').iterdir()),w/'fd3-qualification/tracked-source-25dfe971.tar.gz',w/'fd3-qualification/vitest-locked-darwin-arm64-v1.tar.gz']:
 external.append({'path':str(path),'bytes':path.stat().st_size,'sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'scope':'owned payload or reproducible public locked tooling; no provider secrets'})
(e/'EXTERNAL-ARTIFACTS.json').write_text(json.dumps(external,indent=2)+'\n')
design=o/'projects/pomar/design';design.mkdir(exist_ok=True)
static='DRAFT-independent-static-site-signers-v1-20261013.md'
body=(w/'static-profile-producer-design.md').read_text()+'''\n## Consumer feedback carried forward before source implementation\n\nProfRod SOW294 ans439ea0e84d086c7b supports the direction as a proposal only.\nThe new static signing-profile/version binding must be INSIDE the signed original\ndocument; absent, unknown and substituted bindings fail. Retain old ProfRod schema\nand bytes unchanged. Freeze exact site/profile, independent public key, repo/main/\ncommit/tree/class/argv/input/output/tool policy before receipt acceptance.\nAtomic owner configuration loading, stale config, terminal completion concurrent\nwith reload and missing-key completion without fallback require explicit tests.\nThe Mac503 fd3 pass below does not substitute for receiver account/caller adoption.\nStatic public acceptance, first-install public-pending and accepted-predecessor\nrollback remain target consumer obligations; no target permission is created here.\n'''
(design/static).write_text('---\ndesign: independent-static-site-signers-v1\nproject: pomar\ngenre: design\ncreated: 2026-10-13\nstatus: OPEN\n---\n\n'+body)
provider='DRAFT-runtime-provider-interface-v1-20261013.md'
(design/provider).write_text('---\ndesign: runtime-provider-interface-v1\nproject: pomar\ngenre: design\ncreated: 2026-10-13\nstatus: OPEN\n---\n\n'+(w/'provider-interface.md').read_text()+'\n'+(w/'provider-fences-v2.md').read_text())
sow=o/'projects/pomar/sow/pomar/POMAR-SOW-61-signed-install-bootstrap-and-provider-contract.md'
assert not sow.exists()
sow.write_text(f'''---
sow: pomar
project: pomar
n: 61
rev: 1
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
supersedes: 60
requested_by: "operator directive continue 2026-10-13, Architect job-placement ruling msg-architect-20261013T111413Z-03854d, ZeroEmployee SOW22 and ProfRod fd3 qualification ask"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: {o}
work_repo: zeroemployeeorg/pomar
work_worktree: {w/'catalogue-source'}
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: {previous}
last_head_work_repo: {source}
restaufwand: 8
abweichung: DISCOVERED-WORK
next_three_acts:
  - "After Architect's post-class review, use only the corrected root-owned signed6e13 bootstrap; preserve all owner readbacks/refusal stages before installation claims"
  - "Receive Council/Runtime/consumer review of provider fences and independent signing profiles; implement source-only agreed provider increment without provisioning"
  - "After127 and CC audit-bounds merge, rebase catalogue candidatead6e, run exact full native make verify through the adopted venue, then open one source PR for independent review"
ledger:
  - claim: controlled-eng-install-payload
    state: HELD
    commit: zeroemployeeorg/pomar@6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25
    check: "Exact manifest Decode/Validate and four payload/signature bindings checked; no administrator stage/check/apply executed"
  - claim: native-fd3-interoperability
    state: FINDING
    commit: zeroemployeeorg/pomar@6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25
    check: "Unchanged ProfRod25dfe971 optional actualCLI fixture: Mac27.0/rodbot503, Node24.19.0/Vitest3.2.7; original signed reply accepted and edited refused;1pass46skip exit0 log7ab2d548c2754eea3be09c94b3ab81d7ceb46cb36a29f0a5cec36a413950a21d"
  - claim: catalogue-health-schema-and-bundled-guides
    state: HELD
    commit: zeroemployeeorg/pomar@{source}
    check: "Focused CLI and distribution Go race suites plus vet passed; full committed native make verify/rebase/PR/release remain pending"
  - claim: runtime-native-provider-and-distinct-static-signers
    state: HELD
    check: "Actual source capabilities and missing custody/admission interfaces returned; draft designs are not installed/adopted operations"
---

# Corrected signed install handoff and owner contracts

Created/updated2026-10-13. This additions-only record retains SOW60 unchanged.
Golden records main e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa contains exactly
SOW60 SHA2560b5e3382a51daa366f6f7c412f5182bd2cf5b9091b3bb54e0a8a2daa25c261d4;
read its bytes independently. Canonical CLAUDE still Rev17 at this observation.
Source golden main was freshly b7e596a76ec02c80125ae17d44308cef1a77433b,
and PR127 remained OPEN c70c054488ab0f55f8445face909b21e6f9b2ac0. Operator
'merged' messages are reconciled with the live repository rather than inferred.

## P0: concrete ENG-UK payload, not another signing wait

ProfRod transferred the actual signed6e13 Go binary from Mat signing to ENG.
Own hash/size/Go VCS/signature/identifier/empty-entitlement checks corroborated it.
Prepared four-file payload at {w/'eng-uk-6e13-controlled-payload'},
manifest SHA256ccdf093ce7d558b0f94666ef01d0323f0f82eaed10d1fb221303ece467681122.
Target Go1bd1a22100f70d8ff8294b7d000e81c29667fabba40ac701e8d4b6d7e316e402,
8417616B, source6e13; hostdc4197addc5f068bf7fbf5d5146dc29d3484b2870b26db9be571297a4a5ba774,
79190128B, retains source2195. Separate source/host_source fields are supported.
Mat supplied signing only; ENG existing service is the install target. No new
host build, Mat daemon, account, image, grant, public key or class is provisioned.

Five retained files/baseline/record were freshly hashed read-only. Root0440
caller-grant cannot be read by rodbot: its4521a35144ba2f89cfca5a746727df7ca124582cfbb500b6d377bcc12f158eb9/160B
pin is independently retained EXPECTED, not freshly observed. Administrator
check must freshly compare it and every owner/caller/history/key/PID binding.
Pure validation is not a positive privileged live check. UID502 riverar is the
administrator; owner410 and fixed caller65020 remain separate.

CC independently verified payload/signatures and returned a recipe invoking
installed2195 at /usr/local/libexec/pomar/pomar. Actual local help/version/build-info
proved that CLI has NO upgrade verb: its command would not install the new manager.
Sent an urgent correction to CC/Architect and prepared the corrected bootstrap
SHA25635292105cedd55a61c98a1ac5f3e35ce31fdcf324cee958b60c203fd30d4d6f7.
It copies frozen signed6e13 to a new root-owned private directory, verifies exact
copied bytes/size/mode/inline certificate+identifier requirement/empty entitlements,
and uses that CLI for stage/check/apply. Seat-writable executables never run as root.
Shell syntax and actual nonprivileged codesign/empty-entitlement guard passed;
no root, bootstrap, stage/check/apply or service action was executed. Stage writes
only private payload files; check is read-only; apply repeats matched idle checks.
Failure preserves stages/archive/journal and does not authorize replay or stopping
somebody's running work. Architect ansdca6e494 will review after the13:00–14:30UTC
class and then issue one attended paste. This is the concrete remaining owner act.

The original cb25 attempt remains terminalexit2 after900s npm-ci wrapper124,
no artifact, causeUNKNOWN. New6e13 observations permit existing fixed-caller original
progress after installation; compare cb25/117 evidence, qualify a measured correction
before one justified fresh build. Discovery/rollback/fd3 passes do not fix npm or
create a deployable artifact. No identical retry or duplicate was launched.

## Runtime places; Pomar supplies provider execution

Read Runtime392 design1c2c08dd1 and design2d3179f23 after Council C1–C5. Return
exact installed2195/prepared6e13/source807 interface matrix. Local Unix/kernel-UID
class authorization, aggregate claim-time start mutex, final signed result/artifacts
exist. New current-fit/health source is not installed; native/retained claim coverage,
host generation, separate finite leases, payload-bound idempotent start, abandonment
tombstones, lossless sequenced stream and measured seat/SOW/process-tree CPU are missing.
Helper cmd.Start precedes table save, so409 or absent original lookup is not a safe
duplicate/replacement protocol. Revised proposal expressly preserves RESERVED token/
generation/expiry, durable STARTING, atomic ABANDONED/NEVER-START and late-start refusal.
No release of started unknown custody on lease expiry. Exact provider draft is
projects/pomar/design/{provider}.

No adopted isolated _zs-zeojob native runner can be named on ENG or Mat. Existing
rodbot/zeobuild SSH is not that sandbox; source VM guestUID1000/proxy policy is not
design2's network-disabled arbitrary native runner. Missing identity/sandbox/policy
clock/hard-stop proofs make the host ineligible. Never use a host-exclusive wrapper
as the new scheduler or silently fall back to Mat. Runtime owns placement, fairness,
durable journal and protected-window policy; Pomar owns atomic host admission and
execution. Sent truthful refusals to ProfRod devPR287 and Rasa unchanged57b71b76
gate (already passed; no repeat requested). No native runner activated here.

## Health observer and static producer

Sent ZeoApp owner catalogue with actual health/v1 and progress/v1 scope, observed
times/unknowns and kernel UID limitation. Public health/version URL and approved
remote App principal/transport are NULL, not invented. Manager reachability is
separate from environment/workload health and actor activity. No private owner path
or token was granted to an App. Future read-only projection requires owner adoption.

Current Config.Signer is one physical result signer for every class. Reported
independent ZeroEmployee site signer UNSUPPORTED to both owners. Prepared the
requested one-manager/per-profile producer design at projects/pomar/design/{static},
preserving the ProfRod physical key, original historical signed bytes and host
aggregate accounting. New static signer/profile version belongs inside new signed
original documents; absent/unknown/substituted or shared-key configurations refuse.
Carry ProfRod SOW294's atomic reload/concurrent terminal/missing-key tests and distinct
receiver adoption. Private provisioning/caller enrollment remains Architect/Runtime's
concrete owner plan, not an alternate manager or borrowed production fixed caller.
ZeroEmployee PR2/9f48c40 unmerged, five-output source contract is preparation only.

## Actual native fd3 result

The wrapper source25dfe9717ef330bd2e23d4ee6e78004841d7b085 came through explicit
public-safe shared transfer because zgh correctly refused the nonallowlisted ProfRod
repository. Own archive a43255a4/215735B and all16 source paths independently matched
the owner's manifest. Dependency-only76985b87/7565562B supplies51 packages, verified
against original lock SHA512/public URL/version with no npm install/lifecycle scripts.
Only the original optional Vitest test ran; no source/assertion rewrite.

Actual signed CLI6e13/1bd1a221, Node24.19.0SHA27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1,
Vitest3.2.7, macOS27.0/26A428, ENG/rodbot503: original synthetic signature accepted
through retained read-only fd3, edited reply refused. Exit0,1pass46skip,499ms,
log SHA2567ab2d548c2754eea3be09c94b3ab81d7ceb46cb36a29f0a5cec36a413950a21d.
Initial harness mistakenly chose the nonexecutable0600 controlled-payload copy,
EACCES before CLI execution; failed evidence retained, corrected only tooling path
to identical executable signed copy. No frozen file changed. This is Mac503 offline
interoperability, not Linux/fixed65020/site-key/issuer/consumer/CI/target adoption.

## Isolated source candidate and release usability

Own new clone at {source} adds health/resultverify/artifact reads and owner-operation
discovery to help/v1, structured main-loop flags and truthful schema/output coverage.
AGENTS now describes actual output and original-ID reconciliation after uncertain
start. Bundle binds AGENTS/health/progress/failure/service-upgrade guide bytes.
Health owns nested schema types and pins their keys; oversized-response regression
now uses a valid capacity document with padding, so it actually tests the1MiB limit.
Legacy coverage names unavailable current claims instead of a blank string.

Focused CLI race suite and distribution race suite passed, plus vet/diff-check.
Initial long workspace TMPDIR hit macOS Unix socket path limits; a short private
alias to own workspace scratch fixed CLI tests. Installer correctly rejected that
symlink ancestor, so its suite used the real workspace scratch and passed. These
are harness/environment failures retained transparently, not relaxed source guards.
No heavy Swift/native gate or real admission was inferred. Source candidate is
prepared only, held behind open127 and CC audit-bounds; after rebase it needs the
exact committed full make verify and one independent source PR. No downloadable
release, source merge or installed agentic-experience compliance is claimed.

## Carry forward and discipline

Preserve frozen originals/backups, account separation and private-records/public-code
separation. Poll zmsg between steps; all peer communication used zmsg. No GitHub
peer comment, root/service/account/permission change, foreign process signal, job
admission, production render switch or target deployment occurred. Historical
forecasts remain conditional. Retained-environment retirement, both Claude pins/
binding/run3 native handoff, fleet/fairness/costing, session principal/source gates,
CLI binary publication and real cold-agent acceptance remain separate carried work.
All decisions/ruling-requests this continuation are filed in the SOW chain: yes,
with current draft proposals explicitly pending review rather than adopted.
''')
rows=[]
for p in sorted(e.rglob('*')):
 if p.is_file():rows.append(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+str(p.relative_to(e)))
(e/'SHA256SUMS').write_text('\n'.join(rows)+'\n')
print(json.dumps({'sow':str(sow),'source':source,'new_evidence':len(rows),'designs':[static,provider]}))
