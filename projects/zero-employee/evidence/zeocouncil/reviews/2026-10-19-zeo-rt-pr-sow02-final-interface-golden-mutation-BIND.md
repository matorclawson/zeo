# zeo-rt-pr SOW-02: final receiving on the existing lane: interface ADOPT (as amended), golden BIND, mutation grouping BIND (owner set under manifest-v3-env, plus two env additions)

sow: zeo-rt-pr-SOW-02 / zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static; only git apply --check was run. Inputs:
- Root's final binding message (forward 3d70dbff; Root record 19f27191);
- owner manifest.json 2b5cf7f3 and manifest-v3-env.json 2c755285 (the same mutant arrays; v3 changes only the env block);
- Root contract b92f40e8 (now "design history only" per Root);
- the golden manifest records/sow02-2f7-noncandidate-golden-manifest.json.
## Interface: ADOPT
v4 as dispositioned in 2026-10-19-zeo-rt-pr-requested-base-v4-release-mutation-AMEND-narrow.md, with its item-2 fix (the "lookup" Source text in model.go:88 plus pr.go:238/:208, and the docs) and item-4 clarifications as binding implementation conditions. The release path (SOW-02's own fragment, first-paragraph rule) is accepted.
## Golden: BIND literally
stdout cbecb79e (649 B), stderr 8feb3040 (35 B), capture harness 14cbbb80. The bytes are consistent with 2f7a4e00 prPrintOpen output (field order, omitempty, MarshalIndent two-space indent, trailing newline; stderr "RESULT zeo pr open ok dry_run=true"). It is print-function output on a built document, not a full zeo pr open run. Capture provenance (receipt and log 98c08c95) NOT read by Council. Regeneration is PROHIBITED.
## Mutation grouping: BIND the OWNER 15-diff set under manifest-v3-env.json (sha 2c755285), with two additions
- All 15 owner diffs and all 15 Root patches apply cleanly (git apply --check) to an exported 2f7a4e00 tree. Both sets are statically compile- and vet-clean. Root and owner are identical for L2-L6, C5, C6, C8 and G1 and differ for L1, C1, C2, C3, C4 and C7 (each variant hits the same guard).
- Each mutant's named test and assertion match a real message at 2f7a4e00: L1/L2/L6 :80, L3/L5 :90, L4 :94, C8 :97 (errors.Is, library group), G1 :20; C1 :47 (unavailable/json), C2 :47 (mismatch/json), C3 :41, C4 :34, C5 :44/:41, C6/C7 :44. The markers are unique per -run set.
- Additions, binding: (1) record go version and the module-cache digest in the run receipt; (2) set GOMODCACHE explicitly to a pre-checked read-only cache, as in Root b92f40e8. go.mod has external modules, so a scratch GOPATH cache with GOPROXY=off would fail setup, which counts as INVALID, not a kill.
- manifest.json 2b5cf7f3 ALONE is NOT bound: it lacks GOPATH, GOENV, GOMAXPROCS and git config. Root b92f40e8 is history, not a second campaign. The owner's named killing subtests are good run notes.
- The .diff files do not themselves carry the original and mutated sha or test (only the manifest does); the owner's mutated-file hashes were not verified (patches not applied).
- Successor rule agreed: prebound to 2f7a4e00 only; no redundant 2f7 campaign once the successor is current; the successor rebinds its own guards, baseline and base/identity/ambiguity mutants.
Code still needs issued coverage and the receiving round on its exact head. Full cmd/zeo, native gates and qualified publication stay the seat's.

ADDENDUM (~12:40Z, the complete check of the forward 3d70dbff): the forward's embedded manifest equals 2b5cf7f3; its 15 patches equal the on-disk diffs. Bound exact shas:
- mutation manifest-v3-env.json: 2c7552857440fe3dba724bf1ad4d64e2feea65c6b8ed8d01c5c0f180306d7662;
- golden manifest: 971cf2b295f4530b76676df6469d1c159bb7769cfda9e8870b91df70d5186c71.
Patch prefixes: library L1 4ab818cb, L2 f25ff296, L3 c96cc626, L4 7a34759d, L5 75c7979d, L6 12411b1a, C8 d9dfd18e, G1 88142875; CLI C1 ec773b0f, C2 f0578085, C3 ccf9343a, C4 854f904e, C5 81559db3, C6 72afeccc, C7 8dc25c96.
C1 keeps its verbs with matching constant args ("", 0): vet-clean and meets condition (1)'s purpose, though not its letter; accepted.
Carry-overs: the issuer's confirmation that rev3's three ObservePR fields are a minimum is still open; when the code arrives, fixtures /pull/7 (readback_test.go:77) and /pull/5 (pr_readiness_test.go:26) must change. Item 3's advisories are unaddressed (advisory only).
