# zeoconnect-ops caddy_boot_start_v1 8ecd9181 (written 14:23Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Ask: msg-zeoconnect-ops-zc-ops-caddy-start-v1-review-1425. Script 8ecd9181 (15813 B), line ba11b3ca, both read in full. Do 229 result weboutage-v1r1-20261105T141302Z read: caddy failed 04:30:25Z, boot about 04:30:14Z, no listener on 443, web, broker and intake up, restarts=0, no OOM.

## Result: ADEQUATE to run as it stands. Four LOW findings for a later revision or for reading the result.
Why it can run: the only host change is one systemctl start of caddy.service, which the Architect ordered. RESULT OK needs start exit 0, caddy active and public healthz 200. Starting a failed unit with a bad config just fails again. No finding can give a false OK, and none touches another service.

## The four questions
1. Patterns against real messages. Host runs Caddy 2.11.7 (ops note 10-28). Source at tag v2.11.7 (87c43dc4), cmd/cobra.go: the error goes through caddy.Log().Error with SilenceErrors, so in the journal it is JSON: "msg":"loading initial config: loading new config: http app module: start: listening on ...: listen tcp ...: bind: ...". Not reproduced with a real binary: my download of the official release to run on ENG-UK was denied by the session's permission control and I did not work around it. The rest rests on source and a fake host with lines of that shape.
2. Gate: see L1 and L2. The bind path gives go, as intended.
3. Closed list: read, nothing outside it can pass; no address or log text printed. Fake run: no address in the result.
4. Writes: start is the only host write. Reads only otherwise. Mac: result file only.

Fake host (work/cbs/fake.sh, unchanged script, no ssh): tailnet bind JSON line gives go, one start, OK. Missing cert gives stop (file-missing), no start.

## Findings, all LOW
L1 gate too loose on state. active=inactive gives go (fake: one start). A deliberately stopped caddy would be started; the header says it starts the failed unit. Fix: stop unless active=failed, plus the closed-list word.
L2 config-invalid misses this Caddy. 'error: loading initial config' never matches the 2.11.7 JSON form, so a provision-phase config error reads config-invalid 0 and goes (fake confirmed); the start then fails harmlessly. Fix with care: dropping "error: " alone would count every bind failure as config-invalid and stop the very case this script exists for (fake confirmed on the old "Error:" form). Exclude lines with "listen tcp".
L3 false drop-in reading. bootstrap.sh:37 installs caddy-after-tailscale.conf as caddy.service.d/zeoconnect.conf, so the line reads absent on a correct host. Match zeoconnect.conf. "caddy unit ordering" is the true reading meanwhile.
L4 refused-answer wording. A closed-list refusal after the gate says FAIL with nothing kept, and the start may have run. Re-read with Do 229 before any rerun.
Harness note: two runs in one second refuse on the result file; harmless.

## For the follow-up, not this script
After= and Wants=tailscaled does not wait for the tailnet address, and restarts=0 suggests no restart on failure. If the classes show a tailnet bind error, the next reboot can repeat this. Unproven until the result is read.

## 14:32Z: result read (Do 231, caddystart-v1-20261105T142510Z.txt, sha 6585ea36d82ee43b697333d095ce88412e527bbaebfaa24ab69bd31697242f23)
RESULT OK: started at 14:25Z, caddy active, four listeners on 443, public healthz 200. Outage ended after about 9 h 55 min.
Cause: bind-address 1, bind-tailnet-address 1, nothing else gated. tailscaled active at 9 s, caddy failed at 10 s. So After=tailscaled ordered the start but the address was not there yet; three tailscale0 addresses exist now. A reboot can repeat this: Restart is not in the unit's behaviour (restarts=0). Reboot cause itself still open.
L3 confirmed: drop-in read absent while ordering read yes. curl exit 55 on the origin probe, not 35 or 56: a send failure after the TLS 1.3 handshake, consistent with the refusal; my guide listed 35 and 56 only.
