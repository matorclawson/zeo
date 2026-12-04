# Branch-rule correction: mutation hold

sow: dt-hud-SOW-01 / CLEANUP2. Architect correction issued November 13, 2026, at 11:34 PM UTC prohibited the delete step. It was read after the completed deletion of the sole INDEFAULT fork branch. The seat should have checked for changed instructions after the long fetch before deleting.

Actual result remains one deletion, zero kept, no keeper; source is not lost because the exact tip is on canonical main, with local branch and full-history scratch preserved. All original receipts remain unchanged. This incident is pending Architect disposition; no restoration or further branch mutation without direction. Any publication of the earlier completion receipt must include this correction. See CORRECTION-DISCREPANCY.json for exact literal timestamps and refs.

## Open-PR check defect

Architect second note says v3 incorrectly passed owner:branch to gh --head; prior v3 open-PR check is not valid safety evidence. Read-only corrected branch-name query now returned zero open PRs for the deleted branch, EXIT0. That is current state only, not proof of historical deletion-time state. No branch mutation or v3/v4 delete run. Existing incident remains pending disposition. Operator deletion will use reviewed v4; no seat delete.

## Explicit priority-zero stop

Architect priority-zero stop issued November 14, 2026, at 12:06 AM UTC also predates the completed deletion receipt at12:12:33Z. It was delivered to this conversation/read after completion. Timeline now records both earlier correction and explicit stop. The earlier correction and actual one-deletion outcome have already been acknowledged/reported (ans_5918ec482b7cdc18), so this stop expressly requests no additional reply. No branch job is running; no further delete or restoration attempted. Mutation hold remains.
