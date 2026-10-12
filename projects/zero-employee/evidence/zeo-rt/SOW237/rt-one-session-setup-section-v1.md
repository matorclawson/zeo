# RT section for the Architect's single setup session

Created 2026-10-12. Status: REVIEW COPY, NOT EXECUTABLE. No account, key, service, permission or ruleset has been changed by RT. This file is ready for design review; it is not a tested executable setup packet. Its missing prerequisites are named rather than replaced by guessed values or commands.

## 1. Merger service account and custody

Proposed account: zs-zeomerger, used by no other product or actor. This name follows the service naming convention; the merger remains outside Broker admission. Name adoption is for RT/Architect review. UID, primary GID, native user/group GUIDs and authoritative allocation/reservation are NOT ESTABLISHED. Ledger returned this explicitly in ans_2cd17fee2635c72d. A numeric range is not an assignment.

Reuse newsroom account procedure v4's qualified manifest/reservation discipline, not its values: complete native/historical collision and ownership census, exclusive durable reservation before each create, exact disabled user attributes, private 0700 home, safe ancestors and inode-bound chown, full effective-group baseline, SSH/File Sharing exclusion, no ShadowHash/SecureToken/FileVault enrollment, actual protected-path denials and kernel UID/GID readback. Preserve INCOMPLETE stages and never reuse a retired identifier, delete an unknown account, recursively chown a prior home or reclaim a lock from PID evidence. The qualified guard/readback executable, census roots and reservation implementation are NOT ESTABLISHED. Consequently no dscl mutation heredoc is supplied as executable today.

Grant after the verified disabled-account stage: only the merger's purpose-specific signing/merge custody and exact admitted repositories/operations. No actor gets this key. App id 5279341 is owner-reported from the merger code/ruling. Actual installation ids, account/repository bindings and merger bot user id are NOT ESTABLISHED; read back public metadata after installation through the owner-supported interface, without retrieving keys or tokens.

The operator generates/imports the App key directly into this account's protected Keychain in the single attended session, through a qualified importer. Import must return fixed custody/readback verdicts, not key bytes. The exact Keychain item/domain, importer and signed executable access requirement are NOT ESTABLISHED. Code at zeomerger PR1 head 9451260d currently reads a 0600 key_path file and has NO Keychain reader. That is a blocking code defect under the ruling; do not create a key file, export a Keychain item to one, or use a CLI command that prints the private item as a workaround.

Install only a signed release from the shared release component. There is presently no tag, release or signature. A go build from a checkout is not installation input. The signed artifact, issuer identity, install location/configuration/journal pins and installer/readback commands must exist and be reviewed before the operator is asked to run the combined guide. Proposed launchd label: org.zeroemployee.zeo.merger; this is a proposal, not a measured existing service. Its exact label must be checked for collision. The final system unit must name both the adopted UserName and GroupName, immutable signed executable/configuration and restrictive umask, and its start proof must measure actual UID/GID and live custody, never only plist/PID presence.

Current owner-supported CLI has exactly zeomerger plan -config FILE (no merge) and zeomerger run -config FILE (one pass, only effective when live is true). There is no install, doctor or rollback verb; no such command is invented here. Start only after a plan-only run and scratch qualification, then adopt live true through the reviewed configuration. The old live register currently fails to parse and the approver App bot identity/fork-prefix provenance changes remain pending; these must be repaired before readiness.

Checks: signed artifact identity/digests, protected ownership/modes, exact account and Keychain descriptor booleans, native process UID/GID, strict config/schema, valid current register, exact gold repository ids and base policy, approver/merger/check issuer identities, veto handling and scratch negative cases. Keys and unexpected credential values are never read into actor context.

Undo: stop only the exact owned launchd job using the supported terminal/custody proof, set the reviewed live configuration false, retain intent/decision journals and any uncertain merge for reconciliation. Revert to an exact prior signed release only under its own admitted precondition. Keep the disabled account and its reservation; do not delete/reuse ids or purge the Keychain from an unverified cleanup script. No merger service is live today, so no undo command is presently required.

## 2. Architect move to za-architect

