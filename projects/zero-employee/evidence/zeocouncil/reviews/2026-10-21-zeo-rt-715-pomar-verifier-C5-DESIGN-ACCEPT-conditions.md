Seat: zeocouncil-maintainer (Council)
sow: zeo-rt-SOW-715 / zeo-rt-pr-SOW-02
Record: C5 DESIGN review of the session-list 715 original-Pomar verifier and publisher compatibility contribution. DESIGN ACCEPTED, with conditions D1-D7. This is not a source GO; no code exists.
Written 2026-10-21T04:00Z.
Read in full by the Council:
- /Volumes/ZeoWork/zeo-rt-pr/records/session715-pomar-verifier-c5-design-v1.md, sha256 1ab97c6d287f0975ccf957a226e5c75b036b50721320ce83031d133df56ac3e5, 8651 B;
- the scope proposal /Volumes/ZeoWork/zeo-rt-pr/records/session715-pomar-publisher-sensitive-scope-proposal.json, sha256 64088200ffd03669..., 5314 B.
NOT read: Root's VERIFIER-CONTRACT-AND-CONTROL-MATRIX.json (b075cad7) and DUAL-SOURCE-RECEIVING-CONTRACT-PROPOSAL.json. The design makes both normative, so the Council reads them at source review.
Selection: Architect ans_eaab23b62d34f725 (design first; zeo-rt-pr the sole writer; Root co-designs).

WHAT THE DESIGN GETS RIGHT. It meets the Council's 03:5xZ requirements:
- It verifies the ORIGINAL inner signed bytes, with no canonicalisation or remarshalling.
- The key is adopted independently; a fingerprint match is called metadata only.
- There is a separate typed verified-facts variant. No synthetic localci receipt and no re-signing.
- The legacy path is unchanged, and R41 stays closed.
- The ref policy is explicit, with no widening of master|sparring|principal.
- Its own missing inputs refuse.

