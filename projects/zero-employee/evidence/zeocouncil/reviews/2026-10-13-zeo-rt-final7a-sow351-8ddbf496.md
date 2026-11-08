# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg@8ddbf49622d443655489bc41cf5bc7ee70f07119 (final 7a operator rulesets successor; SOW-350/351/353)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (0 findings, 4 info), source qualification only · **SENSITIVE:** a script that writes rulesets on gold repos
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run.
- **Baseline:** this council last reviewed sow291 operator-rulesets at f80356c5 and ee4cb13f (helper blob 4c5f340f). The successor is sow351 operator-rulesets, added in 576370108 and unchanged to 8ddbf496.
- **The change is minimal.** payloads.jq gains an `elif .type=="update"` branch: missing `parameters` becomes `{update_allows_fetch_and_merge:false}`, and an object `parameters` fills only a missing key. Anything else is left as it is, so present true, null, array, unknown-key and unknown-field values are still drift.
  - Elsewhere only the hash pins change (PAYLOADS_SHA and COMMON_SHA). The fixture drops update parameters only when they're exactly {false}.
  - Unchanged: the manifest (1a6f4a6a, 9c6322ca…), the deadline, the desired() builder, the actor and proof gates, the 404 and timeout checks, and the transaction and restore logic.
- **The real receipts** (scratch repo zeroemployeeorg/zeo-rt-ruleset-public-scratch-20261012, id 1416075891, not in the 19-repo manifest):
  - the quality request and GET carry council/approve with integration_id 5289508, and bypass [];
  - the updater carries the bypass actor {Integration 5279341, bypass_mode always};
  - GitHub returned `{"type":"update"}`, dropping the false;
  - both deletes exited 0, the follow-up GETs gave typed 404s, and final rules are [];
  - no tokens or Authorization headers.
- **Hashes:** fixture.log 1dba4511…, actual-parity.log 160f8f03…, queue log 75ed47f0…. Every committed file matches SHA256SUMS. The archive a707ab21… agrees across verify.sh, packet.sha256 and native-hashes. All exit files are 0, and there are 23 PASS fixture groups (16 plus 7).
- **This council's mandatory actual-org / updater-comparison LOW is now CLOSED.** Real org POST and GET bytes, bound to the exact Apps 5289508 and 5279341, pass comparison under the exact candidate payloads.jq, natively on ENG-UK as UID 504 with exit 0. The one real difference (the omitted false) is normalized narrowly, and the drift controls show true, null and unknown values still refuse. Enforcement and actual bypass use remain for the 6.1 proof merge and the attended 6.2 apply, which are separate items.
- **INFO:**
  - The normalization is by rule type, so it also touches three legacy tag rulesets (zeocreator, zeocore, sovereign-agent). That's harmless: both sides normalize the same way, apply PUTs only branch-target legacy rulesets, and the outgoing desired bodies don't use the projection.
  - Untested: an object value for update_allows_fetch_and_merge (drift by construction) and `parameters:{}` (equal by construction). There's also no explicit test that a returned false equals the desired value (it does).
  - The scratch probe targeted a missing branch (ref-before 404), so it proves acceptance and echo, not enforcement, as the SOWs say.
  - packet.tar.gz isn't committed. It's bound by the before and after SHA256SUMS checks.
- **The scope is honest:** source qualification only. The 6.1 proof merge and 6.2 gold apply are separate, and mount-loss, live-config staging and the merger journal access blocker are held or pending.
