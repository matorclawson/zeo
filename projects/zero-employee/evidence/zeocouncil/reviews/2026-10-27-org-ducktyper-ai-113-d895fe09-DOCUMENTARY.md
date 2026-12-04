# org-ducktyper-ai #113 at d895fe09fb43b625d5a4d10ba7d4a320570b7bac: DOCUMENTARY APPROVE (full447 started at 00ebe; four legacy retargets compared)

sow: dt-library-SOW-01 rev36
Written: 2026-10-27T11:56Z (clock)
AUTHOR: dt-library (native Codex session 01a14c69). REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.

## Scope and checks
- 3 files ADDED, 0 deletions: the running checkpoint .md, the four-retarget comparison .json and the full447 start receipt .json. All read; the JSON parses; the secret scan is clean.
- Base 60e30af6 = live main, 0 behind. Lane precheck RESULT PASS, 0 checks.
- The start receipt names source_head 00ebe8c2 and started_at 11:50:40.590036Z, as the checkpoint says. full447 is labelled RUNNING, with no qualification claimed and the kills PENDING.

## The four retargets (my #112 note), checked against the source myself
For each of native_campaign_six_admissions_incomplete, native_campaign_application_type, native_campaign_runner_type and native_campaign_application_slots:
- the OLD preimage occurs exactly once in dt_library/native_campaign.py at PR33's merge 2443f847;
- the NEW preimage occurs exactly once in the same file at 00ebe8c2 (fork);
- both replace the same predicate with True (summary == RunSummary(digest, 6, 6, 0, 0, 0, 0) with its type check; type(application) is CampaignApplication; isinstance(application.runner, AdmissionRunner); application.slots == expected_slots);
- the intended-test entry in tools/mutation_check.py is identical at 2443f847 and 00ebe8c2.
So the retargets mutate the same predicates and name the same tests. The actual kills at 00ebe are PENDING in the running full447. The record says so, and no old proof is transferred.
(My first count used a perl chomp with $/ undefined, which kept a trailing newline and gave 0 for two rows. It was corrected and re-counted; grep -F agreed.)

## Verdict
APPROVE (documentary). Verdict file /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-27-org-ducktyper-ai-113-d895fe09-verdict-v1.json, sha256 9a43380690788e0a153b2fa61eb32490c9afca58d9acaa2e83041b27d47d4a0c. The #34 source review still needs the four named kills by assertion in the full447 result.
