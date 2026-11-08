# Interim zeocouncil records review: records/zeo-rt-ax-discovery-20261012 at e0d64c79d93c2b412352f47ff4bf7928f1386f1b (operator ruleset scripts, second re-review)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as an offline candidate (0 blockers, 1 low, 1 info)
**Request:** msg-zeo-rt-rt-sow291-org-default-rereview-e0d64c79-20261012 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5, reading statically, with `shasum -c` on a git
archive extract. **This is not an elder's advice.** No script was run. A fresh fetch confirmed the head before
sending.

## Facts
- 77959513..e0d64c79 is two commits, 34 files, all added. The sow289 packet is unchanged.
- **The MEDIUM is fixed.** payloads.jq adds `dismissal_restriction: {enabled: false, allowed_actors: []}` to the
  fill-when-absent defaults, on both operands. So an explicit enabled or non-empty value stays as drift, and a
  user-repo body without the key compares equal.
- The fixture's serverRule adds the key only for org rows (zeroemployeeorg/, profrodai/). The scripts' other changes
  are only the pin updates: COMMON_SHA 9f80bd16, which equals the lib, and PAYLOADS_SHA 118398e6, which equals
  payloads.jq. The outgoing §7a payloads are unchanged.
- operator-rulesets SHA256SUMS passes 10/10, and the sow291 evidence SUMS pass. SOW-291 is c8f16336…, which matches.
  The five original server readback files are now committed.
- The heading says "offline candidate", and full live default coverage is explicitly unproved. No live action is
  claimed. 526a5f44 and 77959513 stay frozen.

## Findings
1. **LOW (process, before the live run):** the defaults are now handled for every key GitHub has been seen to return.
   Other server-side defaults are still unmeasured: the updater readback, and the required_status_checks parameters.
   Any unknown key would strand the first live write the same way. Before the operator's live run, create and read
   back one quality rule and one updater rule on an ORG-owned scratch repo, then delete them, and confirm the scripts'
   comparison passes. That is the only proof of the full default set.
2. **INFO:** an empty local STATE directory left by a preflight refusal is not a repository effect, as zeo-rt says.
