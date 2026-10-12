# Operator ruleset transaction for section7a

Corrected successor packet, pending independent review; not an executed GitHub change. Prior526a5f44 and77959513 packets are held by Council REQUEST_CHANGES. Use only the reviewed org commit and verify every file against SHA256SUMS. The helper and jq projection are pinned by the entry scripts; manifest.7a.json stays SHA2569c6322ca51690e9ede9a791319c724e8c726c989c7946a64228a5ed4ab21fba4. No secret, token, App private key or auth-store contents belong in this directory or a model prompt.

The exact inventory is19 repositories. Eighteen get the Merger-only updater and every repository gets its quality rule. rodriveracom/zeomerger is the explicit operator-hand-merge exception and gets no updater. org-zeroemployeeorg stays included. rodriveracom/zeo-operator is operator-only, is not queried by these scripts and gets no rulesets. Do not use the exception as the Merger bypass proof target.

## Prerequisites and order

Run as the authenticated administrative operator, using installed gh, jq and GNU timeout (gtimeout on macOS or timeout on Linux). Missing prerequisites stop. On macOS the operator can install the CLI prerequisites with brew install gh jq coreutils; authenticate the operator through the normal gh login flow outside the agent. Normal production refuses ZEO_RULES_*_BIN environment overrides; unset them. Only offline fixtures use explicit --fixture-tool-overrides with all three tools, whose paths and hashes are printed. This switch is a declared substitution, not a security sandbox or live qualification. The scripts refuse matorclawson as the administrative operator and confirm the supplied approver id against apps/mator-approver before writes. The scripts never switch accounts, import credentials or fall back to another host/API endpoint. API version stays2022-11-28 as pinned by7a. Every request is bounded by GNU timeout45s plus5s kill grace; actual live operation and this external timeout dependency are not proved by offline fixture transport.

Use a private directory on the operator's internal disk and keep its snapshot and *.transaction receipt directory. Prevent concurrent repository-administration changes during apply/restore. Supply the actual approver Appid read back in Part1, not the source placeholder or a fixture id. Native signing/keycheck/account and installation proof remain separate.

1. Snapshot before any change. It captures full repo metadata and settings projection, all listed rulesets including inherited rules, protected-branch classic policy/signature settings and the direct matorclawson grant on zeocore. Unknown/403/missing bypass fields stop rather than become absence. An existing complete snapshot is retained, never overwritten.
2. Complete the actual first proof merge through mator-merger on a non-exception gold repo. Apply independently rereads the PR: merged=true, expected40-char merge SHA, merged_by=mator-merger[bot] and merge time after the snapshot. This is an observed merge gate; it does not invent a Council receipt or prove key custody by itself.
3. Apply downgrades the direct matorclawson zeocore grant to write first, confirms no admin, and handles one repo at a time. It enables quality before the updater and excludes main from older repository branch rules only after the new rules are present. Unrelated refs/tag policies stay intact. Previous non-CI effective rules and complete classic policy/signatures are printed before the repository rules are replaced; this explicitly surfaces signatures/history/restrictions/admin and review changes. Old ruleset IDs are preserved so restore does not need to recreate them. Current extra CI issuer/context requirements must fit the approved quality body; inherited main rules require a separate operator decision and are never edited here. Classic main protection is removed only after new policy is installed, with a typed404 readback.
4. Restore only on the operator's explicit invocation. It restores the exact original policy payloads/IDs and classic signatures, deletes only new IDs attributed by retained successful responses, verifies settings and returns the original collaborator permission last. If the snapshot was admin, this explicit rollback returns admin; apply never does. An unrelated changed rule or unproven new ID is a refusal, not an inferred owned resource or silent deletion. The operator must reconcile that drift first.

## Commands

Set these non-secret identifiers from actual readback in the attended operator session:

