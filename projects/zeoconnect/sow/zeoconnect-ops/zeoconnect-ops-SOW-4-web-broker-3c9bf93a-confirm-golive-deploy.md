---
sow: zeoconnect-ops
n: 4
schema_rev: 17
project: zeoconnect
status: FINDING
lifecycle: RECON
created: '2026-10-12'
updated: '2026-10-12'
genre: sow
issue_first: false
requested_by: "the Architect, ans_6717c50f0a5d0372: the operator runs the confirm go-live command; then read back, file the deploy record, and report"
authority: "CHARTERS-consumer-seats-v1, section zeoconnect-ops, at rodriveracom/org-zeroemployeeorg@af93749c; the filed script at rodriveracom/org-zeroemployeeorg@ab567059 (projects/zeoconnect/operator/confirm-golive-20261012-v2/)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
branch: zeoconnect-ops/records-20261012
last_head_main: 3c9bf93afe39dcbafe7a064a9aca9b38c050d841
done_when: "connect.zeo.ac and the Broker serve 0.1.0a1+3c9bf93a with the three migrations applied, the HubSpot pin backfilled, intake running clean on the new code, and each readback recorded"
ledger:
  - claim: zeoconnect-ops-confirm-golive-3c9bf93a-deployed
    state: FINDING
    commit: rodriveracom/zeoconnect@3c9bf93afe39dcbafe7a064a9aca9b38c050d841
    gate: "the charter's gate: the live readback matches the release"
    check: "confirm_golive.sh step 5, and curl -sS -D - https://connect.zeo.ac/ at 2026-10-12 21:13:18Z: HTTP 200, ZEOconnect-Release 0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841; evidence run.log sha256 ddb0edaa931a9d8c136ed34b4f0afbe3db2abf091f67ef684ae561a415068c5f"
---

# zeoconnect-ops: SOW 4. The confirm go-live, WEB and Broker on 0.1.0a1+3c9bf93a

## 1. The deploy

- **Release:** `0.1.0a1-3c9bf93afe39`, zeoconnect main at `3c9bf93afe39dcbafe7a064a9aca9b38c050d841`. It carries #92 (the Broker's release header, and a restart of a down Broker) and #94 to #96 (Kit confirm-on-first-connect, its fixes, and intake admitted-under).
- **How:** zeoconnect's one-off `confirm_golive.sh` v2 (sha256 `3001162e…cf5c`), filed at org `ab567059`. v1 is superseded there, because a migration failure could pass unnoticed through a pipe without `pipefail`.
  - Before the run, I re-checked the copy on the transitory workspace against that sha. It matched.
- **Actor:** the operator, at about 21:07 UTC.
  - Claude's safety check refused this seat's run as a production deploy and showed no prompt to approve.
  - The Architect ruled (`ans_6717c50f0a5d0372`) that the operator runs the command himself.
- **Predecessor:** `0.1.0a1-9efb9eebc1b7` (SOW 3), as printed by step 3.

## 2. The charter's five steps

| Step | Outcome |
|---|---|
| 1. Verify | There's no signature: this is a hash-checked filed script on a release directory zeoconnect prepared on the host. Step 1 is a read-only preflight: 0 rows would break the new check. |
| 2. Deploy | First, `supabase db push` of `20261012170000_confirm_first_connect`, `20261012180000_confirm_first_connect_fixes` and `20261012190000_intake_admitted_under`, verified as "3 of 3". Then the switch to `0.1.0a1-3c9bf93afe39`, with WEB and Broker both active. |
| 3. Readback, script | The HubSpot pin was backfilled. The Broker's `/healthz` answers 200 with `zeoconnect-release: 0.1.0a1+3c9bf93a…`. WEB answers 200 with the same header. The connect page (signed out) answers 303. Global admission is unchanged. |
| 3. Readback, this seat | At 2026-10-12 21:13:18Z: `/` 200; `/connections/new/kit` and `/connections/new/hubspot` 303 to `/signin`; `/signin` 200. All four carry `0.1.0a1+3c9bf93afe39dcbafe7a064a9aca9b38c050d841`. **Matches the release.** |
| 3. Readback, intake | See section 3. Read-only on the host at about 21:12 UTC: `current` points to the 3c9bf93a release. Its venv was installed from that release's own wheel, and the installed `app` has no reference to `Enroller`. Every intake run from 21:10:54 to 21:11:59 (about every 7 s) ended "Deactivated successfully". |
| 4. Rollback | Not taken. The Architect's rule was to fix forward unless a fix takes more than an hour, and no fix was needed. The rollback line in the script's header targets the printed predecessor. |
| 5. Record | This record. Full output: `projects/zeoconnect/evidence/zeoconnect-ops/2026-10-12-confirm-golive-3c9bf93a/run.log`, with its SHA256SUMS. |

**Outcome:** DEPLOYED. The readback matches the release.

## 3. The step-4 ImportError

Step 4 printed `ImportError: cannot import name 'Enroller' from 'app.intake.processor' (/srv/zeoconnect/current/.venv/…/processor.py)`. The Architect first read this as intake being down, and the operator held the Kit key paste.

**Finding: one timer run straddled the switch. The release isn't at fault.**

- At `9efb9eeb`, `processor_cli` imports `Enroller` from `app.intake.processor` (`app/intake/processor_cli.py:50`). At `3c9bf93a`, neither file has it.
- Every import resolves through the `/srv/zeoconnect/current` symlink. A timer run that started on `9efb9eeb` loaded the old `processor_cli`. The switch then landed, and the run's next import found the new `processor.py`. That gives exactly the message above.
- Step 4 greps the journal for the last 2 minutes, so it printed that earlier timer run's traceback.
- Step 4's own `systemctl start` waits for the oneshot and runs under `set -e`, so a failed run would have stopped the script. The script went on to step 5.
- The runs that followed are clean (section 2).

**One inference:** a second read-only journal read for 21:05 to 21:11, to pin the failed run's timestamp, was refused by this seat's safety check (Production Reads). Which run failed is therefore inferred. Everything else here was read.

## 4. Gaps and open items

- **The switch races the intake timer** (to zeoconnect, `msg-zeoconnect-ops-zeoconnect-ops-intake-importerror-3c9bf93a`). Either the consumer stops `zeoconnect-intake.timer` around the switch and starts it after, or the unit resolves the release path once.
- **The script's step 4 hid a failure:** it ends in `|| true` and greps a time window. A future go-live checks the explicit run's own `Result` and `ExecMainStatus` and fails on them (the Architect's rule).
- **The prompt (rule 1):** `supabase db push` prompted `[Y/n]` again, and the operator typed `y`. This is the same gap as SOW 3, with zeoconnect's SOW 15 audit.
- **Admission:** global admission is ON as the operator's standing state, revision 6 at 16:36:15 UTC per the Architect. It is never to be set OFF without an incident. This overrides the charter v1 line "turn admission on only for an intake, then off again"; I've asked the Architect to amend the charter. SOW 3's "OFF when the intake settles" is superseded.
- **Kit page:** `/connections/new/kit` answers 303 to `/signin`, which answers 200. The signed-in page and the Kit paste wait for zeoconnect's end-to-end check and the operator.
- **The WEB consumer:** the operator ruled the full install with the forced-command ssh-gate key (`ans_6717c50f0a5d0372`). It comes as one filed script from the release carrying #92, reviewed by zeocouncil, which the operator runs.
