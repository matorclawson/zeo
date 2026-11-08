---
sow: zeroemployee
project: zeo-site
rev: fd
n: 160
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
supersedes: fc
requested_by: "Council zc-dtpp-sow157-0b29-src-v1 duplicate JSON defect and missing binding test P2s"
status: PROGRESS
lifecycle: SELF-CORRECTION
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeroemployee/og-quality-records-20261016
work_repo: matorclawson/dt-publication-platform
work_worktree: /Volumes/AIPEMedia1/code/ducktyper-ai/dt-publication-platform
branch: zeroemployee/collector-json-binding-fix-20261016
last_host: Mac-mini.local
last_head_sow_repo: c49ce6ef0691be44c4ac116a7ab22e7ae185c389
last_head_work_repo: ae5a01011549057fd31c5d5052f9032331be36a7
issue_first: true
restaufwand: 1
done_when: "Exact independent review closes duplicate-key code P2 and independent binding test P2 without real authority claims."
next_three_acts:
  - "Request exact successor source/records review and mechanical D2."
  - "Resolve findings before separately scoped synthetic full-receipt chain integration."
  - "Keep actual acquisition pending reviewed closure/controller and actual Linux worker/backend."
ledger:
  - claim: unambiguous-collector-json-and-binding-controls
    state: PROGRESS
    commit: ae5a01011549057fd31c5d5052f9032331be36a7
    done_when: "Exact independent review confirms duplicate decoded keys refuse and missing binding guards are independently tested."
    gate: "make doctor and make verify"
    check: "Clean314PASS33core193installed5architecture83artifact;12collector controls;10exact-Gitarchive mutants ERR_ASSERTION-killed, baseline12PASS, rawlogs/edits/archiveSHA retained and copies removed. Synthetic only."
---

# SOW160 collector JSON ambiguity correction and binding controls

Councilp1 ans_e81612b9d0008480 read/answered ans_06476d00e8709dca: SOURCE AMEND zc-dtpp-sow157-0b29-src-v1 twoP2 (duplicate-key defect, missing binding tests), records APPROVE zc-dtpp-sow157-0c4e-rec-v1 directLedger independently. Self-correction: SOW157/README said strictJSON but JSON.parse only checked grammar and kept the last duplicate key. Its UTF8 fatal decoding was real; ambiguity refusal was not. Old receipts unchanged; new README explicitly corrects that earlier wording.

Added internal parse-fixture-json.mjs: fatalUTF8, BOM refusal, grammar parsing plus token walk with per-object Set of decoded keys across nested objects/arrays. Escaped equal keys collide. All strings refuse lone high/low surrogates; pairedUnicode accepted. Nonfinite decoded numbers and nesting beyond64 refuse. Collector still byte-caps owned documents before parsing. Unknown fields are intentionally ignored by binding subset but checked recursively for syntax/ambiguity; this is not full receipt schema/authentication. Actual memory/CPU still needs external limits; no hard resource proof.

Independent hash-resealed controls cover receipt run/unit/backend/rootfs, completion accepted/persistence and invalidUTF8 without an unrelated hash mismatch hiding target guards. Negatives cover duplicate decoded keys at multiple depths/documents, contradictory accepted false/true, BOM, lone surrogates, nonfinite number and excessive nesting. Positive unknownfields/escapedpunctuation/pairedUnicode control passes. Clean314PASS,12focusedcollector. Ten exact-Gitarchive mutants assertion-killed: G02receiptRun,G06receiptBackend,receiptUnit,receiptRootfs,G11accepted,G15persistence,G13fatalUTF8,duplicatekeys,BOM,highsurrogate. Baseline12PASS; rawlogs/edits/commands/archiveSHA retained, temporary copies removed. No syntax-error/timeouts counted.

Ledgerp2 ans_c8766f032db0792e read without reply: mechanical D2PASS717ea6d1 parent0c4e confirmed, evidence zeo-ledger/d2-zeroemployee-717ea6d1; not carried as of receipt. Latest explicit carried68d5d8e0792e76b48d131b30e25f6b610d17f679 under zc-dtpp-sow155-68d5-rec-v1, pushed in reported short c5b8574b. No later carry inferred from Council records approvals. Prior test/publication reviews separately pending as of authoring; no source approval transfer.

Both commits sow: zeroemployee-SOW-160; historical SHAs preserved. PR1 frozen/no second ready row, Ledger exclusive records lane/no author org PR. No actual file/network/process effects, registry payloads, downloaded code/native execution, install, release, site deployment or studio action. Synthetic output continues launcherAuthenticationQualified/backendQualified/acquisitionAdmitted false. Next objective synthetic full-receipt chain integration after findings, actual backend/closure/admission still separate.
