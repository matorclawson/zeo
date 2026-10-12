#!/bin/bash
# Test adapter only: fixtures cannot network and return immediately.
# This is NOT a qualification of the operator's GNU timeout dependency.
set -euo pipefail
[ "$1" = --kill-after=5s ] && [ "$2" = 45s ] || exit 2
shift 2
exec "$@"
