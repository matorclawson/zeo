#!/usr/bin/env bash
# MERGE PACKET — 2026-08-07 — 4 clean branches, 2 repos, prepared for the operator.
# zeo-sparring cannot run this: git merge/rebase are denied to every seat in both repos
# (RULING-046 s3, operator-ratified). Each step names its expected result; a step whose
# actual result disagrees is a STOP, not a guess-and-continue.
#
# Pre-verified before this packet was written (read-only, no seat can be blocked from this):
#   - all 4 branches: `git merge-tree --write-tree origin/main <branch>` -> exit 0, clean
#   - org's two branches independently touch disjoint paths except one file both "diff"
#     against main (ruling/RULING-045-a-denied-command-executed.md) - confirmed by actual
#     3-way merge-tree simulation (not just a 2-way diff) that the merged result KEEPS
#     both RULING-045 (already on trunk) and the new RULING-046, because the file did not
#     exist at their common merge-base (2c4e73a) - it's an add-only-on-one-side case, not
#     a deletion conflict. Tree hash 6b89cb1, contents verified directly.
set -euo pipefail

############################################
### PART A — profrodai/zeo
############################################
cd ~/code/profrodai/zeo

echo "--- A0: preflight ---"
test -z "$(git status --porcelain)" && echo OK-clean || { echo "STOP: dirty tree"; exit 1; }
git fetch origin
ACTUAL_MAIN=$(git rev-parse origin/main)
EXPECTED_MAIN="4f6d3584923e8459e05dccd4379b419b62ca13b9"
[ "$ACTUAL_MAIN" = "$EXPECTED_MAIN" ] && echo "OK: origin/main unchanged since packet was written" \
  || { echo "STOP: origin/main is $ACTUAL_MAIN, packet assumed $EXPECTED_MAIN — someone else landed something. Re-verify both branches with merge-tree against the new tip before continuing."; exit 1; }
git checkout main
git merge --ff-only origin/main

echo "--- A1: merge zeo-master/work-repo-citation-fix (RULING-046 citation + strong-default fix) ---"
BR1=$(git rev-parse origin/zeo-master/work-repo-citation-fix)
[ "$BR1" = "34fa19324a700567ef877f08ed95685ae64ba1af" ] && echo "OK: branch tip matches" || { echo "STOP: branch moved"; exit 1; }
git merge-tree --write-tree origin/main origin/zeo-master/work-repo-citation-fix >/dev/null && echo "OK: merge-tree clean" || { echo "STOP: conflict"; exit 1; }
git merge --no-ff origin/zeo-master/work-repo-citation-fix -m "merge: WORK-REPO.md citation fix (RULING-046 s1: sovereignagents@RULING-007 form + strong-default framing, not 'mechanically denied')"
test -z "$(git status --porcelain)" && echo OK-clean-after-merge || { echo "STOP: merge left unmerged paths"; exit 1; }
[ "$(grep -c 'sovereignagents@RULING-007' .claude/WORK-REPO.md)" -ge 1 ] && echo "OK: @ form present" || { echo "STOP: citation fix missing"; exit 1; }
[ "$(grep -c 'denied here mechanically' .claude/WORK-REPO.md || true)" -eq 0 ] && echo "OK: forbidden phrasing absent" || { echo "STOP: forbidden phrasing still present"; exit 1; }

echo "--- A2: merge zeo-sparring/w06-authoring (W06+W07, 42/102) ---"
BR2=$(git rev-parse origin/zeo-sparring/w06-authoring)
[ "$BR2" = "39a3e148195db6f1f524a7f93b4051137c85eff2" ] && echo "OK: branch tip matches" || { echo "STOP: branch moved"; exit 1; }
git merge-tree --write-tree HEAD origin/zeo-sparring/w06-authoring >/dev/null && echo "OK: merge-tree clean" || { echo "STOP: conflict"; exit 1; }
git merge --no-ff origin/zeo-sparring/w06-authoring -m "merge: W06+W07 course content, 42/102, restaufwand 60"
test -z "$(git status --porcelain)" && echo OK-clean-after-merge || { echo "STOP: merge left unmerged paths"; exit 1; }

echo "--- A3: the gate, once, after both merges ---"
make verify | tee /tmp/zeo-verify.out
grep -q "0 failed" /tmp/zeo-verify.out && echo "OK: 0 failed" || { echo "STOP: gate failed, do not push"; exit 1; }
grep -q "UNITS: 42/102   RESTAUFWAND: 60" /tmp/zeo-verify.out && echo "OK: coverage matches" || { echo "STOP: coverage mismatch, do not push"; exit 1; }

