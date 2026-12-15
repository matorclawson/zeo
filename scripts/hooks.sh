#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
if [ -n "$(git config --get core.hooksPath || :)" ]; then
    printf '%s\n' 'FIX: custom core.hooksPath is configured; have its owner integrate scripts/pre-push without replacing existing hooks.' >&2
    exit 1
fi
hook=$(git rev-parse --git-path hooks/pre-push)
case "${1:-}" in
check)
    if [ ! -L "$hook" ] && [ -f "$hook" ] && [ -x "$hook" ] && cmp -s scripts/pre-push "$hook"; then
        printf '%s\n' 'PASS: exact executable main-push guard installed'
    else
        printf '%s\n' 'FIX: run make hooks; an existing different hook requires owner integration'
        exit 1
    fi
    ;;
install)
    if [ -e "$hook" ] || [ -L "$hook" ]; then
        if [ -L "$hook" ] || ! cmp -s scripts/pre-push "$hook"; then
            printf '%s\n' 'FIX: existing hook differs; refusing to overwrite it. Have its owner integrate the main guard.' >&2
            exit 1
        fi
    else
        mkdir -p "$(dirname "$hook")"
        (set -C; cat scripts/pre-push > "$hook")
    fi
    chmod 755 "$hook"
    printf '%s\n' 'PASS: main-push guard installed; no build or network action'
    ;;
*) printf '%s\n' 'usage: sh scripts/hooks.sh check|install' >&2; exit 2 ;;
esac
