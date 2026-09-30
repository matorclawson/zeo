#!/bin/bash
# run-org-verify-v2.sh - (v2: runs `gmake verify`, GNU Make 4.x, and records its version; v1 ran Apple's GNU Make 3.81, which ignores .SHELLFLAGS, so recipes ran without -e and pipefail and an exit 0 was observed, not proven: elders' r11, ZEO-RT 19:12Z) R-41a (rodriveracom/org-zeroemployeeorg issue 729 comment 5857592476): the org repo's gate,
# make verify, in a clean checkout at an exact head. Records what R-41 asks to be posted: the head SHA, the command,
# the exit code, the duration, and the last 20 lines of output. The binary is the admitted pin (54800dd4), and the
# runtime source is a clean zero-employee checkout at 6f26535b, the pin's own source. Natively, never in a VM.
# Usage: run-org-verify-v2.sh <clean-org-checkout> <out-dir>
set -uo pipefail
C=$1; O=$2; mkdir -p "$O"
export ZEO=/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
export ZEO_EXPECTED_SHA256=54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
export ZEO_RUNTIME_SOURCE=/Volumes/ZeoWork/tmp/zeo-ledger/runtime-src-6f26535b
cd "$C" || exit 2
head=$(git rev-parse HEAD); dirty=$(git status --porcelain --untracked-files=all | wc -l | tr -d ' ')
[ "$dirty" = 0 ] || { echo "REFUSE: checkout is not clean ($dirty entries)"; exit 2; }
start=$(date +%s)
gmake verify > "$O/make-verify.log" 2>&1; rc=$?
end=$(date +%s)
{ echo "head: $head"
  echo "command: gmake verify ($(gmake --version | head -1); in a clean checkout; ZEO=<pin 54800dd4>, ZEO_RUNTIME_SOURCE=<clean zero-employee at 6f26535b>)"
  echo "exit: $rc"
  echo "duration: $((end-start)) s"
  echo "host: $(hostname -s), native, no VM"
  echo "last 20 lines:"
  tail -20 "$O/make-verify.log"; } > "$O/report.txt"
cat "$O/report.txt"
exit $rc