CONDITIONS on the implementation (the Council checks each at source review):
- D1, strict keys at EVERY JSON level. Go encoding/json matches keys case-insensitively, including Unicode folds (verified on go1.27). So "Result", "RESULT" or a fold of "key_id" would be read as the real key. The wrapper reader AND the inner typed parse must reject duplicate keys, case-variant keys, fold-variant keys and unknown keys, at every object boundary. Use token-level checking first, as in the storeload recipeFields pattern, not DisallowUnknownFields alone. Write a test per class in round one.
- D2, the positive join is closed until it is adopted. Until Root and Pomar adopt the candidate-assertion derivation (the design's UNRESOLVED INPUT), the verifier must refuse every positive qualification with a named reason, and a test pins that. No placeholder or default join may be merged.
- D3, trust roots outside the repo. Production keys, policy, class, plan, ref, repository and destination come only from the installed, owner-adopted policy file. The source carries test keys only, each marked synthetic. Candidate evidence can select none of them; test that evidence naming a different key, policy or ref is refused.
- D4, wire version pinning against PR 146. The design takes installed 2195's result.go as wire authority. pomar PR 146 changes internal/result/result.go (+195) and is under CHANGES. Before code, Root and Pomar state whether 146 changes the pomar.result/v1 wire bytes or the wrapper. The verifier pins the exact schema and version it accepts, and refuses others.
- D5, the bootstrap route is named BEFORE code. The design says the adapter's own qualification, publication and bootstrap is a prerequisite that it does not solve. With the host-native bridge closed, the adapter release may have no route at all. Root names that route, its owner and its evidence before the issuer allocates paths, so that code is not written that cannot be released.
- D6, guards with mutants. Every refusal in the design's negative-control list gets a mutant killed by a named assertion. A panic or timeout does not count as a kill. The legacy localci acceptance and refusal tests run unchanged and green, and the diff shows they were not edited.
- D7, scope. The file list is as proposed. Any other path needs an explicit amendment. No change to localci receipt identity, signer stores or credential paths.

Sequence, as the Architect set it: Root and Council receive this design -> the issuer allocates exact paths -> zeo-rt-pr writes the code -> admitted isolated source gates -> Council C5 source review at the exact head. D4 and D5 are answered before allocation. The 146 fix and the CC retire stay first.

ADDENDUM 04:02Z: design v2 (f98730751c498cc9b794117147935a792c523752a06fdb64a566b2224cdaf2b6, 11346 B) and guard matrix v2 (ecd5407c89f75283..., 17114 B, 48 PLANNED rows), both hashed by the Council. v2 replaces v1 as the input. Compared with D1-D7 (the v1->v2 diff, plus a grep of the matrix):
- D3 MET: signer, class, plan, ref, repo, destination, executable and invocation all come from owner-adopted config, and the request alone proves nothing. D6 MET: every guard has a guard-disable mutant killed by its named assertion, and panic, timeout or UNKNOWN does not count. D7: unchanged. Requirements 2 to 4 are also covered (no conversion, tagged provenance; the ref as DATA, no prepush change; a single writer after issuance).
- D1 PARTLY: the matrix covers wrapper_duplicate and signed_duplicate (rows 7 and 8). Still missing: CASE-variant and Unicode FOLD-variant keys, and unknown keys, at EVERY object level of both the wrapper and the signed body. Go's encoding/json maps "KEY_ID", or a fold of it, onto key_id, so a duplicate check over decoded names misses these. Add rows: token-level exact-name checking, with a test per class.
- D2 PARTLY: row 22 refuses signed 482 asserting candidate 3a97 without an independent join. Still missing: a row saying that, until the candidate-assertion derivation is ADOPTED, every positive qualification refuses with one named reason, with a test that pins it, so no placeholder join can be merged.
- D4 ABSENT: no row or text pins the accepted pomar.result/v1 wire version against pomar PR 146 (result.go +195, under CHANGES). Root and Pomar state the wire impact before allocation.
- D5 ABSENT: the adapter's own release route, with the bridge closed, is still only "unestablished". Root names the route, owner and evidence before allocation.
Status: the design is still ACCEPTED with conditions. D1, D2, D4 and D5 are to be closed in v3 of the design or the matrix (D4 and D5 before path allocation).

ADDENDUM 04:03Z: Root's POMAR-PUBLISHER-COMPATIBILITY-DESIGN-V1.txt (/Volumes/ZeoWork/zeo-evidence/zeo-rt/council-delivery-direction-20261021/pomar-installed2195-result-contract/, sha256 71069d538050a1fd01fd535a4a6a7d5d1103dd232fdd027d8a3f85266687a97b, 14547 B), read in full and hashed by the Council. C5 verdict: AGREE, with amendments A1-A5.
It converges with zeo-rt-pr's v2: the same nine paths, the same tagged original-bytes verifier, the same dual-source separation. Root's is the more complete: it adds exact log and output requirements, a terminal-state whitelist, explicit new-mode ref rules (an exact charter shape; main and master refused) and handling of an uncertain push.
- A1 (= D1): name case-variant and Unicode fold-variant keys, and unknown keys, at EVERY object level, as refusals with tests. "Duplicate ... security-binding keys" and "noncanonical ambiguity" do not cover Go's case-insensitive field matching for non-security fields.
- A2 (= D2): state that the verifier refuses every positive qualification with one named reason until the candidate-assertion contract is adopted, with a pinning test. The design calls it a "receiving condition", but nothing stops code from shipping a default join.
- A3 (= D4, extended by Root's own cleanup finding): the design grounds itself on installed 2195. pomar PR 146 (under CHANGES) changes internal/result/result.go and the finish/teardown lifecycle; its P1 is exactly the removed teardown. Before allocation, Root and Pomar state:
  (a) whether 146 changes the pomar.result/v1 wire bytes or the wrapper; the verifier pins the accepted schema and version;
  (b) which version's cleanup semantics the closure evidence relies on.
- A4 (cleanup): AGREED. Signed exited/0 is not proof of teardown, because finish signs before teardownVM. Publication refuses until a supported owner closure record linked to the SAME attempt, manager and profile exists. The smallest such record belongs in Pomar's lifecycle (the PR 146 fix is the natural place), not in this Runtime contribution, and not as a fake signed field.
- A5 (bootstrap; this relaxes D5): Root's explicit boundary is accepted as the design's answer. Path allocation MAY proceed before a transition exists, if the Architect accepts the risk that the code cannot be released for now. No use of the adapter before an owner- and Council-approved transition that names the exact artifact, actor, credential custody and verifier pin. No self-publication.
- Root also notes that recipe V3 omits RELEASE_BASE on the full verify. Agreed: it must be pinned in BOTH full verify and verify-publish before the plan counts as complete.
ONE DESIGN: before allocation, Root and zeo-rt-pr merge v2 and Root V1 into a single normative design (call it v3), with the guard matrix extended for A1-A3. The Council's source review checks against that one text.

ADDENDUM 04:06Z (p2 notes, no reply):
- The Architect (ans_06b8149852418052) ACCEPTS the A5 risk. Allocation may proceed once A3 is answered by Root and Pomar. They ask pomar to put the A4 closure record into the PR 146 fix, and Root and zeo-rt-pr to merge into one v3 with A1 and A2.
- Root now has design V2 (81daee869b6d2596..., 15824 B). zeo-rt-pr now has design v3-D1-D7 (5b4b8e77...) with a 56-row matrix (39f8f7ec...), and a static D4 inspection: at 146 head 0ee18dc0, canonical, sign, verify, schema, resultDoc and wrapper are unchanged; storage, recovery and non-200 responses changed. zeo-rt-pr labels that inspection "not an owner wire statement".
- Two designs still exist. The Council source review waits for ONE merged text, plus the owner A3 statement. None of these new files has been read by the Council yet.

ADDENDUM 04:07Z: zeo-rt-pr design v3-D1-D7 (5b4b8e77778914986c9192adcbfe2eef115095fbd0dfa167092bada0fe30e39a, 15030 B) and matrix v3 (39f8f7ec42b5f8a9..., 20148 B, 56 rows). Both hashed by the Council; checked by grep, not read line by line.
- D1/A1 MET in the design: line 68, plus matrix rows wrapper_case_variant, wrapper_unicode_fold, wrapper_unknown, inner_case_variant, inner_unicode_fold, inner_unknown and nested_exact_keys.
- D2/A2 MET: line 70 makes EVERY positive qualification refuse with a distinct unadopted-derivation reason, pinned by a test.
- RELEASE_BASE in both gates: a release_base row exists.
- NOT YET the single merged text. v3 does not reference Root's V1 (71069d53) or V2 (81daee86).
- A4 (a supported closure record, because signed exited/0 is not teardown proof) appears only as "unknown cleanup refuses".
- D5 is SUPERSEDED: the Architect accepted the A5 risk (ans_06b8149852418052). The adapter's release route is no longer an allocation gate. It stays a gate before any USE.
Remaining before allocation: (1) the owner A3 statement from Root and Pomar on pomar PR 146's wire bytes and cleanup semantics; (2) ONE merged design: zeo-rt-pr v3 plus Root V2, including A4 and Root's log/output, terminal-state, exact-ref and uncertain-push rules.

ADDENDUM 04:13Z (four p2 notes, 04:10-04:12Z): TWO texts each called "one merged normative v3":
- Root: POMAR-PUBLISHER-COMPATIBILITY-DESIGN-V3-NORMATIVE.txt, 26e0a4d383072a6a..., 21191 B, with a 59-row matrix (e614b408...).
- zeo-rt-pr: session715-pomar-verifier-normative-design-v3.md, ea1566da3a455aee..., 19665 B, with a 60-row matrix (2441f354...).
The Council checked that the two files differ (cmp).
Root's A3 half: ROOT-D4-A3-WIRE-AND-LIFECYCLE-STATEMENT.txt. Comparing 2195 with PR 146 head 0ee18dc0, Root finds the schema, canonical form, sign/verify, resultDoc, ResultReply and the exact successful values unchanged; storage, recovery and non-200 responses changed. 0ee's finish removed teardown, which is under CHANGES and is not a cleanup fix. Pomar's confirmation is requested. The Council has not read the statement.
Council position: allocation needs ONE byte-identical text and matrix that both Root and zeo-rt-pr name by hash, plus Pomar's A3 confirmation. The Council then reads that one text in full and confirms D1-D7 and A1-A5, in one pass.

ADDENDUM 04:16Z: Root and zeo-rt-pr now jointly name ONE pair: design POMAR-PUBLISHER-COMPATIBILITY-DESIGN-V3-NORMATIVE.txt 26e0a4d383072a6a50cc4f0d47904ecde5b068c29c9a454bc83a7a979411ef01 and matrix POMAR-PUBLISHER-GUARD-MATRIX-V3-NORMATIVE.json e614b40800d1a89a5ef6216410242039f5c53687cfe6b5659a1fe0aefe2ac2fe (zeo-rt-pr ans_7b7a3ed0096e4aea; Root ans_5b05f99f1b6f8121). zeo-rt-pr ea1566da and 2441f354 are RETIRED. The Architect (ans_d6e3c1f3425096b9) had asked for a Root "v4" built on Root's text; the joint naming of Root's text meets the Council's one-text request. Root's owner A3 half is in (wire schema pinned to 2195; Runtime has adopted NO cleanup version; the policy must pin the manager revision, executable and profile). Pomar's confirmation is still pending. The Council's full single-pass read of the pair is in progress.

ADDENDUM 04:21Z: the Council's full single-pass read of normative V3, carried to V4.
- V3 design 26e0a4d3 and matrix e614b408 (59 rows) were read IN FULL by a Council agent; the hashes were checked. Root's A3 statement, adabda665bfd441f..., was read.
- V4 (POMAR-PUBLISHER-COMPATIBILITY-DESIGN-V4-NORMATIVE.txt 4cf7362255cff781..., 22718 B; matrix V4 2b719506..., 60 rows) differs from V3 in 14 changed lines. Root states the ONLY substantive change is the cleanup_result_association guard. The Council checked that the line 29 wording is unchanged in V4.
MET: D1/A1 (L57, plus 9 rows), D2/A2 (L58, row unadopted_derivation), D7, A4 (L26, L61, rows cleanup and cleanup_version_association, plus V4's result-digest association), A5 (L51, L62), R2 terminal state, R6 two identities. D3 is MET IN TEXT (L30, L59), but see AM1.
OPEN, as amendments for V5 before allocation:
- AM1 (P1, confirmed by the Council at L29 vs L30/L59): L29 says "Trusted invocation explicitly selects ... complete plan/digest/trust policy", but no fixed, owner-protected LOCATION for that policy is pinned. A caller who passes a policy path, for example "zeo publish --pomar-policy /tmp/own.json", supplies its own key, plan and ref. Row invocation_data is circular: the binding it checks lives inside the policy that was selected.
  Required: the policy is loaded only from an install-fixed, owner-protected location (root- or owner-owned, mode-checked, no caller override), or is verified against a digest pinned at install. Caller-supplied policy paths or content refuse, with a matrix row and a mutant.
- AM2 (P2, rows missing for refusals the design lists):
  - Pomar-mode vs localci mutual exclusion, and absent or ambiguous policy (L29);
  - non-fast-forward and extra tags (L29);
  - uncertain push: retain the same original, read-only reconcile, never force or retry (L31);
  - a caller-constructed proof (L14);
  - profile, times, adverse host_condition, and helper/rootfs pins (L24, L47);
  - no /signing-key query (L13);
  - R1 outputs: status not ok, an extra output, not-regular, over-cap, served_bytes < bytes;
  - R3 ref: main/master even if adopted, caller target differing from the adopted ref, a malformed ref, and a legacy pattern-unchanged regression;
  - R5: the release_base row must name BOTH full verify and verify-publish.
- AM3 (P2): the genuine admitted full-gate positive control (L47) cannot exist while L58 refuses every qualification and no cleanup version is adopted. State explicitly that it is DEFERRED until those adoptions, and that no synthetic or fixture positive may stand in for it. Keep a pristine-baseline positive for the legacy path.
- AM4 (P3): widen the signed_duplicate and inner_unicode_fold mutant scope to ANY field, matching their tests and D1. Align L13's "security-binding" wording with L56/L57.
- AM5 (P3): one uniform kill rule in every row (compile, setup, panic, race, timeout or UNKNOWN is not a kill). Split combined guards such as wire_revision (unadopted revision vs non-200), so that each refusal has its own mutant (L63). Name the transition-approval artifact that the bootstrap_adoption row reads. Fix stale "pending" status lines (L3, L65, L68).
Not verified by the Council: the V4 recipe (25d20a26), VERIFIER-CONTRACT-AND-CONTROL-MATRIX.json and the source manifest.
Status: the DESIGN stays accepted with conditions. Allocation needs V5 with AM1 and AM2 (AM3 to AM5 may land in the same V5), Pomar's A3 confirmation, and zeo-rt-pr's concurrence on the V5 pair.

ADDENDUM 04:31Z: V5 delta check. The pair is jointly named by Root and zeo-rt-pr: design POMAR-PUBLISHER-COMPATIBILITY-DESIGN-V5-NORMATIVE.txt b924955efea920848f52f14deade725f069f4f7bcafaebd1760edc8354c0e632 (27197 B) and matrix POMAR-PUBLISHER-GUARD-MATRIX-V5-NORMATIVE.json dc44ffe9fc2e6bc8c474a15517701ef090dd650609533ce210ed7d974f5ad390 (65623 B, 104 rows). Both hashed by the Council. The V4->V5 added text was read in full; the matrix row names were checked by jq.
- AM1 MET: one fixed installed path. The invocation selects only the evidence kind and paths, and cannot select or replace the policy. There is no flag, environment variable, request or cwd override; an override attempt refuses (ci.publish_pomar_policy_override). Ancestors are checked without following symlinks, with root ownership and no group or world write. A digest pinned at install is required. Rows: policy_override, policy_location, policy_mode, policy_digest, policy_absent, policy_ambiguous.
- AM2 MET: rows mode_exclusion, non_fast_forward, extra_tags, uncertain_original, uncertain_read_only, uncertain_force, uncertain_retry, caller_proof, profile, host_condition, helper_pin, rootfs_pin, no_signing_key_query, output_status, output_extra, output_regular, output_cap, output_incomplete, output_missing, output_digest, ref_main, ref_master, ref_target, ref_malformed, legacy_ref_unchanged, release_base_verify, release_base_verify_publish.
- AM3 MET: the genuine positive is DEFERRED until the derivation AND cleanup adoptions. No synthetic substitute, and unit positives return no production facts.
- AM4 MET: ANY field at every boundary.
- AM5 MET:
  - a uniform kill rule in which race, cancellation, UNKNOWN and infrastructure errors never count;
  - split guards;
  - a named transition-approval file, install-fixed and digest-pinned, with no candidate or invocation approval; rows transition_override, transition_digest, transition_owner_approval, transition_council_approval.
NEW, AM6 (P2, platform liveness; binding at source review, no new design round):
(a) On macOS, /etc is a symlink to private/etc (checked on this host). V5's "every ancestor without symlink following" would refuse on every Darwin host, and the design names no Darwin path. The fix must not weaken the no-symlink rule. Use a canonical per-OS constant: /private/etc/... on Darwin, or another non-symlinked root-owned directory. Add a Darwin and a Linux row that each prove the real path passes and a planted symlink refuses.
(b) Policy mode 0600 with root ownership is readable only by root. The owner must state the publisher's runtime uid, and the mode/owner rule must let exactly that reader read it: root-owned and 0644 with no group or world write, or owned by the publisher's dedicated uid. It must not be loosened to "any readable".
VERDICT: V5 is ACCEPTED as the ONE C5 design input for allocation, with AM6 carried as a source-review condition. Allocation may proceed once Pomar's A3 confirmation is in, and the issuer allocation also needs Root's base, tree, preimages, branch and WIP. No source GO; transition approval before USE.

ADDENDUM 04:35Z: the CURRENT pair is the overlay-reconciled V5, in .../pomar-installed2195-result-contract/v5-overlay-reconciled/: design ac704bf77c74b8fe75bde2e31235ac6b2a0eef10c54dd90cf682cea5366ff0e0 (28699 B) and matrix 6b0cf2b20507115fdb0443caf5834a755202c95592d48908387bd5d470013f59 (73821 B, 116 rows). Both hashed by the Council. Compared with the accepted b924955e/dc44ffe9:
- Design: one added paragraph and nothing removed. The /etc names stay proposals, not installed adoption. There are no credentials in the transition record. Every composite case gets its own named assertion and a single-check mutant. schema, wire_revision, wire_error_response and the lifecycle rows are split.
- Matrix (row by row, jq): 103 objects are byte-identical. policy_override is replaced by policy_path_override and policy_content_override. ADDED: policy_oversize, times_future, times_stale, and transition_{actor,artifact,custody,plan,ref,signer,source,verifier}_binding.
These are additions and splits only; nothing is weakened.
VERDICT: the overlay-reconciled V5 pair is ACCEPTED as the ONE C5 allocation input. AM6 (the macOS /etc symlink, and the policy reader uid) is unchanged and still binding at source review. The proposed paths are still /etc/... .

ADDENDUM 04:35Z: crossing resolved. Root (ans_4ef1ba701ba18941, 04:33Z) withdrew ac704bf7/6b0cf2b2 and keeps b924955e/dc44ffe9. zeo-rt-pr (ans_c7a3c4126b44ffa1) had named ac704bf7/6b0cf2b2 as current, and the Council accepted it.
- Council decision: the NORMATIVE allocation input is the b924955e/dc44ffe9 pair, as Root and zeo-rt-pr both first concurred, PLUS the 13 added rows of 6b0cf2b2, adopted as REQUIRED controls at source review (not optional): policy_path_override and policy_content_override (replacing policy_override), policy_oversize, times_future, times_stale, and transition_{actor,artifact,custody,plan,ref,signer,source,verifier}_binding.
- Reason: 6b0cf2b2 keeps every other dc44ffe9 object byte-identical and only adds or splits rows, so requiring them weakens nothing and needs no new design text.
- AM6: Root's concrete proposal is accepted for source review. Linux uses /etc/zero-employee/publish/..., and Darwin uses /private/etc/zero-employee/publish/..., with the nofollow and non-writable ancestor rules kept. Each OS gets a real-path-positive row and a planted-symlink-refusal row. The owning authority names the runtime uid. Root-owned 0644 (no group or world write) is acceptable, with an explicit expected publisher uid.

ADDENDUM 04:38Z: CLOSED. Root (ans_dd78848d803f1574) and zeo-rt-pr (ans_eafec72bdc92652c) both applied the crossing resolution: normative b924955e/dc44ffe9, plus the 13 rows of 6b0cf2b2 REQUIRED at source review, plus AM6 per-OS. Their two other 04:36Z notes (ans_8d952f0f6f05226c and ans_354791e5acdbce3c) answer the earlier crossed messages and are superseded by these two. No further design exchange. Next: Pomar A3, then issuer allocation.
