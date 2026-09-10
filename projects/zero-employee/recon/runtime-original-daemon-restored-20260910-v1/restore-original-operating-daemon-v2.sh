#!/bin/sh
# PROPOSAL ONLY -- NOT YET EXECUTED. v2, append-only successor to v1.
#
# v1 DEFECT (Master, found by direct host read, not relay): hardcoded
# /usr/bin/launchctl. That path does not exist on this host -- the real
# binary is /bin/launchctl (independently confirmed this round: `ls
# /usr/bin/launchctl` -> No such file or directory; `ls -la /bin/launchctl`
# -> present, 363488 bytes; `command -v launchctl` -> /bin/launchctl).
# Every other hardcoded absolute path v1 used (shasum, id, mktemp, awk, cut,
# cat, ps, sh, all under /usr/bin or /bin) was independently re-checked this
# round and found correct -- launchctl was the one wrong one, not a sign of
# broader rot.
#
# THE DEEPER DEFECT v1 HAD, now fixed everywhere a check is made: a
# nonzero/unusable exit from a read was being folded into "the thing is
# absent" rather than named for what it actually is. `/usr/bin/launchctl`
# not existing would have made every `launchctl print` call exit 127
# (command not found, from the shell, before launchctl's own code ever
# runs) -- indistinguishable, under a bare `if cmd; then ...; fi`, from
# launchctl's own DOCUMENTED "service not found" exit, independently
# reproduced this round as exit 113 (`launchctl print` against a
# guaranteed-nonexistent label -> exit 113, verified live, read-only).
# v2 captures the exact exit code at every launchctl call and switches on
# it explicitly: 0 = present, 113 = absent (the one exit this script is
# willing to read as "expected precondition"), anything else = UNKNOWN,
# and unknown is never treated as absent, never treated as success -- it
# refuses. This is the same rule this lineage already established for
# `old_daemon_gone` and `independent_service_identity` (exact identity, not
# a resembling signal) applied to the read-availability of the tool itself.
#
# No arguments; immutable version.
set -eu
umask 077
PATH=/usr/bin:/bin:/usr/sbin:/sbin
export PATH
[ "$#" -eq 0 ] || exit 2

LAUNCHCTL='/bin/launchctl'
[ -x "$LAUNCHCTL" ] || { echo "REFUSING: $LAUNCHCTL is not present/executable -- the one path this script trusts for launchctl is absent, refusing rather than falling back to a PATH lookup that could resolve to something unverified" >&2; exit 2; }

UID_N=$(/usr/bin/id -u)
[ "$UID_N" = "501" ] || { echo "REFUSING: running uid ($UID_N) is not the asserted 501 -- refusing to act under an unexpected identity" >&2; exit 2; }

LABEL='org.zeroemployee.zeo.operating'
PLIST='/Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist'
EXPECTED_ORIGINAL_PLIST_SHA='8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5'
ORIGINAL_BIN='/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99'
EXPECTED_ORIGINAL_BIN_SHA='c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48'
PHASE_JOURNAL='/private/tmp/zeo-daemon-transition-3y0tm7yq/phases.jsonl'
EXPECTED_PHASE_JOURNAL_SHA='c18c8835e77347c833fade20b1daa46db188b48a13844d31b56cf63cb37ef3d9'

verify_digest() {
    actual=$(/usr/bin/shasum -a 256 "$1" | /usr/bin/cut -d ' ' -f 1)
    [ "$actual" = "$2" ] || { echo "Digest mismatch, refusing to act: $1 (actual $actual, expected $2)" >&2; exit 2; }
}

# ---- Preconditions, ALL of them, before any mutation whatsoever ----

# The evidence that grounds the very conclusion this script acts on
# (bootstrap was never reached) must itself be intact right now, not
# assumed intact from an earlier read. If it has moved, been truncated, or
# been altered, the premise for running this script at all is unproven.
verify_digest "$PHASE_JOURNAL" "$EXPECTED_PHASE_JOURNAL_SHA"

