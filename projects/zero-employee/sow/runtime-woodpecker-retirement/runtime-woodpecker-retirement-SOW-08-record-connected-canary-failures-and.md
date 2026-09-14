---
sow: runtime-woodpecker-retirement
n: 8
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Elders issue703 comment5665285477
---

Elders comment5665285477 directs the connected acceptance run and prohibits further general cleanup without an admission failure. No additional cleanup has been performed. The existing worker remains repository-filtered to the org canary, and its private network firewall, tunnel listener, pinned agent/image and external volume UUID/capacity were checked before bounded admission.

Actual GitHub push fe787d6ec110a04b63ed325228498d6fee0990d8 produced Woodpecker pipeline6. PR710 independently reported base565b491ac1155f1c7842a943de8503670edc8e8e and this exact head. The new qualified Go observer refused the pending pipeline with ci.server_outcome_unavailable; only request.json and source.bundle existed afterward, with no completion receipt. The bounded run held the external Colima capacity lock and paused agent1 again after terminal failure.

Pipeline6 cloned successfully and failed the committed-input preflight before governance grading. The full clone log proves the provider used git fetch with depth1 and filter tree:0 despite the configured depth100. Pinned plugin-git2.10.0 documentation confirms partial defaults true and overrides depth. No governance guard was weakened. New workflow owned-corpus-governance-v2.yml explicitly disables partial cloning and sets depth0, lfsfalse and recursivefalse. It is committed at054fc7d8e2f2f88d049335f23f1b87893db50968. The server route was changed while paused. A pipeline for that corrected commit has not appeared at the latest observation; event delivery remains under investigation.

The independently installed initial policy also named the clone leaf incorrectly as clone; the actual server record names it git. The initial post-run observation correctly refused ci.server_required_leaf_missing and produced no receipt. Policyv2 fixes that input name and pins the corrected complete workflow bytes c207dbada58ed5be0d983d6858f11a765a6ae75856fe496f9e74456a2183753a. Its digest is16b472b293286f96eb1d57a259ffb94a9b7150543aa455109d2991a3df989723. This is an input correction, not relaxation of leaf completeness.

The canary receipt root is private woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1, distinct from production. The controller is the exact signed-build52acd7e Darwin artifact whose digest was recorded in SOW07. The governance image195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562 includes helperd7545ce63b0f2d83cfd4b623e92f9eba5d57a17d4744462b24ceaaf0f81da61e built from clean52acd7e and passing focused orggovernance tests. The first Dockerfile used an image ID as an image name and failed resolution; version2 used an explicitly verified local base tag and built offline. Both logs are retained privately.

A material live protection mismatch was verified independently through GitHub: the only active org ruleset is21196718 and its required status is zeo from integration15368, GitHub Actions. It does not require ci/zeo/org from restricted App4796237. Existing historical local-CI delivery policy is expired. A new eight-hour, canary-workspace-bound policy was installed through supported delivery policy install using the same restricted App and existing Keychain custody; branch grammar requires principal/ and document paths are narrowed to .woodpecker and projects/zero-employee. This permits the intended canary check publication; it does not change GitHub protection or establish merge satisfaction. The first attempted exact branch prefix was refused by policy validation before installation. No secrets were printed or sent to workers.

The restricted App result must not be called merge-protecting under the current rule. Moving the required check binding would be the protected cutover, still governed by issue703 qualification. No ruleset was changed and no Actions identity was imitated. The next work continues event delivery, actual full-range governance, server receipt import and App publication, then the decisive negative and restart tests. No new acceptance case is complete; inference remains parked. The historical actor shutdown cause remains unresolved and PR124 is still an implementation increment, not deployment proof.
