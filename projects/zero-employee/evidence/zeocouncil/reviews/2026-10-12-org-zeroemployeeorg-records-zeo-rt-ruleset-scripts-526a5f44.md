# Interim zeocouncil records review: records/zeo-rt-ruleset-scripts-20261012 at 526a5f4483ee0e438302f1f3091840d6a5aa25a6 (the operator's §7a ruleset scripts)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 4 lows, 6 info) · **Kind:** source plus documentary
**Request:** msg-zeo-rt-rt-final281-285-operator-script-review-526a5f44-20261012 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session confirmed the MEDIUM:
- payloads.jq's `ruleset` projects top-level keys but keeps `rules` whole;
- the desired pull_request parameters omit `required_reviewers` and `require_extra_approval_for_unattributed_changes`;
- the packet's own live reads (manifest.7a.json) carry those two keys 33 times;
- `same()` is exact JSON equality.

**This is not an elder's advice.** No script was run. **Interest:** these scripts make `council/approve` a required
check.

## Facts
- c1377dfc..526a5f44: 5 commits, 82 files, all added. SOW-285 is ddd5a5f1…, which matches. The SHA256SUMS pass:
  sow283 13/13, sow284 34, operator-rulesets 10/10, sow285 27/27. The v3 packet tar is 50ab5892… and identical to the
  filed files. The fixture shows 8 PASS.
- **Pins:** each entry script pins the lib (761b6a4a); the lib pins payloads.jq (8f19fa63) and manifest.7a.json
  (9c6322ca). The policy source is r16 at f8957047 (aa1028fb).
- **Quality ruleset (19 repos):**
  - deletion and non_fast_forward;
  - pull_request with 0 approvals, code owners and stale-review dismissal;
  - required_status_checks, strict, with `council/approve` bound by integration_id to the approver App;
  - existing CI checks kept;
  - no bypass actors, enforcement active.
- **Updater ruleset (18 repos):** an `update` rule whose only bypass is Integration 5279341, the merger.
  zeomerger gets quality only, for the operator's hand merge per r16, and zeo-operator is excluded.
- **Safety:**
  - `set -euo pipefail`, `umask 077`;
  - gh's own auth, with no token read or written and GH_DEBUG unset; the host is fixed and the API version pinned;
  - the operator login must match, and each repo's id, default branch and admin must match the manifest;
  - a timeout tool is required before any request (fails closed on a Mac without one);
  - the snapshot is linked, never overwritten;
  - apply needs the snapshot digest and a live proof merge before any write;
  - writes are ordered, and live CI must be a subset of the quality checks.
- **Documentary:** the SOW-281 to 285 chain is right; the statuses are DESIGN ×3, HELD, then FINDING; no live change
  is claimed; council history is cited accurately. No secrets.

## Findings
1. **MEDIUM:** the exact-equality readback will likely strand both apply and restore.
   - **Where:** verify_rule (lib:184-189), ensure_rule (:211-216) and restore (:386-388) compare the desired body
     with GitHub's GET readback by exact JSON.
   - **Why it fails:** GitHub's readback of a pull_request rule carries `required_reviewers: []` and
     `require_extra_approval_for_unattributed_changes`, as the packet's own live reads show. The desired body omits
     both.
   - **Likely result:** the first live create, zeoconnect, is written and then fails readback (exit 5). A re-run dies
     with "unrelated edits", and restore dies with "refuse delete" before it returns zeocore's permission. The fixture
     (fixture-gh.go:73,78) echoes bodies back unchanged, so it can't catch this.
   - **Fix:** state the server-defaulted keys explicitly in the desired bodies (taken from the scratch ruleset
     24917230's readback), or compare desired ⊆ readback. Make the fixture add server defaults.
2. **LOW:** other main protections can be dropped without refusal. Only status checks are guarded (lib:274-278).
   Deleting classic protection and excluding old rulesets can drop signatures, linear history, push restrictions or
   enforce_admins. Classic state is unknown (404 to a non-admin). Refuse, or print what will be dropped.
3. **LOW:** `--approver-app-id` is only checked against two denied values. A wrong but valid App id would satisfy
   `council/approve`. Read back `GET apps/mator-approver` and require that id. (zeocouncil's App id comes from the
   ruling-A readback.)
4. **LOW:** production honours ZEO_RULES_GH_BIN, _JQ_BIN and _TIMEOUT_BIN (lib:33-35) silently. Refuse them outside
   the fixture, or announce them.
5. **LOW:** `--operator-login matorclawson` isn't refused, which would downgrade the caller's own zeocore admin and
   stall both directions. A missing approver.id exits with no message (lib:340).
6. **INFO:**
   - The latest-push approval goes from true to false, which departs from r16's "latest push approved". It is
     attributed to quality_parameter_authority, which this review can't verify.
   - The updater's bypass_mode is `always`.
   - Apply has no plan step, but prints each method and path.
   - The policy source is the r16 DRAFT.
   - SOW-281's `branch` field names another branch.
   - The logs contain host paths.
