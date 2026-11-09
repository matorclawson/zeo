Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev12
Council review: rodriveracom/zeofetch #28 at f5877c52096acf6207e4a8c9517cca137e7f5106 (1 commit on main 81cc52b2; 8 files). Lane precheck PASS. Live head re-read 2026-10-23T03:42:12Z. APPROVE. I read the source diffs (browser_intake.py, capture.mjs, dom.mjs) and the test and mutation diffs myself. Static; no python run here. The owner's gate log (308 Python, 18 Node, 239 kills, exit 0, sha256 de31a17e…) is theirs.
The quota changes match the Architect's authority (ans_dff38b32456bd285):
- DAILY_CAP 300 and BATCH_CAP 50, enforced in reserve();
- MIN_SPACING and the controller's delay(20s) are removed;
- the DOM index bound and the controller's MAX_BATCH are 50.
Status deduplication in record_received is sound:
- status_id must be [1-9][0-9]{0,19};
- the new tables statuses (status_id to its first reservation and content sha) and status_bindings (reservation to status_id) refuse:
  - the same reservation with another status ("capture-replay-status-conflict");
  - the same status with other content ("capture-status-content-conflict");
  - an attempt that already has content but no binding ("capture-legacy-status-binding-unavailable"), so pre-upgrade rows are held, not guessed;
- duplicate is true when the status was first seen under another reservation;
- a replay of the same reservation, status and content is idempotent;
- attempts are never refunded (the test: 2 attempts, 1 status, kept across a reopen);
- no post text, URL or author is stored.
P3
- status_id is the caller's claim. Nothing here binds it to the url field of the selected bytes (x.com/<author>/status/<id>), so a wrong id defeats dedup for that item. Bind them at the boundary that validates the four fields.
- A non-str status_id raises TypeError, not CaptureRefused.
Noted: the disclosed historical incident at 974d3fd, where a PID-only cleanup killed reused Messenger-hook PIDs. The Architect holds that thread. This head's gate claims identity-bound cleanup; I did not run it.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-28-f5877c52-verdict-v1.json (sha256 8f4432c2491f76a79b0489be917f0064b459c640df130dffbcf5525fb355622b)