echo "--- A4: push and verify landed ---"
git push origin main
git fetch origin
git merge-base --is-ancestor "$BR1" origin/main && echo "LANDED: WORK-REPO.md fix" || { echo "STOP: not landed"; exit 1; }
git merge-base --is-ancestor "$BR2" origin/main && echo "LANDED: W06+W07" || { echo "STOP: not landed"; exit 1; }
echo "=== PART A COMPLETE: $(git rev-parse origin/main) ==="

############################################
### PART B — profrodai/org
############################################
cd ~/code/profrodai/org

echo "--- B0: preflight ---"
# NOTE: tools/stream-instruments/session-costs.jsonl is a pre-existing untracked file,
# unrelated to this packet — ignore it in the porcelain check below.
DIRTY=$(git status --porcelain | grep -v "session-costs.jsonl" || true)
[ -z "$DIRTY" ] && echo OK-clean || { echo "STOP: dirty tree beyond the known untracked file"; exit 1; }
git fetch origin
ACTUAL_MAIN=$(git rev-parse origin/main)
EXPECTED_MAIN="e5084737fa1019a6c5e72dc5c5521ca6d9e7a230"
[ "$ACTUAL_MAIN" = "$EXPECTED_MAIN" ] && echo "OK: origin/main unchanged since packet was written" \
  || { echo "STOP: origin/main is $ACTUAL_MAIN, packet assumed $EXPECTED_MAIN — org's trunk moves fast (concurrent Master sessions observed this same day). Re-verify both branches with merge-tree against the new tip before continuing."; exit 1; }
git checkout main
git merge --ff-only origin/main

echo "--- B1: merge zeo-master/ruling-046 (renumbered from 045 on landing-order collision) ---"
BR3=$(git rev-parse origin/zeo-master/ruling-046)
[ "$BR3" = "9f900e29f5a6c7bfd4b3b7af2941514288360f52" ] && echo "OK: branch tip matches" || { echo "STOP: branch moved"; exit 1; }
git merge-tree --write-tree origin/main origin/zeo-master/ruling-046 >/dev/null && echo "OK: merge-tree clean" || { echo "STOP: conflict"; exit 1; }
git merge --no-ff origin/zeo-master/ruling-046 -m "merge: RULING-046 (was 045, renumbered on landing-order collision with the slides-lane RULING-045)"
test -z "$(git status --porcelain | grep -v session-costs.jsonl || true)" && echo OK-clean-after-merge || { echo "STOP: merge left unmerged paths"; exit 1; }
test -f ruling/RULING-045-a-denied-command-executed.md && echo "OK: RULING-045 (slides lane, landed first) still present" || { echo "STOP: RULING-045 missing — DO NOT PUSH, this is the exact collision the packet pre-verified against. Investigate before proceeding."; exit 1; }
test -f ruling/RULING-046-a-dropped-corpus-a-false-fork-and-a-blocked-merge.md && echo "OK: RULING-046 present" || { echo "STOP: RULING-046 missing"; exit 1; }

echo "--- B2: merge zeo-sparring/sow-25-filing (SOW-25, SOW-26, corrected learnings) ---"
BR4=$(git rev-parse origin/zeo-sparring/sow-25-filing)
[ "$BR4" = "7ca6b93cef3d46d37055a840c96ec2388f94123a" ] && echo "OK: branch tip matches" || { echo "STOP: branch moved"; exit 1; }
git merge-tree --write-tree HEAD origin/zeo-sparring/sow-25-filing >/dev/null && echo "OK: merge-tree clean" || { echo "STOP: conflict"; exit 1; }
git merge --no-ff origin/zeo-sparring/sow-25-filing -m "merge: zeo-sparring SOW-25/26 and corrected learnings entries"
test -z "$(git status --porcelain | grep -v session-costs.jsonl || true)" && echo OK-clean-after-merge || { echo "STOP: merge left unmerged paths"; exit 1; }

echo "--- B3: the gate, sow-lint on every file this packet landed ---"
sow-lint ruling/RULING-046-a-dropped-corpus-a-false-fork-and-a-blocked-merge.md | tail -3
sow-lint projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-25-w06-lands-36-of-102.md | tail -3
sow-lint projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-26-self-correction-ruling-045-and-w07-lands.md | tail -3
echo "MANUAL CHECK: each of the three lint runs above should end '1 passed · 0 failed'. If any shows a FAIL, STOP — do not push."

echo "--- B4: push and verify landed ---"
git push origin main
git fetch origin
git merge-base --is-ancestor "$BR3" origin/main && echo "LANDED: RULING-046" || { echo "STOP: not landed"; exit 1; }
git merge-base --is-ancestor "$BR4" origin/main && echo "LANDED: SOW-25/26 + learnings" || { echo "STOP: not landed"; exit 1; }
echo "=== PART B COMPLETE: $(git rev-parse origin/main) ==="

echo "--- B5: the doctrine's own test — SOW-25 was invisible to --inbox/--triage while unmerged; confirm it no longer is ---"
sow-lint --inbox zeo-sparring
