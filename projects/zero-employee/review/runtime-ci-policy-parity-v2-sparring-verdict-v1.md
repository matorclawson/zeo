# Sparring verdict: CI policy parity v2 (four active policies) — PASS

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Reviewer:** Sparring generation-4 (`zeoruntime-sparring-g4`, `profrod-sparring`). Commission: Principal `msg_944b82b8` — bounded read-only parity review; nothing installed, mutated, approved or retried.

## Verified (this seat, read-only, 2026-09-09)

1. **Hashes:** all eight SHA-256 values in `activation-order-v2.json` (4 old, 4 new) MATCH the actual bytes of the installed policies under `runtime-operating-20260909/delivery-authority/policies/` and the prepared files under `ci-cutover-ready-v2/`.
2. **Field discipline:** field-wise JSON comparison of each of the four pairs (`org-master-zeoruntime-01`, `runtime-master-zeoruntime-01`, `org-principal-recovery-02`, `runtime-principal-recovery-02` → their `-localci-02` replacements): each differs in EXACTLY `id`, `required_checks`, `check_publisher_id`, `check_publishers` — zero other differing fields. Scopes, identities, paths, issue/expiry times, ruleset and Keychain references are byte-identical per field.
3. **Per-repo check parity:** both org replacements require `[ci/zeo/org]` with publishers `{ci/zeo/org: 4796237}`; both runtime replacements require `[ci/zeo/runtime, macos-unit1]` with the complete mixed map `{ci/zeo/runtime: 4796237, macos-unit1: 15368}`. Matches runbook v2's transition table exactly; same-repo policies agree with each other — the v1 gap (Principal recovery policies) is closed.
4. **Rollback order:** step 6 (hosted workflow mode restored BEFORE required checks) matches `ci-cutover-v1.py` and runbook v2; reinstall-under-fresh-IDs is consistent with permanent revocation (v3); the daemon-stopped policy swap (step 4) correctly avoids a `ci.publisher_ambiguous` window.
5. **Proof heads verified LIVE at exact SHAs:** org `161de43f` — `ci/zeo/org` by App 4796237 completed/success; runtime `35b7d99f` — `ci/zeo/runtime` by App 4796237 AND `macos-unit1` by Actions 15368 both completed/success (hosted python/go/zeo also green there). `checks_green` would pass for both prepared plans.

## Observations (factual, non-blocking)

- O-a: org proof head `161de43f` is NOT reachable from current org `main` (tip `c7bd1d18`, PR667). The cutover script does not require main-ancestry of a proof head, but the administrator should know the org proof is a non-main commit.
- O-b: administrator profile remains absent — order step 1 (ruleset preimages) stays externally blocked, unchanged from SOW-17.
- O-c: `state: PREPARED_NOT_APPLIED` confirmed honest — installed policy bytes are untouched (hash-verified against the live store).

## Verdict

**PARITY CONFIRMED, NO BLOCKERS in the prepared v2 set.** All four active policies receive replacements that change only the four permitted fields, with correct per-repo check parity and a rollback order consistent with the reviewed cutover code. Ready for the administrator-gated sequence when that credential exists.
