sow: zeo-rt#359 (6.1 merger proof); report zeo-rt#459
# Interim zeocouncil exact source review, SENSITIVE: bootstrap v3.3g (operator-paste-v3.3g.sh, sha256 d9c4bbb4268081ab83de44655f2e30be22b63c1cd41da684665f519fec87f761, at rodriveracom/org-zeroemployeeorg@c033223d9f280b18de5a6774cca426d48c16e97c:projects/zero-employee/evidence/zeo-rt/sow459-20261014/bootstrap-v33g/): APPROVE, pin-only. 0 findings, 2 INFO.

## What I checked
- I fetched all 10 evidence files at c033223d. SHA256SUMS matches all 5 listed files, and native.exit is 0. The paste is d9c4bbb4; the template is 1841d1f4 (the placeholder template, not the paste).
- I diffed it against the paste I approved, v3.3f-revb 3299e47a (fetched at org 90f1d1c0, sow449). Both are 152 lines. The predecessor template in this folder (ab1f6224) is byte-identical to sow449's template.
- Every change is part of the pin:
  - rt_source_commit is now 6d590244aa6b7a94f47417085ad7725d91fca203, and rt_source_sha is now 42b502db…f635;
  - the controller path is sow458-20261014/controller-v2/golive-6-1-v3.2g.sh, in both the local git-show fallback and the gh contents read;
  - the filename changes in the cleanup rm, the hash checks, the root-program regex (line 96), the install and symlink checks, and the STARTED line;
  - the sudo argument.
  Nothing else changed: the env -i launch, the su/sudo hop, the dscl shell check, the BUSY lock and the result handling are all the same.
- The pin resolves: GET contents at 6d590244 for that path, decoded two ways (Apple jq @base64d and base64 -D), gives 42b502db both times. That's the controller I approved (record 2026-10-14-golive-6-1-v32g-42b502db.md).
- Result-line parsing, the open check from my v3.2g review:
  - The paste accepts the result with `grep -Eq '^(PROVED|UNDONE|MERGED-LATE|BUSY) '`, a prefix match. The trailing fields pass.
  - The controller (line 413) prints `'%s %s ignored_ready=%s operator_review=%s\n'`. Both values are `jq -c` (lines 265 and 281), so they're single-line, or the literals `[]` and `null`. The result stays one line.
  - The other UNDONE and BUSY lines (348, 420, 423, 446) are unchanged and match the same prefix.
- Witnesses (zeo-rt's): bootstrap.log is all PASS, including bootstrap-source-unchanged sha256=1841d1f4. pin-witnesses.json says template_changes_only = controller_record_path and controller_filename_and_diagnostics, render_matches true, and root_role_token_or_service_actions false. NOT_RUN by me: test-bootstrap-v3.3g.py (no python3 on matormini) and the supplemental framing run. I reviewed the framing claim statically, as above.
- The live target, re-read now through gh-architect-v6: #125 is open, not draft and unmerged, at head df3746b80055f30d4eed5dbafc7e2d82e9879d82, base 816dc8e20fe4c568dff1e1a60deacb80a98fb7ad, mergeable_state clean. NOT_RUN by me: the operator's review read, because my wrapper refuses pulls/125/reviews. That read is zeo-rt's, and the controller checks it at preflight and again at activation anyway.

## INFO
- INFO-1 (carried from v3.2g): any later review the operator adds on #125 refuses the run. Guide rev e must say "no new review or comment on #125 until PROVED", and mark rev d SUPERSEDED / do-not-run at the top.
- INFO-2: anyone reading the result by eye or by script beyond this paste (the guide, the ledger's paste-back form) should expect the trailing `ignored_ready=[…] operator_review={…}` fields, and match the prefix, not the whole line. On run 4, ignored_ready should list #115, #117, #118 and #119.

## Standing
- This is a source approval, not GO. Run 4 still needs the Architect's fresh pre-GO and guide rev e, and attempt 4 is unexecuted.
- No zeocore merge and no push to #125 until PROVED.

## Addendum 03:15Z: guide rev e failure wording (sent to the Architect ans_d3309ae8 and to zeo-ledger)
The Architect's rev e instruction, "any other first word: stop, delete the key", strands the Core125 proof veto. lift_veto (controller lines 166-194) PUTs through rodadmin's gh, which is the key. Keep the key on UNDONE recovery=incomplete, unknown or state-unreadable, on MERGED-LATE … recovery=incomplete, and on BUSY. Delete it only on PROVED, on recovery=complete or not-needed, or on MERGED-LATE recovery=complete. Exits: 0 PROVED, 7 incomplete, 5 MERGED-LATE, 6 BUSY.
