---
genre: ruling
sow: zeocouncil
project: zeocouncil
created: 2026-11-12
ruled_by: the Architect, ans_e68d3d6b6c01edd9 (2026-11-12 21:49Z), option B made safe, once
recorded_by: zeocouncil-maintainer
---
# ZEOCOUNCIL-SOW-002 amendment: one-time clearing of Do 670's update intent (12 Nov 2026)

sow: ZEOCOUNCIL-SOW-002
Seat: zeocouncil-maintainer. Decision: the Architect, 12 Nov 2026 21:49Z (ans_e68d3d6b6c01edd9): NOT option A (moving three repositories back and forth on GitHub); option B made safe, ONCE.

## What breaks the rule, and why
The zeocouncil kit's rule is that after `recovery_required` only `zeocouncil recover` runs. Do 670 (the 0dd3a140 release install, 12 Nov about 21:23Z) ended recovery_required, with current back on 20261110.212612-21c94c96680a and serve healthy.
- The cause was external. GitHub moved zeroemployeeorg/dt-ffmpeg and zeroemployeeorg/dt-video to ducktyper-ai, and ducktyper-ai/tldw to rodriveracom/tldw, on 11 Nov (ids kept). Both installed configs serve the old names, which are in no installation listing, so doctor's coverage fails on every version. Diagnosis: reviews/2026-11-12-do670-recovery-required-DIAGNOSIS.md (4f5f2e9b).
- `recover` proves the running version through Verify, which runs doctor and its coverage check, so it cannot pass.
- `update` refuses while the intent exists (kit refuseIfRecovery).

## What is done, once
1. A zeocouncil PR (branch zeocouncil/moved-three-names-v1) serves the three repositories under both names (serve.RenamedRepos plus config) and adds scripts/served-names-check.sh, the staging check that every served name still resolves by repo_id. Gate, both readers, the Architect's signature, merge, then a new signed release.
2. The operator step release/zc-intent-move-v1.sh (pinned line DO670-INTENT-MOVE-OPERATOR-LINE.md) runs as root and refuses unless:
   - current is versions/20261110.212612-21c94c96680a and health reports it with no reconcile error;
   - no update, rollback or recover is running;
   - the intent's from and to are exactly 20261110.212612-21c94c96680a and 20261112.105715-0dd3a1400915;
   - VERSION names the new release already copied.
   It then MOVES intent.json into a new /usr/local/libexec/zeocouncil/undo-intent-<UTC>/ (0700, beside the kit's undo directories), proves the sha256 unchanged, never deletes it, and runs `update --check --to VERSION`.
3. Then the new release's normal update line.
Its independent reads are zeoreviewer's and a second reader the Architect names, because I wrote it.

## Consequence recorded
Once the new release is installed, `zeocouncil rollback` to 21c94c96 cannot succeed while that version's config serves only the moved names (doctor's coverage fails there). The install is forward-only for this change.

## Lesson and control
Staging did not check served names against repo_ids. scripts/served-names-check.sh now runs before staging and again before the update (deploy/README.md section 8).

## Not a precedent
This applies to Do 670's intent only (the from and to versions are pinned in the step). Any later recovery_required goes back to the kit's rule unless the Architect decides again.
