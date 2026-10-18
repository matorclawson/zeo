# Exact attempt binding for review usage evidence

Candidate 6bee84b2ffacd8338a46dd80ccbd8bd8762b6387 adds production measurement binding (9d689a49) and corrects fixture directory custody (6bee84b2). Full isolated qualification PASSED 2026-09-22T07:09:58.574128Z–07:25:24.226353Z. Signed receipt and terminal evidence verified; guest job retired preserving evidence.

Problem: identical wire requests and profiles can occur in distinct attempts. Request/profile hashes alone are insufficient to connect retained generation usage to one job/attempt. The production review path now reads the exact prompt measurement and includes its SHA256 in both generation intent and result. That measurement contains the job, grant, attempt, canonical input, wire request, profile and registered engine identity.

Source:
- internal/lifecycle/evidence_usage.go:38 opens only prompt-budget.json via private directory handle and openat; no backend credential is read. Requires directory0700, file0600/regular/currentuid/single-link/size1..8192, no symlink, canonical compact JSON and exact binding/time/count/policy fields.
- internal/lifecycle/evidence_request.go:52 requires this measurement before production review admission/backend dispatch.
- internal/lifecycle/evidence_worker.go:393 reloads the registered job after measurement so validation sees the engine rather than the pre-launch snapshot. Existing current-authority admission callback remains.
- internal/lifecycle/evidence_generation.go:80,132,151 retains MeasurementSHA256 in both durable generation records; malformed supplied digest refuses.
- internal/lifecycle/review_generation.go:31 carries the digest through review validation.
- internal/lifecycle/evidence_usage_test.go:61 proves exact digest retention, distinct same-request attempts, foreign-attempt refusal, and pre-admission refusal for missing/symlink/hardlink/public-file/public-directory/duplicate-JSON/changed-engine/expired-window/changed-wire/directory-symlink records. Nil backend in refusal tests ensures no backend call occurs.

The first qualification failed the positive fixture because t.TempDir child permissions did not match production's explicit0700 execution directory. The correction makes fixture custody explicit and adds a public-directory rejection; production privacy checks were not relaxed. Failed signed receipt/output/archive and qualified retirement are retained in qualification-9d689a49/retained-04c88c9e. Only the corrected head is eligible for a new complete gate.

Current qualification evidence: focused new binding/usage tests PASS1.062s, budget/launch/recovery1.881s, five automatic ruling completion repetitions63.912s, ledger/contracts/provider/socket passed. All13 race packages passed, including lifecycle71.995s and service93.932s; six Darwin cross-compiles and full make verify GREEN passed. Cross-compilation is not native execution.

This is attribution evidence, not settlement authority. No usage-only accounting commit, refund, whole-job elapsed proof or pricing inference is added. Legacy/internal unmeasured helpers can retain absent digest; future settlement must treat those records as unbound/unknown. Authenticated settlement remains next implementation work, with design constraints in settlement-design-notes.md. Production observer/queue/retry/worker integration, panels/cost/author-fix, ledger/mirror/distillation/retention and native/recovery/operator acceptance remain. Both #717/#719 are incomplete. No reserved operator act, merge, activation or controller retry occurred.
