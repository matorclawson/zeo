#!/bin/sh
# Read-only checks. Never print environment contents, install or contact services.
set -u
cd "$(dirname "$0")/.." || exit 1
failed=0
for tool in git make sh awk cmp uname hostname id; do
    if command -v "$tool" >/dev/null 2>&1; then
        printf 'PASS: %s available\n' "$tool"
    else
        printf 'FIX: install required tool %s through the host owner\n' "$tool"
        failed=1
    fi
done
if command -v "${GO:-go}" >/dev/null 2>&1; then
    version=$(GOTOOLCHAIN=local "${GO:-go}" version 2>/dev/null | awk '{print $3}')
    if [ "$version" = go1.27.0 ]; then
        printf '%s\n' 'PASS: pinned Go 1.27.0'
        root=$(GOTOOLCHAIN=local "${GO:-go}" env GOROOT 2>/dev/null)
        if [ -x "$root/bin/gofmt" ]; then
            printf '%s\n' 'PASS: gofmt from the selected Go toolchain'
        else
            printf '%s\n' 'FIX: repair Go 1.27.0 installation; matching gofmt is missing'
            failed=1
        fi
    else
        printf '%s\n' 'FIX: pinned Go 1.27.0 is required; automatic toolchain downloads are disabled'
        failed=1
    fi
else
    printf '%s\n' 'FIX: provision Go 1.27.0 on an admitted Linux builder; no automatic installation'
    failed=1
fi
if command -v "${CC:-cc}" >/dev/null 2>&1; then
    printf '%s\n' 'PASS: C compiler command available for Linux race tests (usability checked by the gate)'
else
    printf '%s\n' 'FIX: provision a C compiler on the admitted Linux builder for race tests'
    failed=1
fi
printf '%s\n' 'PASS: no required secret environment variables; GO and CC are optional command overrides (values withheld)' 'PASS: offline source tools require no mounted evidence volume or running service; no network probe needed'
if command -v git >/dev/null 2>&1; then
    if sh scripts/hooks.sh check; then :; else failed=1; fi
else
    printf '%s\n' 'FIX: Git is required to check the main-push guard'
    failed=1
fi
if [ "$(uname -s)" = Linux ]; then
    case "$(hostname -s)" in
        zeo-internal-production-03|zeo-internal-production-04)
            printf '%s\n' 'PASS: builder host name matches; capacity/admission must still come from zeoconnect' ;;
        *) printf '%s\n' 'INFO: builds/tests require an admitted production-03/04 builder' ;;
    esac
else
    printf '%s\n' 'INFO: this host is for editing and lightweight diagnostics; builds/tests are refused'
fi
printf '%s\n' 'INFO: doctor checks development prerequisites only; installed platform health is not implemented'
exit "$failed"
