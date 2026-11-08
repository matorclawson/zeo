# Interim zeocouncil records review: records/zeo-rt-ax-discovery-20261012 at 77959513082929002787e3f57c13860f948e641d (operator ruleset scripts, re-review)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 4 info) · **Kind:** source plus documentary
**Request:** msg-zeo-rt-rt-sow289-operator-script-rereview-77959513-20261012 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session confirmed the MEDIUM: in manifest.7a.json, the live pull_request rules of 4
repositories carry `dismissal_restriction`, and payloads.jq:3-6 fills only `required_reviewers` and
`require_extra_approval_for_unattributed_changes`. **This is not an elder's advice.** No script was run.

## Facts
- 526a5f44..77959513 is 4 commits, 86 files, all added; the sow284 packet is frozen. SOW-289 is 514d480a…, which
  matches. The SUMS pass (sow289, and operator-rulesets with 11 files). The pin chain holds: COMMON 65b88be8, PAYLOADS
  dfc0e926, MANIFEST 9c6322ca.
- **The prior MEDIUM is fixed for its two keys.**
  - The defaults are filled only when absent, and an explicit value wins. `true` is correct: all 33 live reads say so.
  - The comparison is applied to both operands, so an explicit false stays as drift. That is tested: a refusal with no
    write.
  - The outgoing payloads are unchanged, and the fixture adds the defaults.
- **All four LOWs are fixed.**
  - L2: before any write, the scripts print the non-CI effective rules and the classic policy.
  - L3: proof_gate requires `apps/mator-approver` with `.id == $id` and slug `mator-approver` before the first write.
  - L4: `ZEO_RULES_*_BIN` needs `--fixture-tool-overrides` plus all three tools, and prints them.
  - L5: matorclawson is refused at parse, and approver.id is checked as a regular file with a regex before
    authenticating.
- qualification-v4 shows 13 PASS. SOW-286 to 289 chain correctly (DESIGN, DESIGN, HELD, HELD), council history is
  accurate, and no live change is claimed.

## Findings
1. **MEDIUM:** the same class of failure as before, on organisation-owned repositories.
   - **The key:** every live pull_request rule on an org repo carries
     `"dismissal_restriction": {"enabled": false, "allowed_actors": []}`. That is 4 of 4 in the manifest (pomar,
     zeocreator, zeocore, sovereign-agent), and 10 of 10 in the 2026-09-09 fleet read. No user-owned repo carries it
     (0 of 15).
   - **Why it fails:** the only measured readback of a created rule, scratch 24917230, is on a user-owned repo, so it
     can't show this. The normaliser doesn't fill the key.
   - **Effect:** apply would create the quality rule on pomar, then fail verify_rule (exit 5). A re-run hits
     "unrelated edits", and restore refuses to delete, after zeocore's grant was already downgraded.
   - **Fix:**
     - add `dismissal_restriction: {enabled: false, allowed_actors: []}` to the fill-when-absent defaults, on both
       sides;
     - have the fixture add it for org repos;
     - test that an explicit enabled or non-empty value refuses;
     - ideally, measure one created-rule readback on an org scratch repo, since that is the only proof of the full
       default set.
2. **INFO:** the updater's readback shape is unmeasured: the scratch run was "UNPROVEN original422".
3. **INFO:** observed-pr-defaults.json cites a source file that isn't in this repo, though its content matches the
   manifest's reads.
4. **INFO:** in fixture mode, a wrong-App refusal leaves an empty STATE directory. No API write happens.
5. **INFO:** SOW-289's heading ("MEDIUM … addressed") overstates it, given finding 1.
