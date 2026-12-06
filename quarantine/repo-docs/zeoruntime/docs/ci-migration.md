# CI migration across repositories — issue 717

Use the existing runtime controller; do not build another watcher. Actors request
runtime CI services. A Woodpecker success or marker alone is never a merge gate.
The required check is the runtime App's exact-head attestation. App keys and
receipt signing stay on matormini. GitHub administrator operations run on the
Operator's localhost, never through its SSH session on matormini.

## Runtime pilot and corrected ordering

1. On localhost, prepare, review and apply the check-only ruleset change using
   `scripts/ci-ruleset-migrate.sh`. For zero-employee, keep ci/zeo/runtime App4796237,
   remove ci/zeo/runtime-native, and preserve strict checking and all other rules.
   Do this BEFORE attempting to merge the gate PR; waiting until after merge
   deadlocks its own required native check. No merge/bypass is granted.
2. On matormini, use the existing trusted publisher for the exact validated source
   and the supported remote route principal/woodpecker-gate-v1. No seat claim.
   Open the gate PR and obtain its App check from the existing runtime receipt
   path. No direct git push or candidate-held App key.
3. Review and merge through normal controls. Live controller admission must pin
   the reviewed pipeline bytes, its image/worker/leaves, and publisher policy.
4. PR133's author updates onto merged main via its publication route and marks
   it ready. Retrying the old pipeline does not incorporate the new configuration.
   Observe App4796237 ci/zeo/runtime success on the CURRENT head.

The native follow-up is **Native Woodpecker gate restoration**: native Woodpecker
pipeline on mac-mini (local backend) running `make go-unit1-gate-macos`; publisher
emits `ci/zeo/runtime-native`; re-add to the ruleset when green. Linux does not
cover native launchd, kernel/courier, Swift/UI, installer or containment acceptance.

## F-2: configuration substitution is refused

`internal/localci/server_policy.go:122-123` hashes the provider's executed
configuration bytes and compares them to the installed plan's ConfigurationSHA256.
The observer fetches `/config` before checking this (`server_observer.go:146-149`).
The standing lifecycle reads a private installed plan and publisher policy and
compares BOTH digests to its installed lifecycle pins (`server_lifecycle.go:56-65`).
Plan loading uses private-document custody (`localci/store.go:40-45,56-67`).
This value is not derived from the PR's own workflow. A PR replacing make verify
with echo cannot satisfy the unchanged pin. `server_policy_test.go:41-43` supplies
substituted configuration as a rejection case. Initial host policy admission is
still a trusted operation; candidate actors must never install their own pins.
Source assurance is not proof that a particular installed service is healthy.

## F-4: producer test review

Commit 47ea82f8 replaces the push-namespace assertion with a single manual-dispatch
assertion and removes its unused publisher import. Contents-read permission,
runner/environment restrictions, action SHA pins, job count and secret checks
remain unchanged. Full isolated verification passed on that revision; subsequent
changes need their own validation.

## Repeatable phases for other repositories

Use an explicit list of repositories, not a blanket automatic shutdown:

- Inventory: `bash scripts/ci-ruleset-migrate.sh inventory OWNER/REPO NEW_DIR` saves
  workflow inventory, rulesets and effective default-branch rules. Read workflow
  YAML from each reviewed checkout; include release/tag/schedule/inference jobs,
  reusable callers, artifacts and other repositories' consumers.
- Map obligations: record each required context/App, exact mandated command,
  platform, side effects, artifact consumers and replacement or explicitly
  approved uncovered obligation. Never assume Linux replaces native/release CI.
- Admit execution: reuse the existing host-installed ServerLifecyclePolicy and
  ServerPolicy. Pin trusted configuration digest, image/worker, full leaf set,
  source/base, resource/storage budgets, scoped publisher policy and expiry.
  Repository onboarding is separate per-repository admission, not credentials in
  a YAML template. Prove a real exact-head App check before declaring migration.
- Retire automatic Actions in a reviewed change; keep manual-only historical
  definitions. Manual retention is not proof old event-dependent bodies work.
  Change only the explicitly approved ruleset contexts from localhost. Preserve
  approvals, bypass list, strictness and unrelated rules; organization-owned or
  inherited rulesets need their own owner-side procedure, not this repo endpoint.
- Observe: updated PR receives runtime attestation; logs/receipts remain durable.
  Pending, missing, changed-source/config or ambiguous execution stays held. Do
  not replay uncertain work or turn a provider status into a fabricated receipt.
- Rollback: stop further enrollment and reconcile evidence. Revert source through
  review or prepare an explicit reviewed ruleset restoration from retained before
  evidence. Never automatically restart paid Actions, restore budgets, or bypass.

Each repository has one packet and one administrator at a time. `prepare` is
read-only. `apply --localhost-admin` requires rodriveracom, rejects SSH/matormini,
re-derives the permitted change, checks fresh state, writes once and reads back.
It preserves uncertain PUT responses and never automatically retries. GitHub has
no atomic compare-and-swap for this operation: serialize administrator changes.
Request-driven `zeo ci verify --head` and broader runtime-socket work remain the
separate step-two SOW in issue717. This procedure does not implement a new API.
