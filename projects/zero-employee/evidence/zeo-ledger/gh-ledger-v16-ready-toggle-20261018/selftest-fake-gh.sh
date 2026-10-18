#!/bin/bash
# fake gh for the v16 self-test: no network, no credential. Scenario = $FAKE_TSV (the tab row the real jq would print).
echo "$*" >> "$FAKE_CALLS"
if [ "$2" = graphql ]; then echo "ready #7 draft=false"; exit 0; fi
case "$2" in repos/*/pulls/*) [ -n "${FAKE_FAIL:-}" ] && exit 1; printf '%s\n' "$FAKE_TSV"; exit 0;; esac
exit 0