```bash
ZEO_RULES_PACKET=/absolute/path/to/reviewed-packet
ZEO_RULES_SNAPSHOT=/absolute/private/path/pre-7a.json
ZEO_RULES_OPERATOR=actual_operator_login
bash "$ZEO_RULES_PACKET/snapshot-7a.sh" --snapshot "$ZEO_RULES_SNAPSHOT" --operator-login "$ZEO_RULES_OPERATOR"
# Retain the printed digest independently; do not substitute a later snapshot.
ZEO_RULES_SNAPSHOT_SHA=printed_64_hex_digest
ZEO_RULES_APPROVER_ID=actual_numeric_app_id
ZEO_RULES_PROOF_REPO=owner/non_exception_gold_repo
ZEO_RULES_PROOF_PR=actual_merged_pr_number
ZEO_RULES_PROOF_SHA=actual_40_hex_merge_commit
bash "$ZEO_RULES_PACKET/apply-7a.sh" --snapshot "$ZEO_RULES_SNAPSHOT" --snapshot-sha256 "$ZEO_RULES_SNAPSHOT_SHA" --operator-login "$ZEO_RULES_OPERATOR" --approver-app-id "$ZEO_RULES_APPROVER_ID" --proof-repo "$ZEO_RULES_PROOF_REPO" --proof-pr "$ZEO_RULES_PROOF_PR" --proof-merge-sha "$ZEO_RULES_PROOF_SHA"
# Rollback is a distinct operator decision, never an automatic failed-apply fallback.
bash "$ZEO_RULES_PACKET/restore-7a.sh" --snapshot "$ZEO_RULES_SNAPSHOT" --snapshot-sha256 "$ZEO_RULES_SNAPSHOT_SHA" --operator-login "$ZEO_RULES_OPERATOR"
```

Exit0 means completed/read back. Exit2 is input/prerequisite/policy refusal;4 is API failure;5 is live/readback drift;6 is uncertain attribution that needs reconciliation. The last phase, repo and receipt location print on failure. Calls print their method/path before mutation. Snapshot/apply/restore are safe on immediate repeated invocation; a transaction already restored refuses a new application and requires a new snapshot. Known-id operations can resume with readback. An ambiguous POST is never repeated blindly: preserve its request/response and reconcile the original created ID with the operator before proceeding. Source snapshots and server-generated timestamps are evidence, not recreated metadata; restore compares actual policy/settings semantics and original resource IDs. This is not a power-loss durability guarantee for local receipt files.

## Qualification

fixture-gh.go is an offline test transport with no networking/authentication; fixture-deadline.sh validates arguments and delegates immediately. Neither is an operator dependency or a production transport. Worker qualification compiles the fixture only on ENG-UK and executes actual Bash/jq control flow against its local model. It covers repeated snapshot/apply/restore,19 IDs,18 updaters plus Merger exception, CI/signature restoration, grant ordering, no operator-repo calls, first failure, uncertain retry refusal and missing-bypass metadata refusal. The transport now adds observed GitHub PR defaults required_reviewers:[] and require_extra_approval_for_unattributed_changes:true on creation/update. Organization-owned repositories additionally supply dismissal_restriction:{enabled:false,allowed_actors:[]}, measured in all four org rows of the retained manifest. The offline fixture models that field only for those org rows and tests explicit enabled/nonempty values as drift. Comparisons normalize only these three omitted observed defaults on both sides, retaining actual changed values and unknown parameters as drift; outgoing7a payloads stay unchanged. Additional cases cover wrong-App binding, silent overrides, prohibited operator, missing restore binding, policy reporting and real changed-default refusal. Fixture results do not prove live administrator rights, real provider request timeouts, actual ruleset acceptance, App identity or a production merge. Full live created-org and updater readback/default coverage is unproved; unknown provider defaults still refuse, and no live-ready claim is made from fixture PASS. Native signed service startup remains separate.

API field projections follow [GitHub repository rulesets](https://docs.github.com/en/rest/repos/rules?apiVersion=2022-11-28), [branch protection](https://docs.github.com/en/rest/branches/branch-protection?apiVersion=2022-11-28) and [collaborator permissions](https://docs.github.com/en/rest/collaborators/collaborators?apiVersion=2022-11-28). Administrative policy is the pinned7a record and subsequent operator changes, not a guessed API bypass.
