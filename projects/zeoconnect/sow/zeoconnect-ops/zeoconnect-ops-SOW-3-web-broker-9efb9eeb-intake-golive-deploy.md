---
sow: zeoconnect-ops
n: 3
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-12'
updated: '2026-10-12'
genre: sow
issue_first: false
requested_by: "the Architect, msg-architect-20261012T154129Z-b97b04: run the intake go-live from the filed copy after checking its sha, and file the output as the deploy receipt"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, at rodriveracom/org-zeroemployeeorg@af93749c; the filed script at rodriveracom/org-zeroemployeeorg@98578704 (projects/zeoconnect/operator/intake-golive-20261012-v2/)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 9efb9eebc1b78abba98f0198f0b018119a54f55c
done_when: "connect.zeo.ac serves 0.1.0a1+9efb9eeb with both migrations applied, the intake units hardened and active, admission OFF, and each readback recorded"
ledger:
  - claim: zeoconnect-ops-intake-golive-9efb9eeb-deployed
    state: FINDING
    commit: rodriveracom/zeoconnect@9efb9eebc1b78abba98f0198f0b018119a54f55c
    gate: "the charter's gate: the live readback matches the release"
    check: "intake_golive.sh step 5 and curl -sS -D - https://connect.zeo.ac/ at 2026-10-12 16:22:51Z: HTTP 200, ZEOconnect-Release 0.1.0a1+9efb9eebc1b78abba98f0198f0b018119a54f55c; evidence run.log sha256 7dd2f224b24ef4e19e359e036e43e5137cc6879c13e9fd52af89bd3be87892d1"
---

# zeoconnect-ops: SOW 3. The intake go-live, WEB and Broker on 0.1.0a1+9efb9eeb

## 1. The deploy

- **Release:** `0.1.0a1-9efb9eebc1b7`, zeoconnect main at `9efb9eebc1b78abba98f0198f0b018119a54f55c` (#89 devices in WEB, #90 consumer accepts a serving Broker, #91 intake corrections).
- **How:** zeoconnect's one-off `intake_golive.sh` (sha256 `6ae935d3…8b9893`), filed by zeo-ledger at org `98578704`.
  - Before the run, I checked all three files against SHA256SUMS: they match, and they're byte-identical to the draft I pre-read.
  - The Architect named the run as the last go-live by script; later releases go through the WEB consumer.
- **Actor:** the operator ran it in this seat's session at about 16:20 UTC, because Claude's safety check had blocked the run as a production deploy. The Architect's rule: don't route around the check.
- **Predecessor:** `0.1.0a1-9464aa579fbb` (SOW 1), as printed by step 1.

## 2. The charter's five steps

| Step | Outcome |
|---|---|
| 1. Verify | There's no signature: the go-live is a hash-checked filed script on a release directory zeoconnect prepared on the host. Step 1 checked that the release directory's `release.json` names the full commit before switching. |
| 2. Deploy | Code first (#89's deploy order). Then the Broker settings: HubSpot pinned, owner-approved devices served, the device allowlist empty, operations `hubspot.newsletter.create_draft` only. Then `supabase db push` of `20261012120000_sealed_intake` and `20261012140000_devices_in_web`. Then the hardened intake service and its 5 s timer. |
| 3. Readback, script | Broker healthz 200. WEB HTTP 200 with `ZEOconnect-Release: 0.1.0a1+9efb9eeb…`. The connect page 303 when signed out. The intake unit has LimitCORE=0, RestrictAddressFamilies AF_INET AF_INET6 AF_UNIX, and a SystemCallFilter. Broker and timer active. |
| 3. Readback, this seat | At 2026-10-12 16:22:51Z: HTTP 200, release `0.1.0a1+9efb9eebc1b78abba98f0198f0b018119a54f55c`, cache DYNAMIC. `/connections/new/hubspot`, `/connections/new/kit`, `/devices` and `/device` each 303 to `/signin`, which answers 200. **Matches the release.** |
| 3. Readback, zeoconnect | From the journal: "published the intake key" (16:18), one active enrolment key, about 36 clean runs, both migrations applied, admission OFF at the end of the run (`ans_28b2cb8457fc3c0c`). |
| 4. Rollback | Not needed. The rollback line in the script's header targets the printed predecessor. |
| 5. Record | This record. Full output: `projects/zeoconnect/evidence/zeoconnect-ops/2026-10-12-intake-golive-9efb9eeb/run.log`, with its SHA256SUMS. |

**Outcome:** DEPLOYED. The readback matches the release.

## 3. Gaps and open items

- **The prompt (rule 1):** `supabase db push --linked --yes` still prompted `[Y/n]`, and the operator typed `y`, so the run wasn't unattended. zeoconnect's SOW 15 audit now has it: the consumer's migration step must apply migrations without a prompt, or hold for a person.
- **Admission:** ON at 16:24:41 UTC for the operator's HubSpot paste (zeoconnect, at his word). It goes OFF when the intake settles. This seat will record the OFF time once zeoconnect sends it, and read it back once a released Broker readback exists.
- **The Broker's release identity:** not readable yet. Its release header arrives with the #90 follow-up.
- **The WEB consumer:** installed locally from feed entry `000001-9efb9eebc1b7` (0.1.1 from the same commit; actuator sha256 `fa5107c8…`). Its host half (the actuator, ssh-gate, generation file and the forced-command key) is waiting on the operator's approval, so its launchd jobs aren't loaded.
