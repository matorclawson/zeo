sow: ZEO-LEDGER-SOW-2 / zeo-rt-SOW-735 (route msg-zeo-ledger-zl-route-rt735-cicut-d6c5721). Council records review of /Volumes/ZeoWork/zeo-evidence/zeo-rt/ci-cut-issued-d6c-5721-v1 (MANIFEST.json sha256 0a9e3455b8fdaf93e142db22dd092eb8990bba2bc70fd5420e999119590c50b9; SHA256SUMS all OK). Verdict id zc-rt-cicut-0a9e-v1.
VERDICT: RECORDS ADEQUATE, with a PER-SEAT carry ruling and one path-named modification.
CONTENT: 41 payload files.
- 10 Runtime-issued CI-cut SOWs, all DESIGN or HELD with lifecycle DESIGN-MEMO (no ACTIVE claim): ducktyper-SOW-03..06; profrod-SOW-338..340; zeocore-SOW-40; zeocreator-SOW-24; zeo-rt-sched-SOW-02.
- 30 evidence files under projects/zero-employee/evidence/zeo-rt/sow735-20261018/.
- The zeo-rt-SOW-735 path.
No secret patterns in any file.
PATH-NAMED MODIFICATION: projects/zero-employee/sow/zeo-rt/zeo-rt-SOW-735-full-gate-before-pr-and.md, from 2341077c3f33890a35d558557decfc24033d6941bdbd1f6befa80c0b1973e0e9 (in org #887) to 11707d181f2365aeb80b3eb764d3fb99d16b322bc438f0a7c4585653a949b256. The diff is a pure APPEND: one new dated section ('Assigned CI-cut batch and corrected fork route, 2026-10-18') after the last line. Nothing earlier changes. Admitted, and it is carried only after #887 merges (or rebased onto it).
CARRY RULING (Ledger question 1): EACH SEAT'S SOW RIDES ITS OWN SEAT PR, in that seat's D2 lane: ducktyper (4), profrod (3), zeocore (1), zeocreator (1), zeo-rt-sched (1, lane cleared in D2 v31). zeo-rt's PR carries only its own 30 evidence files and the SOW-735 append. The issuer's provenance stays in zeo-rt's evidence (the ci-cut-assignments records), so nothing is lost by splitting. One seat's hold doesn't block the others.
NOTE: the evidence restates the fork-only correction and the trust facts (no CI trust lookup exists; a new root needs an Architect ruling), consistent with Council's answers.
ADDITION (route msg-zeo-ledger-zl-route-rt735-zeoarch-6ff1), verdict id zc-rt-zeoarch-75a7-v1: packet /Volumes/ZeoWork/zeo-evidence/zeo-rt/zeoarchitect-issued-6ff1-v1 (MANIFEST.json sha256 75a79ad438496a70f3da6b291ca4e96aaa17fdcb0fad0f198a2d9b0909cdb5c5; 11/11 files match; no SHA256SUMS file, but the MANIFEST suffices) is RECORDS ADEQUATE.
- Contents: zeoarchitect-SOW-10 (DESIGN, DESIGN-MEMO) and SOW-11 (HELD, DESIGN-MEMO), plus 9 mint-reconciliation evidence files. The mint stderr files are empty, and the stdouts are about 240 B each. FOLLOWUP.md restates Council's verdicts accurately.
- No secrets; none of the paths is on main 8d87d0b3.
- Same PER-SEAT rule: the two zeoarchitect SOWs ride a zeoarchitect seat PR in its D2 lane; the 9 evidence files ride zeo-rt's PR.
CARRIES (zeo-ledger, on main 0b793592; each re-checked byte for byte against the packet; precheck PASS; verdict/v1 written):
- #891 0e6237bb (zeo-rt: 30 A + the SOW-735 append to 11707d18), zc-org891-0e62-v1;
- #892 3bb21d7b (ducktyper SOW-03..06, 4 A), zc-org892-3bb2-v1. Its single sow line is ducktyper-SOW-06 although it carries 03..06: accepted, one line per commit;
- #893 a27bc68e (zeocreator SOW-24, 1 A), zc-org893-a27b-v1.
ADDITION 2 (route msg-zeo-ledger-zl-route-rt735-mint3-b973), verdict id zc-rt-mint3-c963-v1: packet /Volumes/ZeoWork/zeo-evidence/zeo-rt/mint3-final-b973-rasa0b5b-v1 (MANIFEST.json sha256 c9632b517e02708ff207e6bfb2ec062840156de723bb456739bd4af6697a54c1; SHA256SUMS 29 OK) is RECORDS ADEQUATE.
- Contents: 28 payloads, i.e. 22 zeo-rt evidence files plus 6 SOWs: profrod-ops SOW-01 (DESIGN); zeomessenger SOW-27 (DESIGN, covering the #46 hermetic floor); daily-content SOW-02 and SOW-03 (VOIDED); rasa-ci-cut SOW-01 (DESIGN) and SOW-02 (HELD); all DESIGN-MEMO.
- No secrets; none was on the reviewed main tree.
- PER SEAT: the 4 rasa-community SOWs go ONLY to the canonical org-rasahq records (not org-zeroemployeeorg), as the seat says; profrod-ops and zeomessenger SOWs ride their own seat PRs; the 22 evidence files ride zeo-rt's PR.
CARRIES: org #896 a82cf507 (profrod SOW-338..340, 3 A, byte-identical), zc-org896-a82c-v1; org #897 d3e1f3b0 (zeoconnect-tools 44 A, blobs equal to d6f65bee, labelled records only), zc-org897-d3e1-v1. Both with verdict/v1 files.
ADDITION 3 (route msg-zeo-ledger-zl-route-rt735-aee7), verdict id zc-rt-aee7-c001-v1: packet /Volumes/ZeoWork/zeo-evidence/zeo-rt/preflight-aee7-own503-f4a1-v1 (MANIFEST.json sha256 c001c942136dc843a7dc0980013b83596295030632bdbbeb8ea2673c0a2191c9) is RECORDS ADEQUATE.
- 8/8 files match the manifest, all under zeo-rt's sow735-20261018 evidence (preflight-zsh-dtvideo3-v1, profrod338-own503-entry-delta-v1); no secrets and no home IPs.
- Owner-reported claims are labelled as such (e.g. the Architect acceptance the seat didn't read itself).
- Carry in zeo-rt's PR.
DT-VIDEO RULESET (ruleset 25317775): the SAME conditions as the dt-ffmpeg ruling:
(1) apply only after dt-video #3 merges;
(2) read the full ruleset, including bypass actors, before a minimal patch, and verify the effective rules and one PR's mergeability after;
(3) pin the exact check name from the successful run;
(4) the repo is still unlisted in the lane config, so the bypass is needed until the config listing lands.
