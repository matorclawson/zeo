#!/bin/bash
# C5 evidence: render each protocol with the solver trace (uncommitted), move the run under
# the evidence dir, observe it; then revert the trace and remove the scratch seed protocol.
# Usage: c5-run.sh <worktree> <label>
set -u
. /Volumes/ZeoWork/tmp/ducktyper/env.sh
W=$1; L=$2
O=/Volumes/ZeoWork/tmp/ducktyper/c5/$L; mkdir -p $O
M=$SA_MEDIA_ROOT/renders/comic-slides
SEED=/Volumes/ZeoWork/tmp/ducktyper/seeds/scratch-files/901-seed-001-s1-reply-above-prompt.md
cd $W || exit 1
git diff --quiet -- packages/comic-primitives/src/layout/solver.ts || { echo "solver.ts dirty; refusing"; exit 1; }
python3 /Volumes/ZeoWork/tmp/ducktyper/solver-trace.py packages/comic-primitives/src/layout/solver.ts || exit 1
cp $SEED content/protocols/
for p in 001-memory-architecture 901-seed-001-s1-reply-above-prompt 973-fixture-backpressure-slides 974-fixture-profrod-one-register-slides 975-rasa-local-global-tools 999-phase0-test; do
  before=$(ls $M/$p 2>/dev/null | sort | tail -1)
  npx dt comic-slides-render --protocol=$p > $O/$p.render.log 2>&1; rc=$?
  run=$(ls $M/$p 2>/dev/null | sort | tail -1)
  if [ $rc -ne 0 ] || [ -z "$run" ] || [ "$run" = "$before" ]; then echo "$p render exit $rc (no new run)"; continue; fi
  mv $M/$p/$run $O/$p
  npx dt comic-slides-raster-observe --receipt=$O/$p/carousel.receipt.json --out-dir=$O/$p-raster --json > $O/$p.observe.log 2>&1
  echo "$p render ok, observe exit $?"
done
git checkout -- packages/comic-primitives/src/layout/solver.ts
mv content/protocols/901-seed-001-s1-reply-above-prompt.md $O/
git status --short
