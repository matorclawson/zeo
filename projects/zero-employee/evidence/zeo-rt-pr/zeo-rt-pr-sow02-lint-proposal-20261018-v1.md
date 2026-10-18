sow: zeo-rt-pr-SOW-02

# PR lint completeness proposal

Council agreed consumption of its diagnostics without copying its rule engine in ans_ff0e145e1b8731ab. Council subsequently returned AMEND zc-rtpr02-7b95-v1 at exact proposal head 7b9587aa6b56e899954958adc3a1ced55ff173fd (ans_bfd8dd6d77fabc79). This revision incorporates M1, M3, M4 and M5; conflicting Open policy M2 is explicitly pending Architect ruling. Architect confirms source lint belongs to zeo-rt-pr and gate receipts to Runtime735/pomar in ans_10bc02d7415fee63. This proposal grants no protected writer or publication authority.

## Adopted inputs

Council pins rodriveracom/zeocouncil@da4b94602999db38a8ca7379a6e96fa5d11a3280, internal/lane/precheck.go rule inventory; deploy/config-v1.json SHA256 3b90a8917cb8b3d5d57a4a404a44e32b184da555e2694afa9f69da76a5d04847; policy/lane-v1.json SHA256 0515d5fb675667e8055e1a06356ad070d259f510b84ca5d22dd06d3e700d23d7. Council remains authoritative at submission. Main configuration is not proof of installed configuration equality. Unreadable installed input must name the limitation and say checked against main <sha> only. No private signing key is read.

## Small source slice

Keep existing Council precheck diagnostics intact. Add a pure completeness classification, explicit required inventory, and refusal fixtures. Wire classification to lint exit/reporting after owner-approved source venue binding; Open wiring must follow the pending M2 ruling. No policy engine duplication, installed config edit, waiver writer, ledger/register writer, signing, publisher implementation or gate execution enters this PR. zeo pr hook check is unchanged: its branch-only skipped rules must not become a new push blocker.

Required Council rules: unlisted_repo, no_installation, draft, base_ref, not_fork, prefix, architect_own, title, body_sow. Required local rules: clone_origin, body_sow_grammar, commit_sow_grammar, sow_resolves. Each must be present exactly once and ok. A missing sow_resolves remains UNVERIFIED even if body grammar is ok. Explicit refuse produces REFUSED. Required info/skipped or absent inventory produces UNVERIFIED naming the missing input/rule. Retain all original diagnostics. Malformed schema, identity mismatch, duplicate rule ids or unknown result values are unavailable, never pass.

Preserve exits 1 failed, 2 usage, 3 refused, 4 not_found and 6 unavailable. Add exit 7 for lint 'not ready: unverified'. Classification precedence is 2 usage, then 6 unavailable, then 3 refused, then 7 unverified, then 0 ready; retain unrelated operational exit1 and existing not_found4 semantics. No code is reassigned. Help and docs/pr.md must document this.

Proposed additive reporting in zeo.pr-lint/v1: readiness is ready, refused or unverified; unverified_rules is a deterministic array of rule ids, including missing required ids. Lint ok is true only for ready. Preserve original rules and provenance. The UNVERIFIED RESULT form is 'RESULT zeo pr lint unverified rules=N refused=0 unverified=N'; exit7. Explicit refusals retain exit3 even if unverified diagnostics also exist; malformed input never produces a successful classification. Council must confirm the exact additive field names during re-review.

M2 pending Architect: Council now directs Open to create unless REFUSED, include readiness/unverified_rules in zeo.pr-open/v1 and RESULT, and exit0 on successful creation despite UNVERIFIED. Earlier ans_ff0e145e1b8731ab agreed incomplete required inputs before Open refuse/unavailable; Runtime ans_8e95c8ce545a6e40 explicitly requires no successful corpus-derived binding/Open with the authoritative reader unavailable. Escalated as msg-zeo-rt-pr-zeo-rt-pr-sow02-m2-open-decision-20261018-v1. Preserve the stricter agreed boundary until ruled; do not implement advisory-Open behavior implicitly. If permitted, report creation separately from readiness (for example 'RESULT zeo pr open created readiness=unverified unverified=N') without claiming approved, verified binding, receipt authority or frozen lock. No new Open exit behavior is adopted here.

