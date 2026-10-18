# Operator sequence — prepared, not executed

Status: three-document typed validation PASSED on source 5929a466. Worker scheduling remains BLOCKED. Do not bootstrap the controller yet: it may dispatch jobs and does not repair agent1's repository binding.

## Required worker disposition before activation

Agent1 is the org repository's existing canary. Do not hand-edit its labels or PATCH no_schedule=false. Its admitted v4 policy pins the org repository and environment, and the running-identity check currently fails because the agent is stopped. Reconcile the owning worker through its supported lifecycle, then obtain an admitted routing change covering zero-employee. Retain org obligations. The historical shared v5 transition proposal is not installed, and the 5929a466 CLI has no transition subcommand. Alternatively admit a separate runtime agent; that would require changing this plan's agent_id and revalidating it. No worker mutation was performed.

## Finalization and installation on matormini, only after worker disposition

This command block regenerates dates immediately before installation, computes typed digests, validates using the exact source schema, and installs all three authorities in dependency order. Run on matormini as rodbot. No sudo. It is not a worker-repair command.

```bash
set -euo pipefail
WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-woodpecker-gate-v1
CTRL=/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-controller
ROOT=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime
PACKET=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/authority
BIN="$ROOT/qualified-ci-integration/zeo-darwin-arm64"
test "$(git -C "$WORK" rev-parse HEAD)" = 5929a466139177408d1718cd0175ff8320290699
test -z "$(git -C "$WORK" status --porcelain)"
printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$BIN" | shasum -a256 -c -
go version -m "$BIN"
test "$(git -C "$WORK" ls-remote origin refs/heads/main | cut -f1)" = df65a6c714497e45f1b7b7ed8f25824173de0caa
# Existing paths/branches require reconciliation, never replacement.
test ! -e "$CTRL"
git -C "$WORK" worktree add --track -b ci/runtime-controller-main "$CTRL" origin/main
ATTEMPT=$(mktemp -d "$PACKET/install.XXXXXX")
cd "$WORK"
SOW717_PACKET="$PACKET" SOW717_OUTPUT="$ATTEMPT/documents" GOMAXPROCS=2 
export SOW717_PACKET SOW717_OUTPUT GOMAXPROCS
go test -p 2 -vet=off -count=1 -overlay "$PACKET/overlay.json" ./internal/delivery -run '^TestSOW717AuthorityDocuments$' -v | tee "$ATTEMPT/typed-validation.log"
"$BIN" ci local install --runtime-root "$ROOT" --file "$ATTEMPT/documents/zero-employee-server-plan-v1.json" | tee "$ATTEMPT/plan-install.json"
"$BIN" delivery policy install --runtime-root "$ROOT" --file "$ATTEMPT/documents/zero-employee-publisher-policy-v1.json" | tee "$ATTEMPT/publisher-install.json"
"$BIN" ci server install --runtime-root "$ROOT" --file "$ATTEMPT/documents/zero-employee-lifecycle-policy-v1.json" | tee "$ATTEMPT/lifecycle-install.json"
printf 'Installed only. Preserve %s. Do not repeat after partial failure; reconcile records first.\n' "$ATTEMPT"
```

Expected responses: plan CONFIGURED with plan_digest; publisher INSTALLED; lifecycle CONFIGURED. No log line named authorities admitted exists. The overlay test only decodes/validates/writes prepared documents, never accesses providers or installs authority. Its fixture timestamp must not be reused as an installation timestamp; the above run generates new ones.

## Activation is a separate Operator act, after worker admission and install readback

```bash
PACKET=/Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/authority
PLIST=/Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.ci.server.runtime.20260919.plist
test ! -e "$PLIST"
cp "$PACKET/org.zeroemployee.zeo.ci.server.runtime.20260919.plist" "$PLIST"
chmod 600 "$PLIST"
plutil -lint "$PLIST"
launchctl bootstrap "gui/$(id -u)" "$PLIST"
launchctl list org.zeroemployee.zeo.ci.server.runtime.20260919
tail -n 10 /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-launchd.stdout
tail -n 10 /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/server-launchd.stderr
```

A PID alone is insufficient. Confirm process executable path, the pinned binary SHA256 and vcs.revision, lifecycle reports, and ultimately App4796237 ci/zeo/runtime on an exact real PR head. BLOCKED is not LIVE readiness.

## Localhost governance readback and subsequent publication

On localhost:
`gh api repos/rodriveracom/zero-employee/rules/branches/main --jq '.[] | select(.type=="required_status_checks") | .parameters.required_status_checks'`

Expected single runtime context/App4796237. Preserve output. Then use the parent packet operator-commands.md for exact-source trusted publication and PR creation, AFTER worker/controller readiness. No direct push, no merge or PR133 edits by this preparation. Refresh PR133 only through its author's route after reviewed merge. Native qualification remains excluded with its named follow-up.