The requested authority is the operator setup guide v1 on architect/operator-setup-guide-20261010 at f5e89557. That commit could not be resolved through the queried zeoarchitect or org GitHub repositories (HTTP422), so RT cannot pin or restate its executable cutover commands. Architect must supply the exact repository/full commit/path/hash or self-contained courier. Older creation runbooks are historical review inputs, not substitutes for a current custody move.

Required frozen cutover facts: authoritative account reservation and disabled/readback proof, exact signed tools/configuration, current live session/route inventory, actual current credential custody and intended destination descriptors. Provision and qualify the new account first. Demonstrate the new source/PR/review paths and required mail/work wake route before retiring old custody. Then drain/fence affected predecessor services/actors, move custody via the qualified owner operation without exporting private values to the model, revoke old access and prove denial by harmless purpose-specific probes. Do not remove the shared source credential before the temporary fork path has a qualified replacement; otherwise every producer stops. The transition ends at successful reviewed cutover or its adopted expiry, never by silently extending it.

Grant: the Architect's adopted role paths and exact custody, not general admin or foreign account access. Checks: native identity, effective groups/SSH/Keychain controls, actual event route/read/start receipts, old access denied and unresolved effects retained. Undo is a separately reviewed return to exact previous custody/session state; it must never leave two active holders. Unsupported cutover/import/revocation commands remain absent until their actual tools and pins are supplied.

## 3. Gold repository rulesets, one time

Gold repository inventory, numeric ids, all required check names/issuer App ids, approver bot identity, feature availability and current permission snapshots must be owner-adopted before mutation. matorclawson must not retain admin on gold. Fork permissions remain a distinct source transition; no branch policy permits seats to push gold main. No provider credential or routine operator deployment is requested.

GitHub's documented Restrict updates rule admits only actors listed for bypass. My proposed two-rule arrangement therefore separates updater access from quality: an update-only ruleset names only mator-merger App5279341; a separate overlapping quality ruleset requires PR, fresh exact-head reviews/checks, blocks force/deletion and has no bypass actors. GitHub layers applicable rulesets. This is a proposal requiring Architect disposition of the ruling's literal no-bypass wording, not a claim that a bypass-free update-only allowlist exists. Primary reference: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets and https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets.

One-time UI procedure after the exact manifest is reviewed: for each inventoried gold repository, record its current rules/permissions; create the reviewed main updater and quality restrictions in active mode; remove undesired updater/admin exceptions; pin required check issuers and required reviews; read back the effective rules via the supported API and compare all numeric ids/settings to the manifest. Do not use an any-source check, a disabled/evaluate-only rule or an administrator bypass as passing evidence. Exact PR-review count and base policy come from the owner-adopted per-repository manifest, not an empty default.

Before production enforcement, reproduce the exact configuration on a scratch repository: source actor cannot push main; no reviewer/check, wrong check issuer, stale head/current base, withdrawn review, veto, protected-path change or wrong App cannot merge; exact allowed merger with satisfied quality conditions can merge. New gold main produces its signed release automatically; consumers process signed release events and daily operations under their separate roles. Retain original settings and scratch receipts. Production rollback restores only the explicitly reviewed prior policy, never weakens it as a routine workaround.

No ready-to-run ruleset REST mutation heredoc is supplied before this manifest and scratch proof exist. The current safe heredoc below is a non-mutating readiness report only; it does not ask the operator to perform partial setup.

```bash
/bin/bash <<'RT_SETUP_READINESS'
set -euo pipefail
printf '%s
'   'RT setup: NOT READY FOR ADMIN MUTATION'   'Missing: authoritative account reservation and qualified guard/readbacks'   'Missing: signed merger release and Keychain reader/importer'   'Missing: current za-architect cutover courier/pins'   'Missing: adopted repository/check-issuer manifest and scratch ruleset proof'
exit 78
RT_SETUP_READINESS
```

## 4. Completion condition for the combined session

Freeze a successor executable packet only after every prerequisite above has actual pins and qualification. Each section must name its grants, pre-effect guards, exact commands, post-effect readbacks and stage-specific undo/reconciliation. The Architect reviews that exact successor before batching the single attended admin session. A review-copy hash or source approval never establishes service readiness. Until then, approved source can continue on the named fork transition; there is no live merger or operator-ready account/custody packet claimed here.