# The plist and the original binary must still be exactly what the prior
# abort verified them as -- re-proven fresh here, never trusted from a
# prior run's own claim.
verify_digest "$PLIST" "$EXPECTED_ORIGINAL_PLIST_SHA"
verify_digest "$ORIGINAL_BIN" "$EXPECTED_ORIGINAL_BIN_SHA"

# Refuse unless the service is verifiably absent -- and "verifiably" means
# the EXACT, documented not-found exit code, never any nonzero code taken
# as a stand-in for it.
set +e
precheck_out=$("$LAUNCHCTL" print "gui/${UID_N}/${LABEL}" 2>&1)
precheck_exit=$?
set -e
case "$precheck_exit" in
    0)
        echo "REFUSING: ${LABEL} is already registered in launchd (print exit 0) -- state has changed since this script's preconditions were written, not restoring blind" >&2
        exit 2
        ;;
    113)
        : # the documented, known "could not find service" exit -- the one
          # exit this script accepts as proof of absence
        ;;
    *)
        echo "REFUSING: launchctl print returned exit ${precheck_exit} for ${LABEL} -- this is NOT the known absent-service exit (113) and is NOT success (0); it is unknown, and unknown is never treated as absent. Output: ${precheck_out}" >&2
        exit 2
        ;;
esac

# ---- The one mutation ----
evidence_dir=$(/usr/bin/mktemp -d '/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/restore-original-execution-XXXXXX')
echo "Evidence directory: $evidence_dir"

set +e
"$LAUNCHCTL" bootstrap "gui/${UID_N}" "$PLIST" > "$evidence_dir/bootstrap.log" 2>&1
bootstrap_exit=$?
set -e
printf '%s\n' "$bootstrap_exit" > "$evidence_dir/bootstrap-exit-code.txt"
/bin/cat "$evidence_dir/bootstrap.log"
echo "bootstrap exit: $bootstrap_exit"

if [ "$bootstrap_exit" -ne 0 ]; then
    echo "bootstrap FAILED (exit ${bootstrap_exit}) -- manual review required, no further action taken by this script. Evidence at $evidence_dir" >&2
    exit "$bootstrap_exit"
fi

# ---- Post-check: exact identity, never a resembling signal ----
set +e
postcheck_out=$("$LAUNCHCTL" print "gui/${UID_N}/${LABEL}" 2>&1)
postcheck_exit=$?
set -e
if [ "$postcheck_exit" -ne 0 ]; then
    echo "POST-CHECK INCONCLUSIVE: launchctl print returned exit ${postcheck_exit} after a bootstrap that itself exited 0 -- this contradiction is not resolved by guessing; not declaring success or failure. Evidence at $evidence_dir. Output: ${postcheck_out}" >&2
    exit 2
fi
pid=$(printf '%s\n' "$postcheck_out" | /usr/bin/awk '/^[[:space:]]*pid = /{print $3; exit}')
if [ -z "${pid:-}" ]; then
    echo "POST-CHECK FAILED: service reports registered (print exit 0) but no pid line was found in its output -- evidence at $evidence_dir" >&2
    exit 2
fi
# EXACT executable-path equality via ps's own comm= column for this specific
# pid -- never a substring match over a full command line. This is the
# precise distinction whose absence caused old_daemon_gone's and
# independent_service_identity's earlier false-positive class, and it is
# not repeated here.
comm=$(/bin/ps -p "$pid" -o comm= 2>/dev/null || true)
if [ "$comm" != "$ORIGINAL_BIN" ]; then
    echo "POST-CHECK FAILED: pid $pid executable ($comm) is not an EXACT match for $ORIGINAL_BIN -- evidence at $evidence_dir" >&2
    exit 2
fi
echo "PASSED. pid=$pid comm=$comm -- exact match to the pinned original binary."
echo "Evidence at $evidence_dir"