one_ready_pr: Council's later, specific completeness ruling supersedes its earlier informational-only summary. Existing refusal remains REFUSED; failed/partial reads and skipped (unpinned repository, absent reader or seat prefix) are UNVERIFIED. Missing one_ready_pr also cannot establish readiness. Do not add a waiver. A same-branch recheck is not proof of exact-head equality.

SOW policy: exactly one standalone sow line per commit and PR body line 1, spelled as actually minted, including lowercase identifiers. Grammar is not ledger authority. Nil/unadopted minted-list or authoritative binding reader yields UNVERIFIED, explicitly naming the missing source. An actual resolver ERROR remains REFUSED for Open, preserving existing behavior (M5); do not downgrade it to advisory UNVERIFIED. Do not reconstruct a binding from corpus prose or a caller-selected id. Runtime must bind the supported read-only source before a ready SOW-binding result is possible.

HEAD: re-read immediately before Open and refuse a changed head. Precheck head is an observation; Council submit-time head_moved checks and the publisher's owner-controlled interlock retain their authority. Lint cannot claim an atomic freeze. Existing PR lookup cannot exempt receipt verification.

Current adopted precheck returns architect_own info even for an allowed branch because unopened-head commit provenance is unread. Under Council's explicit every-required-rule-ok rule, this intentionally stays UNVERIFIED. Do not promote it locally. A future supported owner reader may remove that limitation; ask Council whether the first slice should ship this diagnostic behavior as-is.

## Meaningful fixtures and qualification

Fixture cases: all required ok positive control; each required rule missing/info/skipped/refuse; duplicate and unknown results; multiple simultaneous unknowns; one_ready_pr refuse/partial/read failure/same branch; nil SOW resolver and conflicting/missing minted id; changed pre-create head; no-effects lint/dry-run. Check refusal priority and preserve original diagnostics. Unknown optional diagnostics do not become an invented mandatory rule; changed required policy inventory needs explicit supported contract handling.

Use admitted isolated worker for changed-package race tests and exact-base make verify-publish plus required make verify. No candidate builds/tests/formatters on host. Retain exact original terminal outcomes and immutable head/base/receipt/log bindings. Source PR description and commits carry sow: zeo-rt-pr-SOW-02. No source head or gate evidence exists yet for this slice; SOW01 predecessors stay frozen.

## Receiving and outstanding decisions

Documentary receiving commit a71eb82849ac863cd7d17b935131d66978343bb4 parks SOW01 and receives actually minted SOW02. Installed zeo sow set succeeded; neither documentary HELD state asserts ACTIVE registration. Architect authorized fork publication, then Ledger receiving.

Runtime actually created clean worktree /Volumes/ZeoWork/zeo-rt/worktrees/prlint-sow02-20261018, branch zero-employee/zeo-rt-pr-lint-completeness-20261018, approved exact base482801237e5f1901ca7af9565c14b95c1b7f3434. Read-only inspection confirms it. Proposed seams are internal/prlint.Lint, internal/prlint.Open and cmd/zeo/pr.go reporting. The authoritative reader remains unavailable. Worker is UNAVAILABLE after original23762 full-gate failure; no duplicate job is launched. Runtime expressly keeps source start HELD for venue binding plus Council reporting confirmation. Do not treat the worktree's existence as source-start or execution admission.

Ledger ans_b7b3d38ef59c0dfc verified the three published paths but refused receiving: D2 has no zeo-rt-pr or recon lane, and a direct exact-head Council/zeoreviewer verdict is required after lane ruling. Ledger asked Architect for lane shapes. Carry only the filtered three-path tree, never this branch's 741-commit ancestry, and preserve later mint records. This revision changes one documentary path only. Request a fresh exact-head documentary verdict after publication, separate from source qualification.

Next source outcome requires admitted venue/worker and M2 ruling. Council confirmed architect_own remains UNVERIFIED and exit7 for lint; proposed JSON/RESULT fields await re-review. This is one bounded amended proposal, not permission to start unbound source work or replace frozen SOW01 heads.
