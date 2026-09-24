#!/usr/bin/env bash
set -euo pipefail
umask 077
[[ -z "${SSH_CONNECTION:-}${SSH_CLIENT:-}" ]] || { echo 'Run this on localhost outside SSH.' >&2; exit 1; }
case "$(hostname | tr '[:upper:]' '[:lower:]')" in mac-mini*|matormini*) echo 'Run on the Operator localhost, not matormini.' >&2; exit 1;; esac
for tool in gh jq ssh shasum; do command -v "$tool" >/dev/null || { echo "Missing required tool: $tool" >&2; exit 1; }; done
[[ "$(gh api --hostname github.com user --jq .login)" == rodriveracom ]] || { echo 'Use your existing rodriveracom gh login on localhost.' >&2; exit 1; }
read -r -p 'SSH destination for matormini [rodbot@matormini]: ' host </dev/tty
host=${host:-rodbot@matormini}
packet=$(mktemp -d "$HOME/zeo-ci-717.XXXXXX")
ssh "$host" 'git -C /Users/rodbot/code/zeroemployeeorg/zero-employee-woodpecker-gate-v1 show 5929a466139177408d1718cd0175ff8320290699:scripts/ci-ruleset-migrate.sh' > "$packet/helper.sh"
printf '755cfeb2ce11f7f77e1a4195fbae0fc3e2b5bfde0c92579006406361c48714c9  %s\n' "$packet/helper.sh" | shasum -a 256 -c -
bash "$packet/helper.sh" prepare rodriveracom/zero-employee 21196807 ci/zeo/runtime 4796237 "$packet/runtime"
read -r -p 'Apply exactly the displayed ruleset change? Type APPLY: ' answer </dev/tty
[[ "$answer" == APPLY ]] || { echo "Not applied. Prepared evidence: $packet"; exit 0; }
bash "$packet/helper.sh" apply "$packet/runtime" --localhost-admin
printf 'Retain this evidence directory: %s\n' "$packet"
