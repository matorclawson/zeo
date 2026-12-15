#!/bin/sh
set -eu
[ "$(uname -s)" = Linux ] || { printf '%s\n' 'FIX: no builds/tests on this Mac; request an admitted zeoconnect production-03/04 gate' >&2; exit 1; }
case "$(hostname -s)" in
    zeo-internal-production-03|zeo-internal-production-04) ;;
    *) printf '%s\n' 'FIX: use an admitted production-03/04 builder through zeoconnect' >&2; exit 1 ;;
esac
[ "$(id -u)" != 0 ] || { printf '%s\n' 'FIX: builds/tests must use the admitted non-root builder account' >&2; exit 1; }
[ "$(GOTOOLCHAIN=local "${GO:-go}" version | awk '{print $3}')" = go1.27.0 ] || { printf '%s\n' 'FIX: provision pinned Go 1.27.0 through the builder owner' >&2; exit 1; }
# Host identity is a restriction, not proof of capacity or operator admission.
