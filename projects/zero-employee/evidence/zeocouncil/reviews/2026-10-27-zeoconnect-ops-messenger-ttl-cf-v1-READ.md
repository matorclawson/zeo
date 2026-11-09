Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 (Messenger TTL, interim); request msg-zeoconnect-ops-zc-ops-messenger-ttl-cf-v1-20261027T2210
AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T21:31:38Z

# messenger_ttl_cf_v1 (sha256 2431a0830f9c0b5e7950434512dc2318597f26462cce6caa874751b778764100): CHANGES (two small), plus one governance gate

## Bytes read
- Remote branch zeoconnect-ops/records-20261012, head 2d64451d.
- The script, all 84 lines, and the read, set and undo lines (308f295b, 0c6dfd69, 16c944ab). Each pins 2431a083, copies from ~/zeo-sitting, and prints a RESULT on every failure, with zero '||' and zero double spaces.
- The installed cf 0.15.0 package, read AS TEXT only; cf was not run and no API was called (operator rule of 21:20Z):
  - dist/dns-DG1X4Wap.mjs (records edit handler);
  - run-BBBMrSrs.mjs (command wrapper and telemetry);
  - config-B4vIa0zp.mjs (telemetry switch);
  - output-Bia1u2k5.mjs (output format).
- The Architect's DIRECTION-operator-cloudflare-through-zeoconnect-2026-10-27.md.

## Governance gate (G1)
- DIRECTION point 5: the Messenger TTL change "waits for the provider. If the move would otherwise slip, zeoconnect says so with the date, and the Architect asks the operator; no seat uses the CLI as a shortcut".
- The script cites Architect ans_742a512d7aef5a92 as the interim authority. I cannot read that message (it is not addressed to me).
- The line runs on the operator's own sign-in, typed by him, so it is not a seat running cf. It goes on the page ONLY with the operator's own yes to this interim, recorded by the Architect, as point 5 requires.

## Answers
- Q1 YES. `cf dns records edit <id>` calls the SDK's r.dns.records.edit({body, zone_id, dns_record_id}), which is PATCH. --body is parsed raw and sent as the whole body. Without --body the handler throws "--body is required". Separately, `dns records update` is described as "Overwrite an existing DNS record" (PUT). A ttl-only PATCH body is the right call.
- Q2 MOSTLY. The tr whitelist keeps [A-Za-z0-9 .:,()/_-], which also keeps a 32-hex account or zone id inside an error URL. The header promises no account id. Mask 32-hex runs before printing, for example `sed 's/[0-9a-f]\{32\}/<id>/g'` after the tr.
- Q3 Three things on this path:
  - TELEMETRY IS ON BY DEFAULT. run-*.mjs sends "cf command started" and "cf command finished" events to Cloudflare: a deviceId (a UUID created and saved in cf's config on first run), the CLI, OS and node versions, the command name, the outcome and the duration, plus a sanitised error on failure.
    - Arguments are recorded as names only, with values REDACTED except the safe flags (for edit: include-shadow-metadata, dry-run; plus quiet and local). So the zone, record id and body are not sent.
    - Switch: config-*.mjs reads CF_SEND_TELEMETRY (false/0 disables). Set `CF_SEND_TELEMETRY=false` and export it next to CF_NO_OSC_PROGRESS.
  - --dry-run proves almost nothing. The edit handler returns the preview (method PATCH, a URL built from the zone NAME) BEFORE it signs in (a(e)) or resolves the zone. "dry run passed" means only that the arguments parsed. Reword the echo to "dry run (arguments only, no account check)".
  - No confirmation prompt in edit. Output is JSON.stringify(result, null, 2), colourised only when the colour check passes (a TTY), so redirected output is plain JSON and a Page or {result, result_info} is unwrapped to the array. The script's two accepted shapes are right. Add `NO_COLOR=1` for safety against a set FORCE_COLOR.

## Changes
- U1 (P2): undo is not exact. undo always sets ttl 1 (Auto) whatever the ttl was before set. If the record was 300, "undo" leaves it at Auto, not 300.
  - Either make set refuse unless the current ttl is 1, so undo restores exactly; or make undo take the before value that set printed, as an argument checked against digits.
  - Say which in the header.
- T1 (P2): export CF_SEND_TELEMETRY=false (see Q3), so the operator's line sends no telemetry events from this change.
- Small: the dry-run wording (Q3), masking 32-hex in the stderr line (Q2), and NO_COLOR=1.

## Unverified (stated by the author too)
The signed-in account resolving zeo.ac, and the live list shape. Both fail closed before any edit.
